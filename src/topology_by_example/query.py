"""Python interface and CLI for the Rust-backed Topological Space Query Engine.

Usage::

    uv run python -m topology_by_example.query "exists(x, connected(x) & compact(x))"
    uv run python -m topology_by_example.query "forall(x, compact(x) & t2(x) -> normal(x))" --lean
    uv run python -m topology_by_example.query "exists(x, y, ~connected(x) & compact(y) & embeds(x, y))"
    uv run python -m topology_by_example.query "contains(open ~closed, sierpinski-space, one-point-space)"
    uv run python -m topology_by_example.query --compile-kb work/query_kb.json

In ``embeds(open ~closed, y, x)``, one embedding of y into x has open image
and that same image fails to be closed. Write ``~embeds(closed, y, x)`` to
exclude every closed embedding. The qualifiers are ``open``, ``closed``,
``dense``, ``nowhere-dense``, ``locally-closed``, ``compact-closure`` and
``proper`` (the image omits a point). Each also accepts a leading tilde.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from typing import Any, Sequence

from . import REPO_ROOT
from . import _query
from .query_kb import compile_kb_json, write_kb


def _parse_recipe_str(text: str) -> Any:
    """Parse a recipe string like `'discrete-reals'` or `'product(unit-interval, discrete-two)'`."""
    s = text.strip()
    if "(" not in s:
        return s
    idx = s.find("(")
    if not s.endswith(")"):
        raise ValueError(f"unbalanced parentheses in recipe `{text}`")
    op = s[:idx].strip()
    inner = s[idx + 1 : -1].strip()
    if not inner:
        return {"op": op, "args": []}
    args: list[Any] = []
    depth = 0
    start = 0
    for i, ch in enumerate(inner):
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth < 0:
                raise ValueError(f"unbalanced parentheses in recipe `{text}`")
        elif ch == "," and depth == 0:
            args.append(_parse_recipe_str(inner[start:i]))
            start = i + 1
    if depth != 0:
        raise ValueError(f"unbalanced parentheses in recipe `{text}`")
    args.append(_parse_recipe_str(inner[start:]))
    return {"op": op, "args": args}


def normalize_recipe(recipe: Any) -> Any:
    """Normalize a recipe from str, tuple `(op, *args)`, or dict `{'op': ..., 'args': ...}`."""
    if isinstance(recipe, str):
        return _parse_recipe_str(recipe)
    if isinstance(recipe, dict):
        return {
            "op": str(recipe["op"]),
            "args": [normalize_recipe(a) for a in recipe.get("args", ())],
        }
    if isinstance(recipe, (tuple, list)) and len(recipe) >= 2:
        return {
            "op": str(recipe[0]),
            "args": [normalize_recipe(a) for a in recipe[1:]],
        }
    raise ValueError(f"unsupported recipe format: {recipe!r}")


def _normalize_hypothetical_laws(laws: Sequence[dict[str, Any]]) -> list[dict[str, Any]]:
    out: list[dict[str, Any]] = []
    for idx, raw in enumerate(laws):
        spec = dict(raw)
        spec.setdefault("id", f"hyp-{idx + 1}")
        if "if_args" in spec and "if" not in spec:
            spec["if"] = spec.pop("if_args")
        if "then_result" in spec and "then" not in spec:
            spec["then"] = spec.pop("then_result")
        out.append(spec)
    return out


def _normalize_exclude_masks(
    masks: Sequence[tuple[int | str, int | str]] | None,
) -> list[tuple[str, str]]:
    if not masks:
        return []
    out: list[tuple[str, str]] = []
    for pos, neg in masks:
        p = hex(pos) if isinstance(pos, int) else str(pos)
        n = hex(neg) if isinstance(neg, int) else str(neg)
        out.append((p, n))
    return out


class QueryEngine:
    """High-level wrapper over the Rust `topology_by_example._query.Engine`."""

    def __init__(self, kb_json: str, *, _rust_engine: Any = None) -> None:
        self._engine = _rust_engine if _rust_engine is not None else _query.Engine.from_json(kb_json)

    @classmethod
    def _from_rust(cls, rust_engine: Any) -> "QueryEngine":
        return cls("", _rust_engine=rust_engine)

    @classmethod
    def from_content(cls, *, lean_only: bool = True, include_open_problems: bool = True) -> "QueryEngine":
        return cls(compile_kb_json(lean_only=lean_only, include_open_problems=include_open_problems))

    @classmethod
    def from_file(cls, path: Path | str) -> "QueryEngine":
        return cls(Path(path).read_text(encoding="utf-8"))

    @property
    def has_hypothetical_transfers(self) -> bool:
        return bool(self._engine.has_hypothetical_transfers())

    def with_hypothetical_transfers(self, laws: Sequence[dict[str, Any]]) -> "QueryEngine":
        """Return a forked QueryEngine augmented with temporary hypothetical transfer laws.

        The base engine is untouched; all evaluation and profile-enumeration results strictly
        separate verified coverage from coverage that relies on hypothetical laws.
        """
        specs = _normalize_hypothetical_laws(laws)
        return self._from_rust(self._engine.with_hypothetical_transfers_json(json.dumps(specs)))

    def _target_engine(self, hypothetical_transfers: Sequence[dict[str, Any]] | None) -> Any:
        if hypothetical_transfers:
            return self.with_hypothetical_transfers(hypothetical_transfers)._engine
        return self._engine

    def properties(self, *, role: str | None = None) -> list[str]:
        """Return canonical property ids, optionally filtered by role (e.g. ``'main'``)."""
        return list(self._engine.properties(role=role))

    def operators(self) -> list[dict[str, Any]]:
        """Return metadata for all registered non-stub operators."""
        return json.loads(self._engine.operators_json())

    def parse(self, query: str) -> str:
        return self._engine.parse(query)

    def parse_ast(self, query: str) -> dict[str, Any]:
        return json.loads(self._engine.parse_json(query))

    def stats(self) -> dict[str, Any]:
        return json.loads(self._engine.stats_json())

    def describe(self, name: str) -> dict[str, Any]:
        return json.loads(self._engine.describe_json(name))

    def search(self, query: str, *, limit: int = 20) -> list[dict[str, Any]]:
        return json.loads(self._engine.search_json(query, limit=limit))

    def run(
        self,
        query: str,
        *,
        max_depth: int = 2,
        max_nodes: int = 256,
        max_candidates: int = 120,
        max_prover_nodes: int = 2000,
        timeout_ms: int = 1000,
        sweep_axioms: bool = True,
        max_witnesses: int | None = None,
        include_partial: bool = False,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        """Evaluate ``query`` and return the structured result.

        Three flags say that ``timeout_ms`` ran out and cut a part of the answer short. What is
        listed remains correct.

        - ``result["matches_incomplete"]``: the lists of examples (``matches``,
          ``conditional_matches``, ``partial_matches``, ``yes_matches``, ``no_matches``) may be
          missing entries. The ordinary limits, such as ``max_witnesses``, do not set it.
        - ``result["conditional_incomplete"]`` (``unknown`` answers): not every consistent axiom
          set was tried, so ``conditional`` may be missing an answer and the true status may be
          ``independent``.
        - ``result["impact"]["incomplete"]`` (``unknown`` answers): not every open problem was
          checked, so ``if_yes`` or ``if_no`` may be missing entries.
        """
        eng = self._target_engine(hypothetical_transfers)
        raw = eng.run_json(
            query,
            max_depth=max_depth,
            max_nodes=max_nodes,
            max_candidates=max_candidates,
            max_prover_nodes=max_prover_nodes,
            timeout_ms=timeout_ms,
            sweep_axioms=sweep_axioms,
            max_witnesses=max_witnesses,
            include_partial=include_partial,
        )
        return json.loads(raw)

    def space_profile(
        self,
        space_id: str,
        *,
        axioms: Sequence[str] | None = None,
        properties: Sequence[str] | None = None,
    ) -> dict[str, Any]:
        """Direct signed property profile of a named space (no textual query parsing)."""
        raw = self._engine.space_profile_json(
            space_id,
            axioms=list(axioms or ()),
            properties=list(properties) if properties is not None else None,
        )
        return json.loads(raw)

    def eval_recipe(
        self,
        recipe: Any,
        *,
        axioms: Sequence[str] | None = None,
        properties: Sequence[str] | None = None,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        """Evaluate a construction recipe directly against the compiled transfer theory."""
        eng = self._target_engine(hypothetical_transfers)
        raw = eng.eval_recipe_json(
            json.dumps(normalize_recipe(recipe)),
            axioms=list(axioms or ()),
            properties=list(properties) if properties is not None else None,
        )
        return json.loads(raw)

    def eval_recipes_batch(
        self,
        recipes: Sequence[Any],
        *,
        axioms: Sequence[str] | None = None,
        properties: Sequence[str] | None = None,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> list[dict[str, Any]]:
        """Batch-evaluate many construction recipes in one Rust call."""
        eng = self._target_engine(hypothetical_transfers)
        norm = [normalize_recipe(r) for r in recipes]
        raw = eng.eval_recipes_batch_json(
            json.dumps(norm),
            axioms=list(axioms or ()),
            properties=list(properties) if properties is not None else None,
        )
        return json.loads(raw)

    def sufficient_conditions(
        self,
        operator: str,
        targets: Sequence[str],
        *,
        axioms: Sequence[str] | None = None,
        max_witnesses: int = 5,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        """Compute incomparable minimal sufficient conditions on ``operator``'s argument(s)
        that establish ``targets`` on ``operator(...)``, plus concrete example witnesses."""
        eng = self._target_engine(hypothetical_transfers)
        raw = eng.sufficient_conditions_json(
            operator,
            list(targets),
            axioms=list(axioms or ()),
            max_witnesses=max_witnesses,
        )
        return json.loads(raw)

    def partial_matches(
        self,
        targets: Sequence[str],
        *,
        axioms: Sequence[str] | None = None,
        max_contradicted: int = 1,
        max_unknown: int | None = None,
        limit: int = 20,
        include_constructions: bool = False,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        """Find spaces (and optionally unary constructions) closest to satisfying ``targets``,
        with satisfied / unknown / contradicted breakdowns and minimal missing proof obligations.

        ``requires`` lists the axioms that the named space needs to exist. Its facts, or the transfer
        laws of the construction, may use other members of ``axioms``: those are not listed."""
        eng = self._target_engine(hypothetical_transfers)
        raw = eng.partial_matches_json(
            list(targets),
            axioms=list(axioms or ()),
            max_contradicted=max_contradicted,
            max_unknown=max_unknown,
            limit=limit,
            include_constructions=include_constructions,
        )
        return json.loads(raw)

    def enumerate_profiles(
        self,
        properties: Sequence[str],
        *,
        axioms: Sequence[str] | None = None,
        operators: Sequence[str] | None = None,
        max_depth: int = 1,
        exclude_masks: Sequence[tuple[int | str, int | str]] | None = None,
        exclude_open_problems: bool = False,
        enumerate_unwitnessed: bool = True,
        max_unwitnessed: int = 100_000,
        timeout_ms: int = 5000,
        hypothetical_transfers: Sequence[dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        """Enumerate witnessed property profiles (verified + strictly separated hypothetical
        coverage) with simplest witness recipes, plus consistent unwitnessed profiles.

        ``witnessed_truncated`` is true when ``timeout_ms`` stopped the constructions: witnessed
        profiles may then be missing, or listed as unwitnessed. ``unwitnessed_truncated`` is true
        when the time limit or ``max_unwitnessed`` cut the unwitnessed profiles short."""
        eng = self._target_engine(hypothetical_transfers)
        raw = eng.enumerate_profiles_json(
            list(properties),
            axioms=list(axioms or ()),
            operators=list(operators) if operators is not None else None,
            max_depth=max_depth,
            exclude_masks=_normalize_exclude_masks(exclude_masks),
            exclude_open_problems=exclude_open_problems,
            enumerate_unwitnessed=enumerate_unwitnessed,
            max_unwitnessed=max_unwitnessed,
            timeout_ms=timeout_ms,
        )
        return json.loads(raw)


def verify_lean_proof(lean_source: str, *, timeout: int = 120) -> tuple[bool, str]:
    """Run `lake env lean --stdin` on a generated proof snippet to kernel-check it."""
    lean_dir = REPO_ROOT / "lean"
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=lean_dir,
        input=lean_source,
        capture_output=True,
        text=True,
        timeout=timeout,
    )
    output = (proc.stdout + "\n" + proc.stderr).strip()
    # Lean can accept an incomplete declaration with just a warning.
    return proc.returncode == 0 and "declaration uses 'sorry'" not in output, output


def _format_describe(info: dict[str, Any]) -> str:
    kind = info["kind"]
    lines = [f"{kind.upper()}: {info['id']} ({info['name']})"]
    if info.get("aliases"):
        lines.append(f"  Aliases: {', '.join(info['aliases'])}")
    if kind == "property":
        if info.get("lean"):
            lines.append(f"  Lean:       {info['lean']}")
        lines.append(f"  Predicate:  {info['predicate']} / {info['negation']}")
        if info.get("implies"):
            lines.append(f"  Implies:    {', '.join(info['implies'][:15])}")
        if info.get("implied_by"):
            lines.append(f"  Implied by: {', '.join(info['implied_by'][:15])}")
        lines.append(
            f"  Spaces:     {info['count_yes']} yes ({', '.join(info['example_spaces_yes'])}), "
            f"{info['count_no']} no ({', '.join(info['example_spaces_no'])})"
        )
    elif kind == "space":
        if info.get("lean_type"):
            lines.append(f"  Lean type:  {info['lean_type']}")
        if info.get("family"):
            lines.append(f"  Family:     {info['family']}")
        if info.get("requires"):
            lines.append(f"  Requires:   {', '.join(info['requires'])}")
        if info.get("cardinals"):
            lines.append(f"  Cardinals:  {', '.join(info['cardinals'])}")
        lines.append(f"  True ({len(info['true_properties'])}):  {', '.join(info['true_properties'][:25])}")
        lines.append(f"  False ({len(info['false_properties'])}): {', '.join(info['false_properties'][:25])}")
    elif kind == "axiom":
        if info.get("lean"):
            lines.append(f"  Lean:       {info['lean']}")
        if info.get("enables_spaces"):
            lines.append(f"  Spaces:     {', '.join(info['enables_spaces'])}")
        if info.get("enables_theorems"):
            lines.append(f"  Theorems:   {', '.join(info['enables_theorems'][:15])}")
    elif kind == "family":
        if info.get("parameters"):
            lines.append(f"  Parameters: {info['parameters']}")
        if info.get("member_spaces"):
            lines.append(f"  Members:    {', '.join(info['member_spaces'][:15])}")
    elif kind == "operator":
        lines.append(f"  Arity:      {info['arity']} (transfers: {info['transfer_count']})")
        if info.get("lean"):
            lines.append(f"  Lean:       {info['lean']}")
    return "\n".join(lines)


def _format_human(result: dict[str, Any], *, show_lean: bool = False) -> str:
    status = result["status"]
    lines = [f"Query:  {result['canonical_query']}"]
    if status in ("yes", "no"):
        ax = result.get("axioms") or []
        ctx = f" (under {', '.join(ax)})" if ax else " (in ZFC)"
        lines.append(f"Answer: {status.upper()}{ctx}")
        proof = result["proof"]
        if proof.get("witness_assignments"):
            w_str = ", ".join(f"{k} = {v}" for k, v in proof["witness_assignments"])
            lines.append(f"Witness: {w_str}")
        lines.append("")
        lines.append("Proof (English):")
        lines.append(proof["english"])
        if show_lean:
            lines.append("")
            lines.append("Proof (Lean 4):")
            lines.append(proof["lean"].rstrip())
    elif status == "independent":
        lines.append("Answer: INDEPENDENT")
        for label, key in (("YES branch", "yes_branch"), ("NO branch", "no_branch")):
            br = result[key]
            lines.append(f"\n{label} (assuming {', '.join(br['axioms'])}):")
            lines.append(br["proof"]["english"])
            if show_lean:
                lines.append("\n" + br["proof"]["lean"].rstrip())
    else:
        lines.append(f"Answer: UNKNOWN — {result.get('note', '')}")
        for cond in result.get("conditional", ()):
            lines.append(
                f"\nConditional {cond['answer'].upper()} (assuming {', '.join(cond['axioms'])}):"
            )
            lines.append(cond["proof"]["english"])
            if show_lean:
                lines.append("\n" + cond["proof"]["lean"].rstrip())
        if result.get("conditional_incomplete"):
            lines.append(
                "\nThe time limit was reached before every consistent set of axioms was tried: "
                "conditional answers may be missing, and the question may be independent. "
                "Raise --timeout-ms (0 disables the limit) for the full answer."
            )
        impact = result.get("impact", {})
        if impact.get("if_yes"):
            lines.append("\nResolving as YES would resolve:")
            for item in impact["if_yes"]:
                lines.append(f"  - {item['id']} ({item['resolution']}): {item['title']} — {item['reason']}")
        if impact.get("if_no"):
            lines.append("\nResolving as NO would resolve:")
            for item in impact["if_no"]:
                lines.append(f"  - {item['id']} ({item['resolution']}): {item['title']} — {item['reason']}")
        if impact.get("incomplete"):
            lines.append(
                "\nThe time limit was reached before every open problem was checked: "
                "the open problems that an answer would resolve may be missing from this output. "
                "Raise --timeout-ms (0 disables the limit) for the full list."
            )
    if result.get("matches_incomplete"):
        lines.append(
            "\nThe time limit was reached before every example was checked: "
            "the lists of examples may be missing entries. "
            "Raise --timeout-ms (0 disables the limit) for the full lists."
        )
    return "\n".join(lines)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Topological Space Query Engine CLI")
    ap.add_argument("query", nargs="?", help="Query string (e.g. 'exists(x, connected(x) & compact(x))')")
    ap.add_argument("--kb", type=Path, help="Path to precompiled KB JSON (compiles from content/ if omitted)")
    ap.add_argument("--compile-kb", type=Path, help="Compile content/ into a KB JSON file and exit")
    ap.add_argument("--describe", metavar="SYMBOL", help="Inspect a property, space, axiom, family, or operator")
    ap.add_argument("--search", metavar="TERM", help="Search properties, spaces, axioms, families, and operators")
    ap.add_argument("--draft", action="store_true", help="Include non-Lean proved/claimed items when compiling KB")
    ap.add_argument("--no-sweep", action="store_true", help="Disable automatic consistent axiom regime sweep")
    ap.add_argument("--depth", type=int, default=2, help="Max operator construction depth")
    ap.add_argument("--timeout-ms", type=int, default=1000, help="Query wall-clock timeout in milliseconds (0 disables)")
    ap.add_argument("--lean", action="store_true", help="Print the emitted Lean 4 proof")
    ap.add_argument("--verify", action="store_true", help="Kernel-verify the emitted Lean 4 proof with `lake env lean`")
    ap.add_argument("--json", action="store_true", dest="as_json", help="Emit raw JSON output")
    args = ap.parse_args(argv)

    if args.compile_kb:
        out = write_kb(args.compile_kb, lean_only=not args.draft)
        print(f"Wrote compiled KB to {out}")
        return 0

    if not args.query and not args.describe and not args.search:
        ap.error("a query string, --describe, or --search is required unless --compile-kb is specified")

    engine = (
        QueryEngine.from_file(args.kb)
        if args.kb
        else QueryEngine.from_content(lean_only=not args.draft)
    )
    if args.describe:
        info = engine.describe(args.describe)
        if args.as_json:
            print(json.dumps(info, indent=2))
        else:
            print(_format_describe(info))
        return 0
    if args.search:
        hits = engine.search(args.search)
        if args.as_json:
            print(json.dumps(hits, indent=2))
        else:
            for h in hits:
                print(f"[{h['kind']:8s}] {h['id']} — {h['name']} ({h['summary']})")
        return 0
    res = engine.run(
        args.query,
        max_depth=args.depth,
        timeout_ms=args.timeout_ms,
        sweep_axioms=not args.no_sweep,
    )

    if args.as_json:
        print(json.dumps(res, indent=2, ensure_ascii=False))
    else:
        print(_format_human(res, show_lean=args.lean))

    if args.verify and res["status"] in ("yes", "no"):
        ok, out = verify_lean_proof(res["proof"]["lean"])
        if ok:
            print("\nLean kernel check: PASSED")
        else:
            print(f"\nLean kernel check: FAILED\n{out}", file=sys.stderr)
            return 2

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
