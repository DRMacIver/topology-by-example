"""Explicit import contexts for generated study sources, without proof authority.

Plans record ordered import syntax and exact non-import UTF-8 bytes. Matching a
plan only selects a rendering context; it never establishes Lean verification,
dependency freshness, or agreement with the current mathematical interface.
"""

from __future__ import annotations

from dataclasses import dataclass
import hashlib
import re
from collections.abc import Mapping, Sequence


IMPORT_PLAN_FORMAT = 1
IMPORT_KINDS = frozenset(
    f"{public}{meta}import{all_}"
    for public in ("", "public ")
    for meta in ("", "meta ")
    for all_ in ("", " all")
)
_MODULE = re.compile(r"[A-Za-z][A-Za-z0-9_]*(?:\.[A-Za-z][A-Za-z0-9_]*)*")
_DIGEST = re.compile(r"[0-9a-f]{64}")
_PLAN_KEYS = {"format", "module_prefix", "body_sha256", "imports"}


def _module_name(value):
    if not isinstance(value, str) or not _MODULE.fullmatch(value):
        raise ValueError("module name must be a dotted Lean module name")
    return value


@dataclass(frozen=True)
class ImportSpec:
    """One generated import, retaining visibility, meta, and import-all flags."""

    kind: str
    module: str

    def __post_init__(self):
        if not isinstance(self.kind, str) or self.kind not in IMPORT_KINDS:
            raise ValueError("unsupported import kind")
        _module_name(self.module)

    def as_dict(self):
        return {"kind": self.kind, "module": self.module}


def normalize_imports(imports: Sequence[ImportSpec | Mapping]) -> tuple[ImportSpec, ...]:
    """Copy explicit imports without sorting, deduplicating, or parsing Lean text."""
    if not isinstance(imports, Sequence) or isinstance(imports, (str, bytes)):
        raise ValueError("imports must be an ordered sequence of import records")
    result = []
    for entry in imports:
        if isinstance(entry, ImportSpec):
            result.append(entry)
        elif isinstance(entry, Mapping) and set(entry) == {"kind", "module"}:
            result.append(ImportSpec(entry["kind"], entry["module"]))
        else:
            raise ValueError("each import must contain exactly kind and module")
    return tuple(result)


def require_modules(imports, modules):
    """Reject an explicit context that omits a renderer's required framework imports."""
    result = normalize_imports(imports)
    missing = set(modules) - {entry.module for entry in result}
    if missing:
        raise ValueError("missing required imports: " + ", ".join(sorted(missing)))
    return result


@dataclass(frozen=True)
class SourceParts:
    """A generated source with its imports separated before any Lean text is joined."""

    preamble: str
    imports: tuple[ImportSpec, ...]
    body: str

    def __post_init__(self):
        if not isinstance(self.preamble, str) or not isinstance(self.body, str):
            raise ValueError("source preamble and body must be text")
        object.__setattr__(self, "imports", normalize_imports(self.imports))

    @property
    def non_import_source(self):
        """All non-import bytes, including comments, options, and the module header."""
        return self.preamble + self.body

    def render(self, imports=None):
        selected = self.imports if imports is None else normalize_imports(imports)
        return self.preamble + "".join(
            f"{entry.kind} {entry.module}\n" for entry in selected
        ) + self.body


def body_digest(body: str) -> str:
    """Hash the exact generated non-import text without whitespace normalization."""
    if not isinstance(body, str):
        raise ValueError("non-import body must be text")
    return hashlib.sha256(body.encode("utf-8")).hexdigest()


def make_import_plan(body, imports, *, module_prefix):
    """Build a deterministic JSON-compatible context record, not verification evidence."""
    return {
        "format": IMPORT_PLAN_FORMAT,
        "module_prefix": _module_name(module_prefix),
        "body_sha256": body_digest(body),
        "imports": [entry.as_dict() for entry in normalize_imports(imports)],
    }


def validate_import_plan(plan):
    """Validate the complete current schema and return an independent normalized copy."""
    if not isinstance(plan, Mapping) or set(plan) != _PLAN_KEYS:
        raise ValueError("import plan must contain exactly the supported schema fields")
    if type(plan["format"]) is not int or plan["format"] != IMPORT_PLAN_FORMAT:
        raise ValueError("unsupported import plan format")
    _module_name(plan["module_prefix"])
    if not isinstance(plan["body_sha256"], str) or not _DIGEST.fullmatch(plan["body_sha256"]):
        raise ValueError("import plan body_sha256 must be a lowercase SHA-256 digest")
    if not isinstance(plan["imports"], list):
        raise ValueError("import plan imports must be a JSON array")
    if any(not isinstance(entry, Mapping) for entry in plan["imports"]):
        raise ValueError("import plan entries must be JSON objects")
    return {
        "format": IMPORT_PLAN_FORMAT,
        "module_prefix": plan["module_prefix"],
        "body_sha256": plan["body_sha256"],
        "imports": [entry.as_dict() for entry in normalize_imports(plan["imports"])],
    }


def imports_from_plan(plan):
    """Read the ordered imports from a structurally valid context record."""
    return normalize_imports(validate_import_plan(plan)["imports"])


def select_import_plan(body, default_imports, *, module_prefix, previous_plan=None):
    """Retain prior imports only for identical non-import bytes and module prefix.

    Malformed prior records fail explicitly. A valid record for another body or
    prefix is replaced with today's conservative defaults. In either case the
    caller must separately establish source, interface, dependency, and proof
    validity before attributing verification to the generated source.
    """
    current = make_import_plan(body, default_imports, module_prefix=module_prefix)
    if previous_plan is None:
        return current
    previous = validate_import_plan(previous_plan)
    if (previous["module_prefix"] == current["module_prefix"]
            and previous["body_sha256"] == current["body_sha256"]):
        return previous
    return current
