-- name: GetUserByID :one
SELECT * FROM user WHERE userId = ?;

-- name: ListUsers :many
SELECT * FROM user;

-- name: GetUserWithSchool :many
SELECT u.*,school.name AS  school_name 
FROM user as u
LEFT JOIN all_school as school ON u.idSchoolNew = school.schoolId
ORDER BY u.userId ASC
LIMIT ?;
