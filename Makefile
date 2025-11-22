fastapi:
	uvicorn src.backend.main:app --reload

baml-dev:
	uv run baml-cli dev --from src/backend/services
