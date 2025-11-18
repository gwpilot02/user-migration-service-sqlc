`sqlc` มีคำสั่งอยู่ 2 ประเภทหลักๆ ที่คุณต้องใช้ครับ:

1.  **คำสั่ง CLI:** ใช้รันใน Terminal (Shell) เพื่อจัดการโปรเจกต์ `sqlc`
2.  **คำสั่งใน Query (Annotations):** ใช้เขียนเป็น comment ในไฟล์ `.sql` เพื่อบอก `sqlc` ว่าจะ generate โค้ด Go แบบไหน

---

## 1. ⌨️ คำสั่ง CLI (ที่ใช้ใน Terminal)

คำสั่งหลักๆ ที่คุณจะได้ใช้มีดังนี้:

* `sqlc generate`
    * **คำสั่งที่สำคัญที่สุด** 🥇
    * ใช้อ่านไฟล์ `sqlc.yaml`, สแกนไฟล์ schema และ query ของคุณ แล้ว *generate* โค้ด Go ทั้งหมด

* `sqlc init`
    * ใช้สร้างไฟล์ `sqlc.yaml` เปล่าๆ ให้ในโปรเจกต์
    * (ส่วนใหญ่เรามักจะคัดลอกไฟล์ config เก่ามา หรือพิมพ์เองมากกว่า)

* `sqlc compile`
    * ใช้ตรวจสอบว่า schema และ query ของคุณถูกต้องหรือไม่ (ไวยากรณ์ SQL ถูก, query สอดคล้องกับ schema)
    * **แต่!** `sqlc generate` จะทำการ compile ให้อัตโนมัติอยู่แล้ว คำสั่งนี้จึงมีไว้สำหรับตรวจสอบเฉยๆ โดยไม่ต้อง generate ไฟล์

* `sqlc vet`
    * ใช้ lint หรือตรวจสอบ query ของคุณเพื่อหา "anti-patterns" หรือสิ่งที่ไม่ควรทำ (เช่น `SELECT *` ใน production)
    * ต้องมีการตั้งค่า `rules` ใน `sqlc.yaml` เพิ่มเติม

* `sqlc diff`
    * (สำหรับ CI/CD) ใช้ตรวจสอบว่าโค้ด Go ที่ generate ไว้ใน Git เป็นเวอร์ชันล่าสุดที่ตรงกับไฟล์ `.sql` หรือไม่ ถ้าไม่ตรง จะ exit code เป็น 1 (ทำให้ CI failed)

---

## 2. ✍️ คำสั่งใน Query (Annotations)

นี่คือ "คำสั่ง" ที่คุณจะใช้บ่อยที่สุด มันคือ comment พิเศษที่คุณเขียนไว้เหนือ SQL query ในไฟล์ `.sql` ของคุณครับ

โครงสร้างพื้นฐานคือ:
`-- name: <ชื่อฟังก์ชัน Go> :<ประเภทคำสั่ง>`

### 🔸 ประเภทคำสั่งหลัก (CRUD)

* `-- name: GetAuthor :one`
    * **`:one`**: บอกว่า query นี้คืนค่า **1 แถว** เสมอ
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า struct เดียว (เช่น `db.Author`)
    * (ถ้า query ไม่พบบางอย่าง หรือคืนค่ามากกว่า 1 แถว จะ return error)

* `-- name: ListAuthors :many`
    * **`:many`**: บอกว่า query นี้คืนค่า **หลายแถว**
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า slice ของ struct (เช่น `[]db.Author`)

* `-- name: CreateAuthor :exec`
    * **`:exec`**: บอกว่านี่คือคำสั่ง execute ( `INSERT`, `UPDATE`, `DELETE`) ที่เรา**ไม่สนใจ**ผลลัพธ์
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า `error` เท่านั้น (เช่น `func (...) error`)

* `-- name: CreateAuthor :execresult`
    * **`:execresult`**: บอกว่านี่คือคำสั่ง execute ที่เรา**ต้องการ**ผลลัพธ์ `sql.Result`
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า `(sql.Result, error)`
    * มีประโยชน์มากสำหรับ `INSERT` ที่เราต้องการเรียก `result.LastInsertId()`

* `-- name: UpdateAuthor :execrows`
    * **`:execrows`**: บอกว่านี่คือคำสั่ง execute ที่เรา**ต้องการ**จำนวนแถวที่ได้รับผลกระทบ
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า `(int64, error)`
    * (เป็น shortcut ของ `:execresult` แล้วเรียก `result.RowsAffected()`)

* `-- name: CreateAuthor :execlastid` (สำหรับ MySQL/SQLite)
    * **`:execlastid`**: บอกว่านี่คือคำสั่ง `INSERT` ที่เรา**ต้องการ** ID ที่เพิ่งสร้าง
    * `sqlc` จะ generate ฟังก์ชันที่คืนค่า `(int64, error)`
    * (เป็น shortcut ของ `:execresult` แล้วเรียก `result.LastInsertId()`)

### 🔸 ประเภทคำสั่งสำหรับ Batch (ขั้นสูง)

* `-- name: CreateManyAuthors :batchexec`
    * **`:batchexec`**: ใช้สำหรับ `INSERT` ข้อมูลทีละหลายๆ แถวพร้อมกัน (Bulk Insert)
    * `sqlc` จะ generate ฟังก์ชันที่รับ slice ของ struct (เช่น `[]CreateManyAuthorsParams`)

* `-- name: GetManyAuthors :batchmany`
    * **`:batchmany`**: ใช้สำหรับ `SELECT` ข้อมูลหลายแถวโดยใช้เงื่อนไข `IN` (เช่น `WHERE id IN (...)`)

* `-- name: CreateAuthorAndReturn :batchone`
    * **`:batchone`**: เหมือน `:batchmany` แต่การันตีว่าแต่ละ query ใน batch จะคืนค่าแค่ 1 แถว

### 🔸 ประเภทคำสั่งพิเศษ

* `-- name: CopyAuthors :copyfrom`
    * **`:copyfrom`**: (สำหรับ PostgreSQL/pgx เท่านั้น) ใช้คำสั่ง `COPY` ของ PostgreSQL เพื่อ bulk insert ข้อมูลจำนวนมหาศาล ซึ่งเป็นวิธีที่เร็วที่สุด