"""Check and tabulate the candidate properties of ZFC universes.

``check`` compares ``notes/forcing/universe-properties.yaml`` with the open-problem
ledger. Every entry with a consistency result on at least one side and no ZFC
decision must be in exactly one class, together with the entries merged into one
of these by an equivalence. ``table`` closes the recorded rules over the library's
forcing models. ``count`` counts the assignments to the exact properties that the
rules allow. ``coverage`` checks the list of realised assignments in
``notes/forcing/universe-combinations.yaml`` and shows what remains.
"""

from __future__ import annotations

import argparse
import itertools
import re
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "notes/forcing/universe-properties.yaml"
COMBINATIONS = ROOT / "notes/forcing/universe-combinations.yaml"
LEAN = ROOT / "lean/TopologyByExample/Forcing"
REALISED = re.compile(
    r"^theorem (?:(?:_root_\.TopologyByExample\.Forcing\.)?UniverseProfile\.)?(realised_\w+)\s*:\s*\(?(?:UniverseProfile\.)?"
    r"(withTree|withoutTree|withQSet|continuumHypothesis|largeTowerNumber|martinAxiom)"
    r"((?:\s+(?:true|false))*)\)?\.Realised",
    re.MULTILINE,
)
RELATIONS = ("equivalent", "negation", "related")
Literal = tuple[str, bool]
Rule = tuple[tuple[Literal, ...], Literal, str]


def literal(text: str) -> Literal:
    text = text.strip()
    return text.removeprefix("~"), not text.startswith("~")


def load() -> dict:
    return yaml.safe_load(DATA.read_text())


def rules(data: dict) -> list[Rule]:
    result = []
    for item in data["rules"]:
        left, right = item["rule"].split("=>")
        result.append(
            (tuple(map(literal, left.split(","))), literal(right), item["kind"])
        )
    return result


def close(known: dict[str, bool], active: list[Rule]) -> dict[str, bool]:
    """Unit propagation, using the contrapositives as well."""
    known = dict(known)
    changed = True
    while changed:
        changed = False
        for premises, conclusion, _ in active:
            clause = [(name, not value) for name, value in premises] + [conclusion]
            if any(known.get(name) is value for name, value in clause):
                continue
            free = [item for item in clause if item[0] not in known]
            if not free:
                raise ValueError(f"contradiction at {clause}")
            if len(free) == 1:
                known[free[0][0]] = free[0][1]
                changed = True
    return known


def ledger() -> set[str]:
    """Entries of the ledger that this classification should cover."""
    states: dict[str, tuple[bool, bool, str | None]] = {}
    for path in (ROOT / "data/open-problems/solutions").glob("TBE-OP-*.yaml"):
        record = yaml.load(
            path.read_text(), Loader=getattr(yaml, "CSafeLoader", yaml.SafeLoader)
        )
        sided = decided = False
        target = None
        for award in record.get("awards") or [record]:
            if award.get("resolution") == "equivalent":
                target = award["equivalent_to"]
            elif award.get("resolution") == "independent" or award.get("side") in (
                "consistent",
                "consistent_not",
            ):
                sided = True
            else:
                decided = True
        states[path.stem] = sided, decided, target

    def survivor(name: str) -> str:
        while name in states and states[name][2]:
            name = states[name][2]
        return name

    result = set()
    for name, (sided, decided, target) in states.items():
        final = states.get(survivor(name), (False, False, None))
        if not decided and not final[1] and (sided or (target and final[0])):
            result.add(name)
    return result


def check(data: dict) -> int:
    seen: dict[str, str] = {}
    errors = []
    for item in data["classes"]:
        for relation in RELATIONS:
            for number in str(item.get(relation, "")).split():
                name = f"TBE-OP-{number}"
                if name in seen:
                    errors.append(f"{name} is in both {seen[name]} and {item['id']}")
                seen[name] = item["id"]
    expected = ledger()
    errors += [f"{name} is missing" for name in sorted(expected - seen.keys())]
    errors += [
        f"{name} is no longer covered" for name in sorted(seen.keys() - expected)
    ]
    print("\n".join(errors) or f"{len(seen)} entries in {len(data['classes'])} classes")
    return bool(errors)


def model_values(data: dict) -> dict[str, tuple[dict[str, bool], dict[str, bool]]]:
    from topology_by_example.forcing_discovery import FORCING_MODELS

    everything = rules(data)
    result = {}
    for model in FORCING_MODELS:
        key = model.number
        base = {
            axiom: value == "T" for axiom, value in model.values.items() if value != "?"
        }
        verified = close(base, [rule for rule in everything if rule[2] == "lean"])
        known = dict(verified)
        for item in data["recorded"]:
            for word, value in (("holds", True), ("fails", False)):
                if (
                    key in item.get(word, [])
                    and known.setdefault(item["property"], value) != value
                ):
                    raise ValueError(f"model {key} disagrees on {item['property']}")
        result[key] = verified, close(known, everything)
    return result


def table(data: dict) -> int:
    codes = [item["code"] for item in data["classes"] if "code" in item]
    print("| Model | " + " | ".join(codes) + " |")
    print("|---|" + ":-:|" * len(codes))
    for key, (verified, known) in model_values(data).items():
        cells = []
        for code in codes:
            mark = {True: "✓", False: "–", None: ""}[known.get(code)]
            cells.append(mark if code in verified or not mark else mark + "\\*")
        print(f"| {key} | " + " | ".join(cells) + " |")
    return 0


def allowed_assignments(data: dict) -> tuple[list[str], list[tuple[bool, ...]]]:
    """The exact properties and the assignments to them that the rules permit."""
    codes = [item["code"] for item in data["classes"] if item["tier"] == "exact"]
    active = [
        rule
        for rule in rules(data)
        if all(name in codes for name, _ in (*rule[0], rule[1]))
    ]
    allowed = []
    for values in itertools.product((False, True), repeat=len(codes)):
        point = dict(zip(codes, values, strict=True))
        if all(
            point[conclusion[0]] is conclusion[1]
            or any(point[name] is not value for name, value in premises)
            for premises, conclusion, _ in active
        ):
            allowed.append(values)
    return codes, allowed


def count(data: dict) -> int:
    codes, allowed = allowed_assignments(data)
    print(
        f"{len(allowed)} of {2 ** len(codes)} assignments to {', '.join(codes)} are allowed"
    )
    patterns: dict[tuple, list[str]] = {}
    for key, (_, known) in model_values(data).items():
        patterns.setdefault(tuple(known.get(code) for code in codes), []).append(key)
    for pattern, models in patterns.items():
        word = "".join({True: "+", False: "-", None: "?"}[value] for value in pattern)
        fits = sum(
            all(
                p is None or p == value
                for p, value in zip(pattern, values, strict=True)
            )
            for values in allowed
        )
        print(f"{word}  {', '.join(models)}  ({fits} possible)")
    return 0


def lean_profile(name: str, arguments: list[bool]) -> dict[str, bool]:
    """The truth values of a profile definition in ``Universe/Realised.lean``."""
    if name == "continuumHypothesis":
        return {"BN": True, "O": arguments[0]}
    if name == "largeTowerNumber":
        return {"C": True, "Co": False, "O": arguments[0]}
    if name == "martinAxiom":
        return {"Co": True}
    if name == "withQSet":
        power, sh, cell = False, arguments[-1], arguments[:-1]
    else:
        power, sh, cell = arguments[0], name == "withoutTree", arguments[1:]
    values = dict(zip(("D", "Hu", "Me", "R", "M", "Z", "Pa"), cell, strict=True))
    fixed = {"BN": False, "C": False, "Co": False, "E": name != "withQSet"}
    return values | fixed | {"X": power, "O": sh}


def lean_theorems() -> dict[str, dict[str, bool]]:
    """The theorems saying that some model realises a given profile."""
    found = {}
    for path in sorted(LEAN.rglob("*.lean")):
        text = path.read_text()
        if ".Realised" not in text:
            continue
        for name, profile, arguments in REALISED.findall(text):
            if name in found:
                raise ValueError(f"two theorems are called {name}")
            found[name] = lean_profile(
                profile, [word == "true" for word in arguments.split()]
            )
    return found


def coverage(data: dict) -> int:
    codes, allowed = allowed_assignments(data)
    listed = yaml.safe_load(COMBINATIONS.read_text())

    def unique(values: dict[str, bool]) -> tuple[bool, ...]:
        found = [
            point
            for point in allowed
            if all(point[codes.index(name)] is value for name, value in values.items())
        ]
        if len(found) != 1:
            raise ValueError(f"{values} fits {len(found)} allowed assignments")
        return found[0]

    def place(cell: str, row: str, souslin: bool) -> tuple[bool, ...]:
        base = {"BN": False, "Co": False, "C": False, "O": not souslin}
        return unique(base | listed["cells"][cell] | listed["rows"][row])

    grid = list(itertools.product(listed["cells"], listed["rows"], (True, False)))
    every = [place(*key) for key in grid] + [
        unique(item["values"]) for item in listed["special"]
    ]
    if len(set(every)) != len(every) or set(every) != set(allowed):
        raise ValueError("the cells do not list every allowed assignment exactly once")

    done = {
        place(item["cell"], item["row"], item["souslin"]): list(map(str, item["by"]))
        for item in listed["realised"]
    }
    if len(done) != len(listed["realised"]):
        raise ValueError("an assignment is listed twice")
    done |= {
        unique(item["values"]): list(map(str, item["by"])) for item in listed["special"]
    }
    for item in listed["undetermined"]:
        if any(place(**option) in done for option in item["one_of"]):
            raise ValueError(f"{item['by']} may already be covered")

    groups = [
        {place(**option) for option in item["one_of"]}
        for item in listed["undetermined"]
    ]
    extra = min(len(set(choice)) for choice in itertools.product(*groups))

    # The Lean theorems and the entries which name them must agree.
    theorems = {name: unique(values) for name, values in lean_theorems().items()}
    named = {
        item["lean"]: place(item["cell"], item["row"], item["souslin"])
        for item in listed["realised"]
        if "lean" in item
    } | {
        item["lean"]: unique(item["values"])
        for item in listed["special"]
        if "lean" in item
    }
    if named != theorems:
        differ = sorted(
            name
            for name in named.keys() | theorems.keys()
            if named.get(name) != theorems.get(name)
        )
        raise ValueError(f"the Lean theorems do not match the entries: {differ}")

    # Every other entry must link the informal argument it rests on.
    informal = [
        item for item in listed["realised"] + listed["special"] if "lean" not in item
    ]
    for item in informal:
        argument = item.get("argument")
        if not argument or not (COMBINATIONS.parent / argument).is_file():
            raise ValueError(f"{item['by']} has neither a Lean theorem nor an argument")

    # Each library model must be credited to an assignment that it can have.
    by_model = model_values(data)
    for values, sources in done.items():
        for source in sources:
            if source in by_model:
                known = by_model[source][1]
                for code, value in zip(codes, values, strict=True):
                    if known.get(code, value) is not value:
                        raise ValueError(f"model {source} disagrees at {code}")
    credited = {source for sources in done.values() for source in sources}
    if missing := by_model.keys() - credited:
        raise ValueError(f"models without an assignment: {sorted(missing)}")

    print(
        f"{len(done)} of {len(allowed)} allowed assignments are listed as realised, and at least {extra} more"
    )
    print(
        f"{len(theorems)} are proved in Lean, {len(informal)} rest on informal arguments only"
    )
    for cell in listed["cells"]:
        left = [
            f"{row}/{'tree' if souslin else 'no tree'}"
            for name, row, souslin in grid
            if name == cell and place(name, row, souslin) not in done
        ]
        print(f"cell {cell}: {6 - len(left)} of 6, left {', '.join(left) or 'none'}")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = {"check": check, "table": table, "count": count, "coverage": coverage}
    parser.add_argument("command", choices=commands)
    return commands[parser.parse_args().command](load())


if __name__ == "__main__":
    raise SystemExit(main())
