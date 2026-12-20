"""Two-tier bulk textbook import, auditing, and bridge scaffolding.

Supports the two-tier Lean architecture:
* **Tier 1 (canonical):** ``lean/TopologyByExample/`` — Mathlib-grade style, full lint,
  published on the site.
* **Tier 2 (bulk textbooks):** ``lean/Textbooks/<BookName>/`` — raw, kernel-checked
  formalizations imported with relaxed style linters, connected to Tier 1 via a
  declarative ``manifest.yaml`` and a thin ``Bridge.lean`` shim.

This module never modifies ``content/`` or ``lean/lakefile.toml`` unless explicitly
requested, and never runs ``lake update`` or compiles Mathlib.
"""

from __future__ import annotations

import argparse
from dataclasses import asdict, dataclass, field
import json
from pathlib import Path
import re
from typing import Any, Sequence

import yaml

from .yaml_load import safe_load_yaml

from . import REPO_ROOT
from .content import CONTENT_DIR, Content, load_content
from .lean_index import (
    LEAN_ROOT,
    ConceptEntry,
    ConceptRegistry,
    LeanDecl,
    LeanIndex,
    harvest_implications,
    normalize_key,
)

TEXTBOOKS_DIRNAME = "Textbooks"


def _to_pascal(slug: str) -> str:
    parts = [p for p in re.split(r"[^A-Za-z0-9]+", slug) if p]
    return "".join(p[:1].upper() + p[1:] for p in parts) or "Textbook"


@dataclass
class BridgeSuggestion:
    raw_decl: str
    raw_kind: str
    raw_path: str
    raw_line: int
    canonical_id: str
    canonical_kind: str
    canonical_lean: str | None
    match_reason: str

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


@dataclass
class TextbookAuditReport:
    target_path: str
    files: int
    declarations: int
    by_kind: dict[str, int]
    sorry_or_axiom: list[dict[str, Any]]
    pinned_type0_count: int
    pinned_type0_samples: list[dict[str, Any]]
    bridge_suggestions: list[BridgeSuggestion]
    novel_harvestable_implications: list[dict[str, Any]]

    def to_dict(self) -> dict[str, Any]:
        return {
            "target_path": self.target_path,
            "files": self.files,
            "declarations": self.declarations,
            "by_kind": self.by_kind,
            "sorry_or_axiom_count": len(self.sorry_or_axiom),
            "sorry_or_axiom": self.sorry_or_axiom,
            "pinned_type0_count": self.pinned_type0_count,
            "pinned_type0_samples": self.pinned_type0_samples,
            "bridge_suggestions": [b.to_dict() for b in self.bridge_suggestions],
            "novel_harvestable_implications": self.novel_harvestable_implications,
        }


def _strip_common_prefixes(name: str) -> str:
    """Strip common Lean predicate prefixes/suffixes for fuzzy concept matching."""
    base = name.rsplit(".", 1)[-1]
    for pref in ("Is", "Has", "is", "has"):
        if base.startswith(pref) and len(base) > len(pref) + 2 and base[len(pref)].isupper():
            base = base[len(pref) :]
            break
    for suf in ("Space", "Prop", "Property", "Topology"):
        if base.endswith(suf) and len(base) > len(suf) + 2:
            base = base[: -len(suf)]
            break
    return normalize_key(base)


def suggest_bridges(
    decls: Sequence[LeanDecl],
    registry: ConceptRegistry,
) -> list[BridgeSuggestion]:
    """Identify local definitions/classes in a raw textbook that likely match canonical concepts."""
    # Build stripped-name lookup for canonical properties and operators
    by_norm: dict[str, list[ConceptEntry]] = {}
    for entry in registry.entries:
        if entry.kind not in ("property", "operator"):
            continue
        keys = {
            normalize_key(entry.id),
            normalize_key(entry.name),
            *(_strip_common_prefixes(i) for i in entry.lean_identifiers),
            *(normalize_key(a) for a in entry.aliases),
        }
        for k in keys:
            if len(k) >= 3:
                by_norm.setdefault(k, []).append(entry)

    suggestions: list[BridgeSuggestion] = []
    seen: set[tuple[str, str]] = set()
    for d in decls:
        if d.kind not in ("def", "abbrev", "class", "structure", "inductive"):
            continue
        raw_norm = normalize_key(d.short_name)
        stripped = _strip_common_prefixes(d.short_name)
        matched: list[tuple[str, ConceptEntry]] = []
        for entry in by_norm.get(raw_norm, ()):
            matched.append(("exact-name", entry))
        if not matched and stripped != raw_norm:
            for entry in by_norm.get(stripped, ()):
                matched.append(("normalized-stem", entry))
        for reason, entry in matched:
            key = (d.name, entry.id)
            if key in seen:
                continue
            seen.add(key)
            suggestions.append(
                BridgeSuggestion(
                    raw_decl=d.name,
                    raw_kind=d.kind,
                    raw_path=d.path,
                    raw_line=d.line,
                    canonical_id=entry.id,
                    canonical_kind=entry.kind,
                    canonical_lean=entry.lean_expr,
                    match_reason=reason,
                )
            )
    suggestions.sort(key=lambda s: (s.canonical_kind, s.canonical_id, s.raw_decl))
    return suggestions


def audit_textbook(
    target: Path,
    *,
    content: Content | None = None,
    registry: ConceptRegistry | None = None,
    max_samples: int = 30,
) -> TextbookAuditReport:
    """Audit a raw Lean textbook directory before or after importing into ``lean/Textbooks/``."""
    target = target.resolve()
    if not target.exists():
        raise FileNotFoundError(f"textbook path not found: {target}")
    if content is None:
        content = load_content(CONTENT_DIR)
    if registry is None:
        registry = ConceptRegistry.load(content=content)

    # Index only the target directory (no global cache mutation)
    from .lean_index import parse_lean_file

    lean_files = [target] if target.is_file() else sorted(
        p for p in target.rglob("*.lean") if ".lake" not in p.parts
    )
    file_entries = {}
    for p in lean_files:
        fe = parse_lean_file(p, lean_root=target.parent, repo_root=target.parent)
        # Mark tier as textbook for harvesting
        fe.tier = "textbook"
        for d in fe.decls:
            d.tier = "textbook"
        file_entries[fe.path] = fe

    idx = LeanIndex(file_entries)
    decls = idx.declarations
    by_kind: dict[str, int] = {}
    sorry_list: list[dict[str, Any]] = []
    pinned_list: list[dict[str, Any]] = []

    for d in decls:
        by_kind[d.kind] = by_kind.get(d.kind, 0) + 1
        if d.has_sorry:
            sorry_list.append(
                {"name": d.name, "kind": d.kind, "path": d.path, "line": d.line}
            )
        if d.pinned_type0:
            pinned_list.append(
                {"name": d.name, "kind": d.kind, "path": d.path, "line": d.line, "signature": d.signature[:160]}
            )

    suggestions = suggest_bridges(decls, registry)
    harvested = harvest_implications(
        idx, content=content, registry=registry, tiers=("textbook",), only_novel=True
    )

    return TextbookAuditReport(
        target_path=str(target),
        files=len(lean_files),
        declarations=len(decls),
        by_kind=dict(sorted(by_kind.items())),
        sorry_or_axiom=sorry_list,
        pinned_type0_count=len(pinned_list),
        pinned_type0_samples=pinned_list[:max_samples],
        bridge_suggestions=suggestions,
        novel_harvestable_implications=[h.to_dict() for h in harvested],
    )


def lakefile_stanza(book_pascal: str) -> str:
    """Return the recommended ``lean/Textbooks/lakefile.toml`` library stanza for a raw Tier-2 textbook."""
    return (
        f"\n# Tier-2 bulk textbook import (isolated in lean/Textbooks/lakefile.toml).\n"
        f"[[lean_lib]]\n"
        f'name = "{book_pascal}"\n'
    )


def scaffold_textbook(
    book_id: str,
    *,
    name: str,
    source: str | None = None,
    lean_root: Path = LEAN_ROOT,
    suggestions: Sequence[BridgeSuggestion] = (),
    overwrite: bool = False,
) -> dict[str, Any]:
    """Create a Tier-2 textbook directory with ``manifest.yaml`` and ``Bridge.lean``."""
    slug = re.sub(r"[^a-z0-9-]+", "-", book_id.lower()).strip("-")
    if not slug:
        raise ValueError("book_id must contain alphanumeric characters")
    pascal = _to_pascal(slug)
    book_dir = lean_root / TEXTBOOKS_DIRNAME / pascal
    manifest_path = book_dir / "manifest.yaml"
    bridge_path = book_dir / "Bridge.lean"

    if not overwrite and (manifest_path.exists() or bridge_path.exists()):
        raise FileExistsError(f"textbook scaffold already exists at {book_dir} (use --overwrite)")

    book_dir.mkdir(parents=True, exist_ok=True)
    bridges_yaml = [
        {
            "canonical": s.canonical_id,
            "kind": s.canonical_kind,
            "raw_lean": s.raw_decl,
            "bridge_theorem": f"{pascal}.Bridge.{s.canonical_id.replace('-', '_')}_bridge",
            "status": "pending",
            "difference": "",
        }
        for s in suggestions
    ]

    manifest = {
        "id": slug,
        "name": name,
        "source": source or slug,
        "lean_lib": pascal,
        "tier": "textbook",
        "provenance": {
            "notes": "Tier-2 bulk textbook import. Proofs are kernel-checked; style linters are relaxed.",
        },
        "dialect_notes": [
            "Record systematic definitional differences here (e.g. bundled T2 in compactness/paracompactness)."
        ],
        "bridges": bridges_yaml,
    }
    manifest_path.write_text(
        yaml.safe_dump(manifest, sort_keys=False, allow_unicode=True), encoding="utf-8"
    )

    bridge_lines = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "import TopologyByExample.Theorems.GridProperties",
        "",
        "/-!",
        f"# Canonical bridge for {name}",
        "",
        f"Thin adapter connecting raw Tier-2 definitions under `{pascal}` to the",
        "canonical Mathlib and `TopologyByExample` predicates. Raw proof files stay unedited",
        "unless a bridge reveals a universe restriction or definition mismatch.",
        "",
        "This file was scaffolded by Gemini (Google's AI model) working under the direction of",
        "David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
        f"namespace {pascal}.Bridge",
        "",
        "-- Add imports of raw textbook modules above and prove bridge lemmas here.",
        "-- Once a bridge lemma is proved, update `status: proved` in `manifest.yaml` and run:",
        f"--   python -m topology_by_example.lean_index harvest --tier textbook --book {pascal}",
        "",
        f"end {pascal}.Bridge",
        "",
    ]
    # --overwrite refreshes the manifest only. The bridge is a starting point for authored proofs.
    if not bridge_path.exists():
        with bridge_path.open("x", encoding="utf-8") as stream:
            stream.write("\n".join(bridge_lines))

    return {
        "id": slug,
        "pascal": pascal,
        "dir": str(book_dir),
        "manifest": str(manifest_path),
        "bridge": str(bridge_path),
        "lakefile_stanza": lakefile_stanza(pascal),
    }


def check_manifest(
    manifest_path: Path,
    *,
    content: Content | None = None,
) -> list[str]:
    """Validate a Tier-2 textbook ``manifest.yaml`` against canonical ``content/``."""
    errors: list[str] = []
    if not manifest_path.is_file():
        return [f"manifest not found: {manifest_path}"]
    data = safe_load_yaml(manifest_path.read_text(encoding="utf-8"))
    if not isinstance(data, dict):
        return ["manifest must be a YAML mapping"]
    for req in ("id", "name", "lean_lib", "tier"):
        if not data.get(req):
            errors.append(f"missing required key: {req}")
    if data.get("tier") != "textbook":
        errors.append("tier must be 'textbook'")

    if content is None:
        content = load_content(CONTENT_DIR)
    bridges = data.get("bridges", [])
    if not isinstance(bridges, list):
        errors.append("bridges must be a list")
        return errors

    bridge_lean = manifest_path.parent / "Bridge.lean"
    bridge_text = bridge_lean.read_text(encoding="utf-8") if bridge_lean.is_file() else ""

    for idx, b in enumerate(bridges):
        if not isinstance(b, dict):
            errors.append(f"bridges[{idx}] must be a mapping")
            continue
        cid = b.get("canonical")
        kind = b.get("kind", "property")
        if kind == "property" and cid not in content.properties:
            errors.append(f"bridges[{idx}]: unknown canonical property {cid!r}")
        elif kind == "operator" and cid not in content.operators:
            errors.append(f"bridges[{idx}]: unknown canonical operator {cid!r}")
        if not b.get("raw_lean"):
            errors.append(f"bridges[{idx}]: missing raw_lean")
        status = b.get("status", "pending")
        if status not in ("pending", "proved", "incompatible"):
            errors.append(f"bridges[{idx}]: invalid status {status!r}")
        if status == "proved":
            thm = b.get("bridge_theorem", "")
            short = thm.rsplit(".", 1)[-1]
            if not short or short not in bridge_text:
                errors.append(
                    f"bridges[{idx}]: proved bridge_theorem {thm!r} not found in {bridge_lean.name}"
                )
        for bp in b.get("bundles") or ():
            if bp not in content.properties:
                errors.append(f"bridges[{idx}]: unknown bundled property {bp!r}")
        for ec in b.get("extra_conditions") or ():
            if ec not in content.conditions:
                errors.append(f"bridges[{idx}]: unknown extra_condition {ec!r}")
    return errors


def list_textbooks(lean_root: Path = LEAN_ROOT) -> list[dict[str, Any]]:
    """List all Tier-2 textbooks under ``lean/Textbooks/``."""
    tb_root = lean_root / TEXTBOOKS_DIRNAME
    if not tb_root.is_dir():
        return []
    out: list[dict[str, Any]] = []
    for sub in sorted(p for p in tb_root.iterdir() if p.is_dir()):
        manifest_path = sub / "manifest.yaml"
        lean_files = list(sub.rglob("*.lean"))
        meta: dict[str, Any] = {
            "dir": str(sub),
            "book": sub.name,
            "lean_files": len(lean_files),
            "has_manifest": manifest_path.is_file(),
            "has_bridge": (sub / "Bridge.lean").is_file(),
        }
        if manifest_path.is_file():
            data = safe_load_yaml(manifest_path.read_text(encoding="utf-8")) or {}
            meta["id"] = data.get("id")
            meta["name"] = data.get("name")
            bridges = data.get("bridges") or []
            meta["bridges_total"] = len(bridges)
            meta["bridges_proved"] = sum(1 for b in bridges if isinstance(b, dict) and b.get("status") == "proved")
        out.append(meta)
    return out


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.textbook_import",
        description="Audit, scaffold, and check Tier-2 bulk textbook imports.",
    )
    parser.add_argument("--lean-root", type=Path, default=LEAN_ROOT)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_audit = sub.add_parser("audit", help="Audit a raw Lean textbook directory before/after import")
    p_audit.add_argument("path", type=Path, help="Directory (or file) of raw textbook Lean sources")
    p_audit.add_argument("--format", choices=("text", "json"), default="text")

    p_scaf = sub.add_parser("scaffold", help="Create lean/Textbooks/<Book>/ manifest and Bridge.lean")
    p_scaf.add_argument("book_id", help="Short slug, e.g. engelking")
    p_scaf.add_argument("--name", required=True, help="Human-readable book title")
    p_scaf.add_argument("--source", help="Bibliography source id (default: book_id)")
    p_scaf.add_argument("--from-dir", type=Path, help="Pre-populate bridge suggestions by auditing this path")
    p_scaf.add_argument("--overwrite", action="store_true", help="Replace only the manifest, preserving Bridge.lean")

    p_chk = sub.add_parser("check", help="Validate a textbook manifest.yaml")
    p_chk.add_argument("manifest", type=Path, help="Path to manifest.yaml")

    p_ls = sub.add_parser("list", help="List imported Tier-2 textbooks")
    p_ls.add_argument("--format", choices=("text", "json"), default="text")

    args = parser.parse_args(argv)

    if args.cmd == "list":
        items = list_textbooks(args.lean_root)
        if args.format == "json":
            print(json.dumps(items, indent=2))
        elif not items:
            print("No Tier-2 textbooks imported yet under lean/Textbooks/.")
        else:
            for it in items:
                print(
                    f"{it['book']} ({it.get('name', '?')}): {it['lean_files']} .lean files, "
                    f"bridges {it.get('bridges_proved', 0)}/{it.get('bridges_total', 0)}"
                )
        return 0

    if args.cmd == "audit":
        rep = audit_textbook(args.path)
        if args.format == "json":
            print(json.dumps(rep.to_dict(), indent=2))
        else:
            print(f"Textbook audit: {rep.target_path}")
            print(f"  files: {rep.files}, declarations: {rep.declarations} ({rep.by_kind})")
            print(f"  sorry/axiom count: {len(rep.sorry_or_axiom)}")
            for s in rep.sorry_or_axiom[:15]:
                print(f"    - {s['kind']} {s['name']} ({s['path']}:{s['line']})")
            print(f"  pinned Type (Type 0) declarations: {rep.pinned_type0_count}")
            print(f"  bridge suggestions: {len(rep.bridge_suggestions)}")
            for b in rep.bridge_suggestions[:20]:
                print(f"    - {b.raw_decl} ({b.raw_kind}) ~> [{b.canonical_kind}] {b.canonical_id} ({b.match_reason})")
            print(f"  immediately harvestable novel implications: {len(rep.novel_harvestable_implications)}")
            for h in rep.novel_harvestable_implications[:15]:
                print(f"    - {h['clause']}  <-  {h['decl_name']} ({h['path']}:{h['line']})")
        return 0

    if args.cmd == "scaffold":
        suggestions: Sequence[BridgeSuggestion] = ()
        if args.from_dir:
            suggestions = audit_textbook(args.from_dir).bridge_suggestions
        info = scaffold_textbook(
            args.book_id,
            name=args.name,
            source=args.source,
            lean_root=args.lean_root,
            suggestions=suggestions,
            overwrite=args.overwrite,
        )
        print(f"Scaffolded Tier-2 textbook at {info['dir']}:")
        print(f"  manifest: {info['manifest']}")
        print(f"  bridge:   {info['bridge']}")
        print("\nAdd this stanza to lean/Textbooks/lakefile.toml when ready to build:")
        print(info["lakefile_stanza"])
        return 0

    if args.cmd == "check":
        errs = check_manifest(args.manifest)
        if errs:
            for e in errs:
                print(f"ERROR: {e}")
            return 1
        print(f"OK: {args.manifest}")
        return 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main())
