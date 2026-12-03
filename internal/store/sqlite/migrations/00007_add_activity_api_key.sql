-- +goose Up
-- api_key_mask holds the display label of the key that authenticated the
-- request (the text before its first hyphen, or a mask when the key has no
-- hyphen), never the raw key. '' means the request carried no key or the row
-- predates masking.
ALTER TABLE activity ADD COLUMN api_key_mask TEXT NOT NULL DEFAULT '';

-- +goose Down
ALTER TABLE activity DROP COLUMN api_key_mask;
