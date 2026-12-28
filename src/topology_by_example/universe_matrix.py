"""Single-property questions and complete assignments, with references to the checked inputs."""

from __future__ import annotations

import csv
from collections import Counter
from collections.abc import Iterator
from dataclasses import dataclass
from typing import TextIO

from .universes import Literal, Universe, Values, joint_label, show, studied


@dataclass(frozen=True)
class Witness:
    label: str
    supercompact: bool = False


@dataclass(frozen=True)
class Answer:
    """Either a deduction, or the two *separate* searches for simultaneous witnesses."""

    forced: bool | None = None
    positive: Witness | None = None
    negative: Witness | None = None

    @property
    def status(self) -> str:
        if self.forced is not None:
            return "implied" if self.forced else "refuted"
        if self.positive and self.negative:
            return "independent"
        if self.positive or self.negative:
            return "positive only" if self.positive else "negative only"
        return "unknown"

    @property
    def conditional(self) -> bool:
        return any(w and w.supercompact for w in (self.positive, self.negative))

    @property
    def symbol(self) -> str:
        code = {"implied": "Y", "refuted": "N", "independent": "±",
                "positive only": "+", "negative only": "−", "unknown": "?"}
        return code[self.status] + ("†" if self.conditional else "")


@dataclass
class Profile:
    theorem: str
    exact: Values
    answers: dict[str, Answer]
    complete: dict[tuple[bool, ...], Witness]


class ModelEvidence:
    """Named claims, their separate consequences and the rules needed to replay them."""

    def __init__(self, universe: Universe):
        if universe.level:
            raise ValueError("model claims require Lean evidence")
        self.universe = u = universe
        self.further = studied(u, further=True)
        # A named profile is checked with all exact values, even if the YAML
        # uses a shorter description from which the others follow.
        self.profiles: dict[str, Profile] = {}
        self.direct: dict[str, Values] = {}
        self.by_row: dict[tuple[bool, ...], Profile] = {}
        for item, values in u.tables.realised():
            if "lean" not in item:
                continue
            name = item["lean"].rsplit(".", 1)[-1]
            exact = u.assignment(values)
            signs = tuple(exact.values())
            if name in self.profiles or signs in self.by_row:
                raise ValueError(f"duplicate exact profile {name}")
            self.profiles[name] = self.by_row[signs] = Profile(item["lean"], exact, {}, {})
            self.direct[item["lean"]] = exact

        witnesses = [Witness(label) for label in self.direct]
        for item in u.tables.joint:
            label = joint_label(item)
            if label in self.direct:
                raise ValueError(f"duplicate claim {label}")
            values = u.profiles[label]
            if "profile" in item:
                values = self.profiles[item["profile"]].exact | values
            self.direct[label] = values
            witnesses.append(Witness(label, item.get("supercompact", False)))
        # A conditional construction counts only when no unconditional one suffices.
        witnesses.sort(key=lambda w: w.supercompact)
        self.witnesses = witnesses
        self.known = u.closed(self.direct)

    def rules(self, facts: Values, conclusions: Values) -> list[str]:
        """Named rules which, with the recorded facts, imply all the conclusions."""
        names = {}
        for key, sign in conclusions.items():
            if facts.get(key) == sign:
                continue
            core = self.universe.exclusion((*facts.items(), (key, not sign)))
            for clause in core:
                names[self.universe.theorem_names[clause]] = None
        return list(names)


class Matrix(ModelEvidence):
    """Use only named profile and joint claims submitted to the kernel checker.

    A rule may force a value on the entire row. Otherwise the same existential
    claim must supply all exact values and the further sign, after deduction.
    Do not mix library summaries, separate claims or possible SAT completions.
    """

    def __init__(self, universe: Universe):
        super().__init__(universe)
        found: dict[tuple[str, Literal], Witness] = {}
        for witness in self.witnesses:
            known = self.known[witness.label]
            if not all(k in known for k in universe.exact):
                continue
            profile = self.by_row[tuple(known[k] for k in universe.exact)]
            for k in self.further:
                if k in known:
                    found.setdefault((profile.theorem, (k, known[k])), witness)
            if all(k in known for k in self.further):
                profile.complete.setdefault(tuple(known[k] for k in self.further), witness)

        for profile in self.profiles.values():
            forced = self.known[profile.theorem]
            for k in self.further:
                if k in forced:
                    profile.answers[k] = Answer(forced[k])
                else:
                    profile.answers[k] = Answer(
                        positive=found.get((profile.theorem, (k, True))),
                        negative=found.get((profile.theorem, (k, False))),
                    )

    def selected(self, name: str | None) -> Iterator[tuple[str, Profile]]:
        if name is None:
            yield from self.profiles.items()
        else:
            yield name, self.profiles[name]

    def write_summary(self, output: TextIO, name: str | None = None, *, as_csv: bool = False) -> None:
        """Count answers by property, preserving the hypothesis of each selected witness."""
        counts: dict[str, Counter[tuple[str, bool]]] = {key: Counter() for key in self.further}
        for _, profile in self.selected(name):
            for key, answer in profile.answers.items():
                counts[key][answer.status, answer.conditional] += 1
        if as_csv:
            # Disjoint columns so each row sums to the number of selected profiles.
            columns = [(status, False) for status in ("implied", "refuted", "unknown")]
            columns += [(status, conditional)
                        for status in ("independent", "positive only", "negative only")
                        for conditional in (False, True)]
            writer = csv.writer(output, lineterminator="\n")
            writer.writerow(["property", *(s.replace(" ", "_") + ("_supercompact" if c else "")
                                           for s, c in columns)])
            for key, row in counts.items():
                writer.writerow([key, *(row[column] for column in columns)])
            return

        def cell(row: Counter[tuple[str, bool]], *statuses: str) -> str:
            conditional = sum(row[s, True] for s in statuses)
            total = conditional + sum(row[s, False] for s in statuses)
            return f"{total} ({conditional}†)" if conditional else str(total)

        print("| Property | Both occur | Decided | One occurs | Neither |", file=output)
        print("|---|---:|---:|---:|---:|", file=output)
        for key, row in [*counts.items(), ("Total", sum(counts.values(), Counter()))]:
            cells = (cell(row, "independent"), cell(row, "implied", "refuted"),
                     cell(row, "positive only", "negative only"), cell(row, "unknown"))
            print(f"| {key} | " + " | ".join(cells) + " |", file=output)
        print("\nThe counts in parentheses (†) are included in their entries. "
              "In these cases every recorded witness to one sign assumes a supercompact cardinal.",
              file=output)

    def complete_assignments(self, name: str | None = None) -> Iterator[tuple[str, Profile, Values, Witness]]:
        """One witness per distinct assignment, preferring unconditional constructions."""
        for key, p in self.selected(name):
            for signs, witness in sorted(p.complete.items()):
                yield key, p, dict(zip(self.further, signs, strict=True)), witness

    def write_full_table(self, output: TextIO, name: str | None = None) -> None:
        """Display only assignments realised in a single model."""
        print("Each row gives all signs in a single model. "
              "† marks a witness requiring a supercompact cardinal.\n", file=output)
        print("The exact signs are in the order " + ", ".join(self.universe.exact) + ".\n", file=output)
        print("| Profile | Exact | " + " | ".join(self.further) + " | Witness |", file=output)
        print("|---|---|" + ":---:|" * len(self.further) + "---|", file=output)
        for key, p, further, witness in self.complete_assignments(name):
            signs = "".join("+" if v else "-" for v in p.exact.values())
            extra = " | ".join("+" if v else "−" for v in further.values())
            mark = "†" if witness.supercompact else ""
            print(f"| `{key}` | `{signs}` | {extra} | `{witness.label}`{mark} |", file=output)

    def write_full_csv(self, output: TextIO, name: str | None = None) -> None:
        """Give the single checked claim and all rules needed for the entire assignment."""
        writer = csv.writer(output, lineterminator="\n")
        writer.writerow(["profile", "exact", "further", "witness", "supercompact", "rules"])
        for _, p, further, witness in self.complete_assignments(name):
            rules = self.rules(self.direct[witness.label], p.exact | further)
            writer.writerow([p.theorem, show(p.exact.items()), show(further.items()), witness.label,
                             str(witness.supercompact).lower(), " | ".join(rules)])

    def write_table(self, output: TextIO, name: str | None = None) -> None:
        """One compact row per profile. The exact pattern uses the order in the legend."""
        print("The exact signs are in the order " + ", ".join(self.universe.exact) + ".", file=output)
        print("Y and N mean implied and refuted. ± means both signs have witnesses. "
              "+ and − give the only witnessed sign. ? means neither sign has a witness. "
              "† marks a witness requiring a supercompact cardinal.\n", file=output)
        print("Allowed counts the assignments to all further properties consistent with the rules. "
              "Full counts those witnessed by a single model.\n", file=output)
        print("| Profile | Exact | " + " | ".join(self.further) + " | Allowed | Full |", file=output)
        print("|---|---|" + ":---:|" * len(self.further) + "---:|---:|", file=output)
        for key, p in self.selected(name):
            signs = "".join("+" if v else "-" for v in p.exact.values())
            answers = " | ".join(a.symbol for a in p.answers.values())
            allowed = self.universe.count(p.exact.items(), self.further)
            print(f"| `{key}` | `{signs}` | {answers} | {allowed} | {len(p.complete)} |", file=output)

    def write_csv(self, output: TextIO, name: str | None = None) -> None:
        """List the input proofs for all deductions, including those within witnesses."""
        writer = csv.writer(output, lineterminator="\n")
        writer.writerow(["profile", "exact", "property", "status", "deduction",
                         "positive", "positive_supercompact", "positive_rules",
                         "negative", "negative_supercompact", "negative_rules"])
        for _, p in self.selected(name):
            for key, a in p.answers.items():
                deduction = self.rules(p.exact, {key: a.forced}) if a.forced is not None else []
                row = [p.theorem, show(p.exact.items()), key, a.status, " | ".join(deduction)]
                for sign, w in ((True, a.positive), (False, a.negative)):
                    if w:
                        rules = self.rules(self.direct[w.label], p.exact | {key: sign})
                        row.extend([w.label, str(w.supercompact).lower(), " | ".join(rules)])
                    else:
                        row.extend(["", "", ""])
                writer.writerow(row)
