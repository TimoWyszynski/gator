-- name: CreateFeed :one
INSERT INTO feeds (id, created_at, updated_at, name, url, user_id)
VALUES ($1, $2, $3, $4, $5, $6)
RETURNING *;

-- name: GetFeedsByUser :many
SELECT feeds.name, feeds.url, users.name FROM feeds INNER JOIN users ON feeds.user_id = users.id;

-- name: GetFeedIDByURL :one
SELECT feeds.id FROM feeds WHERE url = $1;