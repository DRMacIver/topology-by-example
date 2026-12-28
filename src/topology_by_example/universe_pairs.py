"""Proofs and simultaneous countermodels for directed implications among the further properties."""

from __future__ import annotations

import csv
from collections import Counter
from itertools import permutations
from typing import TextIO

from pysat.examples.hitman import Hitman

from .universe_matrix import ModelEvidence, Witness
from .universes import Universe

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

    def __init__(self, universe: Universe):
        self.evidence = evidence = ModelEvidence(universe)
        self.names = evidence.further
        self.status: dict[Pair, str] = {}
        available: dict[Pair, list[Witness]] = {}
        for p, q in permutations(self.names, 2):
            pattern = ((p, True), (q, False))
            if not universe.allows(pattern):
                self.status[p, q] = "implied"
                continue
            models = [w for w in evidence.witnesses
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

    def _symbol(self, p: str, q: str) -> str:
        if p == q:
            return "—"
        if (p, q) in self.index:
            return str(self.index[p, q])
        return "Y" if self.status[p, q] == "implied" else "?"

    def write_table(self, output: TextIO) -> None:
        """Give a compact table and the key to its countermodels."""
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
        writer.writerow(["premise", "conclusion", "status", "number", "countermodel", "large_cardinal", "rules"])
        for (p, q), status in self.status.items():
            number = self.index.get((p, q))
            model = self.models[number - 1] if number else None
            if model:
                rules = self.evidence.rules(self.evidence.direct[model.label], {p: True, q: False})
            elif status == "implied":
                rules = self.evidence.rules({p: True}, {q: True})
            else:
                rules = []
            writer.writerow([p, q, status, number or "", model.label if model else "",
                             "supercompact cardinal" if model and model.supercompact else "",
                             " | ".join(rules)])
