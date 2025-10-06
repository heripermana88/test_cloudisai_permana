# Makefile for Go Project

BINARY_NAME=app
MAIN_GO_FILE=coding/main.go

.DEFAULT_GOAL := help

## --------------------------------------
## Development Commands
## --------------------------------------

# .PHONY memberitahu 'make' bahwa target ini bukan nama file
.PHONY: run build test clean help

run: ## ► Jalankan aplikasi secara langsung tanpa membuat file binary
	@echo "🏃 Running application..."
	go run $(MAIN_GO_FILE)

build: ## 🔨 Kompilasi kode dan buat satu file executable
	@echo "🛠️  Building application..."
	go build -o $(BINARY_NAME) $(MAIN_GO_FILE)
	@echo "✅ Build complete! Run with: ./$(BINARY_NAME)"

test: ## 🧪 Jalankan semua tes di dalam proyek
	@echo "🔬 Running tests..."
	go test ./...

clean: ## 🧹 Hapus file executable yang sudah dibuat
	@echo "🔥 Cleaning up..."
	@rm -f $(BINARY_NAME)
	@echo "✨ Cleaned!"

help: ## ℹ️  Tampilkan bantuan ini
	@echo "Usage: make [command]"
	@echo ""
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'