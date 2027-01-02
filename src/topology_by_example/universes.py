"""Properties of universes of set theory: which combinations the rules allow and the models realise.

    uv run python -m topology_by_example.universes count                  # allowed combinations
    uv run python -m topology_by_example.universes count --level lean --assume 'S2, ~P2'
    uv run python -m topology_by_example.universes coverage               # the exact combinations, all realised?
    uv run python -m topology_by_example.universes matrix [--csv]         # one question per profile and property
    uv run python -m topology_by_example.universes matrix --full [--csv]  # all signs witnessed in a single model
    uv run python -m topology_by_example.universes matrix --summary [--csv]  # counts by property
    uv run python -m topology_by_example.universes basis [--further]      # clauses with no auxiliary principles
    uv run python -m topology_by_example.universes table                  # the library's forcing models
    uv run python -m topology_by_example.universes models|remaining|undecided|targets|unproved|definitions
    uv run python -m topology_by_example.universes implications [--csv|--triples|--triple-table|--triple-gaps]
    uv run python -m topology_by_example.universes pairs [--assume GCH] [--signed] [--csv]  # among the fourteen
    uv run python -m topology_by_example.universes functions [--joint lean]
    uv run python -m topology_by_example.universes check                  # the classification against the ledger

The variables are the coded properties of ``notes/forcing/universe-properties.yaml`` and the
principles of ``universe-principles.yaml``. The rules of these files, of
``universe-principles/values-*.yaml`` and of ``universe-theorems.yaml`` are clauses. Nothing here
lists the allowed combinations: numbers come from the exact projected model counter
(:mod:`.modelcount`) and single questions from a SAT solver, so the cost grows with the rules and
the recorded models, not with the number of combinations.

``--level`` chooses the evidence. ``lean`` uses only the implications with a named Lean theorem, and
counts a combination as realised only if one theorem gives one model with all of it. ``ordinary``
adds short consequences and published theorems, ``checked`` the drafts that a second reader has
confirmed, and ``paper`` the other drafts. The default for commands accepting ``--level`` is ``paper``,
except for ``table``, which defaults to ``ordinary``. The matrix, pairs and basis use Lean evidence.

The thirteen *exact* properties are those equivalent to a statement about cardinals or trees. Each
realised combination of them names its theorem in ``universe-combinations.yaml``;
``python -m topology_by_example.catalogue universe-profiles`` has the kernel confirm that the
theorem realises that combination. The ``universe-rules`` section checks the actual hypotheses,
signs and conclusion of each implication. The ``universe-joint`` section checks each simultaneous
model statement, including every specialisation of a parametrised family.
"""

from __future__ import annotations

import argparse
import csv
import sys
from collections import Counter
from collections.abc import Callable, Iterable, Iterator, Mapping, Sequence
from dataclasses import dataclass, field
from functools import cached_property
from itertools import combinations, product
from typing import Any, NamedTuple

from pysat.solvers import Solver

from . import REPO_ROOT
from .modelcount import count_models
from .yaml_load import safe_load_yaml

NOTES = REPO_ROOT / "notes" / "forcing"
SOLUTIONS = REPO_ROOT / "data" / "open-problems" / "solutions"
LEVELS = ("lean", "ordinary", "checked", "paper")
RELATIONS = ("equivalent", "negation", "related")

Literal = tuple[str, bool]
#: a disjunction of literals
Clause = frozenset[Literal]
#: a conjunction of literals
Pattern = tuple[Literal, ...]
Values = dict[str, bool]


def literal(text: str) -> Literal:
    text = text.strip()
    return text.removeprefix("~"), not text.startswith("~")


def show(literals: Iterable[Literal]) -> str:
    return ", ".join(name if value else "~" + name for name, value in literals)


def negate(pattern: Iterable[Literal]) -> Clause:
    return frozenset((name, not value) for name, value in pattern)


def implication(clause: Clause) -> str:
    """Write a clause as an implication with one conclusion."""
    *premises, last = sorted(clause, key=lambda item: (item[1], item[0]))
    return f"{show((name, not value) for name, value in premises)} => {show([last])}"


def level(item: Mapping[str, Any]) -> int:
    """How well an entry is established, as an index into :data:`LEVELS`."""
    return LEVELS.index("checked" if item["kind"] == "paper" and item.get("checked") else item["kind"])


# --- the tables -------------------------------------------------------------------------------


@dataclass(frozen=True)
class Tables:
    """The contents of the YAML files, with the lists of the values files joined on."""

    classes: list[dict]
    #: implications with the Lean theorem which proves them
    theorems: list[dict] = field(default_factory=list)
    #: the other lists of implications, each with its evidence as ``kind``
    rules: list[dict] = field(default_factory=list)
    principles: list[dict] = field(default_factory=list)
    aliases: dict[str, str] = field(default_factory=dict)
    bundles: dict[str, str] = field(default_factory=dict)
    recorded: list[dict] = field(default_factory=list)
    variants: list[dict] = field(default_factory=list)
    joint: list[dict] = field(default_factory=list)
    statements: dict[str, str] = field(default_factory=dict)
    interpretations: dict[str, dict] = field(default_factory=dict)
    projections: dict[str, str] = field(default_factory=dict)
    open: list[dict] = field(default_factory=list)
    #: ledger entries not yet put in a class
    unclassified: list[dict] = field(default_factory=list)
    #: the cells, rows and realised combinations of the exact properties
    combinations: dict[str, Any] = field(default_factory=dict)
    #: the library's registered forcing models: number -> axiom -> ``T``, ``F`` or ``?``
    library: dict[str, Mapping[str, str]] = field(default_factory=dict)
    library_assumptions: dict[str, str] = field(default_factory=dict)

    def predicate(self, lit: Literal) -> Literal:
        """Return a signed model predicate, respecting one-way interpretations."""
        code, value = lit
        key = f"~{code}" if f"~{code}" in self.interpretations else code
        entry = self.interpretations[key]
        positive = value == (key == code)
        if not positive and entry.get("forward"):
            raise ValueError(f"one-way interpretation of {key} cannot witness {show([lit])}")
        predicate = entry["predicate"]
        if not predicate.startswith("TopologyByExample."):
            predicate = f"TopologyByExample.Forcing.{predicate}"
        return predicate, positive

    def realised(self) -> Iterator[tuple[dict, Values]]:
        """Each listed combination of the exact properties, with enough values to determine it."""
        exact = {item["code"] for item in self.classes if item["tier"] == "exact"}

        def checked(item: dict, values: Values) -> tuple[dict, Values]:
            # The kernel checks only the exact fields in a profile. Further signs must
            # come from a joint theorem about a single witness of the profile.
            if extra := sorted(values.keys() - exact):
                raise ValueError(f"non-exact properties in profile {item.get('lean')}: {', '.join(extra)}")
            if not all(isinstance(value, bool) for value in values.values()):
                raise ValueError(f"non-Boolean value in profile {item.get('lean')}")
            return item, values

        for item in self.combinations.get("special", []):
            yield checked(item, item["values"])
        for item in self.combinations.get("realised", []):
            yield checked(item, self.cell(item["cell"], item["row"], item["souslin"]))

    def cell(self, cell: str, row: str, souslin: bool) -> Values:
        """In every cell CH and MA(aleph_1) fail and t = aleph_1."""
        if not isinstance(souslin, bool):
            raise ValueError(f"non-Boolean Souslin flag for {cell}/{row}")
        base = {"BN": False, "Co": False, "C": False, "O": not souslin}
        return base | self.combinations["cells"][cell] | self.combinations["rows"][row]


def joint_instances(proved: Mapping[str, Any], combinations: Mapping[str, Any]) -> Iterator[dict]:
    """Apply each family at its listed cells and switches, keeping the theorem arguments."""
    for record in proved["joint"]:
        if "profiles" not in record:
            yield record
            continue
        fields = {k: v for k, v in record.items() if k != "profiles"}
        for profile in record["profiles"]:
            yield fields | {"profile": profile}
    profiles = {(m["cell"], m["row"], m["souslin"]): m["lean"].split(".")[-1]
                for m in combinations["realised"]}
    for family in proved["families"]:
        for case in family["cases"]:
            for row, tree in product(family["rows"], family["trees"]):
                profile = profiles[case["cell"], row, tree]
                args = {"power": str(row == "power").lower(), "tree": str(tree).lower()}
                yield dict(theorem=case["theorem"], profile=profile, also=case["also"],
                           args=[args.get(arg, arg) for arg in family["args"]])


def load_tables() -> Tables:
    from .forcing_discovery import FORCING_MODELS

    def read(name: str) -> dict[str, Any]:
        return safe_load_yaml((NOTES / name).read_text(encoding="utf-8"))

    properties, extra, proved = map(read, ("universe-properties.yaml", "universe-principles.yaml",
                                           "universe-theorems.yaml"))
    # The values recorded beside the classification all rest on ordinary arguments.
    lists = {
        "rules": properties["rules"] + extra["rules"],
        "principles": extra["principles"],
        "recorded": [item | {"kind": "ordinary"} for item in properties["recorded"]] + extra["recorded"],
        "variants": extra["variants"],
    }
    for path in sorted((NOTES / "universe-principles").glob("values-*.yaml")):
        found = safe_load_yaml(path.read_text(encoding="utf-8"))
        for part, items in lists.items():
            items += found.get(part) or []
    # A manuscript may describe a principle again under the same code. The first entry stands.
    lists["principles"] = list({item["code"]: item for item in reversed(lists["principles"])}.values())[::-1]
    combinations = read("universe-combinations.yaml")
    return Tables(
        classes=properties["classes"],
        unclassified=properties["unclassified"],
        theorems=proved["rules"],
        joint=list(joint_instances(proved, combinations)),
        statements=proved["statements"],
        interpretations=proved["interpretations"],
        projections=proved["projections"],
        aliases=extra["aliases"],
        bundles=extra["bundles"],
        open=extra["open"],
        combinations=combinations,
        library={model.number: model.values for model in FORCING_MODELS},
        library_assumptions={model.number: model.large_cardinal_assumption
                             for model in FORCING_MODELS if model.large_cardinal_assumption},
        **lists,
    )


# --- the clauses and the models ---------------------------------------------------------------


class Universe:
    """The clauses at one level of evidence, and the models recorded there."""

    def __init__(self, name: str = "paper", tables: Tables | None = None):
        self.tables = load_tables() if tables is None else tables
        self.level = LEVELS.index(name)
        coded = [item for item in self.tables.classes if "code" in item]
        self.exact = [item["code"] for item in coded if item["tier"] == "exact"]
        self.properties = [item["code"] for item in coded]
        self.names = self.properties + [item["code"] for item in self.tables.principles]
        self.index = {name: number for number, name in enumerate(self.names, 1)}
        if len(self.index) != len(self.names):
            raise ValueError("a code is used twice")

    def levels(self) -> Iterator[tuple[str, Universe]]:
        """The same tables at each level of evidence up to this one."""
        for name in LEVELS[: self.level]:
            yield name, Universe(name, self.tables)
        yield LEVELS[self.level], self

    def literals(self, text: str) -> list[Literal]:
        """Read a conjunction, replacing names of hypotheses by codes."""
        result = []
        for word in text.split(","):
            name, value = literal(word)
            if name in self.tables.bundles:
                if not value:
                    raise ValueError(f"{name} is a conjunction and cannot be negated")
                result += self.literals(self.tables.bundles[name])
                continue
            code, sign = literal(self.tables.aliases.get(name, name))
            if code not in self.index:
                raise ValueError(f"unknown property {name}")
            result.append((code, value is sign))
        return result

    def rule(self, text: str) -> Iterator[Clause]:
        """The clauses of an implication, without tautologies."""
        left, right = text.split("=>")
        negated = negate(self.literals(left))
        for conclusion in self.literals(right):
            clause = negated | {conclusion}
            if not any((name, not value) in clause for name, value in clause):
                yield clause

    @cached_property
    def clauses(self) -> set[Clause]:
        """The implications with a named Lean theorem and, above that level, the others."""
        items = self.tables.theorems + [
            item for item in self.tables.rules if self.level and level(item) <= self.level
        ]
        return {clause for item in items for clause in self.rule(item["rule"])}

    @cached_property
    def theorem_names(self) -> dict[Clause, str]:
        """One checked Lean statement for each named rule."""
        sources: dict[Clause, str] = {}
        for item in self.tables.theorems:
            for clause in self.rule(item["rule"]):
                sources.setdefault(clause, item["theorem"])
        return sources

    def number(self, item: Literal) -> int:
        return self.index[item[0]] * (1 if item[1] else -1)

    @cached_property
    def cnf(self) -> list[tuple[int, ...]]:
        return sorted(tuple(sorted(map(self.number, clause))) for clause in self.clauses)

    def count(self, assumed: Iterable[Literal] = (), names: Iterable[str] | None = None,
              also: Iterable[Clause] = ()) -> int:
        """The number of allowed assignments to ``names``, by default to every variable.

        They must have an extension with the ``assumed`` values and the further clauses ``also``."""
        clauses = [(self.number(item),) for item in assumed]
        clauses += [tuple(map(self.number, clause)) for clause in also]
        project = None if names is None else [self.index[name] for name in names]
        return count_models(self.cnf + clauses, len(self.names), project)[0]

    def paired(self, shared: Iterable[str]) -> tuple[list[tuple[int, ...]], Callable[[str], int]]:
        """Clauses for two assignments which agree on ``shared``, and the second one's variables."""
        same, size = set(shared), len(self.names)

        def other(name: str) -> int:
            return self.index[name] + (0 if name in same else size)

        second = [0, *map(other, self.names)]
        copy = [tuple(second[abs(n)] * (1 if n > 0 else -1) for n in clause) for clause in self.cnf]
        return self.cnf + copy, other

    def undetermined(self, name: str) -> int:
        """The number of exact combinations which allow both values of ``name``."""
        clauses, other = self.paired(self.exact)
        both = [(self.index[name],), (-other(name),)]
        return count_models(clauses + both, 2 * len(self.names), [self.index[p] for p in self.exact])[0]

    @cached_property
    def solver(self) -> Solver:
        solver = Solver(name="g4", bootstrap_with=self.cnf)
        # So that every variable has a value in the solver's models.
        solver.append_formula([[n, -n] for n in self.index.values()])
        return solver

    def allows(self, pattern: Iterable[Literal]) -> bool:
        """Whether some assignment obeying the clauses has all these values."""
        return self.solver.solve(assumptions=list(map(self.number, pattern)))

    def close(self, known: Mapping[str, bool]) -> Values:
        """Every value which the clauses force, or ``ValueError`` if they conflict."""
        assumed = list(map(self.number, known.items()))
        if not self.solver.solve(assumptions=assumed):
            raise ValueError(f"the values {show(known.items())} contradict the rules")
        # A forced value holds in every solution, so each new solution shortens the list.
        possible = {n for n in self.solver.get_model() if self.names[abs(n) - 1] not in known}
        result = dict(known)
        while possible:
            n = min(possible, key=abs)
            if self.solver.solve(assumptions=[*assumed, -n]):
                possible.intersection_update(self.solver.get_model())
            else:
                possible.remove(n)
                assumed.append(n)
                result[self.names[abs(n) - 1]] = n > 0
        return result

    def assignment(self, known: Mapping[str, bool]) -> Values:
        """The one allowed combination of the exact properties with the ``known`` values."""
        closed = self.close(known)
        if missing := [name for name in self.exact if name not in closed]:
            raise ValueError(f"{show(known.items())} leaves {', '.join(missing)} open")
        return {name: closed[name] for name in self.exact}

    @cached_property
    def profiles(self) -> dict[str, Values]:
        """The values which a single theorem or argument gives for one model."""
        found: dict[str, Values] = {}

        def add(key: str, values: Values) -> None:
            if key in found:
                raise ValueError(f"two models are called {key}")
            found[key] = values

        for number, values in self.tables.library.items():
            known = [(axiom, value == "T") for axiom, value in values.items() if value != "?"]
            add(number, dict(
                item for axiom, value in known
                if axiom in self.tables.aliases or (value and axiom in self.tables.bundles)
                for item in self.literals(show([(axiom, value)]))
            ))
        profiles = set()
        for item, values in self.tables.realised():
            if "lean" in item:
                key = item["lean"].rsplit(".", 1)[-1]
                profiles.add(key)
                add(key, dict(values))
        for item in self.tables.variants:
            if level(item) <= self.level:
                add(item["id"], dict(self.literals(item["values"])))
        for item in self.tables.joint:
            # A partial statement can give principles without fixing a whole profile.
            if "profile" in item and item["profile"] not in profiles:
                raise ValueError(f"{joint_label(item)} needs a named exact profile")
            if not isinstance(item.get("supercompact", False), bool):
                raise ValueError(f"non-Boolean supercompact flag for {joint_label(item)}")
            values = dict(found[item["profile"]]) if "profile" in item else {}
            for code, sign in self.literals(item["also"]):
                if self.tables.interpretations:
                    self.tables.predicate((code, sign))
                if values.setdefault(code, sign) != sign:
                    raise ValueError(f"{joint_label(item)} reverses {code}")
            add(joint_label(item), values)
        return found

    @cached_property
    def models(self) -> dict[str, Values]:
        """The values known in each model, closed under the rules.

        Several theorems may contribute to one entry. Below the level ``ordinary`` they need not
        speak of the same model, so ``realised`` does not use this.
        """
        found = {key: dict(values) for key, values in self.profiles.items()}
        for item in self.tables.recorded:
            if level(item) > self.level:
                continue
            [(name, sign)] = self.literals(item["property"])
            for word, value in (("holds", sign), ("fails", not sign)):
                for key in map(str, item.get(word, [])):
                    if key not in found:
                        raise ValueError(f"unknown model {key}")
                    if found[key].setdefault(name, value) is not value:
                        raise ValueError(f"model {key} disagrees on {name}")
        return self.closed(found)

    def closed(self, found: Mapping[str, Values]) -> dict[str, Values]:
        result = {}
        for key, values in found.items():
            try:
                result[key] = self.close(values)
            except ValueError as error:
                raise ValueError(f"model {key}: {error}") from None
        return result

    @cached_property
    def large_cardinals(self) -> dict[str, str]:
        """Ground hypotheses for the individual constructions, including informal ones."""
        assumptions = dict(self.tables.library_assumptions)
        for item in self.tables.variants:
            if level(item) <= self.level and "large_cardinal" in item:
                value = item["large_cardinal"]
                if not isinstance(value, str) or not value.strip():
                    raise ValueError(f"invalid large cardinal for {item['id']}")
                assumptions[item["id"]] = value
        for item in self.tables.joint:
            if item.get("supercompact"):
                assumptions[joint_label(item)] = "supercompact cardinal"
        return assumptions

    @cached_property
    def realised(self) -> dict[str, Values]:
        """Use only claims sent to the kernel for Lean witnesses.

        The numbered library models and the manuscripts' summaries can help
        find a proof. Even a summary labelled 'lean' needs its own joint
        statement before it can supply a witness at this level.
        """
        if self.level:
            models = self.models
        else:
            keys = [item["lean"].rsplit(".", 1)[-1] for item, _ in self.tables.realised() if "lean" in item]
            keys.extend(map(joint_label, self.tables.joint))
            models = self.closed({k: self.profiles[k] for k in keys})
        # Prefer an unconditional witness at the same level of evidence.
        return {key: models[key] for key in sorted(models, key=lambda k: k in self.large_cardinals)}

    @cached_property
    def _labels(self) -> tuple[str, ...]:
        return tuple(self.realised)

    @cached_property
    def seen(self) -> dict[Literal, int]:
        """For each literal, the realised models with that value, one bit for each."""
        result = {(name, value): 0 for name in self.names for value in (False, True)}
        for number, values in enumerate(self.realised.values()):
            for item in values.items():
                result[item] |= 1 << number
        return result

    def witnesses(self, pattern: Iterable[Literal]) -> int:
        """The models with all these values. An unknown value never counts."""
        common = (1 << len(self.realised)) - 1
        for item in pattern:
            common &= self.seen[item]
        return common

    def witness(self, pattern: Iterable[Literal]) -> str | None:
        """The first model with all these values."""
        common = self.witnesses(pattern)
        return self._labels[(common & -common).bit_length() - 1] if common else None

    def exclusion(self, pattern: Pattern) -> tuple[Clause, ...]:
        """A deletion-minimal set of clauses excluding the pattern."""
        clauses = sorted(self.clauses, key=lambda c: (len(c), sorted(c)))
        first = len(self.names) + 1
        with Solver(name="g4") as solver:
            for switch, clause in enumerate(clauses, first):
                solver.add_clause([-switch, *sorted(map(self.number, clause))])
            for item in pattern:
                solver.add_clause([self.number(item)])
            if solver.solve(assumptions=list(range(first, first + len(clauses)))):
                raise ValueError(f"no exclusion for {show(pattern)}")
            core = sorted(solver.get_core() or [])
            for switch in core.copy():
                trial = [n for n in core if n != switch]
                if not solver.solve(assumptions=trial):
                    core = trial
        return tuple(clauses[n - first] for n in core)

    def core(self, pattern: Pattern) -> str:
        """A deletion-minimal set of rules excluding the pattern, in the table's notation."""
        return " | ".join(map(implication, self.exclusion(pattern)))


# --- checks of the tables ---------------------------------------------------------------------


def mislabelled(tables: Tables) -> list[str]:
    """Rules whose ``kind`` disagrees with the named theorems.

    A rule is proved in Lean if and only if it follows from the rules of ``universe-theorems.yaml``."""
    lean = Universe("lean", tables)
    return [
        f"{item['rule']} is labelled {item['kind']}, but the named theorems {'' if proved else 'do not '}prove it"
        for item in tables.rules
        for proved in [not any(lean.allows(negate(clause)) for clause in lean.rule(item["rule"]))]
        if proved is not (item["kind"] == "lean")
    ]


def ledger() -> set[str]:
    """The open problems with a consistency result on some side and no decision in ZFC.

    An entry merged into another by an equivalence shares the results of that entry."""
    states: dict[str, tuple[bool, bool, str | None]] = {}
    for path in SOLUTIONS.glob("TBE-OP-*.yaml"):
        record = safe_load_yaml(path.read_text(encoding="utf-8"))
        sided = decided = False
        target = None
        for award in record.get("awards") or [record]:
            if award.get("resolution") == "equivalent":
                target = award["equivalent_to"]
            elif award.get("resolution") == "independent" or award.get("side") in ("consistent", "consistent_not"):
                sided = True
            else:
                decided = True
        states[path.stem] = sided, decided, target

    def survivor(name: str) -> str:
        while name in states and (target := states[name][2]):
            name = target
        return name

    result = set()
    for name, (sided, decided, target) in states.items():
        final = states.get(survivor(name), (False, False, None))
        if not decided and not final[1] and (sided or (target and final[0])):
            result.add(name)
    return result


def classification(tables: Tables, expected: set[str]) -> tuple[list[str], list[str]]:
    """Compare the classes and the list of entries still to be classified with the ledger.

    Return the errors, and a summary with one line for each dated part of that list."""
    place: dict[str, str] = {}
    errors, waiting = [], []

    def put(numbers: Any, where: str) -> list[str]:
        names = [f"TBE-OP-{number}" for number in str(numbers).split()]
        for name in names:
            if name in place:
                errors.append(f"{name} is in both {place[name]} and {where}")
            place[name] = where
        return names

    for item in tables.classes:
        for relation in RELATIONS:
            put(item.get(relation, ""), item["id"])
    classified = len(place)
    for item in tables.unclassified:
        names = put(item["entries"], f"the unclassified entries of {item['date']}")
        waiting.append(f"{len(names)} entries of {item['date']} wait for a class: {' '.join(names)}")
    errors += [f"{name} is missing" for name in sorted(expected - place.keys())]
    errors += [f"{name} is no longer covered ({place[name]})" for name in sorted(place.keys() - expected)]
    return errors, [f"{classified} entries in {len(tables.classes)} classes", *waiting]


def coverage(tables: Tables) -> list[str]:
    """Check the listed combinations of the exact properties and report how many are realised.

    The cells and the special entries must describe every allowed combination exactly once, each
    realised one must name a theorem or link an argument, and each model of the library must belong
    to a combination which agrees with its known values."""
    lean, listed = Universe("lean", tables), tables.combinations

    def point(values: Values) -> frozenset[Literal]:
        return frozenset(lean.assignment(values).items())

    grid = {key: point(tables.cell(*key)) for key in product(listed["cells"], listed["rows"], (True, False))}
    every = [*grid.values(), *(point(item["values"]) for item in listed["special"])]
    allowed = lean.count(names=lean.exact)
    # The points are allowed, so if they differ they are all of them exactly when the numbers agree.
    if len(set(every)) != len(every) or len(every) != allowed:
        raise ValueError("the cells do not list every allowed assignment exactly once")

    done: dict[frozenset[Literal], list[str]] = {}
    theorems, informal = set(), 0
    for item, values in tables.realised():
        key = point(values)
        if key in done:
            raise ValueError(f"{show(values.items())} is listed twice")
        done[key] = list(map(str, item["by"]))
        if "lean" in item:
            if item["lean"] in theorems:
                raise ValueError(f"{item['lean']} is listed twice")
            theorems.add(item["lean"])
        elif (argument := item.get("argument")) and (NOTES / argument).is_file():
            informal += 1
        else:
            raise ValueError(f"{item['by']} has neither a Lean theorem nor an argument")

    models = Universe("paper", tables).models
    for key, sources in done.items():
        for source in tables.library.keys() & set(sources):
            for name, value in key:
                if models[source].get(name, value) is not value:
                    raise ValueError(f"model {source} disagrees at {name}")
    if missing := tables.library.keys() - {source for sources in done.values() for source in sources}:
        raise ValueError(f"models without an assignment: {sorted(missing)}")

    result = [f"{len(done)} of {allowed} allowed assignments are listed as realised",
              f"{len(theorems)} are proved in Lean, {informal} rest on informal arguments only"]
    for cell in listed["cells"]:
        keys = [key for key in grid if key[0] == cell]
        left = [f"{row}/{'tree' if souslin else 'no tree'}" for _, row, souslin in keys
                if grid[cell, row, souslin] not in done]
        result.append(f"cell {cell}: {len(keys) - len(left)} of {len(keys)}, left {', '.join(left) or 'none'}")
    return result


def lean_profiles(lean: Universe) -> Iterator[tuple[str, str]]:
    """The theorem name and its complete Boolean record, in structure field order."""
    fields = {item["code"]: item["field"] for item in lean.tables.classes if item["tier"] == "exact"}
    for item, values in lean.tables.realised():
        if "lean" in item:
            profile = ", ".join(f"{fields[name]} := {str(value).lower()}"
                                for name, value in lean.assignment(values).items())
            yield item["lean"], f"{{ {profile} }}"


def profile_claims(_content: Any = None) -> Iterator[dict]:
    """For :mod:`.catalogue`: each theorem named in ``universe-combinations.yaml`` realises its combination."""
    from .catalogue import claim

    for name, profile in lean_profiles(Universe("lean")):
        yield claim(name, [], f"TopologyByExample.Forcing.UniverseProfile.Realised {profile}", name)


def statement(lean: Universe, lit: Literal):
    """The ordinary proposition corresponding to a signed code."""
    from .catalogue import sign

    code, value = lit
    namespace = "UniverseProperty" if code in lean.properties else "UniversePrinciple"
    term = lean.tables.statements.get(code, f"TopologyByExample.{namespace}.{code}")
    return sign(value, term)


def rule_claims(_content: Any = None) -> Iterator[dict]:
    """Check the full signed implication in the order in which its hypotheses are listed."""
    from .catalogue import chain, claim

    lean = Universe("lean")
    for item in lean.tables.theorems:
        left, right = item["rule"].split("=>")
        conclusion, = lean.literals(right)
        hypotheses = [statement(lean, p) for p in lean.literals(left)]
        goal = chain("implies", hypotheses, statement(lean, conclusion))
        yield claim(item["rule"], [], goal, item["theorem"])


def in_model(lean: Universe, lit: Literal, carrier: str) -> str:
    """Interpret a signed code. A sufficient condition cannot witness its negation."""
    predicate, positive = lean.tables.predicate(lit)
    return f"{'' if positive else '¬ '}{predicate} {carrier}"


def interpretation_claims(_content: Any = None) -> Iterator[dict]:
    """Read all internal predicates in the universe of sets and verify the field order."""
    from .catalogue import chain, claim

    lean = Universe("lean")
    univ = "(Set.univ : Set ZFSet.{0})"
    profile = "TopologyByExample.Forcing.UniverseProfile"
    fields = [
        ["iff", f"v.{item['field']} = true", statement(lean, (item["code"], True))]
        for item in lean.tables.classes if item["tier"] == "exact"
    ]
    yield claim("profile", [f"(v : {profile})"], ["iff", f"{profile}.Holds v {univ}", chain("and", fields)],
                "TopologyByExample.UniverseProperty.holds_univ_iff v")
    # The direct translations coexist with sufficient hypotheses for one sign.
    # Check uniformity at an arbitrary universe level, then bind each sentence
    # to its catalogue reading via its interpretation in every model at level 0.
    forcing = "TopologyByExample.Forcing"
    for code in studied(lean, further=True):
        predicate = f"{forcing}.Internal.{code}"
        ambient = statement(lean, (code, True))
        yield claim(f"sentence {code}", [], f"{forcing}.HasSentenceZF.{{u}} {predicate}",
                    f"{predicate}.exists_sentence_zf")
        yield claim(f"internal {code}", [], f"{forcing}.Interpretation {predicate} {ambient}",
                    f"{predicate}.interpretation")
    for key, entry in lean.tables.interpretations.items():
        lit = literal(key)
        kind = "implies" if entry.get("forward") else "iff"
        yield claim(key, [], [kind, in_model(lean, lit, univ), statement(lean, lit)], entry["proof"])


def joint_label(item: Mapping[str, Any]) -> str:
    """The unique key shared by the row index and the kernel check."""
    return item["theorem"] + (f" ({item['profile']})" if "profile" in item else "")


def joint_claims(_content: Any = None) -> Iterator[dict]:
    """Check the named joint instances with their extra conclusions in the *same* CTM."""
    from .catalogue import claim

    root = "TopologyByExample.Forcing"
    lean = Universe("lean")
    records = {name.split(".")[-1]: record for name, record in lean_profiles(lean)}
    rows = {i["lean"].split(".")[-1]: lean.assignment(v) for i, v in lean.tables.realised()}
    for item in lean.tables.joint:
        parts = []
        row = {}
        if "profile" in item:
            profile = item["profile"]
            parts.append(f"{root}.UniverseProfile.Holds {records[profile]} N.carrier")
            row = rows[profile]
        parts.extend(in_model(lean, lit, "N.carrier") for lit in lean.literals(item["also"]))
        target = f"∃ N : {root}.CTM.{{u}}, " + " ∧ ".join(parts)
        args = [str(row[arg]).lower() if arg in row else arg for arg in item.get("args", [])]
        variables = []
        if item.get("supercompact"):
            variables = [f"(M : {root}.CTM.{{u}}) (κ : ZFSet.{{u}}) (h : {root}.IsSupercompactIn M.carrier κ)"]
            args.extend(["M", "h"])
        proof = " ".join([item["theorem"], *args])
        if "project" in item:
            projection = lean.tables.projections[item["project"]]
            proof = f"({proof}).imp ({projection})"
        yield claim(joint_label(item), variables, target, proof)


# --- signed implications between the properties -----------------------------------------------


class Finding(NamedTuple):
    status: str
    level: str = ""
    evidence: str = ""
    large_cardinal: str = ""


class Triple(NamedTuple):
    pattern: Pattern
    count: int
    witness: Finding
    pairs: tuple[Finding, ...]


def patterns(names: Iterable[str], size: int) -> Iterator[Pattern]:
    """Each conjunction describes the counterexample to a clause."""
    for group in combinations(names, size):
        for signs in product((True, False), repeat=size):
            yield tuple(zip(group, signs, strict=True))


def studied(universe: Universe, further: bool) -> list[str]:
    return [p for p in universe.properties if not further or p not in universe.exact]


def audit(
    universe: Universe, *, triples: bool = False, further: bool = False,
) -> tuple[dict[Pattern, Finding], dict[Pattern, Finding]]:
    """Classify pairs, optionally also finding every minimal exclusion of width three.

    SAT supplies exclusions only. Each witness must have both values after closing
    one profile. A possible completion of a partial profile supplies no evidence.
    """
    names = studied(universe, further)
    pairs = dict.fromkeys(patterns(names, 2), Finding("undetermined"))
    threes = {}
    for name, current in universe.levels():
        for pattern, finding in pairs.items():
            if finding.status != "undetermined":
                continue
            if not current.allows(pattern):
                pairs[pattern] = Finding("implied", name, current.core(pattern))
            elif key := current.witness(pattern):
                pairs[pattern] = Finding("refuted", name, key, current.large_cardinals.get(key, ""))
        if triples:
            for pattern in patterns(names, 3):
                if pattern in threes or any(pairs[p].status == "implied" for p in combinations(pattern, 2)):
                    continue
                if not current.allows(pattern):
                    threes[pattern] = Finding("implied", name, current.core(pattern))
    # A later rule can make an earlier exclusion redundant.
    minimal = {
        t: f for t, f in threes.items()
        if all(pairs[p].status != "implied" for p in combinations(t, 2))
    }
    return pairs, minimal


def pattern_counts(universe: Universe, names: Sequence[str], size: int) -> dict[Pattern, int]:
    """The allowed assignments to all the properties with each signed pattern of at most ``size`` values.

    Only the positive patterns are counted. The others follow by inclusion and exclusion."""
    positive = {
        frozenset(group): universe.count(((name, True) for name in group), universe.properties)
        for k in range(size + 1) for group in combinations(names, k)
    }
    result = {}
    for k in range(size + 1):
        for pattern in patterns(names, k):
            true = frozenset(name for name, value in pattern if value)
            false = [name for name, value in pattern if not value]
            result[pattern] = sum(
                (-1) ** j * positive[true.union(group)]
                for j in range(len(false) + 1) for group in combinations(false, j)
            )
    return result


def triple_table(universe: Universe, *, further: bool = False) -> list[Triple]:
    """Count completions separately from finding witnesses in individual model records."""
    names = studied(universe, further)
    counts = pattern_counts(universe, names, 3)
    found: dict[Pattern, Finding] = {}
    for name, current in universe.levels():
        for size in (2, 3):
            for pattern in patterns(names, size):
                if pattern not in found and (key := current.witness(pattern)):
                    found[pattern] = Finding("witnessed", name, key, current.large_cardinals.get(key, ""))

    def classify(pattern: Pattern) -> Finding:
        if counts[pattern]:
            return found.get(pattern, Finding("undetermined"))
        if pattern in found:
            raise ValueError(f"witness contradicts later rules for {show(pattern)}")
        return Finding("excluded")

    result = [Triple(p, counts[p], classify(p), tuple(map(classify, combinations(p, 2)))) for p in patterns(names, 3)]
    return sorted(result, key=lambda t: -t.count)


def write_pairs(pairs: Mapping[Pattern, Finding]) -> None:
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["premise", "conclusion", "status", "level", "rules_or_model", "large_cardinal"])
    for (a, b), finding in pairs.items():
        for premise, (name, value) in ((a, b), (b, a)):
            writer.writerow([show([premise]), show([(name, not value)]), finding.status,
                             finding.level, finding.evidence, finding.large_cardinal])


def write_triples(table: Iterable[Triple], *, gaps: bool = False) -> None:
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["a", "b", "c", "assignments", "status", "level", "model",
                     "ab", "ab_model", "ac", "ac_model", "bc", "bc_model",
                     "large_cardinal", "ab_large_cardinal", "ac_large_cardinal", "bc_large_cardinal"])
    for pattern, number, finding, pairs in table:
        if gaps and finding.status != "undetermined":
            continue
        writer.writerow([*(show([item]) for item in pattern), number, finding.status, finding.level,
                         finding.evidence, *(v for pair in pairs for v in (pair.level or pair.status, pair.evidence)),
                         finding.large_cardinal, *(pair.large_cardinal for pair in pairs)])


# --- Boolean equations between the properties -------------------------------------------------


class Equation(NamedTuple):
    """``output`` as a function of ``inputs``. The first input is the high bit of the position in
    ``table``, false comes first, and ``-`` stands for inputs which the rules exclude."""

    output: str
    inputs: tuple[str, ...]
    table: str

    def rows(self) -> Iterator[tuple[Pattern, str]]:
        for values, result in zip(product((False, True), repeat=len(self.inputs)), self.table, strict=True):
            yield tuple(zip(self.inputs, values, strict=True)), result

    def clauses(self) -> list[Clause]:
        return [negate(inputs) | {(self.output, result == "1")} for inputs, result in self.rows() if result != "-"]

    def label(self) -> str:
        return f"{self.output}({','.join(self.inputs)})={self.table}"


def essential(table: str) -> bool:
    """Each input can be flipped on its own with a change of output."""
    return all(
        any(t in "01" and table[j ^ (1 << i)] == str(1 - int(t)) for j, t in enumerate(table))
        for i in range(len(table).bit_length() - 1)
    )


class Search:
    """Find Boolean equations which every recorded model can satisfy.

    A record with unknown values must have a completion which obeys the equation and the rules, and
    keeps its known principles. Such a completion never counts as a witness.

    The completions found so far are kept, as bit sets, and the solver is asked only when none of
    them will do."""

    def __init__(self, universe: Universe):
        self.universe = universe
        self.levels = dict(universe.levels())
        self.solver = Solver(name="g4", bootstrap_with=universe.cnf)
        self.solver.append_formula([[n, -n] for n in universe.index.values()])
        self.switches: dict[Equation, int] = {}
        #: the assignments found by the solver: how many, and those with each value, one bit for each
        self.found = 0
        self.having: dict[Literal, int] = {(name, value): 0 for name in universe.names for value in (False, True)}
        #: the records not contained in another one, and the assignments found which complete them
        self.records: dict[str, frozenset[Literal]] = {}
        rows = {frozenset(row.items()): name for name, row in reversed(universe.realised.items())}
        for row in sorted(rows, key=len, reverse=True):
            if not any(row <= other for other in self.records.values()):
                self.records[rows[row]] = row
        self.completions = dict.fromkeys(self.records, 0)

    def solve(self, equations: Iterable[Equation], pattern: Iterable[Literal]) -> int:
        """The bit of a new assignment with these values which satisfies the equations, or 0."""
        assumed = [*map(self.switch, equations), *map(self.universe.number, pattern)]
        if not self.solver.solve(assumptions=assumed):
            return 0
        bit = 1 << self.found
        self.found += 1
        values = frozenset((name, n > 0) for name, n in zip(self.universe.names, self.solver.get_model()))
        for item in values:
            self.having[item] |= bit
        for name, row in self.records.items():
            if row <= values:
                self.completions[name] |= bit
        return bit

    def switch(self, equation: Equation) -> int:
        """A literal which imposes the equation."""
        if equation not in self.switches:
            if any(result == "-" and self.allows(inputs) for inputs, result in equation.rows()):
                raise ValueError(f"undefined input at this level for {equation.label()}")
            self.switches[equation] = switch = len(self.universe.names) + len(self.switches) + 1
            for clause in equation.clauses():
                self.solver.add_clause([-switch, *map(self.universe.number, clause)])
        return self.switches[equation]

    def among(self, pattern: Iterable[Literal]) -> int:
        """The assignments found with all these values."""
        common = -1
        for item in pattern:
            common &= self.having[item]
        return common

    def allows(self, pattern: Sequence[Literal]) -> bool:
        return bool(self.among(pattern) or self.solve((), pattern))

    def fits(self, equations: Iterable[Equation], record: str) -> bool:
        """Whether some completion of the record satisfies all the equations."""
        return bool(self.solve(equations, self.records[record]))

    def compatible(self, equations: Sequence[Equation]) -> bool:
        """Whether every record has a completion which satisfies all the equations."""
        valid = -1
        for eq in equations:
            valid &= sum(self.among([*inputs, (eq.output, result == "1")])
                         for inputs, result in eq.rows() if result != "-")
        for name, completions in self.completions.items():
            if valid & completions:
                continue
            if not (new := self.solve(equations, self.records[name])):
                # Try this record first from now on: it may well refute the next equation too.
                self.completions = {name: completions} | self.completions
                return False
            valid |= new
        return True

    def evidence(self, equation: Equation) -> Iterator[tuple[str, str, int]]:
        """First witness of each prediction, and the number of assignments it excludes."""
        for inputs, result in equation.rows():
            if result == "-":
                yield "-", "", 0
                continue
            value = result == "1"
            excluded = self.universe.count([*inputs, (equation.output, not value)], self.universe.properties)
            for name, current in self.levels.items():
                if key := current.witness([*inputs, (equation.output, value)]):
                    yield name, key, excluded
                    break
            else:
                yield "?", "", excluded

    def equations(self, arity: int, *, partial: bool = False) -> Iterator[Equation]:
        """The equations with a witness for each allowed input, or with ``partial`` for any of them."""
        u = self.universe
        for inputs in combinations(u.properties, arity):
            rows = [tuple(zip(inputs, values, strict=True)) for values in product((False, True), repeat=arity)]
            observed = list(map(u.witnesses, rows))
            allowed = [bool(seen) or self.allows(row) for row, seen in zip(rows, observed, strict=True)]
            if not partial and any(a and not seen for a, seen in zip(allowed, observed, strict=True)):
                continue
            for output in u.properties:
                if output in inputs:
                    continue
                choices = []
                for row, possible, seen in zip(rows, allowed, observed, strict=True):
                    signs = [value for value in (False, True) if seen & u.seen[output, value]]
                    if len(signs) == 2 or (possible and not signs and not partial):
                        break
                    if possible and not signs:
                        # A table may predict the output of a missing input, but not exclude the input.
                        signs = [value for value in (False, True) if self.allows([*row, (output, value)])]
                    choices.append("".join(str(int(value)) for value in signs) if possible else "-")
                else:
                    for values in product(*choices):
                        equation = Equation(output, inputs, "".join(values))
                        if essential(equation.table) and self.compatible([equation]):
                            yield equation

    def largest(self, equations: Sequence[Equation]) -> list[tuple[Equation, ...]]:
        """Largest subfamilies admitting a common completion for each record."""
        best: list[tuple[Equation, ...]] = [()]

        def visit(start: int, chosen: tuple[Equation, ...]) -> None:
            if len(chosen) > len(best[0]):
                best.clear()
            if not best or len(chosen) == len(best[0]):
                best.append(chosen)
            for i in range(start, len(equations)):
                if len(chosen) + len(equations) - i < len(best[0]):
                    break
                if self.compatible(trial := (*chosen, equations[i])):
                    visit(i + 1, trial)

        visit(0, ())
        return best


# --- the commands -----------------------------------------------------------------------------


def check_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """compare the classification with the ledger of open problems, and the labels with the theorems"""
    errors, summary = classification(universe.tables, ledger())
    errors += mislabelled(universe.tables)
    print("\n".join(summary + errors))
    return bool(errors)


def coverage_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """check the list of realised combinations of the exact properties"""
    print("\n".join(coverage(universe.tables)))
    return 0


def table_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """tabulate the library's forcing models, with an asterisk where a value is not proved in Lean"""
    library = universe.tables.library
    lean = Universe("lean", universe.tables)
    print("| Model | " + " | ".join(universe.properties) + " |")
    print("|---|" + ":-:|" * len(universe.properties))
    for key in library:
        proved = lean.close(lean.profiles[key])
        known = universe.models[key] if universe.level else proved
        marks = ("" if name not in known else ("✓" if known[name] else "–") + ("" if name in proved else "\\*")
                 for name in universe.properties)
        assumption = universe.large_cardinals.get(key)
        label = f"{key} ({assumption})" if assumption else key
        print(f"| {label} | " + " | ".join(marks) + " |")
    return 0


def count_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """count the combinations which the rules allow"""
    assumed = universe.literals(arguments.assume) if arguments.assume else []
    if assumed:
        print(f"Assuming {show(assumed)}")
    print(f"{len(universe.clauses)} clauses in {len(universe.names)} variables")
    for names, label in ((universe.exact, "exact"), (universe.properties, "topological")):
        print(f"{universe.count(assumed, names)} assignments to the {len(names)} {label} properties")
    print(f"{universe.count(assumed)} assignments to the properties and the principles")
    return 0


def models_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """show how far each model determines its combination"""
    print("Combinations of the topological properties which remain possible in each model:")
    for key, values in universe.realised.items():
        known = [(name, value) for name, value in values.items() if name in universe.properties]
        missing = [name for name in universe.properties if name not in values]
        assumption = universe.large_cardinals.get(key)
        note = f" ({assumption})" if assumption else ""
        print(f"{key}{note}: {universe.count(known, universe.properties)}  unknown {' '.join(missing) or 'none'}")
    return 0


def remaining_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """count the combinations neither excluded, nor realised, nor part of a recorded open question"""
    names = universe.properties
    realised = {
        tuple((name, values[name]) for name in names)
        for values in universe.realised.values() if all(name in values for name in names)
    }
    questions = []
    for item in universe.tables.open:
        values = tuple(universe.literals(item["values"]))
        if not item.get("log") or not item.get("stops"):
            raise ValueError(f"the attempts on {item['values']} are not recorded in full")
        if not universe.allows(values):
            raise ValueError(f"{item['values']} is excluded")
        if key := universe.witness(values):
            raise ValueError(f"model {key} realises {item['values']}")
        questions.append(values)
    print(f"{universe.count(names=names)} combinations allowed, {len(realised)} realised in full")
    left = universe.count(names=names, also=map(negate, [*realised, *questions]))
    print(f"{left} are not accounted for by {len(questions)} open questions")
    return 0


def undecided(universe: Universe) -> dict[str, tuple[int, int, int, int]]:
    """For each other variable, the numbers of exact combinations in which its value is forced, both
    values occur in models, one of two possible values occurs, and neither occurs."""
    inside: dict[frozenset[Literal], int] = {}
    for number, values in enumerate(universe.realised.values()):
        if all(name in values for name in universe.exact):
            row = frozenset((name, values[name]) for name in universe.exact)
            inside[row] = inside.get(row, 0) | 1 << number
    total = universe.count(names=universe.exact)
    result = {}
    for name in universe.names:
        if name in universe.exact:
            continue
        tally = Counter()
        for row, models in inside.items():
            signs = [value for value in (False, True) if models & universe.seen[name, value]]
            # The records are closed under the rules, so only the unseen value can be excluded.
            if len(signs) == 2 or (signs and universe.allows([*row, (name, not signs[0])])):
                tally[len(signs)] += 1
        free = universe.undetermined(name)
        result[name] = total - free, tally[2], tally[1], free - tally[2] - tally[1]
    return result


def undecided_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """count, for each other property and principle, the exact combinations which leave it open"""
    print("| | forced | both values | one value | neither |\n|---|--:|--:|--:|--:|")
    for name, numbers in undecided(universe).items():
        print(f"| {name} | " + " | ".join(map(str, numbers)) + " |")
    return 0


def matrix_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """show the Lean evidence for each further property in each exact profile"""
    from .universe_matrix import Matrix

    matrix = Matrix(universe)
    if arguments.row is not None and arguments.row not in matrix.profiles:
        print(f"unknown exact profile {arguments.row}", file=sys.stderr)
        return 1
    if arguments.summary:
        matrix.write_summary(sys.stdout, arguments.row, as_csv=arguments.csv)
        return 0
    if arguments.full:
        write = matrix.write_full_csv if arguments.csv else matrix.write_full_table
    else:
        write = matrix.write_csv if arguments.csv else matrix.write_table
    write(sys.stdout, arguments.row)
    return 0


def pairs_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """show the proof or a simultaneous countermodel for each implication between further properties"""
    from .universe_pairs import PairTable

    try:
        assumed = universe.literals(arguments.assume) if arguments.assume is not None else ()
        pairs = PairTable(universe, assumed)
    except ValueError as error:
        print(error, file=sys.stderr)
        return 1
    if arguments.signed:
        if arguments.conditions:
            print("--signed cannot be combined with --conditions", file=sys.stderr)
            return 1
        pairs.write_signed(sys.stdout, as_csv=arguments.csv)
        return 0
    if arguments.conditions:
        pairs.write_conditions(sys.stdout, as_csv=arguments.csv)
        return 0
    write = pairs.write_csv if arguments.csv else pairs.write_table
    write(sys.stdout)
    return 0


def basis_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """project the Lean rules onto the properties and check bounds on the fewest clauses"""
    from .universe_basis import basis

    names = universe.exact if arguments.exact else studied(universe, further=arguments.further)
    result = basis(universe, names)
    if arguments.obstructions:
        for point in result.obstructions:
            print(show(point))
    elif arguments.csv:
        writer = csv.writer(sys.stdout, lineterminator="\n")
        writer.writerow(["implication", "excluded", "arity", "in_basis", "rules"])
        for c in result.primes:
            excluded = tuple(sorted(negate(c)))
            rules = (universe.theorem_names[d] for d in universe.exclusion(excluded))
            writer.writerow([implication(c), show(excluded), len(c), str(c in result.clauses).lower(),
                             " | ".join(rules)])
    else:
        print(f"{len(names)} properties, {len(result.primes)} prime implicates")
        lo, hi = len(result.obstructions), len(result.clauses)
        print(f"Minimum clause count {lo}" if lo == hi else f"Clause count between {lo} and {hi}")
        for c in result.primes if arguments.all else result.clauses:
            print(implication(c))
    return 0


def targets_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """rank the implications, refuted by no model, which would exclude most combinations"""
    names = universe.properties
    total = universe.count(names=names)
    found = []
    for size in range(1, arguments.size + 1):
        for pattern in patterns(names, size):
            if all(name in universe.exact for name, _ in pattern) or universe.witnesses(pattern):
                continue
            if excluded := universe.count(pattern, names):
                found.append((excluded, negate(pattern)))
    found.sort(key=lambda item: (-item[0], len(item[1]), implication(item[1])))
    print(f"{total} combinations of the topological properties are allowed")
    for excluded, clause in found[: arguments.limit]:
        text = implication(clause) if len(clause) > 1 else show(clause)
        print(f"{excluded:>8} {excluded / total:6.1%}  {text}")
    return 0


def unproved_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """list the rules at this level which do not follow from the named Lean theorems"""
    lean = Universe("lean", universe.tables)
    for clause in sorted(universe.clauses, key=lambda c: (len(c), implication(c))):
        if lean.allows(negate(clause)):
            print(implication(clause))
    return 0


def definitions_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """list the principles without a definition in Lean or a form for models of ZFC"""
    for item in universe.tables.principles:
        if missing := [word for word in ("lean", "model") if word not in item]:
            print(f"{item['code']} ({item['name']}): no {' or '.join(missing)}")
    return 0


def implications_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """audit the signed implications between two properties, or the triples, with their evidence"""
    if arguments.triple_table or arguments.triple_gaps:
        write_triples(triple_table(universe, further=arguments.further), gaps=arguments.triple_gaps)
        return 0
    pairs, triples = audit(universe, triples=arguments.triples, further=arguments.further)
    if arguments.csv:
        write_pairs(pairs)
    elif arguments.triples:
        sharp = 0
        for pattern, finding in triples.items():
            print(f"{implication(negate(pattern))} [{finding.level}]  {finding.evidence}")
            subsets = [pairs[p] for p in combinations(pattern, 2)]
            sharp += all(f.status == "refuted" for f in subsets)
            for p, f in zip(combinations(pattern, 2), subsets, strict=True):
                note = f" ({f.large_cardinal})" if f.large_cardinal else ""
                print(f"  {show(p)}  {f.level or f.status} {f.evidence}{note}".rstrip())
        print(f"{len(triples)} minimal exclusions, {sharp} with all three pairs witnessed")
    else:
        print(f"{len(universe.realised)} model records, {len(pairs)} pairs up to contraposition")
        print(dict(Counter(f.status for f in pairs.values())))
        conditional = Counter(f.large_cardinal for f in pairs.values() if f.large_cardinal)
        for assumption, count in conditional.items():
            print(f"{count} pair {'witness' if count == 1 else 'witnesses'} ({assumption})")
        for status in ("implied", "refuted", "undetermined"):
            for name in (*LEVELS, ""):
                found = [implication(negate(p)) for p, f in pairs.items() if (f.status, f.level) == (status, name)]
                if found:
                    print(f"\n{len(found)} {status} {name}".rstrip())
                    if status != "refuted":
                        print("\n".join(found))
    return 0


def functions_command(universe: Universe, arguments: argparse.Namespace) -> int:
    """find Boolean equations between the properties which every recorded model can satisfy"""
    partial = arguments.include_partial or arguments.informative
    if partial and (arguments.max_arity > 3 or arguments.joint):
        raise SystemExit("use partial coverage only up to arity three and without --joint")
    search = Search(universe)
    equations = [
        eq for k in range(1, arguments.max_arity + 1)
        for eq in search.equations(k, partial=partial)
        if not arguments.informative or all(name != "?" or not lost for name, _, lost in search.evidence(eq))
    ]
    if arguments.joint:
        if arguments.joint != arguments.level:
            search = Search(Universe(arguments.joint, universe.tables))
        # Count a unary equivalence just once.
        unique = [eq for eq in equations if len(eq.inputs) > 1 or eq.output > eq.inputs[0]]
        for group in search.largest(unique):
            print(f"{len(group)} of {len(unique)}", *(eq.label() for eq in group))
    elif arguments.csv:
        writer = csv.writer(sys.stdout, lineterminator="\n")
        writer.writerow(["output", "inputs", "table", "input", "prediction", "level", "witness", "excluded",
                         "large_cardinal"])
        for eq in equations:
            for i, (name, key, excluded) in enumerate(search.evidence(eq)):
                bits = format(i, f"0{len(eq.inputs)}b")
                writer.writerow([eq.output, ",".join(eq.inputs), eq.table, bits, eq.table[i], name, key, excluded,
                                 universe.large_cardinals.get(key, "")])
    else:
        print("Equation             Evidence   Excluded   (L lean, O ordinary, C checked, P paper, ? missing,"
              " † large cardinal)")
        for eq in equations:
            rows = list(search.evidence(eq))
            names = "".join(name[0].upper() + ("†" if key in universe.large_cardinals else "")
                            for name, key, _ in rows)
            print(f"{eq.label():21} {names:8} {sum(excluded for _, _, excluded in rows):8}")
    return 0


COMMANDS = {
    function.__name__.removesuffix("_command"): function
    for function in (
        count_command, coverage_command, table_command, models_command, remaining_command, undecided_command,
        matrix_command, pairs_command, basis_command,
        targets_command, unproved_command, definitions_command, implications_command, functions_command, check_command,
    )
}
#: the commands about the tables themselves, which have no level
UNLEVELLED = ("coverage", "definitions", "check", "matrix", "pairs", "basis")


def main(argv: Sequence[str] | None = None, tables: Tables | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.universes", description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True, metavar="command")
    parsers = {}
    for name, function in COMMANDS.items():
        parsers[name] = commands.add_parser(name, help=function.__doc__, description=function.__doc__)
        if name not in UNLEVELLED:
            parsers[name].add_argument("--level", choices=LEVELS, default="paper",
                                       help="the weakest evidence used (default: %(default)s)")
    parsers["table"].set_defaults(level="ordinary")
    parsers["matrix"].set_defaults(level="lean")
    parsers["pairs"].set_defaults(level="lean")
    comparison = parsers["pairs"].add_mutually_exclusive_group()
    comparison.add_argument("--assume", metavar="VALUES",
                            help="omit properties fixed by these assumptions and compare the remaining "
                                 "implications with the unconditional table (e.g. GCH or '~Hu,O')")
    comparison.add_argument("--conditions", action="store_true",
                            help="minimal additional assumptions among the thirteen exact properties")
    parsers["pairs"].add_argument("--signed", action="store_true",
                                  help="show all four joint values for every pair of remaining properties")
    parsers["pairs"].add_argument("--csv", action="store_true",
                                  help="one row per direction or signed pair, with the named rules and model")
    parsers["matrix"].add_argument("--row", help="a profile theorem, e.g. realised_hechler_noTree")
    view = parsers["matrix"].add_mutually_exclusive_group()
    view.add_argument("--full", action="store_true", help="only complete assignments witnessed by one model")
    view.add_argument("--summary", action="store_true", help="count the answers by further property")
    parsers["matrix"].add_argument("--csv", action="store_true",
                                   help="CSV with proof references or, for --summary, disjoint counts")
    parsers["basis"].set_defaults(level="lean")
    scope = parsers["basis"].add_mutually_exclusive_group()
    scope.add_argument("--exact", action="store_true", help="only the properties with exact translations")
    scope.add_argument("--further", action="store_true", help="only the remaining properties")
    output = parsers["basis"].add_mutually_exclusive_group()
    output.add_argument("--all", action="store_true", help="list all prime implicates")
    output.add_argument("--csv", action="store_true", help="all prime implicates with supporting theorems")
    output.add_argument("--obstructions", action="store_true", help="excluded points proving the lower bound")
    parsers["count"].add_argument("--assume", help="a comma-separated conjunction such as 'S2, ~P2'")
    parsers["targets"].add_argument("--size", type=int, default=2, help="the most literals in a target")
    parsers["targets"].add_argument("--limit", type=int, default=30)

    parsers["implications"].add_argument("--further", action="store_true", help="only the properties which are not exact")
    output = parsers["implications"].add_mutually_exclusive_group()
    output.add_argument("--csv", action="store_true", help="both directions of each pair, with the rules or a model")
    output.add_argument("--triples", action="store_true", help="the minimal exclusions of three literals")
    output.add_argument("--triple-table", action="store_true", help="every signed triple, by allowed combinations")
    output.add_argument("--triple-gaps", action="store_true", help="only the allowed triples without a model")

    functions = parsers["functions"]
    functions.add_argument("--max-arity", type=int, choices=range(1, 5), default=3)
    inputs = functions.add_mutually_exclusive_group()
    inputs.add_argument("--include-partial", action="store_true", help="also fill in inputs without a model")
    inputs.add_argument("--informative", action="store_true",
                        help="require models only when the rules allow either output")
    output = functions.add_mutually_exclusive_group()
    output.add_argument("--csv", action="store_true", help="one line for each input, with a named model")
    output.add_argument("--joint", choices=LEVELS, help="test the equations together at this level")

    arguments = parser.parse_args(argv)
    universe = Universe(getattr(arguments, "level", "paper"), tables)
    return COMMANDS[arguments.command](universe, arguments)


if __name__ == "__main__":
    raise SystemExit(main())
