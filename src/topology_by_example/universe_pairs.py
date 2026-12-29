"""Proofs and simultaneous countermodels for directed implications among the further properties."""

from __future__ import annotations

import csv
from collections import Counter, defaultdict
from collections.abc import Iterable
from itertools import permutations
from typing import TextIO

from pysat.examples.hitman import Hitman

from .universe_basis import prime_implicates
from .universe_matrix import ModelEvidence, Witness
from .universes import Literal, Pattern, Universe, negate, show

Pair = tuple[str, str]


def _cover(available: dict[Pair, list[Witness]]) -> list[Witness]:
    """Find a smallest set of witnesses covering every refutation at its best assumption level."""
    covered: dict[Witness, set[Pair]] = {}
    for pair, witnesses in available.items():
        for w in witnesses:
            covered.setdefault(w, set()).add(pair)
    # A model which covers only a subset of another's pairs can be replaced.
    # The order breaks ties between equal sets and determines the printed key.
    kept: list[Witness] = []
    for w in sorted(covered, key=lambda w: (-len(covered[w]), w.label)):
        if not any(covered[w] <= covered[v] for v in kept):
            kept.append(w)
    if not kept:
        return []
    requests = [[i for i, w in enumerate(kept) if pair in covered[w]] for pair in available]
    with Hitman(bootstrap_with=requests, htype="sorted") as solver:
        chosen = solver.get()
    return [kept[i] for i in sorted(chosen)]


class PairTable:
    """Decide P ⇒ Q using every rule, but require P and ¬Q in one checked model."""

    def __init__(self, universe: Universe, assumed: Iterable[Literal] = ()):
        # Check before taking a dict so that opposite signs cannot mask each other.
        hypotheses = tuple(assumed)
        if not universe.allows(hypotheses):
            raise ValueError(f"the assumptions {show(hypotheses)} contradict the rules")
        self.assumed = dict(hypotheses)
        self.baseline = PairTable(universe) if hypotheses else None
        self.evidence = evidence = self.baseline.evidence if self.baseline else ModelEvidence(universe)
        known = universe.close(self.assumed) if hypotheses else {}
        self.fixed = {p: known[p] for p in evidence.further if p in known}
        self.names = [p for p in evidence.further if p not in self.fixed]
        self.eligible = [w for w in evidence.witnesses
                         if self.assumed.items() <= evidence.known[w.label].items()]
        self.status: dict[Pair, str] = {}
        available: dict[Pair, list[Witness]] = {}
        for p, q in permutations(self.names, 2):
            pattern = (*hypotheses, (p, True), (q, False))
            if not universe.allows(pattern):
                self.status[p, q] = "implied"
                continue
            models = [w for w in self.eligible
                      if evidence.known[w.label].get(p) is True and evidence.known[w.label].get(q) is False]
            if not models:
                self.status[p, q] = "undetermined"
                continue
            self.status[p, q] = "refuted"
            ordinary = [w for w in models if not w.supercompact]
            available[p, q] = ordinary or models
        self.models = _cover(available)
        self.index = {
            pair: next(i for i, w in enumerate(self.models, 1) if w in witnesses)
            for pair, witnesses in available.items()
        }

    def conditions(self) -> dict[Pair, list[Pattern]]:
        """Find minimal extra hypotheses among the signed exact properties.

        If H leaves P and Q free but implies P ⇒ Q, a minimal exclusion
        in H ∧ P ∧ ¬Q must contain both P and ¬Q. Conversely every minimal
        exclusion of that form gives such a condition.
        """
        u = self.evidence.universe
        conditions = defaultdict(list)
        for clause in prime_implicates(u, u.properties):
            excluded = negate(clause)
            assumed = tuple(sorted(lit for lit in excluded if lit[0] in u.exact))
            rest = excluded.difference(assumed)
            if assumed and len(rest) == 2:
                (q, q_value), (p, p_value) = sorted(rest, key=lambda lit: lit[1])
                if p_value and not q_value:
                    conditions[p, q].append(assumed)
        return dict(sorted(conditions.items()))

    def write_conditions(self, output: TextIO, *, as_csv: bool = False) -> None:
        """List the minimal conditions and compare each result to the unconditional table."""
        writer = csv.writer(output, lineterminator="\n")
        if as_csv:
            writer.writerow(["premise", "conclusion", "assumed", "unconditional", "rules"])
        else:
            print("| Implication | Each alternative suffices | Without assumptions |\n|---|---|---|", file=output)
        for (p, q), patterns in self.conditions().items():
            old = (self.baseline or self).status[p, q]
            if as_csv:
                for pattern in patterns:
                    rules = self.evidence.rules(dict(pattern) | {p: True}, {q: True})
                    writer.writerow([p, q, show(pattern), old, " | ".join(rules)])
            else:
                choices = " or ".join(f"`{show(h)}`" for h in patterns)
                print(f"| {p} ⇒ {q} | {choices} | {old} |", file=output)

    def _symbol(self, p: str, q: str) -> str:
        if p == q:
            return "—"
        if (p, q) in self.index:
            return str(self.index[p, q])
        return "Y" if self.status[p, q] == "implied" else "?"

    def write_table(self, output: TextIO) -> None:
        """Give a compact table and the key to its countermodels."""
        if self.baseline:
            print(f"Assuming {show(self.assumed.items())}, the rules fix "
                  f"{show(self.fixed.items()) or 'none of the fourteen properties'}.", file=output)
            if not self.eligible:
                print("No checked model witnesses all the assumptions together.", file=output)
            elif all(w.supercompact for w in self.eligible):
                print("All recorded witnesses for these assumptions require a supercompact cardinal.", file=output)
            for (p, q), status in self.status.items():
                if status != "implied":
                    continue
                old = self.baseline.status[p, q]
                if old == "refuted":
                    print(f"{p} ⇒ {q} now follows and has a countermodel without the assumptions.", file=output)
                elif old == "undetermined":
                    print(f"{p} ⇒ {q} now follows and is undecided without the assumptions.", file=output)
            print(file=output)
            if not self.status:
                print("Fewer than two properties remain.", file=output)
                return
        counts = Counter(self.status.values())
        print(f"The rules imply {counts['implied']} of the {len(self.status)} implications. "
              f"Countermodels refute {counts['refuted']}, leaving {counts['undetermined']} undecided.\n",
              file=output)
        print("Read from row to column. Y means implied, a number identifies a countermodel "
              "and ? means undecided. The diagonal is omitted.\n", file=output)
        print("| ⇒ | " + " | ".join(self.names) + " |", file=output)
        print("|---|" + ":---:|" * len(self.names), file=output)
        for p in self.names:
            print(f"| {p} | " + " | ".join(self._symbol(p, q) for q in self.names) + " |", file=output)
        if not self.models:
            return
        print("\nEach string uses the column order above. A question mark leaves that property "
              "unspecified.\n", file=output)
        print("| No. | Signs | Countermodel |\n|---:|---|---|", file=output)
        for i, w in enumerate(self.models, 1):
            values = self.evidence.known[w.label]
            signs = "".join("+" if values.get(p) else "-" if p in values else "?" for p in self.names)
            assumption = " (supercompact cardinal)" if w.supercompact else ""
            print(f"| {i} | `{signs}` | `{w.label}`{assumption} |", file=output)

    def write_csv(self, output: TextIO) -> None:
        """Identify the input claims needed to replay each answer."""
        writer = csv.writer(output, lineterminator="\n")
        extra = ["assumed", "unconditional"] if self.baseline else []
        writer.writerow(["premise", "conclusion", "status", "number", "countermodel", "large_cardinal", "rules",
                         *extra])
        for (p, q), status in self.status.items():
            number = self.index.get((p, q))
            model = self.models[number - 1] if number else None
            if model:
                rules = self.evidence.rules(self.evidence.direct[model.label], self.assumed | {p: True, q: False})
            elif status == "implied":
                rules = self.evidence.rules(self.assumed | {p: True}, {q: True})
            else:
                rules = []
            comparison = [show(self.assumed.items()), self.baseline.status[p, q]] if self.baseline else []
            writer.writerow([p, q, status, number or "", model.label if model else "",
                             "supercompact cardinal" if model and model.supercompact else "",
                             " | ".join(rules), *comparison])
