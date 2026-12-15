"""Classic Six profile accounting shared by the book and the site.

The input is the self-checking Lean export, including the candidate lists.
These views never try to reconstruct rank membership from a space's known
properties or from hand-maintained totals.
"""
from __future__ import annotations

import re
from collections import Counter
from dataclasses import dataclass
from pathlib import Path

EXPORT = Path("lean/TopologyByExample/Generated/CardinalRanks.lean")
NS = "TopologyByExample.Cardinals."
SYMBOLS = ("ℵ₀", "𝔠", "c", "d", "w", "L", "χ", "|X|")
QUANTITIES = ("Countable infinity", "Continuum", "Cellularity", "Density", "Weight",
              "Lindelöf degree", "Character", "Cardinality")


@dataclass(frozen=True)
class Witness:
    assumption: str
    construction: str
    theorem: str


WITNESSES = {
    "zfcWitnessRanks": Witness("zfc", "Finite sums", "zfcWitnessRanks_realised"),
    "[BranchCube.apexRank, branchFortRank]": Witness(
        "zfc", "Branch cube with an apex", "Coverage.zfc_realised"),
    "RankedCube.ranks": Witness("zfc", "Ranked cube", "RankedCube.ranks_realised"),
    "[Coverage.firstCountable]": Witness(
        "zfc", "Finite labels on the real line", "Coverage.firstCountable_realised"),
    "IndependentCube.ranks": Witness(
        "zfc", "Independent family in a cube", "IndependentCube.ranks_realised"),
    "[Coverage.high]": Witness("zfc", "Branches and countable limits", "NodeTree.rank_realised"),
    "IndependentCube.gaps": Witness(
        "large", "Independent family in a cube", "IndependentCube.gaps_realised"),
    "largePowerRanks": Witness("power", "Sums above the continuum", "largePowerRanks_realised"),
    "mixedPowerRanks": Witness("mixed", "Sums on both sides of 𝔠", "mixedPowerRanks_realised"),
    "topGaps": Witness("large", "Finite labels on the real line", "topGaps_realised"),
    "bucketBRanksLit": Witness("zfc", "Marked finite subsets of a cube", "markedRanks_realised"),
    "[walkRank]": Witness("zfc", "Walks on ordinals", "walkRank_realised"),
    "[Coverage.smallDegree]": Witness(
        "bases", "First-countable base system", "Coverage.smallDegree_realised"),
    "peakChRanks": Witness("plateau", "Marked cubes and sums", "peakRanks_realised"),
    "peakGapRanks": Witness("plateau", "Marked cubes and sums", "peakRanks_realised"),
    "plateauChRanks": Witness("plateau", "Cubes and sums", "plateauRanks_realised"),
    "plateauGapRanks": Witness("plateau", "Cubes and sums", "plateauRanks_realised"),
    "condWitnessRanks": Witness("large", "Finite sums", "strict_independence_677_profiles"),
    "gapSums": Witness("large", "Additional sums", "strict_independence_gapSums"),
    "RankedCube.gaps": Witness("large", "Ranked cube", "strict_independence_gapRanks"),
    "branchGaps": Witness("large", "Branch cube with an apex", "strict_independence_branchGaps"),
    "successorGaps": Witness("large", "Successor constructions", "strict_independence_gapRanks"),
}
ASSUMPTIONS = {
    "zfc": "ZFC",
    "ch": "CH",
    "gch": "GCH",
    "sch": "SCH",
    "bases": "CH and the base system on ℵ₂",
    "large": "ℵ₆ < 𝔠",
    "power": "At least five cardinals strictly between 𝔠 and 2^𝔠",
    "plateau": "ℵ₆ < 𝔠 and at least five cardinals strictly between 𝔠 and 2^ℵ₁",
    "mixed": "ℵ₃ < 𝔠 and at least five cardinals strictly between 𝔠 and 2^𝔠",
}
EXCLUSIONS = {
    "ch": ("CH", "gapProfile_not_realised_of_ch"),
    "gch": ("GCH", "nonGchProfile_not_realised_of_gch"),
}


@dataclass(frozen=True)
class Row:
    rank: str
    witness: Witness | None
    excluded: str | None
    excluded_sch: bool

    @property
    def gap(self) -> int:
        return int(self.rank[1]) - 1

    @property
    def order(self) -> str:
        levels = [[] for _ in range(int(max(self.rank)) + 1)]
        for symbol, rank in zip(SYMBOLS, self.rank, strict=True):
            levels[int(rank)].append(symbol)
        return " < ".join(" = ".join(group) for group in levels)

    @property
    def status(self) -> str:
        return self.witness.assumption if self.witness else "unresolved"


_BLOCK = re.compile(r'^  unless profileDigits (.+?) == String.join \[\n((?:  "[0-7]+",?\n?)+)\] do$', re.M)


def read_lists(path: Path) -> dict[str, frozenset[str]]:
    source = path.read_text(encoding="utf-8")
    out = {}
    for name, body in _BLOCK.findall(source):
        code = "".join(re.findall(r'"([0-7]+)"', body))
        if name in out or len(code) % 8:
            raise ValueError(f"Invalid list of ranks in {name}")
        rows = frozenset(code[i:i + 8] for i in range(0, len(code), 8))
        if len(rows) * 8 != len(code):
            raise ValueError(f"Repeated rank in {name}")
        out[name] = rows
    expected = {"zfcCandidates", "schObstructions", "chCandidates", "gchCandidates", *WITNESSES}
    if out.keys() != expected or len(out) != source.count("run_cmd do"):
        raise ValueError(f"Unexpected Classic Six rank lists in {path}: {expected ^ out.keys()}")
    return out


class Ledger:
    symbols = SYMBOLS
    quantities = QUANTITIES
    assumptions = ASSUMPTIONS
    exclusions = EXCLUSIONS
    namespace = NS

    def __init__(self, root: Path):
        lists = read_lists(root / EXPORT)
        candidates = lists["zfcCandidates"]
        ch, gch = lists["chCandidates"], lists["gchCandidates"]
        if not gch <= ch <= candidates or ch != {r for r in candidates if r[1] == "1"}:
            raise ValueError("Inconsistent restrictions on the continuum")
        witness = {}
        for name, item in WITNESSES.items():
            for code in lists[name]:
                if code in witness or code not in candidates:
                    raise ValueError(f"Duplicate or inadmissible profile {code} in {name}")
                witness[code] = item
        if gch != {k for k, w in witness.items() if w.assumption in {"zfc", "bases"}}:
            raise ValueError("The GCH profile partition has changed")
        if any(k in ch and v.assumption in {"large", "mixed"} for k, v in witness.items()):
            raise ValueError("A claimed gap profile is compatible with CH")
        if any(k not in ch - gch and v.assumption == "power" for k, v in witness.items()):
            raise ValueError("Power witnesses must satisfy the CH rule and fail the GCH rule")
        if ((lists["plateauChRanks"] | lists["peakChRanks"]) - (ch - gch)
                or (lists["plateauGapRanks"] | lists["peakGapRanks"]) & ch):
            raise ValueError("Incorrect partition of witnesses using the power set of ℵ₁")
        sch = lists["schObstructions"]
        if sch != {k for k in candidates if k[6] == k[0] and k[1] < k[3]
                   and int(k[3]) + 1 < int(k[7])}:
            raise ValueError("Inconsistent SCH obstruction")
        self.n_sch = len(candidates) - len(sch)
        self.rows = tuple(Row(k, witness.get(k), "ch" if k not in ch else
                              "gch" if k not in gch else None, k in sch) for k in sorted(candidates))
        self.statuses = Counter(r.status for r in self.rows)
        self.by_gap = Counter(r.gap for r in self.rows)
        self.witnessed = Counter(r.gap for r in self.rows if r.witness)
        self.below = sum(r.rank[1] > max(r.rank[2:]) for r in self.rows)
        self.n_ch = len(ch)
        self.n_gch = len(gch)
        self.n_unresolved = len(candidates) - len(witness)
        self.n_witnesses = len(witness)

    def together(self, *assumptions: str) -> int:
        """Count simultaneous witnesses, given the specified set of assumptions."""
        active = {"zfc", *assumptions}
        if "gch" in active:
            active.add("ch")
        if "plateau" in active:
            active.update({"large", "power"})
        if "bases" in active and "ch" not in active:
            raise ValueError("The base system uses CH")
        if "mixed" in active:
            active.add("power")
        if "power" in active and "large" in active:
            active.add("mixed")
        if "power" in active and "gch" in active:
            raise ValueError("GCH precludes five intermediate cardinals")
        if active.intersection({"large", "mixed"}) and "ch" in active:
            raise ValueError("CH precludes the large-continuum construction")
        if not active <= ASSUMPTIONS.keys():
            raise ValueError("Unknown hypothesis")
        if "sch" in active and any(r.excluded_sch and r.status in active for r in self.rows):
            raise ValueError("An assumed construction conflicts with SCH")
        return sum(self.statuses[k] for k in active)
