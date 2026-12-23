"""Count and explore the combinations of all the properties of ZFC universes.

The variables are the properties with a code in ``notes/forcing/universe-properties.yaml`` and the
principles in ``notes/forcing/universe-principles.yaml``. The rules of both files become clauses, and
an exact model counter projects them, as for the sparse studies of spaces.

At the level ``lean`` a combination counts as realised only if one theorem gives a model with all of
it: a profile, or an entry under ``joint`` in ``notes/forcing/universe-theorems.yaml``.

``count`` counts the combinations which the rules allow. ``models`` shows how far each model
determines its combination. ``undecided`` lists the values left open in each assignment to the
thirteen exact properties. ``targets`` ranks new implications by the number of combinations which
they would exclude, leaving out those which a known model refutes. ``definitions`` lists the
principles without a definition in Lean or a form for models of ZFC.

For every signed pair and the model or rules that settle it, see universe_implications.py.

``--level`` chooses the rules: ``lean`` for those proved in Lean, ``ordinary`` to add the short
consequences and published theorems, ``checked`` to add draft proofs which a second reader has
confirmed, and ``paper`` to add the other drafts. The files ``values-*.yaml`` of the manuscripts in
``notes/forcing/universe-principles/`` are included.
"""

from __future__ import annotations

import argparse
import itertools
import sys
from collections.abc import Iterable, Iterator
from functools import cached_property
from pathlib import Path

import yaml
from pysat.solvers import Solver

sys.path.insert(0, str(Path(__file__).resolve().parent))
import universe_properties as properties

from topology_by_example.modelcount import count_models

PRINCIPLES = properties.ROOT / "notes/forcing/universe-principles.yaml"
THEOREMS = properties.ROOT / "notes/forcing/universe-theorems.yaml"
VALUES = properties.ROOT / "notes/forcing/universe-principles"
LEVELS = ("lean", "ordinary", "checked", "paper")
Literal = tuple[str, bool]
Clause = frozenset[Literal]


def show(literals: Iterable[Literal]) -> str:
    return ", ".join(name if value else "~" + name for name, value in literals)


def implication(clause: Clause) -> str:
    """Write a clause as an implication with one conclusion."""
    *premises, last = sorted(clause, key=lambda item: (item[1], item[0]))
    return f"{show((name, not value) for name, value in premises)} => {show([last])}"


def level(item: dict) -> int:
    """How well an entry is established."""
    return LEVELS.index("checked" if item["kind"] == "paper" and item.get("checked") else item["kind"])


def load_principles() -> dict:
    """The principles and their rules, with the values files of the manuscripts added."""
    extra = yaml.safe_load(PRINCIPLES.read_text())
    theorems = yaml.safe_load(THEOREMS.read_text())
    extra["theorems"], extra["joint"] = theorems["rules"], theorems.get("joint", [])
    for path in sorted(VALUES.glob("values-*.yaml")):
        found = yaml.safe_load(path.read_text()) or {}
        for part in ("principles", "rules", "recorded", "variants"):
            extra[part] = (extra.get(part) or []) + (found.get(part) or [])
    # A manuscript may describe a principle again under the same code.
    extra["principles"] = list({item["code"]: item for item in reversed(extra["principles"])}.values())[::-1]
    return extra


class Universe:
    """The clauses at one level of proof, and the models."""

    def __init__(self, name: str = "paper", data: dict | None = None, extra: dict | None = None):
        self.data = properties.load() if data is None else data
        self.extra = load_principles() if extra is None else extra
        self.level = LEVELS.index(name)
        coded = [item for item in self.data["classes"] if "code" in item]
        self.exact = [item["code"] for item in coded if item["tier"] == "exact"]
        self.properties = [item["code"] for item in coded]
        self.names = self.properties + [item["code"] for item in self.extra["principles"]]
        if len(set(self.names)) != len(self.names):
            raise ValueError("a code is used twice")
        self.index = {name: number for number, name in enumerate(self.names, 1)}

    def literals(self, text: str) -> list[Literal]:
        """Read a conjunction, replacing names of hypotheses by codes."""
        result = []
        for word in text.split(","):
            name, value = properties.literal(word)
            if name in self.extra["bundles"]:
                if not value:
                    raise ValueError(f"{name} is a conjunction and cannot be negated")
                result += self.literals(self.extra["bundles"][name])
                continue
            code, sign = properties.literal(self.extra["aliases"].get(name, name))
            if code not in self.index:
                raise ValueError(f"unknown property {name}")
            result.append((code, value is sign))
        return result

    @cached_property
    def clauses(self) -> set[Clause]:
        """The rules with a named Lean theorem and, above that level, the others."""
        result = set()
        items = list(self.extra.get("theorems", []))
        if self.level > 0 or not items:
            items += [
                item for item in self.data["rules"] + self.extra["rules"] if level(item) <= self.level
            ]
        for item in items:
            left, right = item["rule"].split("=>")
            negated = [(name, not value) for name, value in self.literals(left)]
            for conclusion in self.literals(right):
                clause = frozenset([*negated, conclusion])
                if not any((name, not value) in clause for name, value in clause):
                    result.add(clause)
        return result

    def number(self, literal: Literal) -> int:
        return self.index[literal[0]] * (1 if literal[1] else -1)

    def cnf(self, assumed: Iterable[Literal] = ()) -> list[tuple[int, ...]]:
        return [tuple(sorted(map(self.number, clause))) for clause in self.clauses] + [
            (self.number(literal),) for literal in assumed
        ]

    def count(self, assumed: Iterable[Literal] = (), names: Iterable[str] | None = None) -> int:
        """The number of allowed assignments to ``names``, by default to every variable."""
        project = None if names is None else [self.index[name] for name in names]
        return count_models(self.cnf(assumed), len(self.names), project)[0]

    @cached_property
    def rows(self) -> list[dict[str, bool]]:
        """The allowed assignments to the exact properties."""
        result = []
        with Solver(name="g4", bootstrap_with=self.cnf()) as solver:
            wanted = [self.index[name] for name in self.exact]
            solver.append_formula([[n, -n] for n in self.index.values()])
            while solver.solve():
                model = solver.get_model()
                point = [model[n - 1] for n in wanted]
                result.append(dict(zip(self.exact, (n > 0 for n in point), strict=True)))
                solver.add_clause([-n for n in point])
        return sorted(result, key=lambda row: tuple(row.values()))

    def close(self, known: dict[str, bool]) -> dict[str, bool]:
        """Every value which the clauses force, or ``ValueError`` if they conflict."""
        result = dict(known)
        with Solver(name="g4", bootstrap_with=self.cnf()) as solver:
            assumed = [self.number(item) for item in known.items()]
            if not solver.solve(assumptions=assumed):
                raise ValueError(f"the values {show(known.items())} contradict the rules")
            for name in self.names:
                if name in result:
                    continue
                for value in (True, False):
                    if not solver.solve(assumptions=[*assumed, self.number((name, not value))]):
                        result[name] = value
        return result

    @cached_property
    def profiles(self) -> dict[str, dict[str, bool]]:
        """The values which a single theorem or argument gives for one model."""
        from topology_by_example.forcing_discovery import FORCING_MODELS

        found: dict[str, dict[str, bool]] = {}
        for model in FORCING_MODELS:
            values: dict[str, bool] = {}
            for axiom, value in model.values.items():
                if value == "?" or axiom not in self.extra["aliases"]:
                    if value == "T" and axiom in self.extra["bundles"]:
                        values.update(self.literals(axiom))
                    continue
                [(name, sign)] = self.literals(axiom)
                values[name] = sign is (value == "T")
            found[model.number] = values
        for name, profile in properties.lean_theorems().items():
            found[name] = dict(profile)
            # The models record MA(aleph_1), not the property which is equivalent to it.
            if "MA" in self.index and "Co" in found[name]:
                found[name]["MA"] = found[name].pop("Co")
        for item in self.extra.get("variants", []):
            if level(item) <= self.level:
                if item["id"] in found:
                    raise ValueError(f"two models are called {item['id']}")
                found[item["id"]] = dict(self.literals(item["values"]))
        for item in self.extra.get("joint", []):
            # The model of this theorem has the profile of another theorem and further values.
            key = f"{item['theorem']} ({item['profile']})"
            if key in found:
                raise ValueError(f"two models are called {key}")
            found[key] = found[item["profile"]] | dict(self.literals(item["also"]))
        return found

    @cached_property
    def models(self) -> dict[str, dict[str, bool]]:
        """The values known in each model, closed under the rules.

        Several theorems may contribute to one entry. Below the level ``ordinary`` they need not
        speak of the same model, so ``realised`` does not use this.
        """
        found = {key: dict(values) for key, values in self.profiles.items()}
        recorded = [dict(item, kind="ordinary") for item in self.data["recorded"]]
        for item in recorded + self.extra.get("recorded", []):
            if level(item) > self.level:
                continue
            [(name, sign)] = self.literals(item["property"])
            for word, value in (("holds", True), ("fails", False)):
                for key in map(str, item.get(word, [])):
                    if key not in found:
                        raise ValueError(f"unknown model {key}")
                    if found[key].setdefault(name, sign is value) is not (sign is value):
                        raise ValueError(f"model {key} disagrees on {name}")
        return self.closed(found)

    def closed(self, found: dict[str, dict[str, bool]]) -> dict[str, dict[str, bool]]:
        result = {}
        for key, values in found.items():
            try:
                result[key] = self.close(values)
            except ValueError as error:
                raise ValueError(f"model {key}: {error}") from None
        return result

    @cached_property
    def realised(self) -> dict[str, dict[str, bool]]:
        """The values which count as realised together."""
        return self.models if self.level else self.closed(self.profiles)

    def candidates(self, size: int) -> Iterator[Clause]:
        """Clauses with at most ``size`` literals, not all exact, which no known model refutes."""
        for names in itertools.combinations(self.names, size):
            if all(name in self.exact for name in names):
                continue
            for signs in itertools.product((True, False), repeat=size):
                clause = frozenset(zip(names, signs, strict=True))
                if not any(
                    all(values.get(name) is (not sign) for name, sign in clause)
                    for values in self.realised.values()
                ):
                    yield clause


def count(universe: Universe, arguments: argparse.Namespace) -> int:
    assumed = universe.literals(arguments.assume) if arguments.assume else []
    if assumed:
        print(f"Assuming {show(assumed)}")
    print(f"{len(universe.clauses)} clauses in {len(universe.names)} variables")
    for names, label in ((universe.exact, "exact"), (universe.properties, "topological")):
        print(f"{universe.count(assumed, names)} assignments to the {len(names)} {label} properties")
    print(f"{universe.count(assumed)} assignments to the properties and the principles")
    return 0


def models(universe: Universe, arguments: argparse.Namespace) -> int:
    print("Combinations of the topological properties which remain possible in each model:")
    for key, values in universe.realised.items():
        known = [(name, value) for name, value in values.items() if name in universe.properties]
        missing = [name for name in universe.properties if name not in values]
        print(f"{key}: {universe.count(known, universe.properties)}  unknown {' '.join(missing) or 'none'}")
    return 0


def remaining(universe: Universe, arguments: argparse.Namespace) -> int:
    """Combinations which are neither excluded, nor realised, nor part of a recorded open question."""
    names = universe.properties
    total = universe.count(names=names)
    clauses = universe.cnf()
    realised = {
        tuple(values[name] for name in names)
        for values in universe.realised.values() if all(name in values for name in names)
    }
    for values in realised:
        clauses.append(tuple(-universe.number(item) for item in zip(names, values, strict=True)))
    questions = universe.extra.get("open", [])
    for item in questions:
        values = universe.literals(item["values"])
        if min(item["realise"], item["exclude"]) < 30 or not item["log"] or not item["stops"]:
            raise ValueError(f"the attempts on {item['values']} are not recorded in full")
        try:
            universe.close(dict(values))
        except ValueError:
            raise ValueError(f"{item['values']} is excluded") from None
        for key, known in universe.realised.items():
            if all(known.get(name) is value for name, value in values):
                raise ValueError(f"model {key} realises {item['values']}")
        clauses.append(tuple(-universe.number(literal) for literal in values))
    project = [universe.index[name] for name in names]
    left = count_models(clauses, len(universe.names), project)[0]
    print(f"{total} combinations allowed, {len(realised)} realised in full")
    print(f"{left} are not accounted for by {len(questions)} open questions")
    return 0


def undecided(universe: Universe, arguments: argparse.Namespace) -> int:
    """For each row and value: forced, both seen in models, one seen, or neither."""
    further = [name for name in universe.names if name not in universe.exact]
    totals = {name: [0, 0, 0, 0] for name in further}
    for row in universe.rows:
        forced = universe.close(row)
        inside = [
            values for values in universe.realised.values()
            if all(values.get(name) is value for name, value in row.items())
        ]
        for name in further:
            seen = {values[name] for values in inside if name in values}
            totals[name][0 if name in forced else 3 - len(seen)] += 1
    print("| | forced | both values | one value | neither |\n|---|--:|--:|--:|--:|")
    for name, numbers in totals.items():
        print(f"| {name} | " + " | ".join(map(str, numbers)) + " |")
    return 0


def targets(universe: Universe, arguments: argparse.Namespace) -> int:
    """Rank the implications which would exclude most combinations of the properties."""
    names = universe.properties
    total = universe.count(names=names)
    found = []
    for size in range(1, arguments.size + 1):
        for clause in universe.candidates(size):
            if any(name not in names for name, _ in clause):
                continue
            excluded = universe.count(((n, not v) for n, v in clause), names)
            if excluded:
                found.append((excluded, clause))
    found.sort(key=lambda item: (-item[0], len(item[1]), implication(item[1])))
    print(f"{total} combinations of the topological properties are allowed")
    for excluded, clause in found[: arguments.limit]:
        text = implication(clause) if len(clause) > 1 else show(clause)
        print(f"{excluded:>8} {excluded / total:6.1%}  {text}")
    return 0


def unproved(universe: Universe, arguments: argparse.Namespace) -> int:
    """The rules at this level which do not follow from the named Lean theorems."""
    base = Universe("lean", universe.data, universe.extra)
    with Solver(name="g4", bootstrap_with=base.cnf()) as solver:
        for clause in sorted(universe.clauses, key=lambda c: (len(c), implication(c))):
            if solver.solve(assumptions=[-base.number(literal) for literal in clause]):
                print(implication(clause))
    return 0


def definitions(universe: Universe, arguments: argparse.Namespace) -> int:
    for item in universe.extra["principles"]:
        missing = [word for word in ("lean", "model") if word not in item]
        if missing:
            print(f"{item['code']} ({item['name']}): no {' or '.join(missing)}")
    return 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = {item.__name__: item for item in (count, models, remaining, undecided, targets, unproved, definitions)}
    parser.add_argument("command", choices=commands)
    parser.add_argument("--level", choices=LEVELS, default="paper")
    parser.add_argument("--size", type=int, default=2, help="the most literals in a target")
    parser.add_argument("--limit", type=int, default=30)
    parser.add_argument("--assume", help="for count, a comma-separated conjunction such as 'S2, ~P2'")
    arguments = parser.parse_args(argv)
    if arguments.assume and arguments.command != "count":
        parser.error("--assume only applies to count")
    return commands[arguments.command](Universe(arguments.level), arguments)


if __name__ == "__main__":
    raise SystemExit(main())
