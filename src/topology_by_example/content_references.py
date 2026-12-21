"""A content record's references, resolved against the bibliography, for the site.

Every record of ``content/`` (property, space, value file, theorem, operator, axiom, slice) may
carry a ``references`` list in its front matter (schema: ``content/README.md``). A page's
References section shows those, followed by the references implied by the record's cross-ids:

* a property's ``steen-seebach`` id: the page of its definition in the second edition;
* a space's ``steen-seebach`` example numbers: "Example N" in the second edition;
* ``pi-base`` ids (``P``/``S``/``T``): the π-Base record, with a link to it;

and then by its ``sources`` (the evidence for a ``claimed`` status). Entries citing the same
locator of the same source are merged (the first one's note wins, else a later one's).

:func:`record_references` returns :class:`RenderedReference` values: neutral data (bibliographic
fields, locator, note, link) for the site to format; :meth:`RenderedReference.citation` is a plain
text form, e.g. "Steen and Seebach, *Counterexamples in Topology*, 2nd ed. (1978), Example 48".
Mathlib cross-ids are not references: the site presents the Lean side itself.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable, Mapping

from . import SOURCES_DIR
from .content import Content, Property, Reference, Space, Theorem
from .yaml_load import safe_load_yaml

BOOK_2E = "steen-seebach-2e"
PIBASE = "pi-base"
PIBASE_LIVE = "https://topology.pi-base.org"
_PIBASE_ID = re.compile(r"^([PST])[0-9]{6}$")
_PIBASE_KIND = {"P": "properties", "S": "spaces", "T": "theorems"}


@dataclass
class ReferenceContext:
    """What rendering needs: the bibliography (id -> ``index.yaml`` entry) and the second
    edition's definition pages (property id -> printed page), both optional."""

    bibliography: dict[str, dict] = field(default_factory=dict)
    definition_pages: dict[str, int] = field(default_factory=dict)


def load_bibliography(path: Path = SOURCES_DIR / "index.yaml") -> dict[str, dict]:
    entries = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    return {e["id"]: e for e in entries if isinstance(e, dict) and "id" in e}


_REF_CTX_CACHE: dict[tuple[str, str], tuple[tuple[int, int, int, int], ReferenceContext]] = {}


def load_reference_context() -> ReferenceContext:
    """The real bibliography and the second edition's property index."""
    import os
    from .sources import PROPERTIES_FILE, Source, _load_entries, _parse_property

    bib_path = SOURCES_DIR / "index.yaml"
    props_path = SOURCES_DIR / BOOK_2E / PROPERTIES_FILE
    cache_key = (str(bib_path), str(props_path))
    try:
        st_b = os.stat(bib_path)
        st_p = os.stat(props_path)
        stamp = (st_b.st_mtime_ns, st_b.st_size, st_p.st_mtime_ns, st_p.st_size)
        hit = _REF_CTX_CACHE.get(cache_key)
        if hit is not None and hit[0] == stamp:
            return hit[1]
    except OSError:
        stamp = None
    dummy = Source(id=BOOK_2E, path=SOURCES_DIR / BOOK_2E)
    props = _load_entries(props_path, _parse_property, dummy)
    pages = {p.id: p.defined.page for p in props if p.defined is not None}
    ctx = ReferenceContext(load_bibliography(bib_path), pages)
    if stamp is not None:
        _REF_CTX_CACHE[cache_key] = (stamp, ctx)
    return ctx


@dataclass(frozen=True)
class RenderedReference:
    source: str
    locator: str
    note: str | None
    url: str | None
    origin: str  # "references" (explicit), "cross-id" (implied) or "sources"
    authors: tuple[str, ...] = ()
    title: str | None = None
    edition: str | None = None
    year: int | None = None
    publisher: str | None = None
    journal: str | None = None
    volume: str | None = None
    number: str | None = None
    pages: str | None = None
    doi: str | None = None
    source_url: str | None = None

    @property
    def short_authors(self) -> str:
        """"Steen and Seebach", "Engelking", "π-Base", "Hart, Nagata and Vaughan"."""
        if self.source == PIBASE:
            return "π-Base"
        names = [_surname(a) for a in self.authors]
        if not names:
            return self.title or self.source
        return names[0] if len(names) == 1 else ", ".join(names[:-1]) + " and " + names[-1]

    @property
    def short_edition(self) -> str | None:
        """"2nd ed." for "Second edition"; other edition statements as given."""
        if not self.edition:
            return None
        m = re.match(r"(?i)^(first|second|third|fourth|fifth)\s+edition$", self.edition.strip())
        if m:
            n = ["first", "second", "third", "fourth", "fifth"].index(m.group(1).lower()) + 1
            return {1: "1st", 2: "2nd", 3: "3rd"}.get(n, f"{n}th") + " ed."
        return self.edition

    def citation(self) -> str:
        """Plain text (Markdown emphasis on the title): authors, title, edition and year, locator."""
        if self.source == PIBASE:
            head = "π-Base"
        else:
            bits = [self.short_authors]
            if self.title:
                bits.append(f"*{self.title}*")
            tail = ", ".join(x for x in (self.short_edition,) if x)
            head = ", ".join(bits) + (f", {tail}" if tail else "") + (f" ({self.year})" if self.year else "")
        return f"{head}, {self.locator}"

    def to_json(self) -> dict[str, Any]:
        return {
            "source": self.source, "authors": list(self.authors), "short_authors": self.short_authors,
            "title": self.title, "edition": self.edition, "year": self.year, "publisher": self.publisher,
            "locator": self.locator, "note": self.note, "url": self.url, "origin": self.origin,
            "citation": self.citation(),
        }


def _surname(name: str) -> str:
    name = re.sub(r",?\s+(Jr|Sr)\.?$", "", name.strip())
    return name.split()[-1] if name.split() else name


def implied_references(record: Any, ctx: ReferenceContext) -> list[Reference]:
    """References implied by a record's cross-ids (see the module docstring)."""
    x = getattr(record, "cross_ids", None) or {}
    out: list[Reference] = []
    if isinstance(record, Property):
        book = x.get("steen-seebach")
        if book is not None and book in ctx.definition_pages:
            out.append(Reference(BOOK_2E, f"p. {ctx.definition_pages[book]}", "definition"))
        if record.pibase_literal is not None:
            # a negated cross-id (~P…) still cites π-Base's property
            out.append(Reference(PIBASE, record.pibase_literal[0]))
    elif isinstance(record, Space):
        for n in record.book_numbers:
            out.append(Reference(BOOK_2E, f"Example {n}"))
        for s in record.pibase_ids:  # every π-Base space the row covers
            out.append(Reference(PIBASE, s))
    elif isinstance(record, Theorem):
        for t in x.get("pi-base") or []:
            out.append(Reference(PIBASE, t))
    return out


def pibase_url(locator: str, entry: Mapping | None = None) -> str | None:
    m = _PIBASE_ID.match(locator.strip())
    if not m:
        return None
    base = str((entry or {}).get("live_site") or PIBASE_LIVE).rstrip("/")
    return f"{base}/{_PIBASE_KIND[m.group(1)]}/{locator.strip()}"


def _key(r: Reference) -> tuple[str, str]:
    return r.source, re.sub(r"\s+", " ", str(r.locator)).strip().rstrip(".").lower()


def record_references(record: Any, ctx: ReferenceContext | None = None) -> list[RenderedReference]:
    """A record's References section: explicit ``references``, then cross-id references, then
    ``sources``; de-duplicated by (source, locator), joining their distinct notes."""
    rec_refs = getattr(record, "references", ())
    rec_sources = getattr(record, "sources", ())
    if not rec_refs and not rec_sources and not getattr(record, "cross_ids", None):
        return []
    ctx = ctx or ReferenceContext()
    entries: list[tuple[Reference, str]] = [(r, "references") for r in rec_refs]
    entries += [(r, "cross-id") for r in implied_references(record, ctx)]
    entries += [(Reference(s["source"], s.get("locator") or "", None), "sources")
                for s in rec_sources]
    merged: dict[tuple[str, str], tuple[Reference, str]] = {}
    for r, origin in entries:
        if not isinstance(r.locator, str) or not r.locator.strip():
            continue
        k = _key(r)
        if k in merged:
            old, o = merged[k]
            if r.note is not None and r.note != old.note:
                # two notes on the same place (e.g. the consistency of an axiom and of its negation)
                note = r.note if old.note is None else f"{old.note}; {r.note}"
                merged[k] = (Reference(old.source, old.locator, note), o)
            continue
        merged[k] = (r, origin)
    out = []
    for r, origin in merged.values():
        e = ctx.bibliography.get(r.source, {})
        url = pibase_url(r.locator, e) if r.source == PIBASE else None
        out.append(RenderedReference(
            r.source, r.locator.strip(), r.note, url, origin,
            tuple(e.get("authors") or ()), e.get("title"), e.get("edition"), e.get("year"), e.get("publisher"),
            e.get("journal"),
            str(e["volume"]) if e.get("volume") is not None else None,
            str(e["number"]) if e.get("number") is not None else None,
            str(e["pages"]) if e.get("pages") is not None else None,
            e.get("doi"),
            e.get("url"),
        ))
    return out


def all_record_references(c: Content, ctx: ReferenceContext | None = None) -> Iterable[tuple[Any, list[RenderedReference]]]:
    """(record, rendered references) for every record of the content."""
    from .content import iter_records

    ctx = ctx or ReferenceContext()
    for record in iter_records(c):
        yield record, record_references(record, ctx)
