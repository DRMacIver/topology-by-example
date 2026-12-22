"""Read catalogue propositions and trace the signed rules used in a deduction."""
from __future__ import annotations

from dataclasses import dataclass
import json
import os
from pathlib import Path
import re

from . import REPO_ROOT
try:
    from ._query import UnitPropagator as _NATIVE_UNIT_PROP
    from ._query import parse_lean_def_bodies as _NATIVE_PARSE_DEF_BODIES
    from ._query import stat_fingerprint as _NATIVE_STAT_FP
except ImportError:
    _NATIVE_UNIT_PROP = None
    _NATIVE_PARSE_DEF_BODIES = None
    _NATIVE_STAT_FP = None
from .content import Content, Literal
from .expand_open_problems import (
    MINED_SUPPLEMENTS, synthesize_existence_prop, synthesize_space_property_prop,
)
from .open_problems import (
    DEFAULT_CATALOGUE_PATH, DEFAULT_SOLUTIONS_PATH, load_solutions,
    read_catalogue_json, read_catalogue_target_stubs_fast,
)

PROFILE_PREFIXES = tuple(module.removesuffix("s") for module in MINED_SUPPLEMENTS
                         if module.endswith("Profiles")) + ("Curated100Frontier", "RankedTriple")
CELL = re.compile(r"Partial-match space cell \(([\w-]+) / ([\w-]+)\)")
EXISTS = "∃ (X : Type) (_ : TopologicalSpace X), "


def compact(text):
    return " ".join(text.split())


_DEF_BODY_RE = re.compile(r"^def (\w+) : Prop :=\s*(.*?)(?=\n\s*\n|\Z)", re.M | re.S)
_PARSED_BODIES_CACHE: dict[tuple[str, int, int], dict[str, str]] = {}


def _parse_bodies(source: str) -> dict[str, str]:
    return {name: compact(body) for name, body in _DEF_BODY_RE.findall(source)}


def _read_bodies_cached(path: Path) -> dict[str, str]:
    st = os.stat(path)
    key = (str(path), st.st_mtime_ns, st.st_size)
    hit = _PARSED_BODIES_CACHE.get(key)
    if hit is not None:
        return hit
    bodies = _parse_bodies(path.read_text())
    if len(_PARSED_BODIES_CACHE) >= 256:
        _PARSED_BODIES_CACHE.clear()
    _PARSED_BODIES_CACHE[key] = bodies
    return bodies


def _literal_tokens(content):
    """Each property literal's generated text, and the pattern consuming one of them."""
    prop_sig = tuple((pid, prop.lean) for pid, prop in content.properties.items() if prop.lean)
    cached = content.__dict__.get("_recon_literal_tokens")
    if cached is not None and cached[0] == prop_sig:
        return cached[1]
    literals = {}
    for pid, prop in content.properties.items():
        if prop.lean:
            for sign in (True, False):
                lit = compact(synthesize_existence_prop(content, [(pid, sign)]))
                literals[lit.removeprefix(EXISTS)] = (pid, sign)
    # The ccc predicate itself contains a conjunction. Consume entire generated
    # literals instead of splitting those predicates at their internal connective.
    # Sort compound literals longest-first so greedy prefix matching is exact without compiling
    # a 500-branch regex.
    compound = tuple(sorted((k for k in literals if " ∧ " in k), key=len, reverse=True))
    token_box: list = [None]
    res = (literals, token_box, compound)
    content.__dict__["_recon_literal_tokens"] = (prop_sig, res)
    return res


def _split_with_compound(rest: str, literals: dict, compound: tuple[str, ...]) -> list | None:
    """Greedy left-to-right split of ``rest`` on ``" ∧ "`` keeping any ``compound`` literal whole."""
    out = []
    pos = 0
    n = len(rest)
    while pos < n:
        matched = None
        for c in compound:
            clen = len(c)
            if rest.startswith(c, pos):
                end = pos + clen
                if end == n or rest.startswith(" ∧ ", end):
                    matched = literals[c]
                    pos = end + 3 if end < n else n
                    break
        if matched is not None:
            out.append(matched)
            continue
        sep = rest.find(" ∧ ", pos)
        if sep < 0:
            part = rest[pos:]
            pos = n
        else:
            part = rest[pos:sep]
            pos = sep + 3
        lit = literals.get(part)
        if lit is None:
            return None
        out.append(lit)
    return out if out else None


def targets(content, problems, source, tokens=None, *, _bodies=None):
    """Match whole generated propositions, including ambient study hypotheses.

    ``tokens`` is ``_literal_tokens(content)``, for a caller that reads several sources."""
    bodies = _bodies if _bodies is not None else _parse_bodies(source)
    tok = tokens or _literal_tokens(content)
    if len(tok) == 2:
        literals, _ = tok
        compound = tuple(sorted((k for k in literals if " ∧ " in k), key=len, reverse=True))
    else:
        literals, _, compound = tok
    rows, cells, skipped = {}, {}, []
    for item in problems:
        name = item["lean_name"].split(".")[-1]
        pid, body = item["id"], bodies.get(name, "")
        if match := CELL.fullmatch(item["locator"]):
            sid, prop = match.groups()
            if sid in content.spaces and prop in content.properties and body and body == compact(
                    synthesize_space_property_prop(content, sid, prop) or ""):
                cells[pid] = (sid, prop)
                continue
        elif "RowMUA" in name or name.startswith(PROFILE_PREFIXES):
            if body.startswith(EXISTS):
                rest = body[len(EXISTS):]
                raw_parts = rest.split(" ∧ ")
                mapped = [literals.get(p) for p in raw_parts]
                if mapped and all(m is not None for m in mapped):
                    rows[pid] = mapped
                    continue
                if compound and any(c in rest for c in compound):
                    split = _split_with_compound(rest, literals, compound)
                    if split is not None:
                        rows[pid] = split
                        continue
        else:
            continue
        skipped.append(pid)
    return rows, cells, skipped


def opposite(literal: Literal) -> Literal:
    p, sign = literal
    return p, not sign


@dataclass(frozen=True)
class Rule:
    """A proposal has no evidential status until its application passes Lean."""
    source: str
    premises: tuple[Literal, ...]
    conclusion: Literal | None
    reference: str
    imports: tuple[str, ...]
    kind: str = 'signature'

    # Catalogue counterexamples quantify over Type, never all universes.
    small_only: bool = False

    @property
    def forbidden(self):
        return self.premises + (() if self.conclusion is None else (opposite(self.conclusion),))

def canonical_rules(content):
    """Avoid assumptions that would be lost on a single unguarded carrier."""
    for t in content.theorems.values():
        if t.kind == 'implication' and t.status == 'lean' and not t.axioms and not t.conditions:
            yield Rule(t.id, t.hypotheses, t.conclusion, '', (), 'canonical')


class UnitConflict(ValueError):
    """A complete forbidden clause and the proof graph immediately before the conflict."""

    def __init__(self, rule, facts):
        super().__init__(f'Contradiction via {rule.source}')
        self.rule = rule
        self.facts = facts


def propagate(rules, seed):
    """Return each signed literal's first justification, in topological order."""
    facts = dict.fromkeys(seed)
    if any(opposite(lit) in facts for lit in facts):
        raise ValueError('Contradictory seed')
    clauses = [(r, r.forbidden) for r in rules]
    while True:
        n = len(facts)
        for rule, bad in clauses:
            missing = [lit for lit in bad if lit not in facts]
            if not missing:
                raise UnitConflict(rule, facts)
            if len(missing) == 1:
                facts.setdefault(opposite(missing[0]), rule)
        if n == len(facts):
            return facts


@dataclass(frozen=True)
class Trace:
    inputs: tuple[Literal, ...]
    steps: tuple[tuple[Literal, Rule], ...]

    @property
    def modules(self):
        return tuple(sorted({module for _, rule in self.steps for module in rule.imports}))

    @property
    def dependencies(self):
        return tuple(dict.fromkeys(rule.source for _, rule in self.steps))


def trace(facts, seed, wanted):
    """Trace the first justification backwards, preserving input and deduction order."""
    used = set()
    todo = list(wanted)
    while todo:
        lit = todo.pop()
        if lit in used:
            continue
        if lit not in facts:
            raise ValueError(f'No reconstruction for {lit}')
        used.add(lit)
        if rule := facts[lit]:
            todo.extend(x for x in rule.forbidden if x != opposite(lit))
    return Trace(tuple(lit for lit in seed if lit in used),
                 tuple((lit, r) for lit, r in facts.items() if lit in used and r))


def reconstruct(content, seed, wanted, *, extra=()):
    return trace(propagate([*canonical_rules(content), *extra], seed), seed, wanted)


def failed_literal(content, seed, goal, extra):
    """Minimize the inputs for a unit-propagation conflict with the negated goal."""
    rules = [*canonical_rules(content), *extra]
    negative = opposite(goal)

    def conflict(premises):
        try:
            propagate(rules, [*premises, negative])
        except UnitConflict as err:
            return err

    core = sorted(set(seed))
    if goal in core or negative in core:
        return None
    # Discard premises outside the first conflict's dependency graph before
    # testing individual deletions on a potentially long space profile.
    initial = conflict(core)
    if initial is None:
        return None
    core = list(trace(initial.facts, core, initial.rule.forbidden).inputs)
    for premise in core.copy():
        trial = [x for x in core if x != premise]
        if conflict(trial):
            core = trial
    final = conflict(core)
    steps = trace(final.facts, core, final.rule.forbidden)
    reasons = [r for _, r in steps.steps] + [final.rule]
    deps = dict.fromkeys(r.source for r in reasons)
    modules = tuple(sorted({m for r in reasons for m in r.imports}))
    return Rule(' / '.join(deps), tuple(core), goal, '', modules, 'refutation',
                any(r.small_only for r in reasons))


def generated_targets(content, problems, directory=REPO_ROOT / "lean/TopologyByExample/OpenProblems"):
    """Read generated problems in their own modules so short names cannot collide."""
    rows, cells, skipped = {}, {}, []
    by_mod: dict[str, list] = {}
    for p in problems:
        by_mod.setdefault(p["lean_module"], []).append(p)
    paths = sorted((directory / "FrontierMined").glob("*.lean"))
    paths.extend(directory / f"{name}.lean" for name in MINED_SUPPLEMENTS)
    needed: list[tuple[Path, list]] = []
    for path in paths:
        module = ".".join(path.relative_to(directory).with_suffix("").parts)
        subset = by_mod.get(f"TopologyByExample.OpenProblems.{module}")
        if subset:
            needed.append((path, subset))
    if not needed:
        return rows, cells, skipped
    if _NATIVE_PARSE_DEF_BODIES is not None:
        to_read: list[tuple[str, tuple[str, int, int]]] = []
        for path, _ in needed:
            st = os.stat(path)
            key = (str(path), st.st_mtime_ns, st.st_size)
            if key not in _PARSED_BODIES_CACHE:
                to_read.append((str(path), key))
        if to_read:
            parsed_all = _NATIVE_PARSE_DEF_BODIES([p for p, _ in to_read])
            if len(_PARSED_BODIES_CACHE) + len(to_read) >= 256:
                _PARSED_BODIES_CACHE.clear()
            for (_, key), pairs in zip(to_read, parsed_all):
                _PARSED_BODIES_CACHE[key] = dict(pairs)
    tokens = _literal_tokens(content)
    for path, subset in needed:
        found, named, rest = targets(content, subset, "", tokens, _bodies=_read_bodies_cached(path))
        rows.update(found)
        cells.update(named)
        skipped.extend(rest)
    return rows, cells, skipped


_CATALOGUE_TARGETS_CACHE: dict[tuple, tuple] = {}


def catalogue_targets(content):
    roots = [
        str(DEFAULT_CATALOGUE_PATH),
        str(DEFAULT_SOLUTIONS_PATH),
        str(REPO_ROOT / "lean/TopologyByExample/OpenProblems/FrontierMined"),
        *(str(REPO_ROOT / "lean/TopologyByExample/OpenProblems" / f"{name}.lean") for name in MINED_SUPPLEMENTS),
    ]
    # Fast per-content memo keyed by root mtimes/sizes so repeated calls across studies on
    # the same Content object don't re-stat 7,000+ solution files 30 times.
    fast_stamp = []
    for r in roots:
        try:
            st = os.stat(r)
            fast_stamp.append((r, st.st_mtime_ns, st.st_size))
        except OSError:
            pass
    fast_key = (tuple(fast_stamp), len(content.properties), len(content.spaces))
    local_hit = content.__dict__.get("_recon_catalogue_targets")
    if local_hit is not None and local_hit[0] == fast_key:
        return local_hit[1]
    fp = None
    if _NATIVE_STAT_FP is not None:
        try:
            fp = _NATIVE_STAT_FP("recon-cat", [r for r in roots if os.path.exists(r)])
        except OSError:
            fp = None
    key = (
        fp,
        tuple(sorted((pid, prop.lean) for pid, prop in content.properties.items() if prop.lean)),
        tuple(sorted((sid, repr(sp.lean)) for sid, sp in content.spaces.items() if sp.lean)),
    ) if fp is not None else None
    if key is not None and key in _CATALOGUE_TARGETS_CACHE:
        res = _CATALOGUE_TARGETS_CACHE[key]
        content.__dict__["_recon_catalogue_targets"] = (fast_key, res)
        return res
    problems = read_catalogue_target_stubs_fast(DEFAULT_CATALOGUE_PATH)
    if problems is None:
        problems = read_catalogue_json(DEFAULT_CATALOGUE_PATH)['problems']
    rows, cells, skipped = generated_targets(content, problems)
    # Half awards (one direction consistent) leave a problem open.
    records = ({r.problem_id: r for r in load_solutions(DEFAULT_SOLUTIONS_PATH) if not r.is_half}
               if (rows or cells) else {})
    res = (rows, cells, records, skipped)
    if key is not None:
        if len(_CATALOGUE_TARGETS_CACHE) >= 8:
            _CATALOGUE_TARGETS_CACHE.clear()
        _CATALOGUE_TARGETS_CACHE[key] = res
    content.__dict__["_recon_catalogue_targets"] = (fast_key, res)
    return res


def catalogue_rows(content):
    rows, _, records, _ = catalogue_targets(content)
    return rows, {k: records[k] for k in rows if k in records}


def _solution(content, problem_id, catalogue=None):
    rows, records = catalogue or catalogue_rows(content)
    record = records.get(problem_id)
    if record is None or record.resolution != 'proved':
        raise ValueError(f'{problem_id} is not a proved single-carrier existence row')
    return rows[problem_id], record.lean_declaration


def existence_profile(content: Content, problem_id: str) -> list[Literal]:
    return _solution(content, problem_id)[0]


def _canonical_unit_propagator(content):
    """Cached native UnitPropagator + variable map for canonical_rules(content)."""
    if _NATIVE_UNIT_PROP is None:
        return None
    cached = content.__dict__.get("_recon_unit_prop")
    if cached is not None and cached[0] is content.theorems and cached[1] == len(content.theorems):
        return cached[2]
    var: dict[str, int] = {}
    clauses: list[list[int]] = []
    has_unit = False
    for r in canonical_rules(content):
        forb = r.forbidden
        if len(forb) <= 1:
            has_unit = True
        cl = []
        for p, sign in forb:
            v = var.get(p)
            if v is None:
                v = len(var) + 1
                var[p] = v
            # forbidden literal (p, sign) means clause contains opposite(p, sign)
            cl.append(-v if sign else v)
        clauses.append(cl)
    if has_unit:
        # Rare edge case with root units: fall back to exact Python propagate.
        entry = None
    else:
        entry = (_NATIVE_UNIT_PROP(clauses), var)
    content.__dict__["_recon_unit_prop"] = (content.theorems, len(content.theorems), entry)
    return entry


def can_reconstruct(content, problem_id, wanted, *, catalogue=None):
    seed, _ = _solution(content, problem_id, catalogue)
    fast = _canonical_unit_propagator(content)
    if fast is not None:
        prop, var = fast
        seed_set = set(seed)
        if any((p, not s) in seed_set for p, s in seed_set):
            raise ValueError('Contradictory seed')
        assumptions = []
        untracked = set()
        for p, s in seed_set:
            v = var.get(p)
            if v is not None:
                assumptions.append(v if s else -v)
            else:
                untracked.add((p, s))
        ok, derived = prop.propagate(assumptions)
        if not ok:
            # Raise exact UnitConflict via reference propagate.
            return set(wanted) <= propagate(canonical_rules(content), seed).keys()
        derived_set = set(derived)
        for p, s in wanted:
            v = var.get(p)
            if v is None:
                if (p, s) not in untracked:
                    return False
            else:
                if (v if s else -v) not in derived_set:
                    return False
        return True
    return set(wanted) <= propagate(canonical_rules(content), seed).keys()


_SOLUTION_MODULE_CACHE: dict[str, set[str]] | None = None


def solution_module(declaration):
    """Resolve nested namespaces without assuming the solution filename is its ID."""
    global _SOLUTION_MODULE_CACHE
    parts = declaration.split('.')
    for end in range(len(parts) - 1, 3, -1):
        path = REPO_ROOT / 'lean' / Path(*parts[:end]).with_suffix('.lean')
        if path.is_file():
            return '.'.join(parts[:end])
    if _SOLUTION_MODULE_CACHE is None:
        from .lean_index import DEFAULT_CACHE, LeanIndex
        cache: dict[str, set[str]] = {}
        for d in LeanIndex.build(cache_path=DEFAULT_CACHE).declarations:
            cache.setdefault(d.name, set()).add(d.module)
        _SOLUTION_MODULE_CACHE = cache
    matches = _SOLUTION_MODULE_CACHE.get(declaration, set())
    if len(matches) != 1:
        raise ValueError(f'Cannot resolve solution module for {declaration}')
    return next(iter(matches))
