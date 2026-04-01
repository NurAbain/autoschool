.PHONY: dev-backend dev-frontend install build

# Install frontend dependencies
install:
	cd frontend && npm install

# Run Go backend
dev-backend:
	cd backend && go run main.go

# Run Vue.js dev server
dev-frontend:
	cd frontend && npm run dev

# Build frontend for production
build:
	cd frontend && npm run build

# Build Go binary
build-backend:
	cd backend && go build -o autoschool main.go
