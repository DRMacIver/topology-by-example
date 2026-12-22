"""Check and tabulate the candidate properties of ZFC universes.

``check`` compares ``notes/forcing/universe-properties.yaml`` with the open-problem
ledger. Every entry with a consistency result on at least one side and no ZFC
decision must be in exactly one class, together with the entries merged into one
of these by an equivalence. ``table`` closes the recorded rules over the library's
forcing models. ``count`` counts the assignments to the exact properties that the
rules allow.
"""

from __future__ import annotations

import argparse
import itertools
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "notes/forcing/universe-properties.yaml"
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


def count(data: dict) -> int:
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


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=["check", "table", "count"])
    return {"check": check, "table": table, "count": count}[
        parser.parse_args().command
    ](load())


if __name__ == "__main__":
    raise SystemExit(main())
