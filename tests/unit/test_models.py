from __future__ import annotations

from pathlib import Path

import pytest

from rag_maker.domain.models import DimensionMismatchError, Document, EmbeddingError


@pytest.mark.unit
class TestDocument:
    def test_metadata_excluded_from_equality(self) -> None:
        doc1 = Document(
            path=Path("a.txt"), content="x", content_hash="abc", mtime=1.0, metadata={"k": "1"}
        )
        doc2 = Document(
            path=Path("a.txt"), content="x", content_hash="abc", mtime=1.0, metadata={"k": "2"}
        )
        assert doc1 == doc2


@pytest.mark.unit
class TestExceptions:
    def test_dimension_mismatch_is_embedding_error(self) -> None:
        err = DimensionMismatchError("expected 1024, got 512")
        assert isinstance(err, EmbeddingError)
