DB_URL=postgresql://root:Password1@localhost:5432/simple_bank?sslmode=disable

postgres:
	docker run --name postgres15 -p 5432:5432 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=Password1 -d postgres:15-alpine

start:
	docker start postgres15

stop:
	docker stop postgres15

createdb:
	docker exec -it postgres15 createdb --username=root --owner=root simple_bank

dropdb:
	docker exec -it postgres15 dropdb simple_bank

migrateup:
	migrate -path databases/migration -database "$(DB_URL)" -verbose up

migratedown:
	migrate -path databases/migration -database "$(DB_URL)" -verbose down

migrateup1:
	migrate -path databases/migration -database "$(DB_URL)" -verbose up 1

migratedown1:
	migrate -path databases/migration -database "$(DB_URL)" -verbose down 1

sqlc:
	sqlc generate -f databases/sqlc.yaml

test:
	go test -v -cover ./...

server:
	go run main.go

mock:
	mockgen -package mockdb -destination databases/mock/store.go github.com/sitinisrina/simplebank-project/databases/sqlc Store

.PHONY: postgres start stop createdb dropdb migrateup migratedown migrateup1 migratedown1 sqlc test server mock