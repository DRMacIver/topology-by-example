"""Fast Lean signature index, cross-dialect concept resolver, and theorem harvester.

Indexes Lean declarations across the canonical library (``lean/TopologyByExample/``),
work-in-progress modules (``Wip/``), and raw bulk textbook imports (``lean/Textbooks/``)
without requiring a full Lean build, stripping proof bodies so LLM agents and tools can
search thousands of declarations by conclusion, hypothesis, concept, or module in
milliseconds.

Also provides:
* :class:`ConceptRegistry`: unified synonym/dialect table connecting ``TopologyByExample``
  IDs, Mathlib Lean expressions, π-Base UIDs, Steen & Seebach names, and any textbook
  bridge manifests (``lean/Textbooks/<book>/manifest.yaml``).
* :func:`module_digest`: compact interface-only API cards (declarations + docstrings,
  zero proof bodies).
* :func:`harvest_implications`: scans indexed Lean declarations for implications and
  operator-transfer rules expressible in canonical properties, flagging novel theorems not
  yet entailed by ``content/theorems/`` as well as universe-polymorphism traps.
"""

from __future__ import annotations

import argparse
from dataclasses import asdict, dataclass, field
import hashlib
import json
from pathlib import Path
import re
import sys
import unicodedata
from typing import Any, Iterable, Sequence

import yaml

from .yaml_load import safe_load_yaml

from . import REPO_ROOT, SOURCES_DIR
from .content import CONTENT_DIR, Content, load_content
from .mathlib_crosswalk import MATHLIB_CROSSWALK

LEAN_ROOT = REPO_ROOT / "lean"
DEFAULT_CACHE = REPO_ROOT / "work" / "lean-index.json"
INDEX_VERSION = 2

DECL_KINDS = (
    "theorem",
    "lemma",
    "def",
    "abbrev",
    "structure",
    "class",
    "inductive",
    "instance",
    "axiom",
)

_DECL_START_RE = re.compile(
    r"^(?P<mods>(?:(?:@\[[^\]]*\]|private|protected|public|noncomputable|unsafe|partial|scoped|local|meta)\s+)*)"
    r"(?P<kind>theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom)\b"
    r"(?:\s+(?P<name>[A-Za-z_][\w'.₀-₉ₐ-ₜ]*))?"
)
_NAMESPACE_RE = re.compile(r"^namespace\s+([A-Za-z_][\w'.]*)")
_SECTION_RE = re.compile(r"^(?:(?:@\[[^\]]*\]\s+)*(?:public\s+|noncomputable\s+)*)section(?:\s+([A-Za-z_][\w'.]*))?\b")
_END_RE = re.compile(r"^end(?:\s+([A-Za-z_][\w'.]*))?\s*$")
_VARIABLE_RE = re.compile(r"^variable\s+(.*)$")
_SORRY_RE = re.compile(r"\b(?:sorry|admit)\b")
_PINNED_TYPE0_RE = re.compile(r":\s*Type\b(?!\s*(?:\*|[a-zA-Z_0-9(]))")


def normalize_key(text: str) -> str:
    """Case/punctuation-insensitive key for dialect lookup."""
    folded = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode("ascii")
    return re.sub(r"[^a-z0-9]", "", folded.lower())


@dataclass
class LeanDecl:
    """One indexed Lean declaration (proof body stripped)."""

    name: str
    short_name: str
    kind: str
    module: str
    path: str  # relative to REPO_ROOT
    line: int
    end_line: int
    tier: str  # canonical | wip | generated | textbook | other
    book: str | None = None
    visibility: str = "public"
    signature: str = ""
    hypotheses_text: str = ""
    conclusion_text: str = ""
    context_variables: tuple[str, ...] = ()
    docstring: str = ""
    has_sorry: bool = False
    pinned_type0: bool = False
    identifiers: tuple[str, ...] = ()

    def to_dict(self) -> dict[str, Any]:
        d = asdict(self)
        d["context_variables"] = list(self.context_variables)
        d["identifiers"] = list(self.identifiers)
        return d

    @classmethod
    def from_dict(cls, data: dict[str, Any]) -> "LeanDecl":
        return cls(
            name=data["name"],
            short_name=data["short_name"],
            kind=data["kind"],
            module=data["module"],
            path=data["path"],
            line=int(data["line"]),
            end_line=int(data["end_line"]),
            tier=data["tier"],
            book=data.get("book"),
            visibility=data.get("visibility", "public"),
            signature=data.get("signature", ""),
            hypotheses_text=data.get("hypotheses_text", ""),
            conclusion_text=data.get("conclusion_text", ""),
            context_variables=tuple(data.get("context_variables", ())),
            docstring=data.get("docstring", ""),
            has_sorry=bool(data.get("has_sorry", False)),
            pinned_type0=bool(data.get("pinned_type0", False)),
            identifiers=tuple(data.get("identifiers", ())),
        )


@dataclass
class FileEntry:
    path: str
    module: str
    tier: str
    book: str | None
    mtime_ns: int
    size: int
    module_doc: str
    decls: list[LeanDecl]


_GENERATED_BASENAMES = frozenset({
    "ContentCheck",
    "SliceCheck",
    "MathlibCheck",
    "CandidateTable",
    "CandidateCoverage",
    "AllWitnessRows",
    "WitnessCore",
    "StudyClassification",
})


def _classify_lean_path(rel_path: Path, *, full_path: Path | None = None) -> tuple[str, str, str | None]:
    """Return ``(module_name, tier, book)`` for a path relative to ``lean/``."""
    parts = rel_path.with_suffix("").parts
    module = ".".join(parts)
    if not parts:
        return module, "other", None
    if parts[0] == "Textbooks":
        # Tier-2 books use `srcDir = "Textbooks"` in lakefile.toml, so
        # `lean/Textbooks/Engelking/Ch1/S1_1.lean` has module `Engelking.Ch1.S1_1`.
        book = parts[1] if len(parts) >= 2 else None
        book_mod = ".".join(parts[1:]) if len(parts) >= 2 else module
        return book_mod, "textbook", book
    if parts[0] == "TopologyByExample":
        if len(parts) >= 2 and parts[1] == "Wip":
            return module, "wip", None
        if len(parts) >= 2 and parts[1] == "Generated":
            return module, "generated", None
        stem = parts[-1]
        if stem in _GENERATED_BASENAMES or stem.startswith(("WitnessShard", "WitnessShared")):
            return module, "generated", None
        if full_path is not None and (full_path.parent / "manifest.json").is_file():
            return module, "generated", None
        return module, "canonical", None
    return module, "other", None


def _strip_comments_preserve_lines(text: str) -> tuple[str, dict[int, str], str]:
    """Strip Lean comments while preserving line indices.

    Returns ``(code_text, docstrings_by_end_line, module_doc)``, where
    ``docstrings_by_end_line[line_no]`` holds the preceding ``/-- ... -/`` docstring
    ending on 1-based line ``line_no``.
    """
    out: list[str] = []
    docstrings: dict[int, str] = {}
    module_docs: list[str] = []
    i = 0
    n = len(text)
    line = 1
    in_string = False

    while i < n:
        ch = text[i]
        if in_string:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(text[i + 1])
                if text[i + 1] == "\n":
                    line += 1
                i += 2
                continue
            if ch == '"':
                in_string = False
            elif ch == "\n":
                line += 1
            i += 1
            continue

        if ch == '"':
            in_string = True
            out.append(ch)
            i += 1
            continue

        # Line comment `-- ...`
        if ch == "-" and i + 1 < n and text[i + 1] == "-":
            while i < n and text[i] != "\n":
                i += 1
            continue

        # Block comment `/- ... -/` (supports nesting)
        if ch == "/" and i + 1 < n and text[i + 1] == "-":
            is_doc = i + 2 < n and text[i + 2] == "-" and (i + 3 >= n or text[i + 3] != "/")
            is_mod_doc = i + 2 < n and text[i + 2] == "!"
            start = i + 3 if (is_doc or is_mod_doc) else i + 2
            depth = 1
            i += 2
            while i < n and depth > 0:
                if text[i] == "/" and i + 1 < n and text[i + 1] == "-":
                    depth += 1
                    i += 2
                    continue
                if text[i] == "-" and i + 1 < n and text[i + 1] == "/":
                    depth -= 1
                    if depth == 0:
                        body = text[start:i].strip()
                        i += 2
                        break
                    i += 2
                    continue
                if text[i] == "\n":
                    line += 1
                    out.append("\n")
                i += 1
            else:
                body = text[start:i].strip()
            if is_mod_doc and body:
                module_docs.append(body)
            elif is_doc and body:
                docstrings[line] = body
            continue

        if ch == "\n":
            line += 1
        out.append(ch)
        i += 1

    return "".join(out), docstrings, "\n\n".join(module_docs)


def _split_top_level_sig_and_body(chunk: str, kind: str) -> tuple[str, str]:
    """Split a declaration chunk into ``(signature, body)`` at top-level ``:=`` or ``where``."""
    depth_paren = 0
    depth_brack = 0
    depth_brace = 0
    in_string = False
    n = len(chunk)
    i = 0
    while i < n:
        ch = chunk[i]
        if in_string:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == '"':
                in_string = False
            i += 1
            continue
        if ch == '"':
            in_string = True
            i += 1
            continue
        if ch == "(":
            depth_paren += 1
        elif ch == ")" and depth_paren > 0:
            depth_paren -= 1
        elif ch == "[":
            depth_brack += 1
        elif ch == "]" and depth_brack > 0:
            depth_brack -= 1
        elif ch == "{":
            depth_brace += 1
        elif ch == "}" and depth_brace > 0:
            depth_brace -= 1
        elif depth_paren == 0 and depth_brack == 0 and depth_brace == 0:
            if ch == ":" and i + 1 < n and chunk[i + 1] == "=":
                return chunk[:i].strip(), chunk[i + 2 :].strip()
            if kind in ("structure", "class", "instance", "inductive", "def", "theorem", "lemma"):
                if (
                    chunk[i : i + 5] == "where"
                    and (i == 0 or not (chunk[i - 1].isalnum() or chunk[i - 1] == "_"))
                    and (i + 5 == n or not (chunk[i + 5].isalnum() or chunk[i + 5] == "_"))
                ):
                    return chunk[:i].strip(), chunk[i + 5 :].strip()
            if kind == "inductive" and ch == "|" and i > 0 and chunk[i - 1].isspace():
                return chunk[:i].strip(), chunk[i:].strip()
        i += 1
    return chunk.strip(), ""


def _split_hypotheses_and_conclusion(signature: str) -> tuple[str, str]:
    """Split a Lean declaration signature into ``(hypotheses_text, conclusion_text)``.

    Finds the top-level ``:`` introducing the return type (skipping binders ``(...)``,
    ``{...}``, ``[...]``), then splits the return type on top-level ``→`` / ``->``.
    """
    # Strip the leading modifiers + kind + optional name
    m = _DECL_START_RE.match(signature)
    rest = signature[m.end() :].strip() if m else signature.strip()
    # Skip universe parameters `.{u, v}` if present
    if rest.startswith(".{"):
        end_u = rest.find("}")
        if end_u != -1:
            rest = rest[end_u + 1 :].strip()

    depth_p = depth_b = depth_c = 0
    colon_idx = -1
    i = 0
    n = len(rest)
    while i < n:
        ch = rest[i]
        if ch == "(":
            depth_p += 1
        elif ch == ")" and depth_p > 0:
            depth_p -= 1
        elif ch == "[":
            depth_b += 1
        elif ch == "]" and depth_b > 0:
            depth_b -= 1
        elif ch == "{":
            depth_c += 1
        elif ch == "}" and depth_c > 0:
            depth_c -= 1
        elif depth_p == 0 and depth_b == 0 and depth_c == 0 and ch == ":":
            # Make sure it's not `:=` or `::`
            nxt = rest[i + 1] if i + 1 < n else ""
            if nxt not in ("=", ":"):
                colon_idx = i
                break
        i += 1

    if colon_idx == -1:
        return "", rest

    binders = rest[:colon_idx].strip()
    ret_type = rest[colon_idx + 1 :].strip()

    # Split ret_type on top-level `→` or `->`
    parts: list[str] = []
    start = 0
    depth_p = depth_b = depth_c = 0
    i = 0
    m_len = len(ret_type)
    while i < m_len:
        ch = ret_type[i]
        if ch == "(":
            depth_p += 1
        elif ch == ")" and depth_p > 0:
            depth_p -= 1
        elif ch == "[":
            depth_b += 1
        elif ch == "]" and depth_b > 0:
            depth_b -= 1
        elif ch == "{":
            depth_c += 1
        elif ch == "}" and depth_c > 0:
            depth_c -= 1
        elif depth_p == 0 and depth_b == 0 and depth_c == 0:
            if ch == "→":
                parts.append(ret_type[start:i].strip())
                start = i + 1
            elif ch == "-" and i + 1 < m_len and ret_type[i + 1] == ">":
                parts.append(ret_type[start:i].strip())
                start = i + 2
                i += 1
        i += 1
    parts.append(ret_type[start:].strip())

    # Also unwrap leading `∀ ... ,` on the final conclusion if it contains a top-level `,`
    hyps = [p for p in [binders, *parts[:-1]] if p]
    concl = parts[-1]
    return " ; ".join(hyps), concl


def _extract_identifiers(text: str) -> tuple[str, ...]:
    """Extract capitalized/qualified Lean identifiers from a signature for fast indexing."""
    # Capture qualified names like TopologyByExample.UniformCone or ParacompactSpace
    raw = re.findall(r"\b[A-Za-z_][A-Za-z0-9_'.]*(?:\.[A-Za-z_][A-Za-z0-9_'.]*)*\b", text)
    stop = {
        "theorem", "lemma", "def", "abbrev", "structure", "class", "inductive", "instance",
        "axiom", "private", "protected", "public", "noncomputable", "Type", "Prop", "Sort",
        "Set", "fun", "let", "in", "by", "where", "with", "of", "if", "then", "else", "match",
        "forall", "exists", "True", "False", "Not", "And", "Or", "Iff",
    }
    seen: list[str] = []
    seen_set: set[str] = set()
    for tok in raw:
        if tok in stop or len(tok) <= 1:
            continue
        if tok not in seen_set:
            seen_set.add(tok)
            seen.append(tok)
        # Also include the final segment of qualified names
        if "." in tok:
            tail = tok.rsplit(".", 1)[-1]
            if tail not in stop and len(tail) > 1 and tail not in seen_set:
                seen_set.add(tail)
                seen.append(tail)
    return tuple(seen)


def _collapse_ws(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip()


def _match_context_variables(variables: Sequence[str], sig: str) -> tuple[str, ...]:
    """Keep only active ``variable`` declarations whose bound names appear in ``sig``."""
    matched: list[str] = []
    for var_line in variables:
        # Extract binder names from `{X : Type u}`, `(X : Type*)`, `[TopologicalSpace X]`
        # If it's a typeclass binder `[Foo X]` include it when any identifier in it appears in sig.
        names = re.findall(r"\b([A-Za-z_][A-Za-z0-9_']*)\b", var_line)
        # Filter out keywords/typeclass names by checking if any short var or referenced var appears
        if any(re.search(rf"\b{re.escape(nm)}\b", sig) for nm in names if nm not in ("Type", "Prop", "Sort")):
            matched.append(var_line)
    return tuple(matched)


def parse_lean_file(
    path: Path,
    *,
    lean_root: Path = LEAN_ROOT,
    repo_root: Path = REPO_ROOT,
) -> FileEntry:
    """Parse declarations from one ``.lean`` file without invoking the Lean compiler."""
    stat = path.stat()
    raw = path.read_text(encoding="utf-8", errors="replace")
    try:
        rel_lean = path.relative_to(lean_root)
    except ValueError:
        rel_lean = Path(path.name)
    try:
        rel_repo = str(path.relative_to(repo_root))
    except ValueError:
        rel_repo = str(path)

    module, tier, book = _classify_lean_path(rel_lean, full_path=path)
    code, docstrings, module_doc = _strip_comments_preserve_lines(raw)
    lines = code.splitlines()

    # Track namespace/section/variable scopes
    # Each stack item: ("namespace"|"section", name_or_None, saved_var_len)
    scope_stack: list[tuple[str, str | None, int]] = []
    variables: list[str] = []

    def current_namespace() -> str:
        parts = [nm for kind, nm, _ in scope_stack if kind == "namespace" and nm]
        return ".".join(parts)

    # Identify top-level command starts (column 0, non-blank)
    # Collect spans of commands so we can extract full multiline signatures cleanly.
    top_level_starts: list[int] = []
    for idx, line in enumerate(lines):
        if line and not line[0].isspace():
            top_level_starts.append(idx)

    decls: list[LeanDecl] = []
    anon_counter = 0

    for pos, start_idx in enumerate(top_level_starts):
        end_idx = top_level_starts[pos + 1] if pos + 1 < len(top_level_starts) else len(lines)
        first_line = lines[start_idx].strip()

        # Scope commands
        ns_line = first_line
        if ns_line == "namespace":
            rest = " ".join(l.strip() for l in lines[start_idx + 1 : end_idx] if l.strip())
            if rest:
                ns_line = f"namespace {rest}"
        m_ns = _NAMESPACE_RE.match(ns_line)
        if m_ns:
            # As in Lean, `namespace A.B` opens two scopes, so that a later `end B` leaves `A` open.
            scope_stack.extend(("namespace", part, len(variables)) for part in m_ns.group(1).split("."))
            continue
        m_sec = _SECTION_RE.match(first_line)
        if m_sec:
            names = m_sec.group(1).split(".") if m_sec.group(1) else [None]
            scope_stack.extend(("section", part, len(variables)) for part in names)
            continue
        m_end = _END_RE.match(first_line)
        if m_end:
            target = m_end.group(1)
            if scope_stack:
                if target is None:
                    _, _, prev_len = scope_stack.pop()
                    del variables[prev_len:]
                else:
                    # Pop down to the scopes with the matching names
                    parts = target.split(".")
                    for k in range(len(scope_stack) - len(parts), -1, -1):
                        if [name for _, name, _ in scope_stack[k : k + len(parts)]] == parts:
                            prev_len = scope_stack[k][2]
                            del scope_stack[k:]
                            del variables[prev_len:]
                            break
            continue

        m_var = _VARIABLE_RE.match(first_line)
        if m_var:
            # Capture multiline variable declaration
            var_chunk = " ".join(l.strip() for l in lines[start_idx:end_idx] if l.strip())
            var_body = _VARIABLE_RE.match(var_chunk)
            if var_body:
                variables.append(_collapse_ws(var_body.group(1)))
            continue

        # Check if this command is a declaration (may have `@[...]` on preceding top-level lines
        # or on the same line)
        chunk_lines = lines[start_idx:end_idx]
        # Attach attribute-only lines immediately preceding? No, those are separate top-level lines;
        # we check if the chunk starts with a declaration directly (or `@[...]` followed by decl on same/next line)
        chunk_text = "\n".join(chunk_lines).strip()
        m_decl = _DECL_START_RE.match(chunk_text)
        if not m_decl:
            continue

        mods = m_decl.group("mods") or ""
        kind = m_decl.group("kind")
        short_name = m_decl.group("name") or ""
        if not short_name:
            anon_counter += 1
            short_name = f"_{kind}_{start_idx + 1}"

        ns = current_namespace()
        if short_name.startswith("_root_."):
            full_name = short_name.removeprefix("_root_.")
            short_name = full_name.rsplit(".", 1)[-1]
        elif ns:
            full_name = f"{ns}.{short_name}"
        else:
            full_name = short_name

        visibility = "public"
        if re.search(r"\bprivate\b", mods):
            visibility = "private"
        elif re.search(r"\bprotected\b", mods):
            visibility = "protected"

        sig_raw, body_raw = _split_top_level_sig_and_body(chunk_text, kind)
        sig = _collapse_ws(sig_raw)
        hyps_text, concl_text = _split_hypotheses_and_conclusion(sig)
        # A local "omit [C X] in" removes just this instance for one command.
        # Comments (including the declaration docstring) have already been stripped.
        active = variables
        if pos:
            previous = _collapse_ws(" ".join(lines[top_level_starts[pos - 1]:start_idx]))
            omit = re.fullmatch(r"omit ((?:\[[^\[\]]+\] *)+) in", previous)
            if omit:
                excluded = set(re.findall(r"\[[^\[\]]+\]", omit[1]))
                active = [
                    _collapse_ws(re.sub(r"\[[^\[\]]+\]", lambda m: "" if m[0] in excluded else m[0], line))
                    for line in variables
                ]
        ctx_vars = _match_context_variables(active, sig)

        # Look for a docstring ending right before start_idx (allowing blank lines or `@[...]` attribute lines)
        doc = ""
        probe = start_idx  # 1-based line before start_idx is start_idx
        while probe >= 1:
            if probe in docstrings:
                doc = docstrings[probe]
                break
            prev_text = lines[probe - 1].strip()
            if not prev_text or prev_text.startswith("@["):
                probe -= 1
                continue
            break

        # Effective last non-empty line in chunk
        actual_end = end_idx
        while actual_end > start_idx + 1 and not lines[actual_end - 1].strip():
            actual_end -= 1

        has_sorry = bool(_SORRY_RE.search(body_raw)) or kind == "axiom"
        pinned_type0 = bool(_PINNED_TYPE0_RE.search(sig)) or any(
            _PINNED_TYPE0_RE.search(v) for v in ctx_vars
        )
        ids = _extract_identifiers(sig + " " + " ".join(ctx_vars))

        decls.append(
            LeanDecl(
                name=full_name,
                short_name=short_name,
                kind=kind,
                module=module,
                path=rel_repo,
                line=start_idx + 1,
                end_line=actual_end,
                tier=tier,
                book=book,
                visibility=visibility,
                signature=sig,
                hypotheses_text=hyps_text,
                conclusion_text=concl_text,
                context_variables=ctx_vars,
                docstring=doc,
                has_sorry=has_sorry,
                pinned_type0=pinned_type0,
                identifiers=ids,
            )
        )

    return FileEntry(
        path=rel_repo,
        module=module,
        tier=tier,
        book=book,
        mtime_ns=stat.st_mtime_ns,
        size=stat.st_size,
        module_doc=module_doc,
        decls=decls,
    )


def discover_lean_files(
    lean_root: Path = LEAN_ROOT,
    *,
    include_generated: bool = False,
    extra_roots: Sequence[Path] = (),
) -> list[Path]:
    """Find all ``.lean`` files under ``TopologyByExample/`` and ``Textbooks/``."""
    files: list[Path] = []
    roots: list[Path] = []
    for sub in ("TopologyByExample", "Textbooks"):
        p = lean_root / sub
        if p.is_dir():
            roots.append(p)
    roots.extend(Path(r) for r in extra_roots if Path(r).exists())

    for root in roots:
        for p in sorted(root.rglob("*.lean")):
            if ".lake" in p.parts:
                continue
            try:
                rel = p.relative_to(lean_root)
                _, tier, _ = _classify_lean_path(rel, full_path=p)
            except ValueError:
                tier = "other"
            if tier == "generated" and not include_generated:
                continue
            files.append(p)
    return files


class LeanIndex:
    """In-memory and JSON-cached index of Lean declarations."""

    def __init__(self, files: dict[str, FileEntry]):
        self.files = files

    @property
    def declarations(self) -> list[LeanDecl]:
        out: list[LeanDecl] = []
        for entry in self.files.values():
            out.extend(entry.decls)
        return out

    def stats(self) -> dict[str, Any]:
        by_tier: dict[str, int] = {}
        by_kind: dict[str, int] = {}
        by_book: dict[str, int] = {}
        sorry_count = 0
        pinned_type0_count = 0
        total = 0
        for entry in self.files.values():
            for d in entry.decls:
                total += 1
                by_tier[d.tier] = by_tier.get(d.tier, 0) + 1
                by_kind[d.kind] = by_kind.get(d.kind, 0) + 1
                if d.book:
                    by_book[d.book] = by_book.get(d.book, 0) + 1
                if d.has_sorry:
                    sorry_count += 1
                if d.pinned_type0:
                    pinned_type0_count += 1
        return {
            "files": len(self.files),
            "declarations": total,
            "by_tier": dict(sorted(by_tier.items())),
            "by_kind": dict(sorted(by_kind.items())),
            "by_book": dict(sorted(by_book.items())),
            "with_sorry_or_axiom": sorry_count,
            "pinned_type0": pinned_type0_count,
        }

    def save(self, cache_path: Path) -> None:
        cache_path.parent.mkdir(parents=True, exist_ok=True)
        payload = {
            "version": INDEX_VERSION,
            "files": {
                k: {
                    "path": v.path,
                    "module": v.module,
                    "tier": v.tier,
                    "book": v.book,
                    "mtime_ns": v.mtime_ns,
                    "size": v.size,
                    "module_doc": v.module_doc,
                    "decls": [d.to_dict() for d in v.decls],
                }
                for k, v in sorted(self.files.items())
            },
        }
        cache_path.write_text(json.dumps(payload), encoding="utf-8")

    @classmethod
    def load_cache(cls, cache_path: Path) -> "LeanIndex | None":
        if not cache_path.is_file():
            return None
        try:
            data = json.loads(cache_path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            return None
        if data.get("version") != INDEX_VERSION:
            return None
        files: dict[str, FileEntry] = {}
        for k, v in data.get("files", {}).items():
            files[k] = FileEntry(
                path=v["path"],
                module=v["module"],
                tier=v["tier"],
                book=v.get("book"),
                mtime_ns=int(v["mtime_ns"]),
                size=int(v["size"]),
                module_doc=v.get("module_doc", ""),
                decls=[LeanDecl.from_dict(d) for d in v.get("decls", [])],
            )
        return cls(files)

    @classmethod
    def build(
        cls,
        *,
        lean_root: Path = LEAN_ROOT,
        repo_root: Path = REPO_ROOT,
        cache_path: Path | None = None,
        include_generated: bool = False,
        extra_roots: Sequence[Path] = (),
    ) -> "LeanIndex":
        """Build or incrementally refresh the Lean declaration index."""
        cached = cls.load_cache(cache_path) if cache_path else None
        old_files = cached.files if cached else {}
        new_files: dict[str, FileEntry] = {}
        changed = cached is None

        for path in discover_lean_files(
            lean_root, include_generated=include_generated, extra_roots=extra_roots
        ):
            try:
                rel = str(path.relative_to(repo_root))
            except ValueError:
                rel = str(path)
            st = path.stat()
            prev = old_files.get(rel)
            if prev is not None and prev.mtime_ns == st.st_mtime_ns and prev.size == st.st_size:
                new_files[rel] = prev
            else:
                new_files[rel] = parse_lean_file(path, lean_root=lean_root, repo_root=repo_root)
                changed = True

        if len(new_files) != len(old_files):
            changed = True

        idx = cls(new_files)
        if cache_path and changed:
            idx.save(cache_path)
        return idx


# ---------------------------------------------------------------------------
# Unified Concept / Dialect Registry
# ---------------------------------------------------------------------------

@dataclass
class ConceptEntry:
    """One mathematical concept unified across all repository dialects."""

    id: str
    kind: str  # property | operator | axiom | space | family | pibase-only
    name: str
    aliases: tuple[str, ...] = ()
    lean_expr: str | None = None
    lean_identifiers: tuple[str, ...] = ()
    mathlib_decls: tuple[str, ...] = ()
    pibase_id: str | None = None
    pibase_negated: bool = False
    book_id: str | None = None
    book_bundles: tuple[str, ...] = ()
    warnings: tuple[str, ...] = ()
    textbook_bridges: dict[str, str] = field(default_factory=dict)  # book -> raw lean pred/expr
    role: str | None = None

    def to_dict(self) -> dict[str, Any]:
        return {
            "id": self.id,
            "kind": self.kind,
            "name": self.name,
            "aliases": list(self.aliases),
            "lean_expr": self.lean_expr,
            "lean_identifiers": list(self.lean_identifiers),
            "mathlib_decls": list(self.mathlib_decls),
            "pibase_id": self.pibase_id,
            "pibase_negated": self.pibase_negated,
            "book_id": self.book_id,
            "book_bundles": list(self.book_bundles),
            "warnings": list(self.warnings),
            "textbook_bridges": dict(self.textbook_bridges),
            "role": self.role,
        }


def _primary_lean_identifiers(expr: str | None) -> tuple[str, ...]:
    """Extract the meaningful Lean predicate/type head(s) from a canonical ``lean`` field."""
    if not expr:
        return ()
    cleaned = re.sub(r"\{arg\d+\}", " ", expr)
    ids = [
        tok
        for tok in re.findall(r"\b[A-Z][A-Za-z0-9_.]*\b", cleaned)
        if tok not in ("X", "Y", "Type", "Prop", "Set", "True", "False", "Not", "And", "Or")
    ]
    # Also allow lowercase predicates like `TopologyByExample.isScattered`
    for tok in re.findall(r"\b[A-Za-z_][A-Za-z0-9_]*\.[A-Za-z_][A-Za-z0-9_.]*\b", cleaned):
        if tok not in ids:
            ids.append(tok)
    out: list[str] = []
    for tok in ids:
        if tok not in out:
            out.append(tok)
        if "." in tok:
            tail = tok.rsplit(".", 1)[-1]
            if tail not in out and tail not in ("X", "Y"):
                out.append(tail)
    return tuple(out)


class ConceptRegistry:
    """Cross-dialect lookup table unifying TopologyByExample, Mathlib, π-Base, book, and textbooks."""

    def __init__(self, entries: list[ConceptEntry], *, textbook_bridge_meta: dict[str, dict[str, Any]] | None = None):
        self.entries = entries
        self.by_id: dict[str, ConceptEntry] = {e.id: e for e in entries}
        self._lookup: dict[str, list[ConceptEntry]] = {}
        self.lean_ident_to_property: dict[str, str] = {}
        # Maps a Lean predicate identifier to the exact tuple of canonical property IDs it bundles,
        # e.g. `Engelking.IsParacompact` -> `("paracompact", "t2")`.
        self.lean_ident_to_property_bundle: dict[str, tuple[str, ...]] = {}
        self.lean_ident_extra_conditions: dict[str, tuple[str, ...]] = {}
        self.lean_ident_to_operator: dict[str, str] = {}
        self._textbook_bridge_meta = textbook_bridge_meta or {}
        self._build_maps()

    def _add_key(self, raw: str | None, entry: ConceptEntry) -> None:
        if not raw:
            return
        key = normalize_key(raw)
        if not key:
            return
        bucket = self._lookup.setdefault(key, [])
        if entry not in bucket:
            bucket.append(entry)

    def _build_maps(self) -> None:
        for e in self.entries:
            self._add_key(e.id, e)
            self._add_key(e.name, e)
            for a in e.aliases:
                self._add_key(a, e)
            if e.pibase_id:
                self._add_key(e.pibase_id, e)
            if e.book_id:
                self._add_key(e.book_id, e)
            for d in e.mathlib_decls:
                self._add_key(d, e)
            for ident in e.lean_identifiers:
                self._add_key(ident, e)
            for raw_pred in e.textbook_bridges.values():
                self._add_key(raw_pred, e)

            if e.kind == "property":
                # Map direct single-predicate Lean heads cleanly to canonical property IDs
                if e.lean_expr:
                    m = re.fullmatch(r"([A-Za-z_][A-Za-z0-9_.]*)\s+X", e.lean_expr.strip())
                    if m:
                        pred = m.group(1)
                        self.lean_ident_to_property[pred] = e.id
                        self.lean_ident_to_property[pred.rsplit(".", 1)[-1]] = e.id
                        self.lean_ident_to_property_bundle[pred] = (e.id,)
                        self.lean_ident_to_property_bundle[pred.rsplit(".", 1)[-1]] = (e.id,)
                for raw_pred in e.textbook_bridges.values():
                    pred = raw_pred.strip().split()[0]
                    if pred:
                        meta = self._textbook_bridge_meta.get(pred, {})
                        bundles = tuple(dict.fromkeys([e.id, *(meta.get("bundles") or ())]))
                        extra_conds = tuple(meta.get("extra_conditions") or ())
                        for key in (pred, pred.rsplit(".", 1)[-1]):
                            self.lean_ident_to_property[key] = e.id
                            self.lean_ident_to_property_bundle[key] = bundles
                            if extra_conds:
                                self.lean_ident_extra_conditions[key] = extra_conds
            elif e.kind == "operator":
                for ident in e.lean_identifiers:
                    self.lean_ident_to_operator[ident] = e.id

    def resolve(self, term: str) -> list[ConceptEntry]:
        """Resolve any property, operator, space, axiom, Mathlib name, or π-Base ID."""
        key = normalize_key(term.lstrip("~"))
        if key in self._lookup:
            return list(self._lookup[key])
        # Fallback: substring match on names/ids/lean_identifiers
        hits: list[ConceptEntry] = []
        for e in self.entries:
            hay = " ".join(
                [e.id, e.name, *e.aliases, e.lean_expr or "", *e.mathlib_decls, *e.textbook_bridges.values()]
            )
            if key and key in normalize_key(hay):
                hits.append(e)
        return hits

    def expand_lean_patterns(self, term: str) -> list[str]:
        """Expand a concept term into Lean identifier/expression patterns for searching."""
        patterns: list[str] = [term]
        for entry in self.resolve(term):
            for pat in (
                *entry.lean_identifiers,
                *entry.mathlib_decls,
                *entry.textbook_bridges.values(),
            ):
                if pat and pat not in patterns:
                    patterns.append(pat)
        return patterns

    @classmethod
    def load(
        cls,
        *,
        content: Content | None = None,
        content_dir: Path = CONTENT_DIR,
        lean_root: Path = LEAN_ROOT,
        mathlib_crosswalk_dir: Path = MATHLIB_CROSSWALK,
        sources_dir: Path = SOURCES_DIR,
    ) -> "ConceptRegistry":
        if content is None:
            content = load_content(content_dir)

        # Load Mathlib crosswalk warnings/decls keyed by book id
        ml_by_book: dict[str, dict[str, Any]] = {}
        ml_path = mathlib_crosswalk_dir / "properties.yaml"
        if ml_path.is_file():
            raw_ml = safe_load_yaml(ml_path.read_text(encoding="utf-8")) or []
            for rec in raw_ml:
                if isinstance(rec, dict) and rec.get("book"):
                    ml_by_book[str(rec["book"])] = rec

        # Load π-Base properties
        pibase_props: dict[str, dict[str, Any]] = {}
        pb_path = sources_dir / "pi-base" / "properties.yaml"
        if pb_path.is_file():
            raw_pb = safe_load_yaml(pb_path.read_text(encoding="utf-8")) or []
            for rec in raw_pb:
                if isinstance(rec, dict) and rec.get("uid"):
                    pibase_props[str(rec["uid"])] = rec

        # Load textbook bridge manifests from lean/Textbooks/*/manifest.yaml
        textbook_bridges_by_prop: dict[str, dict[str, str]] = {}
        textbook_warnings_by_prop: dict[str, list[str]] = {}
        textbook_bridge_meta: dict[str, dict[str, Any]] = {}
        tb_root = lean_root / "Textbooks"
        if tb_root.is_dir():
            for manifest_path in sorted(tb_root.glob("*/manifest.yaml")):
                try:
                    mdata = safe_load_yaml(manifest_path.read_text(encoding="utf-8")) or {}
                except yaml.YAMLError:
                    continue
                book_id = str(mdata.get("id") or manifest_path.parent.name)
                for bridge in mdata.get("bridges", []) or []:
                    if not isinstance(bridge, dict):
                        continue
                    canonical = bridge.get("canonical")
                    raw_lean = bridge.get("raw_lean")
                    bundles = [str(x) for x in (bridge.get("bundles") or [])]
                    extra_conds = [str(x) for x in (bridge.get("extra_conditions") or [])]
                    if canonical and raw_lean:
                        pred_head = str(raw_lean).strip().split()[0]
                        textbook_bridges_by_prop.setdefault(str(canonical), {})[book_id] = str(raw_lean)
                        textbook_bridge_meta[pred_head] = {
                            "bundles": bundles,
                            "extra_conditions": extra_conds,
                        }
                    if canonical and (bridge.get("difference") or bundles or extra_conds):
                        parts = []
                        if bundles:
                            parts.append(f"bundles {', '.join(bundles)}")
                        if extra_conds:
                            parts.append(f"requires {', '.join(extra_conds)}")
                        if bridge.get("difference"):
                            parts.append(str(bridge["difference"]))
                        textbook_warnings_by_prop.setdefault(str(canonical), []).append(
                            f"[{book_id}] {'; '.join(parts)}"
                        )

        entries: list[ConceptEntry] = []
        covered_pibase: set[str] = set()

        for pid, prop in sorted(content.properties.items()):
            pb_lit = prop.pibase_literal
            pb_uid = pb_lit[0] if pb_lit else None
            pb_neg = (not pb_lit[1]) if pb_lit else False
            if pb_uid:
                covered_pibase.add(pb_uid)
            book_id = prop.cross_ids.get("steen-seebach")
            ml_rec = ml_by_book.get(str(book_id), {}) if book_id else {}
            ml_decls: list[str] = []
            if prop.cross_ids.get("mathlib"):
                val = prop.cross_ids["mathlib"]
                if isinstance(val, str):
                    ml_decls.append(val)
                elif isinstance(val, list):
                    ml_decls.extend(str(x) for x in val)
            for d in ml_rec.get("declarations", []) or []:
                if isinstance(d, dict) and d.get("name") and d["name"] not in ml_decls:
                    ml_decls.append(str(d["name"]))

            warnings: list[str] = []
            if prop.book_bundles:
                warnings.append(f"Steen & Seebach bundles: {', '.join(prop.book_bundles)}")
            for w in ml_rec.get("warnings", []) or []:
                warnings.append(str(w))
            for ref in prop.references:
                if ref.note:
                    warnings.append(f"{ref.source}: {ref.note}")
            warnings.extend(textbook_warnings_by_prop.get(pid, ()))

            aliases = list(prop.aliases)
            if pb_uid and pb_uid in pibase_props:
                pb_name = pibase_props[pb_uid].get("name")
                if pb_name and pb_name not in aliases and pb_name != prop.name:
                    aliases.append(pb_name)
                for a in pibase_props[pb_uid].get("aliases", []) or []:
                    if a not in aliases:
                        aliases.append(str(a))

            entries.append(
                ConceptEntry(
                    id=pid,
                    kind="property",
                    name=prop.name,
                    aliases=tuple(aliases),
                    lean_expr=prop.lean,
                    lean_identifiers=_primary_lean_identifiers(prop.lean),
                    mathlib_decls=tuple(ml_decls),
                    pibase_id=pb_uid,
                    pibase_negated=pb_neg,
                    book_id=str(book_id) if book_id else None,
                    book_bundles=tuple(prop.book_bundles),
                    warnings=tuple(dict.fromkeys(warnings)),
                    textbook_bridges=textbook_bridges_by_prop.get(pid, {}),
                    role=prop.role,
                )
            )

        # Also include remaining π-Base properties so dialect resolution handles all 251!
        for uid, rec in sorted(pibase_props.items()):
            if uid in covered_pibase:
                continue
            entries.append(
                ConceptEntry(
                    id=uid,
                    kind="pibase-only",
                    name=str(rec.get("name", uid)),
                    aliases=tuple(str(a) for a in (rec.get("aliases") or [])),
                    pibase_id=uid,
                )
            )

        for oid, op in sorted(content.operators.items()):
            entries.append(
                ConceptEntry(
                    id=oid,
                    kind="operator",
                    name=op.name,
                    lean_expr=op.lean,
                    lean_identifiers=_primary_lean_identifiers(op.lean),
                )
            )

        for aid, ax in sorted(content.axioms.items()):
            aliases = (ax.abbreviation,) if ax.abbreviation else ()
            entries.append(
                ConceptEntry(
                    id=aid,
                    kind="axiom",
                    name=ax.name,
                    aliases=aliases,
                    lean_expr=ax.lean,
                    lean_identifiers=_primary_lean_identifiers(ax.lean),
                )
            )

        for sid, sp in sorted(content.spaces.items()):
            lean_type = sp.lean.get("type") if isinstance(sp.lean, dict) else None
            entries.append(
                ConceptEntry(
                    id=sid,
                    kind="space",
                    name=sp.name,
                    aliases=tuple(sp.aliases),
                    lean_expr=lean_type,
                    lean_identifiers=_primary_lean_identifiers(lean_type),
                    pibase_id=sp.pibase_ids[0] if sp.pibase_ids else None,
                )
            )

        for fid, fam in sorted(content.families.items()):
            lean_space = fam.lean.get("space") if isinstance(fam.lean, dict) else None
            entries.append(
                ConceptEntry(
                    id=fid,
                    kind="family",
                    name=fam.name,
                    aliases=tuple(fam.aliases),
                    lean_expr=lean_space,
                    lean_identifiers=_primary_lean_identifiers(lean_space),
                )
            )

        return cls(entries, textbook_bridge_meta=textbook_bridge_meta)


# ---------------------------------------------------------------------------
# Search & Digest
# ---------------------------------------------------------------------------

def _matches_any(haystack: str, patterns: Sequence[str]) -> bool:
    hay_low = haystack.lower()
    return any(p.lower() in hay_low for p in patterns if p)


def search_decls(
    index: LeanIndex,
    *,
    registry: ConceptRegistry | None = None,
    concludes: Sequence[str] = (),
    assumes: Sequence[str] = (),
    mentions: Sequence[str] = (),
    name: str | None = None,
    text: str | None = None,
    kinds: Sequence[str] = (),
    tiers: Sequence[str] = (),
    book: str | None = None,
    module_prefix: str | None = None,
    dialect_expand: bool = True,
    exclude_private: bool = False,
    limit: int = 50,
) -> list[LeanDecl]:
    """Query indexed Lean declarations by conclusion, hypotheses, mentions, or metadata."""

    def expand(term: str) -> list[str]:
        if dialect_expand and registry is not None:
            return registry.expand_lean_patterns(term)
        return [term]

    concl_groups = [expand(t) for t in concludes]
    assume_groups = [expand(t) for t in assumes]
    mention_groups = [expand(t) for t in mentions]
    kind_set = set(kinds)
    tier_set = set(tiers)

    hits: list[tuple[int, LeanDecl]] = []
    for d in index.declarations:
        if exclude_private and d.visibility == "private":
            continue
        if kind_set and d.kind not in kind_set:
            continue
        if tier_set and d.tier not in tier_set:
            continue
        if book and d.book != book:
            continue
        if module_prefix and not d.module.startswith(module_prefix):
            continue
        if name and name.lower() not in d.name.lower():
            continue

        sig_and_ctx = f"{d.signature} {' '.join(d.context_variables)}"
        hyps_and_ctx = f"{d.hypotheses_text} {' '.join(d.context_variables)}"

        if concl_groups and not all(_matches_any(d.conclusion_text, g) for g in concl_groups):
            continue
        if assume_groups and not all(_matches_any(hyps_and_ctx, g) for g in assume_groups):
            continue
        if mention_groups and not all(_matches_any(sig_and_ctx, g) for g in mention_groups):
            continue
        if text:
            hay = f"{d.name} {sig_and_ctx} {d.docstring}"
            if text.lower() not in hay.lower():
                continue

        # Rank: public theorems/defs in canonical > textbook > wip, exact conclusion matches first
        tier_rank = {"canonical": 0, "textbook": 1, "wip": 2, "generated": 3, "other": 4}.get(d.tier, 5)
        vis_rank = 0 if d.visibility == "public" else (1 if d.visibility == "protected" else 2)
        kind_rank = 0 if d.kind in ("theorem", "lemma") else (1 if d.kind in ("class", "structure", "def", "abbrev") else 2)
        hits.append(((tier_rank * 100 + vis_rank * 10 + kind_rank), d))

    hits.sort(key=lambda item: (item[0], item[1].module, item[1].line))
    return [d for _, d in hits[:limit]]


def module_digest(
    index: LeanIndex,
    module_prefix: str,
    *,
    include_private: bool = False,
    max_doc_chars: int = 240,
) -> str:
    """Render a compact, body-free API card for all modules matching ``module_prefix``."""
    entries = [
        e for e in sorted(index.files.values(), key=lambda x: x.module)
        if e.module == module_prefix or e.module.startswith(module_prefix + ".")
    ]
    if not entries:
        return f"No Lean modules matched `{module_prefix}`."

    out: list[str] = []
    for entry in entries:
        decls = [d for d in entry.decls if include_private or d.visibility != "private"]
        out.append(f"## `{entry.module}` (`{entry.path}`, tier: {entry.tier})")
        if entry.module_doc:
            first_para = entry.module_doc.strip().split("\n\n", 1)[0].strip()
            if len(first_para) > 400:
                first_para = first_para[:397] + "..."
            out.append(first_para)
        if not decls:
            out.append("_(no public declarations)_\n")
            continue
        for d in decls:
            flags: list[str] = []
            if d.has_sorry:
                flags.append("SORRY/AXIOM")
            if d.pinned_type0:
                flags.append("Type0")
            flag_str = f" `[{', '.join(flags)}]`" if flags else ""
            out.append(f"- **L{d.line}** `{d.name}` ({d.kind}){flag_str}")
            if d.context_variables:
                out.append(f"  - vars: `{' '.join(d.context_variables)}`")
            out.append(f"  - sig: `{d.signature}`")
            if d.docstring:
                doc_short = _collapse_ws(d.docstring)
                if len(doc_short) > max_doc_chars:
                    doc_short = doc_short[: max_doc_chars - 3] + "..."
                out.append(f"  - doc: {doc_short}")
        out.append("")
    return "\n".join(out).rstrip() + "\n"


# ---------------------------------------------------------------------------
# Automated Theorem Harvester
# ---------------------------------------------------------------------------

_TOP_SPACE_BINDER_RE = re.compile(
    r"^[\[\(\{]?\s*(?:[A-Za-z_][A-Za-z0-9_']*\s*:\s*)?TopologicalSpace\s+([A-Za-z_][A-Za-z0-9_']*)\s*[\]\)\}]?$"
)
_TYPE_BINDER_RE = re.compile(
    r"^[\(\{]\s*([A-Za-z_][A-Za-z0-9_'\s]*)\s*:\s*(?:Type|Sort)\b.*[\)\}]$"
)


def _parse_atomic_property_bundle(
    text: str,
    bundle_map: dict[str, tuple[str, ...]],
    extra_cond_map: dict[str, tuple[str, ...]],
) -> tuple[tuple[str, ...], bool, str] | None:
    """Parse ``[ParacompactSpace X]``, ``Engelking.IsParacompact X``, or ``¬ MetrizableSpace X``.

    Returns ``(bundled_property_ids, sign, space_var)`` or ``None``.
    Rejects predicates carrying ``extra_conditions`` (such as nonemptiness) so unconditional
    harvesting stays mathematically sound.
    """
    s = text.strip()
    while (s.startswith("(") and s.endswith(")")) or (s.startswith("[") and s.endswith("]")) or (
        s.startswith("{") and s.endswith("}")
    ):
        s = s[1:-1].strip()
    m_named = re.match(r"^[A-Za-z_][A-Za-z0-9_']*\s*:\s*(.+)$", s)
    if m_named:
        s = m_named.group(1).strip()

    neg = False
    if s.startswith("¬"):
        neg = True
        s = s[1:].strip()
    elif s.startswith("Not "):
        neg = True
        s = s[4:].strip()
    while s.startswith("(") and s.endswith(")"):
        s = s[1:-1].strip()

    m = re.fullmatch(r"([A-Za-z_][A-Za-z0-9_'.]*)\s+([A-Za-z_][A-Za-z0-9_']*)", s)
    if not m:
        return None
    pred, var = m.group(1), m.group(2)
    short = pred.rsplit(".", 1)[-1]
    if extra_cond_map.get(pred) or extra_cond_map.get(short):
        return None
    bundle = bundle_map.get(pred) or bundle_map.get(short)
    if not bundle:
        return None
    return (bundle, not neg, var)


def _split_top_level_chunks(text: str) -> list[str]:
    """Split binder/hypothesis text into individual top-level bracketed or arrow chunks."""
    chunks: list[str] = []
    # First split on `;` introduced by `_split_hypotheses_and_conclusion`
    for segment in text.split(";"):
        seg = segment.strip()
        if not seg:
            continue
        # Extract contiguous top-level `(...)`, `[...]`, `{...}` or bare expressions
        i = 0
        n = len(seg)
        while i < n:
            while i < n and seg[i].isspace():
                i += 1
            if i >= n:
                break
            ch = seg[i]
            if ch in "([{":
                close = {"(": ")", "[": "]", "{": "}"}[ch]
                depth = 1
                j = i + 1
                while j < n and depth > 0:
                    if seg[j] == ch:
                        depth += 1
                    elif seg[j] == close:
                        depth -= 1
                    j += 1
                chunks.append(seg[i:j].strip())
                i = j
            else:
                j = i
                while j < n and seg[j] not in "([{":
                    j += 1
                piece = seg[i:j].strip()
                if piece:
                    chunks.append(piece)
                i = j
    return chunks


@dataclass
class HarvestedImplication:
    """A property implication extracted directly from a Lean declaration signature."""

    decl_name: str
    module: str
    path: str
    line: int
    tier: str
    book: str | None
    hypotheses: tuple[tuple[str, bool], ...]
    conclusion: tuple[str, bool] | None  # None means False
    already_entailed: bool
    has_sorry: bool
    pinned_type0: bool
    unmapped_assumptions: tuple[str, ...] = ()
    axioms: tuple[str, ...] = ()
    visibility: str = "public"

    def clause_str(self) -> str:
        lhs = ", ".join(("" if v else "~") + p for p, v in self.hypotheses)
        if self.axioms:
            lhs = f"[{', '.join(self.axioms)}] {lhs}".rstrip()
        if self.conclusion is None:
            rhs = "False"
        else:
            rhs = ("" if self.conclusion[1] else "~") + self.conclusion[0]
        return f"{lhs} => {rhs}" if lhs else f"=> {rhs}"

    def to_dict(self) -> dict[str, Any]:
        return {
            "decl_name": self.decl_name,
            "module": self.module,
            "path": self.path,
            "line": self.line,
            "tier": self.tier,
            "book": self.book,
            "clause": self.clause_str(),
            "hypotheses": [[p, v] for p, v in self.hypotheses],
            "conclusion": list(self.conclusion) if self.conclusion else None,
            "already_entailed": self.already_entailed,
            "has_sorry": self.has_sorry,
            "pinned_type0": self.pinned_type0,
            "unmapped_assumptions": list(self.unmapped_assumptions),
            "axioms": list(self.axioms),
            "visibility": self.visibility,
        }


def _axiom_key(text: str) -> str:
    """A spelling of a set-theoretic statement that ignores namespaces, universes and brackets."""
    s = re.sub(r"\.\{[^}]*\}", "", text)
    s = re.sub(r":\s*(?:Cardinal|Type)\b(?:\s+\w+)?", "", s)
    s = re.sub(r"\b(?:[A-Z]\w*\.)+", "", s)
    s = s.replace("𝔠", "continuum").replace("ℵ₁", "aleph 1").replace("ℵ_ ", "aleph ")
    return re.sub(r"[()\s]", "", s)


def _axiom_table(content: Content) -> dict[str, str]:
    """Axiom ids by :func:`_axiom_key`; a spelling shared by two axioms is dropped."""
    table: dict[str, str | None] = {}
    for aid, ax in content.axioms.items():
        if ax.lean and "∀" not in ax.lean:
            key = _axiom_key(ax.lean)
            table[key] = None if key in table else aid
    return {key: aid for key, aid in table.items() if aid is not None}


def _parse_axiom_hypothesis(text: str, table: dict[str, str]) -> tuple[str, ...] | None:
    """The axiom literals of a hypothesis such as ``(ch : 𝔠 = ℵ₁)``, or ``None``."""
    s = text.strip()
    if s[:1] in "([" and s[-1:] in ")]":
        s = s[1:-1]
    s = re.sub(r"^\s*[^\W\d][\w'₀-₉]*\s*:(?!=)\s*", "", s)
    out: list[str] = []
    for part in s.split("∧"):
        key = _axiom_key(part)
        negative = key.startswith("¬")
        key = key.removeprefix("¬")
        if "≠" in key:
            key, negative = key.replace("≠", "="), not negative
        if key not in table:
            return None
        out.append(("~" if negative else "") + table[key])
    return tuple(out)


class _Entailment:
    """What the verified theorems used by the bounds derive, with and without extra axioms."""

    def __init__(self, content: Content, assume: Sequence[str] = ()):
        from .profile_dag import extract_theory_cnf

        self.content = content
        self.assume = tuple(assume)
        self.theory = extract_theory_cnf(content)
        self._solvers: dict[tuple[str, ...], Any] = {}

    def refutes(self, literals: Sequence[tuple[str, bool]], axioms: Sequence[str] = ()) -> bool:
        from pysat.solvers import Solver

        from .content import axiom_closure

        key = tuple(sorted({*self.assume, *axioms}))
        solver = self._solvers.get(key)
        if solver is None:
            held = axiom_closure(self.content, key)
            solver = Solver(name="g4", bootstrap_with=[list(cl) for cl in self.theory.zfc_clauses])
            for group, clauses in self.theory.conditional_clauses.items():
                if held.issuperset(group):
                    for cl in clauses:
                        solver.add_clause(list(cl))
            self._solvers[key] = solver
        var = self.theory.var
        return not solver.solve(assumptions=[var[p] if v else -var[p] for p, v in literals])

    def close(self) -> None:
        for solver in self._solvers.values():
            solver.delete()
        self._solvers.clear()


def harvest_implications(
    index: LeanIndex,
    *,
    content: Content | None = None,
    registry: ConceptRegistry | None = None,
    tiers: Sequence[str] = ("textbook", "wip", "canonical"),
    book: str | None = None,
    module_prefix: str | None = None,
    only_novel: bool = True,
    include_private: bool = False,
    assume: Sequence[str] = (),
) -> list[HarvestedImplication]:
    """Scan indexed Lean theorems/instances for canonical property implications.

    A hypothesis that spells the Lean statement of an axiom of ``content/axioms/`` (or its
    negation) is recorded in ``axioms``. Each extracted implication is checked via SAT against
    every clause the bounds use, under those axioms, so that theorems the bounds do not yet
    know stand out.
    """
    if content is None:
        content = load_content(CONTENT_DIR)
    if registry is None:
        registry = ConceptRegistry.load(content=content)

    bundle_map = registry.lean_ident_to_property_bundle
    extra_cond_map = registry.lean_ident_extra_conditions
    known = _Entailment(content, assume)
    axiom_table = _axiom_table(content)
    tier_set = set(tiers)
    results: list[HarvestedImplication] = []

    try:
        for d in index.declarations:
            if d.kind not in ("theorem", "lemma", "instance"):
                continue
            if not include_private and d.visibility == "private":
                continue
            if tier_set and d.tier not in tier_set:
                continue
            if book and d.book != book:
                continue
            if module_prefix and not d.module.startswith(module_prefix):
                continue

            concl_clean = d.conclusion_text.strip()
            concl_var: str | None = None
            concl_lits: list[tuple[str, bool] | None] = []
            if concl_clean == "False":
                concl_lits = [None]
            else:
                parsed_c = _parse_atomic_property_bundle(concl_clean, bundle_map, extra_cond_map)
                if parsed_c is None:
                    continue
                c_bundle, c_sign, concl_var = parsed_c
                if not c_sign and len(c_bundle) > 1:
                    # `H => ¬(A ∧ B)` is not a single-literal conclusion; skip to stay exact
                    continue
                concl_lits = [(pid, c_sign) for pid in c_bundle]

            bound_space_vars: set[str] = set()
            hyps_with_vars: list[tuple[str, bool, str]] = []
            unmapped: list[str] = []
            axioms: list[str] = []
            raw_chunks = _split_top_level_chunks(
                f"{' ; '.join(d.context_variables)} ; {d.hypotheses_text}"
            )
            for chunk in raw_chunks:
                m_top = _TOP_SPACE_BINDER_RE.match(chunk.strip())
                if m_top:
                    bound_space_vars.add(m_top.group(1))
                    continue
                m_ty = _TYPE_BINDER_RE.match(chunk.strip())
                if m_ty:
                    continue
                parsed_h = _parse_atomic_property_bundle(chunk, bundle_map, extra_cond_map)
                if parsed_h is not None:
                    h_bundle, h_sign, h_var = parsed_h
                    if not h_sign and len(h_bundle) > 1:
                        # `¬(A ∧ B)` as hypothesis is disjunctive; do not over-strengthen
                        unmapped.append(chunk)
                        continue
                    for pid in h_bundle:
                        hyps_with_vars.append((pid, h_sign, h_var))
                elif (found := _parse_axiom_hypothesis(chunk, axiom_table)) is not None:
                    axioms.extend(a for a in found if a not in axioms)
                else:
                    unmapped.append(chunk)

            if unmapped or not bound_space_vars:
                continue

            target_var = concl_var
            if target_var is None:
                vars_in_hyps = {v for _, _, v in hyps_with_vars}
                if len(vars_in_hyps) != 1:
                    continue
                target_var = next(iter(vars_in_hyps))

            if target_var not in bound_space_vars:
                continue
            if any(v != target_var for _, _, v in hyps_with_vars):
                continue

            hyps: list[tuple[str, bool]] = []
            for prop_id, sign, _ in hyps_with_vars:
                lit = (prop_id, sign)
                if lit not in hyps:
                    hyps.append(lit)

            for concl_lit in concl_lits:
                if not hyps and concl_lit is None:
                    continue
                if concl_lit is not None and concl_lit in hyps:
                    continue
                query = list(hyps)
                if concl_lit is not None:
                    query.append((concl_lit[0], not concl_lit[1]))
                entailed = known.refutes(query, axioms)

                if only_novel and entailed:
                    continue

                results.append(
                    HarvestedImplication(
                        decl_name=d.name,
                        module=d.module,
                        path=d.path,
                        line=d.line,
                        tier=d.tier,
                        book=d.book,
                        hypotheses=tuple(hyps),
                        conclusion=concl_lit,
                        already_entailed=entailed,
                        has_sorry=d.has_sorry,
                        pinned_type0=d.pinned_type0,
                        axioms=tuple(axioms),
                        visibility=d.visibility,
                    )
                )
    finally:
        known.close()

    results.sort(key=lambda r: (r.already_entailed, r.has_sorry, len(r.hypotheses), r.module, r.line))
    return results


def _operator_patterns(content: Content) -> list[tuple[str, int, re.Pattern[str]]]:
    """For each operator with a Lean type, a pattern for that type applied to variables."""
    out = []
    for oid, op in sorted(content.operators.items()):
        if not op.lean or op.arity not in (1, 2):
            continue
        seen: set[str] = set()

        def binder(m: re.Match[str], seen=seen) -> str:
            name = f"a{m.group(1)}"
            if name in seen:
                return f"(?P={name})"
            seen.add(name)
            return rf"(?P<{name}>\w+)"

        pattern = re.sub(r"\\\{arg([12])\\\}", binder, re.escape(_plain_type(op.lean)))
        if seen == {f"a{i + 1}" for i in range(op.arity)}:
            out.append((oid, op.arity, re.compile(pattern)))
    return out


def _plain_type(text: str) -> str:
    return " ".join(re.sub(r"\b(?:TopologyByExample|TopologicalSpace)\.", "", text).split())


def harvest_operator_laws(
    index: LeanIndex,
    *,
    content: Content | None = None,
    registry: ConceptRegistry | None = None,
    module_prefix: str | None = None,
    include_private: bool = False,
) -> list[dict[str, Any]]:
    """Lean theorems about an operator applied to arbitrary spaces that its laws do not yet give.

    Hypotheses must be properties of single arguments. The arguments are taken to be nonempty,
    so a hit is a candidate for a ``transfer`` theorem and still needs its exact conditions.
    """
    from .profile_dag import OperatorEngine, extract_theory_cnf

    if content is None:
        content = load_content(CONTENT_DIR)
    if registry is None:
        registry = ConceptRegistry.load(content=content)
    bundles, extra = registry.lean_ident_to_property_bundle, registry.lean_ident_extra_conditions
    theory = extract_theory_cnf(content)
    n, var = theory.nvars, theory.var
    patterns = _operator_patterns(content)
    empty = var.get("empty-space-property")
    types = {(d.module, d.name.rsplit(".", 1)[-1]): d.name for d in index.declarations
             if d.kind not in ("theorem", "lemma", "instance")}
    results: list[dict[str, Any]] = []
    seen: set[tuple] = set()
    with OperatorEngine(content, theory) as engine:
        for d in index.declarations:
            if d.kind not in ("theorem", "lemma", "instance") or d.tier != "canonical" or d.has_sorry:
                continue
            if d.visibility == "private" and not include_private:
                continue
            if module_prefix and not d.module.startswith(module_prefix):
                continue
            m = re.match(r"(¬\s*)?\(?\s*([\w.]+)\s+(.*)$", _plain_type(d.conclusion_text))
            if not m:
                continue
            positive, pred, carrier = not m.group(1), m.group(2), m.group(3).strip()
            while carrier.startswith("(") and carrier.endswith(")"):
                carrier = carrier[1:-1].strip()
            bundle = bundles.get(pred) or bundles.get(pred.rsplit(".", 1)[-1])
            if not bundle or extra.get(pred) or (not positive and len(bundle) > 1):
                continue
            hit = next(((oid, arity, k) for oid, arity, p in patterns
                        if (k := p.fullmatch(carrier)) and oid in engine.operators), None)
            if hit is None:
                continue
            oid, arity, match = hit
            head = content.operators[oid].lean.split()[0]
            if types.get((d.module, head.rsplit(".", 1)[-1]), head) != head:
                continue  # the module has its own type of that name
            chunks = _split_top_level_chunks(f"{' ; '.join(d.context_variables)} ; {d.hypotheses_text}")
            bound = {b.group(1) for ch in chunks if (b := _TOP_SPACE_BINDER_RE.match(ch.strip()))}
            args = [match.group(f"a{i + 1}") for i in range(arity)]
            if not bound.issuperset(args):
                continue
            offset = {name: i * n for i, name in reversed(list(enumerate(args)))}
            hyps: list[tuple[str, bool, int]] = []
            for ch in map(str.strip, chunks):
                if _TOP_SPACE_BINDER_RE.match(ch) or _TYPE_BINDER_RE.match(ch):
                    continue
                if (ne := re.fullmatch(r"\[Nonempty (\w+)\]", ch)) and ne.group(1) in offset:
                    continue
                parsed = _parse_atomic_property_bundle(ch, bundles, extra)
                if parsed is None or parsed[2] not in offset or (not parsed[1] and len(parsed[0]) > 1):
                    break
                hyps += [(pid, parsed[1], offset[parsed[2]]) for pid in parsed[0]]
            else:
                assumptions = [(var[p] + off) * (1 if v else -1) for p, v, off in hyps]
                if empty is not None:
                    assumptions += [-(empty + off) for off in set(offset.values())]
                if len(set(args)) < arity:
                    continue
                for pid in bundle:
                    key = (oid, tuple(sorted(hyps)), pid, positive)
                    goal = var[pid] + arity * n
                    if key in seen or not engine._solver(oid).solve(
                            assumptions=[*assumptions, -goal if positive else goal]):
                        continue
                    seen.add(key)
                    results.append({
                        "operator": oid,
                        "hypotheses": [[p, v, off // n + 1] for p, v, off in hyps],
                        "conclusion": [pid, positive],
                        "decl_name": d.name, "visibility": d.visibility,
                        "path": d.path, "line": d.line,
                    })
    results.sort(key=lambda r: (r["operator"], len(r["hypotheses"]), r["conclusion"], r["decl_name"]))
    return results


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def _format_decl_text(d: LeanDecl) -> str:
    flags = []
    if d.has_sorry:
        flags.append("sorry/axiom")
    if d.pinned_type0:
        flags.append("Type0")
    flag_s = f" [{' '.join(flags)}]" if flags else ""
    lines = [f"{d.name} ({d.kind}, {d.tier}) — {d.path}:{d.line}{flag_s}"]
    if d.context_variables:
        lines.append(f"  vars: {' '.join(d.context_variables)}")
    lines.append(f"  sig:  {d.signature}")
    if d.docstring:
        doc = _collapse_ws(d.docstring)
        if len(doc) > 200:
            doc = doc[:197] + "..."
        lines.append(f"  doc:  {doc}")
    return "\n".join(lines)


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.lean_index",
        description="Index and search Lean declarations, resolve concepts across dialects, and harvest theorems.",
    )
    parser.add_argument("--cache", type=Path, default=DEFAULT_CACHE, help="JSON index cache path")
    parser.add_argument("--lean-root", type=Path, default=LEAN_ROOT)
    parser.add_argument("--include-generated", action="store_true")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_build = sub.add_parser("build", help="Build or refresh the Lean declaration index")
    p_build.add_argument("--format", choices=("text", "json"), default="text")

    p_search = sub.add_parser("search", help="Search Lean declarations by conclusion/hypothesis/concept")
    p_search.add_argument("--concludes", action="append", default=[], help="Conclusion concept/pattern (repeatable)")
    p_search.add_argument("--assumes", action="append", default=[], help="Hypothesis concept/pattern (repeatable)")
    p_search.add_argument("--mentions", action="append", default=[], help="Signature concept/pattern (repeatable)")
    p_search.add_argument("--name", help="Substring match on declaration name")
    p_search.add_argument("--text", help="Substring match on signature + docstring")
    p_search.add_argument("--kind", action="append", default=[], choices=DECL_KINDS)
    p_search.add_argument("--tier", action="append", default=[], choices=("canonical", "textbook", "wip", "generated", "other"))
    p_search.add_argument("--book", help="Restrict to a textbook under lean/Textbooks/<book>")
    p_search.add_argument("--module", help="Module prefix filter")
    p_search.add_argument("--no-dialect-expand", action="store_true")
    p_search.add_argument("--public-only", action="store_true")
    p_search.add_argument("--limit", type=int, default=30)
    p_search.add_argument("--format", choices=("text", "json"), default="text")

    p_digest = sub.add_parser("digest", help="Emit an interface-only API card for a module prefix")
    p_digest.add_argument("module", help="Module name or prefix (e.g. TopologyByExample.Theorems.Paracompactness)")
    p_digest.add_argument("--include-private", action="store_true")

    p_resolve = sub.add_parser("resolve", help="Resolve a concept term across all dialects")
    p_resolve.add_argument("term", help="Property, operator, space, axiom, Mathlib name, or π-Base UID")
    p_resolve.add_argument("--format", choices=("text", "json"), default="text")

    p_harvest = sub.add_parser("harvest", help="Harvest canonical property implications from Lean declarations")
    p_harvest.add_argument("--tier", action="append", default=[], choices=("canonical", "textbook", "wip"))
    p_harvest.add_argument("--book", help="Restrict to a textbook under lean/Textbooks/<book>")
    p_harvest.add_argument("--module", help="Module prefix filter")
    p_harvest.add_argument("--all", action="store_true", help="Include implications already entailed by content/")
    p_harvest.add_argument("--assume", action="append", default=[], help="Axiom IDs to assume")
    p_harvest.add_argument("--public-only", action="store_true", help="Skip private lemmas")
    p_harvest.add_argument("--operators", action="store_true",
                           help="Harvest laws of the operators of content/operators/ instead")
    p_harvest.add_argument("--limit", type=int, default=50)
    p_harvest.add_argument("--format", choices=("text", "json"), default="text")

    args = parser.parse_args(argv)

    if args.cmd == "resolve":
        registry = ConceptRegistry.load(lean_root=args.lean_root)
        hits = registry.resolve(args.term)
        if args.format == "json":
            print(json.dumps([h.to_dict() for h in hits], indent=2))
            return 0
        if not hits:
            print(f"No concept found for {args.term!r}.")
            return 1
        for h in hits:
            print(f"[{h.kind}] {h.id} — {h.name}")
            if h.lean_expr:
                print(f"  lean:     {h.lean_expr}")
            if h.mathlib_decls:
                print(f"  mathlib:  {', '.join(h.mathlib_decls)}")
            if h.pibase_id:
                neg = "~" if h.pibase_negated else ""
                print(f"  pi-base:  {neg}{h.pibase_id}")
            if h.book_id:
                print(f"  book:     {h.book_id}")
            if h.aliases:
                print(f"  aliases:  {', '.join(h.aliases)}")
            if h.textbook_bridges:
                for bk, raw in sorted(h.textbook_bridges.items()):
                    print(f"  bridge[{bk}]: {raw}")
            for w in h.warnings:
                print(f"  warning:  {w}")
        return 0

    index = LeanIndex.build(
        lean_root=args.lean_root,
        cache_path=args.cache,
        include_generated=args.include_generated,
    )

    if args.cmd == "build":
        st = index.stats()
        if args.format == "json":
            print(json.dumps(st, indent=2))
        else:
            print(f"Indexed {st['files']} files, {st['declarations']} declarations -> {args.cache}")
            print(f"  tiers: {st['by_tier']}")
            print(f"  kinds: {st['by_kind']}")
            if st["by_book"]:
                print(f"  books: {st['by_book']}")
            print(f"  with sorry/axiom: {st['with_sorry_or_axiom']}, pinned Type0: {st['pinned_type0']}")
        return 0

    if args.cmd == "digest":
        print(module_digest(index, args.module, include_private=args.include_private), end="")
        return 0

    if args.cmd == "search":
        registry = None if args.no_dialect_expand else ConceptRegistry.load(lean_root=args.lean_root)
        hits = search_decls(
            index,
            registry=registry,
            concludes=args.concludes,
            assumes=args.assumes,
            mentions=args.mentions,
            name=args.name,
            text=args.text,
            kinds=args.kind,
            tiers=args.tier,
            book=args.book,
            module_prefix=args.module,
            dialect_expand=not args.no_dialect_expand,
            exclude_private=args.public_only,
            limit=args.limit,
        )
        if args.format == "json":
            print(json.dumps([d.to_dict() for d in hits], indent=2))
        else:
            print(f"{len(hits)} matching declaration(s):")
            for d in hits:
                print(_format_decl_text(d))
        return 0

    if args.cmd == "harvest" and args.operators:
        laws = harvest_operator_laws(index, module_prefix=args.module,
                                     include_private=not args.public_only)
        shown_laws = laws[: args.limit]
        if args.format == "json":
            print(json.dumps({"total": len(laws), "shown": len(shown_laws), "items": shown_laws}, indent=2))
        else:
            print(f"Harvested {len(laws)} operator law(s) (showing {len(shown_laws)}):")
            for r in shown_laws:
                lhs = ", ".join(f"{'' if v else '~'}{p}@{i}" for p, v, i in r["hypotheses"])
                pid, positive = r["conclusion"]
                private = " [private]" if r["visibility"] == "private" else ""
                print(f"  {r['operator']}: {lhs} => {'' if positive else '~'}{pid}{private}"
                      f"  <-  {r['decl_name']} ({r['path']}:{r['line']})")
        return 0

    if args.cmd == "harvest":
        tiers = tuple(args.tier) if args.tier else ("textbook", "wip", "canonical")
        harvested = harvest_implications(
            index,
            tiers=tiers,
            book=args.book,
            module_prefix=args.module,
            only_novel=not args.all,
            include_private=not args.public_only,
            assume=args.assume,
        )
        shown = harvested[: args.limit]
        if args.format == "json":
            print(
                json.dumps(
                    {"total": len(harvested), "shown": len(shown), "items": [r.to_dict() for r in shown]},
                    indent=2,
                )
            )
        else:
            print(f"Harvested {len(harvested)} implication(s) (showing {len(shown)}):")
            for r in shown:
                tag = "ENTAILED" if r.already_entailed else "NOVEL"
                sorry_tag = " [SORRY]" if r.has_sorry else ""
                if r.visibility == "private":
                    sorry_tag += " [private]"
                print(f"  [{tag}{sorry_tag}] {r.clause_str()}  <-  {r.decl_name} ({r.path}:{r.line})")
        return 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main())
