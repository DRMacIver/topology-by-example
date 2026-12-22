"""Topological cardinal functions and their order calculus.

Each edge is a weak or strict inequality, with a proof trail back to binary
properties, named theorems and direct computations. Equality contributes both
directions. Constants are only partially ordered strictly: in particular the
continuum can equal aleph one. The node "card" is internal to the inequality
calculus. The public cardinality is always "size".
"""
from __future__ import annotations

from collections.abc import Iterable
from dataclasses import dataclass
from functools import lru_cache
from pathlib import Path
import re

from .records import compact
from .yaml_load import safe_load_yaml

try:
    from . import _query
except ImportError:  # pragma: no cover - the extension is built by `uv sync`
    _query = None  # type: ignore[assignment]


@dataclass(frozen=True)
class Function:
    name: str
    symbol: str
    property: str
    definition: str
    domain: str = ""


FUNCTIONS = {
    "size": Function("Cardinality", "|X|", "countable", "The number of points of the space."),
    "weight": Function("Weight", "w", "second-countable", "The least size of a basis of open sets."),
    "density": Function("Density", "d", "separable", "The least size of a dense subset."),
    "cellularity": Function("Cellularity", "c", "countable-chain-condition",
                            "The supremum of the sizes of pairwise disjoint families of nonempty open sets."),
    "lindelofDegree": Function("Lindelöf degree", "L", "lindelof",
                              "The least bound on the size of a subcover that can be chosen from each open cover."),
    "character": Function("Character", "χ", "first-countable",
                          "The supremum over points of the least size of a neighbourhood basis at the point."),
    "piWeight": Function("π-weight", "πw", "countable-pi-weight",
                         "The least size of a family of nonempty open sets such that every nonempty open set "
                         "contains a member of the family."),
    "networkWeight": Function("Network weight", "nw", "countable-network",
                              "The least size of a family of subsets such that every open set is a union of members."),
    "piCharacter": Function("π-character", "πχ", "countable-pi-character",
                            "At each point take the least size of a family of nonempty open sets such that "
                            "every neighbourhood of the point contains a member. Take the supremum over points."),
    "pseudocharacter": Function("Pseudocharacter", "ψ", "gdelta-points",
                                "At each point take the least number of open sets whose intersection is "
                                "the singleton consisting of that point. Take the supremum over points.", "t1"),
    "tightness": Function("Tightness", "t", "countable-tightness",
                          "The least κ such that whenever a point belongs to the closure of a set, "
                          "it belongs to the closure of some subset of size at most κ."),
    "spread": Function("Spread", "s", "countable-spread", "The supremum of the sizes of discrete subspaces."),
    "extent": Function("Extent", "e", "countable-extent", "The supremum of the sizes of closed discrete subspaces."),
    "hereditaryDensity": Function("Hereditary density", "hd", "hereditarily-separable",
                                  "The supremum of the densities of all subspaces."),
    "hereditaryLindelof": Function("Hereditary Lindelöf degree", "hL", "hereditarily-lindelof",
                                   "The supremum of the Lindelöf degrees of all subspaces."),
}
NS = "TopologyByExample.Cardinals."
SMALL = ("zero", "one", "2", "3", "4", "5", "6", "7", "8", "10", "12", "13", "15", "26", "31", "84", "93",
         "377", "676", "2197", "13202", "233289", "234255")
CONSTANTS = {
    "zero": "0", "one": "1", **{k: k for k in SMALL[2:]},
    "aleph0": "ℵ₀", "aleph1": "ℵ₁", "aleph2": "ℵ₂", "c": "𝔠", "succC": "𝔠⁺",
    "powerOne": "2^ℵ₁", "power": "2^𝔠", "doublePowerOne": "2^(2^ℵ₁)", "doublePower": "2^(2^𝔠)",
    "cofContinuum": "cf(𝔠)", "logPower": "log(2^𝔠)", "sepCountable": "sepω(𝔠)",
    "dominatingReal": "cof(ℕ^𝔠, ≤)", "uniformWeight": "max(𝔠, χ(𝒱))",
    "boundingStar": "𝔟*", "densityZeroCof": "cof(𝒵₀)", "ordinalFanCof": "cof(P)",
    "dominating": "𝔡", "dominatingOne": "𝔡(ω₁)", "hyperCharacter": "χ(𝒰)", "uniformCharacter": "χ(𝒱)",
}
STANDARD = NS + "Standard."
CHARACTERISTICS = "TopologyByExample.CardinalCharacteristics."
SUCCESSORS = (("aleph0", "aleph1"), ("aleph1", "aleph2"), ("c", "succC"))
# Relations on the constants. The catalogue verifier checks the indicated bounds on
# each characteristic, including the two fixed choices of ultrafilter.
INTERVALS = {
    "boundingStar": ("aleph1", "dominating", STANDARD + "aleph_one_le_boundingStar",
                     STANDARD + "boundingStar_le_dominatingNumber"),
    "densityZeroCof": ("dominating", "c", STANDARD + "dominating_le_densityZeroCof",
                       STANDARD + "densityZeroCof_le_continuum"),
    "ordinalFanCof": ("aleph1", "powerOne", STANDARD + "aleph_one_le_ordinalFanCof",
                      STANDARD + "ordinalFanCof_le_power_one"),
    "cofContinuum": ("aleph1", "c", STANDARD + "aleph_one_le_cofContinuum", "Ordinal.cof_ord_le"),
    "logPower": ("aleph1", "c", STANDARD + "aleph_one_le_logPower", STANDARD + "logPower_le_continuum"),
    "sepCountable": ("aleph1", "c", STANDARD + "aleph_one_le_sepCountable", STANDARD + "sepCountable_le_continuum"),
    "dominating": ("aleph1", "c", STANDARD + "aleph_one_le_dominating",
                   CHARACTERISTICS + "dominatingNumber_le_continuum"),
    "dominatingOne": ("aleph2", "powerOne", STANDARD + "aleph_two_le_dominatingOne",
                      STANDARD + "dominatingOne_le_power_aleph_one"),
    "hyperCharacter": ("aleph1", "c", STANDARD + "aleph_one_le_hyperCharacter",
                       STANDARD + "hyperCharacter_le_continuum"),
    "uniformCharacter": ("aleph2", "powerOne", STANDARD + "aleph_two_le_uniformCharacter",
                         STANDARD + "uniformCharacter_le_powerOne"),
}
FIXED = frozenset(INTERVALS) | {"dominatingReal", "uniformWeight"}
POWERS = (("aleph0", "c"), ("aleph1", "powerOne"), ("c", "power"),
          ("powerOne", "doublePowerOne"), ("power", "doublePower"))
SYMBOLS = {**CONSTANTS, **{k: f.symbol for k, f in FUNCTIONS.items()}, "card": "max(ℵ₀, |X|)"}
FLOORED = ("card", *list(FUNCTIONS)[1:])


@dataclass(frozen=True)
class Bridge:
    """A binary property equivalent to a cardinal statement."""
    left: str
    op: str
    right: str
    proof: str = "Iff.rfl"
    domain: str = ""


BRIDGES = {
    f.property: Bridge(k, "=", "aleph0", NS + k + (
        "_countable_iff" if k.startswith("hereditary") else "_eq_aleph0_iff"), f.domain)
    for k, f in FUNCTIONS.items() if k != "size"
}
BRIDGES.update({
    "countable": Bridge("size", "≤", "aleph0", "Cardinal.mk_le_aleph0_iff"),
    "finite": Bridge("size", "<", "aleph0", "Cardinal.mk_lt_aleph0_iff"),
    "empty-space-property": Bridge("size", "=", "zero", "Cardinal.mk_eq_zero_iff"),
    "subsingleton": Bridge("size", "≤", "one", "Cardinal.le_one_iff_subsingleton"),
    "at-least-three-points": Bridge("3", "≤", "size"),
    "at-least-four-points": Bridge("4", "≤", "size"),
    "countably-infinite": Bridge("size", "=", "aleph0"),
    "cardinality-aleph-one": Bridge("size", "=", "aleph1"),
    "cardinality-c": Bridge("size", "=", "c"),
    "cardinality-at-most-c": Bridge("size", "≤", "c"),
    "cardinality-less-than-c": Bridge("size", "<", "c"),
    "cardinality-2-to-c": Bridge("size", "=", "power"),
    "cardinality-at-most-2-to-c": Bridge("size", "≤", "power"),
    "cardinality-less-than-2-to-c": Bridge("size", "<", "power"),
    "density-at-most-c": Bridge("density", "≤", "c"),
    "weight-at-most-c": Bridge("weight", "≤", "c", NS + "weight_le_continuum_iff"),
})


@dataclass(frozen=True)
class Rule:
    """A weak inequality, given a property and/or other weak inequalities."""
    left: str
    right: str
    theorem: str
    guard: str | tuple[str, ...] = ""
    needs: tuple[tuple[str, str], ...] = ()

    @property
    def guards(self) -> tuple[str, ...]:
        if isinstance(self.guard, str):
            return (self.guard,) if self.guard else ()
        return self.guard


ORDERS = (
    ("cellularity", "density"), ("density", "piWeight"), ("piWeight", "weight"),
    ("density", "networkWeight"), ("networkWeight", "weight"), ("networkWeight", "card"),
    ("lindelofDegree", "networkWeight"), ("character", "weight"), ("piCharacter", "character"),
    ("piCharacter", "piWeight"), ("tightness", "character"), ("pseudocharacter", "character", "t1"),
    ("pseudocharacter", "card", "t1"), ("extent", "spread"), ("extent", "lindelofDegree"),
    ("cellularity", "spread"), ("density", "hereditaryDensity"),
    ("lindelofDegree", "hereditaryLindelof"), ("spread", "hereditaryDensity"),
    ("spread", "hereditaryLindelof"), ("hereditaryDensity", "networkWeight"),
    ("hereditaryLindelof", "networkWeight"), ("tightness", "networkWeight"),
    ("tightness", "hereditaryDensity"),
    ("pseudocharacter", "hereditaryLindelof", "t2"),
)
RULES = (
    *(Rule(a, b, a + "_le_" + b, *guard) for a, b, *guard in ORDERS),
    *(Rule("aleph0", k, "aleph0_le_" + k) for k in FLOORED),
    Rule("card", "cellularity", "Standard.card_le_cellularity_of_almostDiscrete", "almost-discrete"),
    Rule("lindelofDegree", "extent", "Standard.lindelofDegree_le_extent_of_almostDiscrete", "almost-discrete"),
    Rule("piWeight", "cellularity", "Standard.piWeight_le_cellularity_of_scattered", "scattered"),
    Rule("piCharacter", "tightness", "Standard.piCharacter_le_tightness_of_scattered", "scattered"),
    Rule("hereditaryDensity", "spread", "Standard.hereditaryDensity_le_spread_of_scattered", "scattered"),
    Rule("weight", "networkWeight", "Standard.weight_le_networkWeight_of_compact", ("compact", "t2")),
    Rule("character", "pseudocharacter", "Standard.character_le_pseudocharacter_of_compact", ("compact", "t2")),
    Rule("size", "card", "mk_le_card"),
    Rule("card", "cellularity", "card_le_cellularity_of_discrete", "discrete"),
    Rule("card", "extent", "card_le_extent_of_discrete", "discrete"),
    Rule("c", "extent", "continuum_le_extent_of_exists_closed_discrete", "closed-discrete-continuum"),
    Rule("card", "c", "card_le_continuum_of_weight_le_aleph0", "t0", (("weight", "aleph0"),)),
    Rule("weight", "c", "weight_le_continuum_of_card_le_aleph0", "", (("card", "aleph0"),)),
    Rule("card", "c", "card_le_continuum_of_density_le_continuum_of_character_le_aleph0",
         "t2", (("density", "c"), ("character", "aleph0"))),
    Rule("card", "c", "card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0",
         "t2", (("cellularity", "aleph0"), ("character", "aleph0"))),
    Rule("card", "c", "card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0",
         "t2", (("character", "aleph0"), ("lindelofDegree", "aleph0"))),
    Rule("density", "c", "density_le_continuum_of_ccc_lindelof_character_le_continuum",
         "t2", (("cellularity", "aleph0"), ("lindelofDegree", "aleph0"), ("character", "c"))),
    *(Rule("piWeight", k, "piWeight_le_of_density_piCharacter", "", (("density", k), ("piCharacter", k)))
      for k in SYMBOLS if k not in (*SMALL, "piWeight")),
    *(Rule("weight", k, "weight_le_of_card_character", "", (("card", k), ("character", k)))
      for k in SYMBOLS if k not in (*SMALL, "weight")),
)
INPUTS = frozenset(BRIDGES) | {g for r in RULES for g in r.guards}


@dataclass(frozen=True)
class ConstructionCardinalLaw:
    """A cardinal bound/identity for a topological construction (`sum`, `product`, `countable-power`,
    `power`, `one-point-compactification`, ...), consumed automatically by the query engine."""
    id: str
    operator: str
    left: dict
    op: str  # "=", "<=", ">="
    right: dict
    desc: str
    lean_lines: tuple[str, ...]
    lean_module: str
    guards: tuple[tuple[str, str, bool], ...] = ()  # (role: "arg0"|"arg1", prop_id, positive)
    exp_gt_zero: bool = False


def _res_fn(func: str) -> dict:
    return {"kind": "result_func", "func": func}


def _arg_fn(arg: int, func: str) -> dict:
    return {"kind": "arg_func", "arg": arg, "func": func}


def _max_term(left: dict, right: dict) -> dict:
    return {"kind": "max", "left": left, "right": right}


_EXP_TERM = {"kind": "exp"}


CONSTRUCTION_LAWS: tuple[ConstructionCardinalLaw, ...] = (
    # Disjoint union `A ⊕ B`: exact `max` identities
    *(
        ConstructionCardinalLaw(
            id=f"{func}-sum",
            operator="sum",
            left=_res_fn(func),
            op="=",
            right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
            desc=f"{func}(A ⊕ B) = max({func}(A), {func}(B))",
            lean_lines=(f"have _cb := TopologyByExample.Cardinals.{func}_sum ({{arg0}}) ({{arg1}})",),
            lean_module="TopologyByExample.Cardinals.Operators",
        )
        for func in ("card", "weight", "density", "cellularity", "lindelofDegree", "character")
    ),
    # Product `A × B`: unconditional upper bounds + guarded exact/extent bounds
    ConstructionCardinalLaw(
        id="density-prod-le",
        operator="product",
        left=_res_fn("density"),
        op="<=",
        right=_max_term(_arg_fn(0, "density"), _arg_fn(1, "density")),
        desc="density(A × B) ≤ max(density(A), density(B))",
        lean_lines=("have _cb := TopologyByExample.Cardinals.density_prod_le ({arg0}) ({arg1})",),
        lean_module="TopologyByExample.Cardinals.Operators",
    ),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-prod-le",
            operator="product",
            left=_res_fn(func),
            op="<=",
            right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
            desc=f"{func}(A × B) ≤ max({func}(A), {func}(B))",
            lean_lines=(
                f"have _cb : TopologyByExample.Cardinals.{func} (({{arg0}}) × ({{arg1}})) ≤ "
                f"max (TopologyByExample.Cardinals.{func} ({{arg0}})) (TopologyByExample.Cardinals.{func} ({{arg1}})) := by\n"
                "  by_cases hA : Nonempty ({arg0})\n"
                "  · by_cases hB : Nonempty ({arg1})\n"
                f"    · exact le_of_eq (TopologyByExample.Cardinals.{func}_prod ({{arg0}}) ({{arg1}}))\n"
                "    · haveI : IsEmpty (({arg0}) × ({arg1})) := ⟨fun p ↦ hB ⟨p.2⟩⟩\n"
                f"      exact (TopologyByExample.Cardinals.{func}_eq_aleph0_iff.mpr inferInstance).le.trans "
                f"((TopologyByExample.Cardinals.aleph0_le_{func} ({{arg0}})).trans (le_max_left _ _))\n"
                "  · haveI : IsEmpty (({arg0}) × ({arg1})) := ⟨fun p ↦ hA ⟨p.1⟩⟩\n"
                f"    exact (TopologyByExample.Cardinals.{func}_eq_aleph0_iff.mpr inferInstance).le.trans "
                f"((TopologyByExample.Cardinals.aleph0_le_{func} ({{arg0}})).trans (le_max_left _ _))",
            ),
            lean_module="TopologyByExample.Cardinals.Operators",
        )
        for func in ("weight", "character")
    ),
    ConstructionCardinalLaw(
        id="card-prod-le",
        operator="product",
        left=_res_fn("card"),
        op="<=",
        right=_max_term(_arg_fn(0, "card"), _arg_fn(1, "card")),
        desc="card(A × B) ≤ max(card(A), card(B))",
        lean_lines=(
            "have _cb : TopologyByExample.Cardinals.card (({arg0}) × ({arg1})) ≤ "
            "max (TopologyByExample.Cardinals.card ({arg0})) (TopologyByExample.Cardinals.card ({arg1})) := by\n"
            "  by_cases hA : Nonempty ({arg0})\n"
            "  · by_cases hB : Nonempty ({arg1})\n"
            "    · exact le_of_eq (TopologyByExample.Cardinals.card_prod ({arg0}) ({arg1}))\n"
            "    · haveI : IsEmpty (({arg0}) × ({arg1})) := ⟨fun p ↦ hB ⟨p.2⟩⟩\n"
            "      have h0 : TopologyByExample.Cardinals.card (({arg0}) × ({arg1})) = ℵ₀ := by simp [TopologyByExample.Cardinals.card]\n"
            "      exact h0.le.trans ((TopologyByExample.Cardinals.aleph0_le_card ({arg0})).trans (le_max_left _ _))\n"
            "  · haveI : IsEmpty (({arg0}) × ({arg1})) := ⟨fun p ↦ hA ⟨p.1⟩⟩\n"
            "    have h0 : TopologyByExample.Cardinals.card (({arg0}) × ({arg1})) = ℵ₀ := by simp [TopologyByExample.Cardinals.card]\n"
            "    exact h0.le.trans ((TopologyByExample.Cardinals.aleph0_le_card ({arg0})).trans (le_max_left _ _))",
        ),
        lean_module="TopologyByExample.Cardinals.Operators",
    ),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-prod-eq",
            operator="product",
            left=_res_fn(func),
            op="=",
            right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
            guards=(("arg0", "empty-space-property", False), ("arg1", "empty-space-property", False)),
            desc=f"{func}(A × B) = max({func}(A), {func}(B)) for nonempty factors",
            lean_lines=(
                "haveI : Nonempty ({arg0}) := not_isEmpty_iff.mp (by first | assumption | tauto | grind)",
                "haveI : Nonempty ({arg1}) := not_isEmpty_iff.mp (by first | assumption | tauto | grind)",
                f"have _cb := TopologyByExample.Cardinals.{func}_prod ({{arg0}}) ({{arg1}})",
            ),
            lean_module="TopologyByExample.Cardinals.Operators",
        )
        for func in ("card", "weight", "character")
    ),
    ConstructionCardinalLaw(
        id="extent-prod-compact-right",
        operator="product",
        left=_res_fn("extent"),
        op="<=",
        right=_arg_fn(0, "extent"),
        guards=(("arg1", "compact", True),),
        desc="extent(A × B) ≤ extent(A) when B is compact",
        lean_lines=(
            "haveI : CompactSpace ({arg1}) := by first | infer_instance | tauto | grind",
            "have _cb := TopologyByExample.Cardinals.Standard.extent_prod_compact_le (X := {arg0}) (Y := {arg1})",
        ),
        lean_module="TopologyByExample.Cardinals.LeafBundle001",
    ),
    ConstructionCardinalLaw(
        id="extent-prod-compact-left",
        operator="product",
        left=_res_fn("extent"),
        op="<=",
        right=_arg_fn(1, "extent"),
        guards=(("arg0", "compact", True),),
        desc="extent(A × B) ≤ extent(B) when A is compact",
        lean_lines=(
            "haveI : CompactSpace ({arg0}) := by first | infer_instance | tauto | grind",
            "have _cb := (TopologyByExample.Cardinals.extent_homeomorph (Homeomorph.prodComm ({arg0}) ({arg1}))).le.trans "
            "(TopologyByExample.Cardinals.Standard.extent_prod_compact_le (X := {arg1}) (Y := {arg0}))",
        ),
        lean_module="TopologyByExample.Cardinals.LeafBundle001",
    ),
    # Countable power `ℕ → A`
    ConstructionCardinalLaw(
        id="weight-countable-power-le",
        operator="countable-power",
        left=_res_fn("weight"),
        op="<=",
        right=_arg_fn(0, "weight"),
        desc="weight(ℕ → A) ≤ weight(A)",
        lean_lines=(
            "have _cb := TopologyByExample.Cardinals.Standard.weight_power_le (I := ℕ) (X := {arg0}) "
            "(κ := TopologyByExample.Cardinals.weight ({arg0})) "
            "(by simpa using TopologyByExample.Cardinals.aleph0_le_weight ({arg0})) le_rfl",
        ),
        lean_module="TopologyByExample.Cardinals.StandardOrdinals",
    ),
    ConstructionCardinalLaw(
        id="weight-countable-power-ge",
        operator="countable-power",
        left=_arg_fn(0, "weight"),
        op="<=",
        right=_res_fn("weight"),
        desc="weight(A) ≤ weight(ℕ → A) via diagonal embedding",
        lean_lines=(
            "have _cb := TopologyByExample.Cardinals.Standard.weight_le_of_embedding "
            "(f := fun (z : {arg0}) (_ : ℕ) ↦ z) "
            "(Function.LeftInverse.isEmbedding (f := fun u : ℕ → {arg0} ↦ u 0) (fun _ ↦ rfl) (continuous_apply (0 : ℕ)) (continuous_pi fun _ ↦ continuous_id))",
        ),
        lean_module="TopologyByExample.Cardinals.StandardCompact",
    ),
    # Arbitrary cardinal power `A^κ`
    ConstructionCardinalLaw(
        id="weight-power-le",
        operator="power",
        left=_res_fn("weight"),
        op="<=",
        right=_max_term(_EXP_TERM, _arg_fn(0, "weight")),
        desc="weight(A^κ) ≤ max(κ, weight(A))",
        lean_lines=(
            "have _cb := TopologyByExample.Cardinals.Standard.weight_power_le "
            "(I := Quotient.out (({exp}) : Cardinal.{0})) (X := {arg0}) "
            "(κ := max ({exp}) (TopologyByExample.Cardinals.weight ({arg0}))) "
            "(by rw [Cardinal.mk_out]; exact le_max_left _ _) (le_max_right _ _)",
            "have _cb_a0 := TopologyByExample.Cardinals.aleph0_le_weight ({arg0})",
        ),
        lean_module="TopologyByExample.Cardinals.StandardOrdinals",
    ),
    ConstructionCardinalLaw(
        id="weight-power-ge-of-pos",
        operator="power",
        left=_arg_fn(0, "weight"),
        op="<=",
        right=_res_fn("weight"),
        exp_gt_zero=True,
        desc="weight(A) ≤ weight(A^κ) via diagonal embedding (κ > 0)",
        lean_lines=(
            "have _cb : ({exp}) ≠ 0 → TopologyByExample.Cardinals.weight ({arg0}) ≤ "
            "TopologyByExample.Cardinals.weight (Quotient.out (({exp}) : Cardinal.{0}) → {arg0}) := by\n"
            "  intro hne0\n"
            "  have hne : Nonempty (Quotient.out (({exp}) : Cardinal.{0})) := Cardinal.mk_ne_zero_iff.mp (by rwa [Cardinal.mk_out])\n"
            "  obtain ⟨i₀⟩ := hne\n"
            "  exact TopologyByExample.Cardinals.Standard.weight_le_of_embedding "
            "(f := fun (z : {arg0}) (_ : Quotient.out (({exp}) : Cardinal.{0})) ↦ z) "
            "(Function.LeftInverse.isEmbedding (f := fun u : Quotient.out (({exp}) : Cardinal.{0}) → {arg0} ↦ u i₀) (fun _ ↦ rfl) (continuous_apply i₀) (continuous_pi fun _ ↦ continuous_id))",
            "have _cb_nz : (0 : Cardinal) < ({exp}) → ({exp}) ≠ 0 := ne_of_gt",
            "have _cb_ge1 : (1 : Cardinal) ≤ ({exp}) → ({exp}) ≠ 0 := fun h ↦ ne_of_gt (lt_of_lt_of_le zero_lt_one h)",
        ),
        lean_module="TopologyByExample.Cardinals.StandardCompact",
    ),
    ConstructionCardinalLaw(
        id="tightness-power-ge-exp",
        operator="power",
        left=_EXP_TERM,
        op="<=",
        right=_res_fn("tightness"),
        guards=(("arg0", "t1", True), ("arg0", "nondegenerate", True)),
        desc="κ ≤ tightness(A^κ) for T₁ nondegenerate A",
        lean_lines=(
            "haveI : T1Space ({arg0}) := by first | infer_instance | tauto | grind",
            "haveI : Nontrivial ({arg0}) := by first | infer_instance | tauto | grind",
            "have _cb : (({exp}) : Cardinal.{0}) ≤ TopologyByExample.Cardinals.tightness (Quotient.out (({exp}) : Cardinal.{0}) → {arg0}) := by\n"
            "  simpa [Cardinal.mk_out] using TopologyByExample.Cardinals.Standard.mk_le_tightness_power (Quotient.out (({exp}) : Cardinal.{0})) ({arg0})",
        ),
        lean_module="TopologyByExample.Cardinals.TinyBundle008",
    ),
    # One-point compactification `OnePoint A`
    ConstructionCardinalLaw(
        id="character-le-one-point",
        operator="one-point-compactification",
        left=_arg_fn(0, "character"),
        op="<=",
        right=_res_fn("character"),
        desc="character(A) ≤ character(OnePoint A)",
        lean_lines=("have _cb := TopologyByExample.Cardinals.Standard.character_le_onePoint ({arg0})",),
        lean_module="TopologyByExample.Cardinals.StandardOnePoint",
    ),
)


@dataclass(frozen=True)
class RelationalCardinalLaw:
    """A cardinal monotonicity law along an embedding or continuous surjection."""
    id: str
    relation: str  # "embeds" | "surjects"
    func: str
    direction: str  # "source_le_target" | "target_le_source" | "eq"
    desc: str
    lean: str
    lean_module: str = ""
    embed_quals: dict = None  # type: ignore[assignment]
    map_quals: dict = None  # type: ignore[assignment]
    guards: tuple[tuple[str, str, bool], ...] = ()  # (role: "source"|"target", prop_id, positive)


def _eq_quals(closed: bool = False, open_: bool = False, dense: bool = False) -> dict:
    return {"closed": closed, "open": open_, "dense": dense}


def _mq_quals(closed: bool = False, open_: bool = False) -> dict:
    return {"closed": closed, "open": open_, "quotient": closed or open_}


RELATIONAL_CARDINAL_LAWS: tuple[RelationalCardinalLaw, ...] = (
    # Bare embeddings: f(X) ≤ f(Y)
    RelationalCardinalLaw("embed-size", "embeds", "size", "source_le_target",
                          "size is monotone under embedding", "Cardinal.mk_le_of_injective hf.injective",
                          embed_quals=_eq_quals()),
    RelationalCardinalLaw("embed-card", "embeds", "card", "source_le_target",
                          "card is monotone under embedding", "TopologyByExample.Cardinals.card_le_of_injective hf.injective",
                          embed_quals=_eq_quals()),
    RelationalCardinalLaw("embed-weight", "embeds", "weight", "source_le_target",
                          "weight is monotone under embedding",
                          "TopologyByExample.Cardinals.Standard.weight_le_of_embedding hf",
                          lean_module="TopologyByExample.Cardinals.StandardCompact",
                          embed_quals=_eq_quals()),
    RelationalCardinalLaw("embed-networkWeight", "embeds", "networkWeight", "source_le_target",
                          "networkWeight is monotone under embedding",
                          "TopologyByExample.Cardinals.networkWeight_le_of_isInducing hf.isInducing",
                          lean_module="TopologyByExample.Cardinals.SparseTwin002",
                          embed_quals=_eq_quals()),
    RelationalCardinalLaw("embed-character", "embeds", "character", "source_le_target",
                          "character is monotone under embedding",
                          "TopologyByExample.Cardinals.character_le_of_isEmbedding hf",
                          embed_quals=_eq_quals()),
    *(
        RelationalCardinalLaw(
            f"embed-{func}", "embeds", func, "source_le_target",
            f"{func} is monotone under embedding",
            f"TopologyByExample.Cardinals.{func}_le_of_isEmbedding hf",
            lean_module="TopologyByExample.Cardinals.SparseTwin002",
            embed_quals=_eq_quals(),
        )
        for func in ("tightness", "spread", "hereditaryDensity", "hereditaryLindelof")
    ),
    RelationalCardinalLaw("embed-pseudocharacter-t1", "embeds", "pseudocharacter", "source_le_target",
                          "pseudocharacter is monotone under embedding into T₁ space",
                          "TopologyByExample.Cardinals.pseudocharacter_le_of_isEmbedding hf",
                          embed_quals=_eq_quals(), guards=(("target", "t1", True),)),
    # Closed embeddings
    RelationalCardinalLaw("closed-embed-extent", "embeds", "extent", "source_le_target",
                          "extent is monotone under closed embedding",
                          "TopologyByExample.Cardinals.extent_le_of_isClosedEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.SparseTwin002",
                          embed_quals=_eq_quals(closed=True)),
    RelationalCardinalLaw("closed-embed-lindelofDegree", "embeds", "lindelofDegree", "source_le_target",
                          "lindelofDegree is monotone under closed embedding",
                          "TopologyByExample.Cardinals.lindelofDegree_le_of_isClosedEmbedding hf",
                          embed_quals=_eq_quals(closed=True)),
    # Open embeddings
    RelationalCardinalLaw("open-embed-cellularity", "embeds", "cellularity", "source_le_target",
                          "cellularity is monotone under open embedding",
                          "TopologyByExample.Cardinals.Standard.cellularity_le_of_openEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.LeafBundle001",
                          embed_quals=_eq_quals(open_=True)),
    RelationalCardinalLaw("open-embed-piWeight", "embeds", "piWeight", "source_le_target",
                          "piWeight is monotone under open embedding",
                          "TopologyByExample.Cardinals.piWeight_le_of_isOpenEmbedding hf",
                          embed_quals=_eq_quals(open_=True)),
    RelationalCardinalLaw("open-embed-piCharacter", "embeds", "piCharacter", "source_le_target",
                          "piCharacter is monotone under open embedding",
                          "TopologyByExample.Cardinals.Standard.piCharacter_le_openEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.StandardLoopCube",
                          embed_quals=_eq_quals(open_=True)),
    # Dense embeddings
    RelationalCardinalLaw("dense-embed-density", "embeds", "density", "target_le_source",
                          "dense subspace has density ≥ ambient density",
                          "TopologyByExample.Cardinals.density_le_of_denseRange hf",
                          embed_quals=_eq_quals(dense=True)),
    RelationalCardinalLaw("dense-embed-cellularity", "embeds", "cellularity", "eq",
                          "dense subspace has same cellularity",
                          "TopologyByExample.Cardinals.cellularity_eq_of_isDenseEmbedding hf",
                          embed_quals=_eq_quals(dense=True)),
    # Continuous surjections: f(Y) ≤ f(X)
    RelationalCardinalLaw("surj-size", "surjects", "size", "target_le_source",
                          "size does not increase under continuous surjection",
                          "Cardinal.mk_le_of_surjective hsurj",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-card", "surjects", "card", "target_le_source",
                          "card does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.card_le_of_surjective hsurj",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-density", "surjects", "density", "target_le_source",
                          "density does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.density_le_of_continuous_surjective hf hsurj",
                          lean_module="TopologyByExample.Cardinals.Operators",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-cellularity", "surjects", "cellularity", "target_le_source",
                          "cellularity does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.cellularity_le_of_continuous_surjective hf hsurj",
                          lean_module="TopologyByExample.Cardinals.Operators",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-networkWeight", "surjects", "networkWeight", "target_le_source",
                          "networkWeight does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.networkWeight_le_of_surjective hf hsurj",
                          lean_module="TopologyByExample.Cardinals.TinyBundle004",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-spread", "surjects", "spread", "target_le_source",
                          "spread does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.Standard.spread_le_of_continuous_surjective hf hsurj",
                          lean_module="TopologyByExample.Cardinals.TinyBundle006",
                          map_quals=_mq_quals()),
    *(
        RelationalCardinalLaw(
            f"surj-{func}", "surjects", func, "target_le_source",
            f"{func} does not increase under continuous surjection",
            f"TopologyByExample.Cardinals.{func}_le_of_continuous_surjective hf hsurj",
            map_quals=_mq_quals(),
        )
        for func in ("lindelofDegree", "hereditaryDensity", "hereditaryLindelof")
    ),
    RelationalCardinalLaw("surj-extent-t1", "surjects", "extent", "target_le_source",
                          "extent does not increase under continuous surjection from T₁ space",
                          "TopologyByExample.Cardinals.Standard.extent_le_of_surjective hf hsurj",
                          lean_module="TopologyByExample.Cardinals.LeafBundle001",
                          map_quals=_mq_quals(), guards=(("source", "t1", True),)),
    RelationalCardinalLaw("closed-surj-tightness", "surjects", "tightness", "target_le_source",
                          "tightness does not increase under closed continuous surjection",
                          "TopologyByExample.Cardinals.Standard.tightness_le_of_closed_surjection hf hclosed hsurj",
                          lean_module="TopologyByExample.Cardinals.TinyBundle006",
                          map_quals=_mq_quals(closed=True)),
)


@compact
@dataclass(frozen=True, slots=True)
class Trail:
    """Leaf properties (signed), named results and direct computations used."""
    facts: tuple[str, ...] = ()
    results: tuple[str, ...] = ()
    axioms: tuple[str, ...] = ()

    def __add__(self, other: Trail) -> Trail:
        if self is other:
            return self
        # most sums have an empty side (the path from a symbol to itself)
        of, or_, oa = other.facts, other.results, other.axioms
        if not (of or or_ or oa):
            return self
        sf, sr, sa = self.facts, self.results, self.axioms
        if not (sf or sr or sa):
            return other
        if not sf:
            f = of
        elif not of or sf == of:
            f = sf
        elif len(of) == 1:
            f = sf if of[0] in sf else sf + of
        else:
            f = tuple(dict.fromkeys(sf + of))
        if not sr:
            r = or_
        elif not or_ or sr == or_:
            r = sr
        elif len(or_) == 1:
            r = sr if or_[0] in sr else sr + or_
        else:
            r = tuple(dict.fromkeys(sr + or_))
        if not sa:
            a = oa
        elif not oa or sa == oa:
            a = sa
        elif len(oa) == 1:
            a = sa if oa[0] in sa else sa + oa
        else:
            a = tuple(dict.fromkeys(sa + oa))
        if f is sf and r is sr and a is sa:
            return self
        return Trail(f, r, a)


@compact
@dataclass(frozen=True, slots=True)
class Bound:
    term: str
    strict: bool
    proof: Trail


@compact
@dataclass(frozen=True, slots=True)
class Value:
    lower: Bound | None = None
    upper: Bound | None = None
    domain: str = ""

    @property
    def exact(self) -> str | None:
        if self.lower and self.upper and self.lower.term == self.upper.term:
            return self.lower.term
        return None

    @property
    def proof(self) -> Trail:
        return (self.lower.proof if self.lower else Trail()) + (self.upper.proof if self.upper else Trail())

    def label(self, key: str) -> str:
        if self.domain:
            return self.domain
        if self.exact:
            return SYMBOLS[self.exact]
        lo, hi = self.lower, self.upper
        if not lo and not hi:
            return "Currently unknown"
        left = SYMBOLS[lo.term] + (" < " if lo.strict else " ≤ ") if lo else ""
        right = (" < " if hi.strict else " ≤ ") + SYMBOLS[hi.term] if hi else ""
        return left + SYMBOLS[key] + right


def read_computations(c) -> dict[str, tuple[tuple[str, str, str, str], ...]]:
    """Only direct results live on disk. A member computation is about its witness."""
    path = c.root / "cardinals.yaml"
    if not path.exists():
        return {}
    records = safe_load_yaml(path.read_text(encoding="utf8"))
    if not isinstance(records, list):
        raise ValueError(f"{path}: expected a list")
    by_space = {}
    for record in records:
        if not isinstance(record, list) or len(record) != 5 or not all(isinstance(x, str) for x in record):
            raise ValueError(f"{path}: invalid cardinal computation {record!r}")
        sid, a, op, b, name = record
        if (sid not in c.spaces or not c.spaces[sid].lean or a not in SYMBOLS or b not in SYMBOLS
                or op not in {"=", "≤", "<"} or a == b or (a in CONSTANTS and b in CONSTANTS)
                or not re.fullmatch(r"[a-zA-Z_][.a-zA-Z0-9_']*", name)):
            raise ValueError(f"{path}: invalid cardinal computation {record!r}")
        row = by_space.setdefault(sid, [])
        if any(item[:3] == (a, op, b) for item in row):
            raise ValueError(f"{path}: duplicate cardinal computation {record!r}")
        row.append((a, op, b, name))
    return {sid: tuple(items) for sid, items in by_space.items()}


_TRAIL_CARD = Trail(results=(NS + "card",))
_TRAIL_POWER_MONO = Trail(results=("Cardinal.power_le_power_left",))
_TRAIL_SUCC_LE = Trail(results=("Order.succ_le_iff",))
_TRAIL_LT_SUCC = Trail(results=("Order.lt_succ_iff",))


_SYM_BIT = {k: 1 << i for i, k in enumerate(SYMBOLS)}
_BIT_SYM = {1 << i: k for i, k in enumerate(SYMBOLS)}


class Order:
    """Incremental transitive closure. A strict path beats any weak path."""
    def __init__(self):
        self.paths = {(k, k): (False, Trail()) for k in SYMBOLS}
        self.before = {k: [k] for k in SYMBOLS}
        self.after = {k: [k] for k in SYMBOLS}
        self._reach = {k: 1 << i for i, k in enumerate(SYMBOLS)}
        self._strict = {k: 0 for k in SYMBOLS}
        self._strict_count = 0

    def copy(self) -> Order:
        new = Order.__new__(Order)
        new.paths = dict(self.paths)
        new.before = {k: list(v) for k, v in self.before.items()}
        new.after = {k: list(v) for k, v in self.after.items()}
        new._reach = dict(self._reach)
        new._strict = dict(self._strict)
        new._strict_count = self._strict_count
        return new

    def _init_bits(self) -> None:
        bit = _SYM_BIT
        reach = {k: 0 for k in SYMBOLS}
        strict_m = {k: 0 for k in SYMBOLS}
        for (a, b), (s, _) in self.paths.items():
            bm = bit[b]
            reach[a] |= bm
            if s:
                strict_m[a] |= bm
        self._reach = reach
        self._strict = strict_m

    def add(self, a: str, b: str, proof: Trail, strict: bool = False) -> None:
        reach = self._reach
        if reach is None:
            self._init_bits()
            reach = self._reach
        strict_m = self._strict
        bit = _SYM_BIT
        b_bit = bit[b]
        if (strict_m[a] if strict else reach[a]) & b_bit:
            return
        a_bit = bit[a]
        if reach[b] & a_bit:
            if strict or (strict_m[b] & a_bit):
                rev = self.paths[b, a]
                raise ValueError(f"inconsistent cardinal bounds: {a}, {b}, {proof}, {rev}")
        paths = self.paths
        before = self.before
        after = self.after
        after_b = after[b]
        after_b_mask = reach[b]
        after_b_strict = strict_m[b]
        before_a = tuple(before[a])
        bit_sym = _BIT_SYM
        added_strict = 0
        proof_empty = not (proof.facts or proof.results or proof.axioms)
        after_b_items: list[tuple[str, int, bool, Trail, bool]] | None = None
        for x in before_a:
            rx = reach[x]
            stx = strict_m[x]
            base = strict or bool(stx & a_bit)
            if base:
                need = after_b_mask & ~stx
                if not need:
                    continue
                px = paths[x, a][1]
                px_proof = px if proof_empty else (proof if not (px.facts or px.results or px.axioms) else px + proof)
                px_empty = not (px_proof.facts or px_proof.results or px_proof.axioms)
                after_x = after[x]
                if need & (need - 1) == 0:
                    y = bit_sym[need]
                    if not (rx & need):
                        before[y].append(x)
                        after_x.append(y)
                        reach[x] = rx | need
                    strict_m[x] = stx | need
                    added_strict += 1
                    py = paths[b, y][1]
                    paths[x, y] = (True, px_proof if not (py.facts or py.results or py.axioms) else (py if px_empty else px_proof + py))
                    continue
                if after_b_items is None:
                    after_b_items = [
                        (y, bit[y], sy, py, not (py.facts or py.results or py.axioms))
                        for y in after_b
                        for sy, py in (paths[b, y],)
                    ]
                for y, y_bit, _sy, py, py_empty in after_b_items:
                    if not (need & y_bit):
                        continue
                    if not (rx & y_bit):
                        before[y].append(x)
                        after_x.append(y)
                        rx |= y_bit
                    stx |= y_bit
                    added_strict += 1
                    paths[x, y] = (True, px_proof if py_empty else (py if px_empty else px_proof + py))
                reach[x] = rx
                strict_m[x] = stx
            else:
                need = (after_b_mask & ~rx) | (after_b_strict & ~stx)
                if not need:
                    continue
                px = paths[x, a][1]
                px_proof = px if proof_empty else (proof if not (px.facts or px.results or px.axioms) else px + proof)
                px_empty = not (px_proof.facts or px_proof.results or px_proof.axioms)
                after_x = after[x]
                if need & (need - 1) == 0:
                    y = bit_sym[need]
                    sy, py = paths[b, y]
                    if not (rx & need):
                        before[y].append(x)
                        after_x.append(y)
                        reach[x] = rx | need
                    if sy:
                        strict_m[x] = stx | need
                        added_strict += 1
                    paths[x, y] = (sy, px_proof if not (py.facts or py.results or py.axioms) else (py if px_empty else px_proof + py))
                    continue
                if after_b_items is None:
                    after_b_items = [
                        (y, bit[y], sy, py, not (py.facts or py.results or py.axioms))
                        for y in after_b
                        for sy, py in (paths[b, y],)
                    ]
                for y, y_bit, sy, py, py_empty in after_b_items:
                    if not (need & y_bit):
                        continue
                    if not (rx & y_bit):
                        before[y].append(x)
                        after_x.append(y)
                        rx |= y_bit
                    if sy:
                        stx |= y_bit
                        added_strict += 1
                    paths[x, y] = (sy, px_proof if py_empty else (py if px_empty else px_proof + py))
                reach[x] = rx
                strict_m[x] = stx
        if added_strict:
            self._strict_count += added_strict

    def compare(self, a: str, b: str, _bit=_SYM_BIT) -> str:
        reach = self._reach
        if reach is None:
            paths = self.paths
            ab = paths.get((a, b))
            ba = paths.get((b, a))
            if ab is not None:
                if ba is not None:
                    return "="
                return "<" if ab[0] else "≤"
            if ba is not None:
                return ">" if ba[0] else "≥"
            return "?"
        bm = _bit.get(b)
        if bm is None:
            return "?"
        ra = reach.get(a)
        if ra is None:
            return "?"
        am = _bit[a]
        if ra & bm:
            if reach[b] & am:
                return "="
            return "<" if (self._strict[a] & bm) else "≤"
        if reach[b] & am:
            return ">" if (self._strict[b] & am) else "≥"
        return "?"

    def value(self, key: str) -> Value:
        paths = self.paths
        reach = self._reach
        if reach is None:
            self._init_bits()
            reach = self._reach
        strict_m = self._strict
        bit = _SYM_BIT
        key_bit = bit[key]
        reach_key = reach[key]
        strict_key = strict_m[key]
        # Under CH, for instance, either name may denote the same value.
        for k in CONSTANTS:
            if (reach[k] & key_bit) and (reach_key & bit[k]):
                return Value(Bound(k, *paths[k, key]), Bound(k, *paths[key, k]))

        # Keep the tightest comparable bound. If several are incomparable
        # the first in display order wins. All remain searchable.
        lo: Bound | None = None
        avail_lo = [(k, bit[k], reach[k], strict_m[k], bool(strict_m[k] & key_bit))
                    for k in CONSTANTS if reach[k] & key_bit]
        for k, kb, rk, skm, sk in avail_lo:
            dominated = False
            for _j, jb, rj, _sjm, sj in avail_lo:
                if (rk & jb) and not (rj & kb):
                    if not sk or sj or (skm & jb):
                        dominated = True
                        break
            if not dominated:
                lo = Bound(k, *paths[k, key])
                break

        hi: Bound | None = None
        avail_hi = [(k, bit[k], reach[k], bool(strict_key & bit[k]))
                    for k in CONSTANTS if reach_key & bit[k]]
        for k, kb, rk, sk in avail_hi:
            dominated = False
            for j, jb, rj, sj in avail_hi:
                if (rj & kb) and not (rk & jb):
                    if not sk or sj or (strict_m[j] & kb):
                        dominated = True
                        break
            if not dominated:
                hi = Bound(k, *paths[key, k])
                break

        if lo and not lo.strict and lo.term == ("zero" if key == "size" else "aleph0"):
            lo = None  # the defining floor alone tells us nothing
        return Value(lo, hi)

    def binary(self, pid: str) -> bool | None:
        """The converse direction of a bridge, for property searches."""
        bridge = BRIDGES[pid]
        relation = self.compare(bridge.left, bridge.right)
        if relation in {"<", "=", ">"}:
            return relation == bridge.op or (bridge.op == "≤" and relation != ">")
        if relation == "≤" and bridge.op == "≤":
            return True
        if relation == "≥" and bridge.op == "<":
            return False
        return None


@dataclass(frozen=True)
class Profile:
    order: Order
    values: dict[str, Value]


def _base_edges() -> list[tuple[str, str, Trail, bool]]:
    """The edges of the order every hypothesis context starts from, in the order they are added."""
    edges: list[tuple[str, str, Trail, bool]] = []
    for a, b in zip(SMALL, (*SMALL[1:], "aleph0")):
        edges.append((a, b, Trail(), True))
    for a, b in SUCCESSORS:
        edges.append((a, b, Trail(), True))
    for a, b in POWERS:
        edges.append((a, b, Trail(), True))
    for k, (lo, hi, lower, upper) in INTERVALS.items():
        edges.append((lo, k, Trail(results=(lower,)), False))
        edges.append((k, hi, Trail(results=(upper,)), False))
    edges.append(("aleph1", "c", Trail(), False))
    edges.append(("c", "dominatingReal", Trail(results=(STANDARD + "continuum_lt_dominatingReal",)), True))
    edges.append(("dominatingReal", "power", Trail(results=(STANDARD + "dominatingReal_le_power",)), False))
    edges.append(("c", "uniformWeight", Trail(), False))
    edges.append(("uniformCharacter", "uniformWeight", Trail(), False))
    return edges


@lru_cache(maxsize=1)
def _base_order() -> Order:
    """The order every hypothesis context starts from (:func:`deduce_reference` copies it)."""
    g = Order()
    for a, b, proof, strict in _base_edges():
        g.add(a, b, proof, strict)
    return g


def _premise_edges(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...], add) -> tuple[list, list]:
    """Turn the premises of one hypothesis context into edges, handed to ``add`` in order.
    Returns the inequations ``(a, b, proof)`` and the rules ``(rule, proof)`` that wait for
    other paths, both of which the fixed point applies."""
    # The selected axioms already include construction requirements and
    # their verified consequences. Keep them separate from binary facts.
    if "@ch" in facts:
        add("c", "aleph1", _TRAIL_CH, False)
    if "~@ch" in facts:
        add("aleph1", "c", _TRAIL_NCH, True)
    add("zero", "size", _TRAIL_EMPTY, False)
    unequal = []
    for pid, npid, domain, a, b, is_eq, yes_strict, no_strict, yes_trail, no_trail in _BRIDGE_TABLE:
        if domain and domain not in facts:
            continue
        if pid in facts:
            add(a, b, yes_trail, yes_strict)
            if is_eq:
                add(b, a, yes_trail, False)
        elif npid in facts:
            if is_eq:
                unequal.append((a, b, no_trail))
            else:
                add(b, a, no_trail, no_strict)
    for a, op, b, name in direct:
        if "pseudocharacter" in (a, b) and "t1" not in facts:
            raise ValueError("a pseudocharacter computation requires verified T₁")
        tr = Trail(results=(name,))
        add(a, b, tr, op == "<")
        if op == "=":
            add(b, a, tr, False)
    todo = []
    t1 = "t1" in facts
    issuperset = facts.issuperset
    for rule, guards, pseudocharacter, proof in _RULE_TABLE:
        if guards and not issuperset(guards):
            continue
        if pseudocharacter and not t1:
            continue
        if rule.needs:
            todo.append((rule, proof))
        else:
            add(rule.left, rule.right, proof, False)
    return unequal, todo


_TRAIL_EMPTY = Trail()
_TRAIL_CH = Trail(axioms=("ch",))
_TRAIL_NCH = Trail(axioms=("~ch",))
_BRIDGE_TABLE = tuple(
    (
        pid,
        "~" + pid,
        bridge.domain,
        bridge.left,
        bridge.right,
        bridge.op == "=",
        bridge.op == "<",
        bridge.op == "≤",
        Trail((pid,) + ((bridge.domain,) if bridge.domain else ()), () if bridge.proof == "Iff.rfl" else (bridge.proof,)),
        Trail(("~" + pid,) + ((bridge.domain,) if bridge.domain else ()), () if bridge.proof == "Iff.rfl" else (bridge.proof,)),
    )
    for pid, bridge in BRIDGES.items()
)

#: Each rule with its guards, whether it mentions the pseudocharacter, and its own trail.
_RULE_TABLE = tuple((rule, rule.guards, "pseudocharacter" in (rule.left, rule.right),
                     Trail(rule.guards, (NS + rule.theorem,))) for rule in RULES)


def _close(g: Order, unequal: list, todo: list) -> None:
    """Close ``g`` under the rules of the calculus (the reference for the Rust kernel's
    ``Calculus::close``, which applies the same steps in the same order)."""
    paths = g.paths
    pget = paths.get
    add = g.add
    symbols = tuple(SYMBOLS)
    while True:
        prev_len = len(paths)
        prev_strict = g._strict_count
        for a, b, proof in unequal:
            if (a, b) in paths:
                add(a, b, proof + paths[a, b][1], True)
            elif (b, a) in paths:
                add(b, a, proof + paths[b, a][1], True)
        if paths["aleph0", "card"][0]:
            add("card", "size", paths["aleph0", "card"][1] + _TRAIL_CARD)
        for a, p in POWERS:
            for b, q in POWERS:
                if (a, b) in paths and (p, q) not in paths:
                    add(p, q, paths[a, b][1] + _TRAIL_POWER_MONO)
        for k in symbols:
            if (("c", k) in paths and ("uniformCharacter", k) in paths
                    and ("uniformWeight", k) not in paths):
                add("uniformWeight", k, paths["c", k][1] + paths["uniformCharacter", k][1])
            if ("aleph0", k) in paths and ("size", k) in paths and ("card", k) not in paths:
                add("card", k, paths["aleph0", k][1] + paths["size", k][1] + _TRAIL_CARD)
            for a, b in SUCCESSORS:
                if (b, k) not in paths:
                    ak = pget((a, k))
                    if ak is not None and ak[0]:
                        add(b, k, ak[1] + _TRAIL_SUCC_LE)
                if (k, a) not in paths:
                    kb = pget((k, b))
                    if kb is not None and kb[0]:
                        add(k, a, kb[1] + _TRAIL_LT_SUCC)
        for a, b in _SMALL_STEPS:
            as_ = pget((a, "size"))
            if as_ is not None and as_[0]:
                add(b, "size", as_[1])
            sb = pget(("size", b))
            if sb is not None and sb[0]:
                add("size", a, sb[1])
        for rule, proof in todo:
            if (rule.left, rule.right) not in paths and all(p in paths for p in rule.needs):
                for p in rule.needs:
                    proof += paths[p][1]
                add(rule.left, rule.right, proof)
        if prev_len == len(paths) and prev_strict == g._strict_count:
            break


#: The consecutive small sizes between which a strict bound on the size moves one step.
_SMALL_STEPS = tuple(zip(SMALL[:4], SMALL[1:5]))


def _domain_values(facts: frozenset[str], values: dict[str, Value]) -> dict[str, Value]:
    if "t1" not in facts:
        values["pseudocharacter"] = Value(domain="Undefined outside T₁" if "~t1" in facts else "T₁ status unknown")
    return values


def deduce_reference(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """:func:`deduce` in Python: the reference implementation of the Rust kernel, and what runs
    where the extension lacks it."""
    if any("~" + pid in facts for pid in facts):
        raise ValueError("inconsistent cardinal premises")
    g = _base_order().copy()
    unequal, todo = _premise_edges(facts, direct, g.add)
    _close(g, unequal, todo)
    return Profile(g, _domain_values(facts, {k: g.value(k) for k in FUNCTIONS}))


#: Whether :func:`deduce` closes the order with the Rust kernel (``_query.CardinalCalculus``,
#: ``tbe_kernels::cardinals``) rather than :func:`deduce_reference`. The two give the same
#: profiles (``tests/test_cardinals_native.py``).
NATIVE_CARDINALS = hasattr(_query, "CardinalCalculus")

_INDEX = {k: i for i, k in enumerate(SYMBOLS)}
_NAMES = tuple(SYMBOLS)
_N = len(_NAMES)
_PAIRS = tuple((a, b) for a in _NAMES for b in _NAMES)
_RELATIONS = "?<≤>≥="
_FUNCTION_KEYS = [_INDEX[k] for k in FUNCTIONS]


def _packed(proof: Trail) -> tuple:
    return proof.facts, proof.results, proof.axioms


@lru_cache(maxsize=1)
def _calculus():
    """The Rust calculus, holding the base order."""
    return _query.CardinalCalculus(
        _N, len(CONSTANTS),
        [(_INDEX[a], _INDEX[b], _packed(proof), strict) for a, b, proof, strict in _base_edges()],
        [_INDEX[k] for k in ("zero", "aleph0", "c", "size", "card", "uniformCharacter", "uniformWeight")],
        [(_INDEX[a], _INDEX[b]) for a, b in POWERS],
        [(_INDEX[a], _INDEX[b]) for a, b in SUCCESSORS],
        [(_INDEX[a], _INDEX[b]) for a, b in _SMALL_STEPS],
        [NS + "card", "Cardinal.power_le_power_left", "Order.succ_le_iff", "Order.lt_succ_iff"],
    )


_ROW_OFFSET = {k: i * _N for i, k in enumerate(_NAMES)}


class NativeOrder(Order):
    """An order closed by the Rust kernel. Comparisons read a table of relations; the paths
    (``paths``, ``before``, ``after``, as :class:`Order` has them) are made when first read."""

    def __init__(self, closure):
        self._closure = closure
        self._codes = closure.codes()
        self._live = False
        self._dirty = False

    def __getattr__(self, name: str):
        if name not in ("paths", "before", "after"):
            raise AttributeError(name)
        closure = self._closure
        if hasattr(closure, "materialize"):
            self.paths, self.before, self.after = closure.materialize(Trail, _NAMES, _PAIRS)
        else:
            names, pairs, n = _NAMES, _PAIRS, _N
            trails = [Trail(*closure.trail(t)) for t in range(closure.n_trails)]
            self.paths = {pairs[a * n + b]: (strict, trails[t]) for a, b, strict, t in closure.paths()}
            self.before = {names[k]: [names[x] for x in row] for k, row in enumerate(closure.before())}
            self.after = {names[k]: [names[x] for x in row] for k, row in enumerate(closure.after())}
        self._reach = None
        self._strict = None
        self._live = True
        return self.__dict__[name]

    def add(self, a: str, b: str, proof: Trail, strict: bool = False) -> None:
        if not self._live:
            _ = self.paths
        self._dirty = True
        Order.add(self, a, b, proof, strict)

    def compare(self, a: str, b: str, _off=_ROW_OFFSET, _idx=_INDEX, _rel=_RELATIONS) -> str:
        # Once mutated via add(), read the live Python closure; read-only materialisation keeps
        # the fast flat-table lookup intact.
        if self._dirty:
            return Order.compare(self, a, b)
        try:
            return _rel[self._codes[_off[a] + _idx[b]]]
        except KeyError:
            return "?"

    def __reduce__(self):
        if self._dirty:
            return _plain_order, (self.paths, self.before, self.after)
        return NativeOrder, (self._closure,)


def _plain_order(paths: dict, before: dict, after: dict) -> Order:
    new = Order.__new__(Order)
    new.paths, new.before, new.after = paths, before, after
    new._reach = None
    new._strict = None
    return new


_NATIVE_CH_EDGE = (_INDEX["c"], _INDEX["aleph1"], _packed(_TRAIL_CH), False)
_NATIVE_NCH_EDGE = (_INDEX["aleph1"], _INDEX["c"], _packed(_TRAIL_NCH), True)
_NATIVE_ZERO_SIZE_EDGE = (_INDEX["zero"], _INDEX["size"], _packed(_TRAIL_EMPTY), False)
_NATIVE_BRIDGE_TABLE = tuple(
    (
        pid,
        npid,
        domain,
        (_INDEX[a], _INDEX[b], _packed(yes_trail), yes_strict),
        (_INDEX[b], _INDEX[a], _packed(yes_trail), False) if is_eq else None,
        (_INDEX[a], _INDEX[b], _packed(no_trail)) if is_eq else None,
        (_INDEX[b], _INDEX[a], _packed(no_trail), no_strict) if not is_eq else None,
    )
    for pid, npid, domain, a, b, is_eq, yes_strict, no_strict, yes_trail, no_trail in _BRIDGE_TABLE
)
_NATIVE_RULE_TABLE = tuple(
    (
        guards,
        pseudocharacter,
        None if rule.needs else (_INDEX[rule.left], _INDEX[rule.right], _packed(proof), False),
        (_INDEX[rule.left], _INDEX[rule.right], _packed(proof), [(_INDEX[a], _INDEX[b]) for a, b in rule.needs])
        if rule.needs else None,
    )
    for rule, guards, pseudocharacter, proof in _RULE_TABLE
)


def _prepare_native_job(
    facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...]
) -> tuple[list, list, list] | None:
    edges: list = []
    e_add = edges.append
    if "@ch" in facts:
        e_add(_NATIVE_CH_EDGE)
    if "~@ch" in facts:
        e_add(_NATIVE_NCH_EDGE)
    e_add(_NATIVE_ZERO_SIZE_EDGE)
    unequal: list = []
    u_add = unequal.append
    for pid, npid, domain, yes_edge, yes_rev, no_uneq, no_edge in _NATIVE_BRIDGE_TABLE:
        if domain and domain not in facts:
            continue
        if pid in facts:
            e_add(yes_edge)
            if yes_rev is not None:
                e_add(yes_rev)
        elif npid in facts:
            if no_uneq is not None:
                u_add(no_uneq)
            else:
                e_add(no_edge)
    if direct:
        index = _INDEX
        t1 = "t1" in facts
        for a, op, b, name in direct:
            if (a == "pseudocharacter" or b == "pseudocharacter") and not t1:
                return None
            ia, ib = index[a], index[b]
            packed = ((), (name,), ())
            e_add((ia, ib, packed, op == "<"))
            if op == "=":
                e_add((ib, ia, packed, False))
    todo: list = []
    t_add = todo.append
    t1 = "t1" in facts
    issuperset = facts.issuperset
    for guards, pseudocharacter, edge, todo_item in _NATIVE_RULE_TABLE:
        if guards and not issuperset(guards):
            continue
        if pseudocharacter and not t1:
            continue
        if todo_item is not None:
            t_add(todo_item)
        else:
            e_add(edge)
    return edges, unequal, todo


def _profile_from_closure(facts: frozenset[str], closure) -> Profile:
    names = _NAMES
    trails_cache: dict[int, Trail] = {}
    get_trail = closure.trail
    values = {}
    for key, (lo, hi) in zip(FUNCTIONS, closure.values()):
        if lo:
            tid = lo[2]
            tr = trails_cache.get(tid)
            if tr is None:
                tr = trails_cache[tid] = Trail(*get_trail(tid))
            blo = Bound(names[lo[0]], lo[1], tr)
        else:
            blo = None
        if hi:
            tid = hi[2]
            tr = trails_cache.get(tid)
            if tr is None:
                tr = trails_cache[tid] = Trail(*get_trail(tid))
            bhi = Bound(names[hi[0]], hi[1], tr)
        else:
            bhi = None
        values[key] = Value(blo, bhi)
    return Profile(NativeOrder(closure), _domain_values(facts, values))


def _deduce_native(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...]) -> Profile | None:
    """:func:`deduce` by the Rust kernel, or None where the reference raises."""
    job = _prepare_native_job(facts, direct)
    if job is None:
        return None
    closure = _calculus().close(job[0], job[1], job[2], _FUNCTION_KEYS)
    if closure is None:
        return None
    return _profile_from_closure(facts, closure)


def deduce(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """Compute in one fixed hypothesis context. A leading ~ negates a property."""
    if NATIVE_CARDINALS:
        if any("~" + pid in facts for pid in facts):
            raise ValueError("inconsistent cardinal premises")
        found = _deduce_native(facts, direct)
        if found is not None:
            return found
    # (also where the kernel reports a failure: the reference raises the error)
    return deduce_reference(facts, direct)


_PROFILE_CACHE: dict[tuple[frozenset[str], tuple[tuple[str, str, str, str], ...]], Profile] = {}


def profile(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """Spaces with identical verified premises share a deduction."""
    key = (facts, direct)
    hit = _PROFILE_CACHE.get(key)
    if hit is not None:
        return hit
    res = deduce(facts, direct)
    if len(_PROFILE_CACHE) >= 4096:
        _PROFILE_CACHE.clear()
    _PROFILE_CACHE[key] = res
    return res


profile.cache_clear = _PROFILE_CACHE.clear  # type: ignore[attr-defined]


def prefetch_profiles(
    contexts: Iterable[tuple[frozenset[str], tuple[tuple[str, str, str, str], ...]]]
) -> None:
    """Compute missing cardinal profiles in parallel in Rust and populate :func:`profile`'s cache."""
    if not NATIVE_CARDINALS or not hasattr(_calculus(), "close_many"):
        return
    todo_keys: list[tuple[frozenset[str], tuple[tuple[str, str, str, str], ...]]] = []
    seen: set[tuple[frozenset[str], tuple[tuple[str, str, str, str], ...]]] = set()
    jobs: list[tuple[list, list, list]] = []
    for key in contexts:
        if key in _PROFILE_CACHE or key in seen:
            continue
        seen.add(key)
        facts, direct = key
        if any("~" + pid in facts for pid in facts):
            continue
        job = _prepare_native_job(facts, direct)
        if job is not None:
            todo_keys.append(key)
            jobs.append(job)
    if len(jobs) < 4:
        return
    closures = _calculus().close_many(jobs, _FUNCTION_KEYS)
    if len(_PROFILE_CACHE) + len(todo_keys) >= 4096:
        _PROFILE_CACHE.clear()
    for (facts, direct), closure in zip(todo_keys, closures):
        if closure is not None:
            _PROFILE_CACHE[(facts, direct)] = _profile_from_closure(facts, closure)


_INPUTS_TUPLE = tuple(sorted(INPUTS))


def premises(c, sid: str, axioms: tuple[str, ...] = ()) -> frozenset[str]:
    from .content import axiom_closure, space_requirements, space_row

    row = space_row(c, sid, axioms)
    context = axiom_closure(c, (*axioms, *space_requirements(c, sid)))
    known = row.known_each(_INPUTS_TUPLE)
    facts = {pid if k[0] else "~" + pid for pid, k in zip(_INPUTS_TUPLE, known)
             if k is not None and k[1] == "lean"}
    if "ch" in context:
        facts.add("@ch")
    if "~ch" in context:
        facts.add("~@ch")
    return frozenset(facts)


def _projections(a: str, op: str, b: str, name: str):
    """Project a single certificate onto the matching binary thresholds.

    Return the literal and a proof of the cardinal side of its bridge. The
    ordinary space checker also checks any required typeclass (notably T₁).
    Other functions and combinations of properties use the implication engine.
    """
    for pid, bridge in BRIDGES.items():
        if (bridge.left, bridge.op, bridge.right) == (a, op, b):
            yield pid, True, name
    if a == "size" and op == "=" and b in SMALL:
        thresholds = {
            "zero": ("empty-space-property",),
            "one": ("subsingleton", "empty-space-property"),
            "2": ("subsingleton", "at-least-three-points"),
            "3": ("at-least-three-points", "at-least-four-points"),
        }
        order = Order()
        for left, right in zip(SMALL, SMALL[1:]):
            order.add(left, right, Trail(), True)
        order.add(a, b, Trail())
        order.add(b, a, Trail())
        for pid in thresholds.get(b, ("at-least-four-points",)):
            bridge = BRIDGES[pid]
            close = "" if b in (bridge.left, bridge.right) else "; norm_num"
            yield pid, order.binary(pid), f"by rw [{name}]{close}"
        return
    if op == "<":
        return
    le = name if op == "≤" else name + ".le"
    if a in FUNCTIONS and a != "size" and b == "aleph0" and op == "≤":
        yield FUNCTIONS[a].property, True, f"le_antisymm {le} ({NS}aleph0_le_{a} _)"
    if a in ("weight", "density") and (b == "aleph1" or (b == "c" and op == "=")):
        bound = f"{le}.trans Cardinal.aleph_one_le_continuum" if b == "aleph1" else le
        yield a + "-at-most-c", True, bound
    if a == "piWeight" and b in ("c", "aleph1"):
        bound = f"{le}.trans Cardinal.aleph_one_le_continuum" if b == "aleph1" else le
        yield "density-at-most-c", True, f"({NS}density_le_piWeight _).trans ({bound})"
    if a in ("weight", "density") and b in INTERVALS and INTERVALS[b][1] == "c":
        upper = INTERVALS[b][3] + (" _" if b == "cofContinuum" else "")
        yield a + "-at-most-c", True, f"{le}.trans ({upper})"
    if a == "size" and op == "=" and b == "powerOne":
        yield "cardinality-aleph-one", False, f"ne_of_gt ((Cardinal.cantor _).trans_eq {name}.symm)"
    if a == "size" and op == "=" and b == "doublePowerOne":
        monotone = "Cardinal.power_le_power_left two_ne_zero"
        bound = f"{monotone} ((Cardinal.two_power_aleph0).symm.trans_le ({monotone} Cardinal.aleph0_lt_aleph_one.le))"
        yield "cardinality-less-than-2-to-c", False, f"not_lt_of_ge (({bound}).trans_eq {name}.symm)"
    if b in CONSTANTS and op == "=":
        a, b, le = b, a, name + ".ge"
    if b not in FLOORED or b == "card":
        return
    if a in ("succC", "power", "dominatingReal") and b in (
            "cellularity", "density", "weight", "character", "lindelofDegree"):
        lower = {"succC": "(Order.lt_succ _)", "power": "(Cardinal.cantor _)",
                 "dominatingReal": STANDARD + "continuum_lt_dominatingReal"}[a]
        upper = {"cellularity": "density", "character": "weight", "lindelofDegree": "weight"}.get(b, b)
        bound = f"{le}.trans ({NS}{b}_le_{upper} _)" if b != upper else le
        yield upper + "-at-most-c", False, f"not_le_of_gt ({lower}.trans_le ({bound}))"
    # Any cardinal at least aleph one rules out the countable value.
    if a in INTERVALS:
        lo, _, lower, _ = INTERVALS[a]
        if lo == "dominating":
            lo, lower = "aleph1", f"({STANDARD}aleph_one_le_dominating.trans {lower})"
        lt = f"lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one {lower}" if lo == "aleph1" else (
            f"lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr "
            f"(show (1 : Ordinal) < 2 by norm_num)) {lower})")
    else:
        lt = {
            "aleph1": "Cardinal.aleph0_lt_aleph_one", "c": "Cardinal.aleph0_lt_continuum",
            "power": "Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)",
            "powerOne": "Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)",
            "succC": "Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)",
            "dominatingReal": f"Cardinal.aleph0_lt_continuum.trans {STANDARD}continuum_lt_dominatingReal",
        }.get(a)
    if lt:
        yield FUNCTIONS[b].property, False, f"ne_of_gt (lt_of_lt_of_le ({lt}) {le})"


def direct_values(c) -> None:
    """Expose the qualitative form of each input, preserving its declaration."""
    from .content import Value, inherited_values

    for sid, items in read_computations(c).items():
        sp = c.spaces[sid]
        family = inherited_values(c, sid)
        for a, op, b, name in items:
            for pid, relation, proof in _projections(a, op, b, name):
                if pid not in c.properties or pid in sp.values:
                    continue
                if pid in family and family[pid].status == "lean" and family[pid].value == relation:
                    continue
                bridge = BRIDGES[pid]
                if bridge.domain == "t1" and not relation:
                    proof = ("fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; "
                             f"exact ({proof}) ({bridge.proof}.mpr h)")
                elif bridge.proof != "Iff.rfl":
                    convert = f"{bridge.proof}.mp" if relation else f"mt {bridge.proof}.mpr"
                    proof = f"{convert} ({proof})"
                sp.values[pid] = Value(
                    sid, pid, "true" if relation else "false", (), "lean",
                    name, proof, (), "", c.root / "cardinals.yaml")


@dataclass(frozen=True)
class FiniteProfile:
    """An unfloored calculation, with equality for every applicable field."""
    theorem: str
    parameters: tuple[int, int, int, int, int, int]
    values: dict[str, int | None]

    def comparisons(self) -> str:
        def compare(a, b):
            if a is None or b is None:
                return "?"
            return "<" if a < b else ">" if a > b else "="

        return "".join(compare(self.values[a], self.values[b]) for a in FUNCTIONS for b in FUNCTIONS)


def finite_profiles(c) -> dict[str, FiniteProfile]:
    """Read the five independent inputs. Size comes from the ordinary profile.

    Lean checks the profile parameters on the named type. Python computes
    the displayed values and enforces the T₁ constraint on pseudocharacter.
    """
    path = c.root / "finite-cardinals.yaml"
    if not path.exists():
        return {}
    cache_key = (str(path), len(c.spaces), len(c.theorems))
    cached = c.__dict__.get("_finite_profiles_cache")
    if cached is not None and cached[0] == cache_key:
        return dict(cached[1])
    records = safe_load_yaml(path.read_text(encoding="utf8"))
    if not isinstance(records, list):
        raise ValueError(f"{path}: expected a list")
    direct = read_computations(c)
    from .content import prefetch_space_rows
    sids_to_prefetch = [
        row[0] for row in records
        if isinstance(row, list) and len(row) == 7 and isinstance(row[0], str) and row[0] in c.spaces
    ]
    if sids_to_prefetch:
        prefetch_space_rows(c, sids_to_prefetch)
    out = {}
    for row in records:
        if (not isinstance(row, list) or len(row) != 7 or not isinstance(row[0], str)
                or row[0] not in c.spaces or not c.spaces[row[0]].lean
                or not all(type(x) is int and x >= 0 for x in row[1:-1])
                or not isinstance(row[-1], str) or not re.fullmatch(r"[a-zA-Z_][.a-zA-Z0-9_']*", row[-1])):
            raise ValueError(f"{path}: invalid finite profile {row!r}")
        sid, w, d, degree, spread, extent, theorem = row
        if sid in out:
            raise ValueError(f"{path}: duplicate finite profile for {sid}")
        facts = premises(c, sid)
        size = profile(facts, direct.get(sid, ())).values["size"].exact
        if size not in SMALL:
            raise ValueError(f"{path}: {sid} has no exact finite cardinality")
        n = int(CONSTANTS[size])
        if max(w, d, degree, spread, extent) > n:
            raise ValueError(f"{path}: a finite invariant exceeds the size of {sid}")
        point = int(n > 0)
        out[sid] = FiniteProfile(theorem, (n, w, d, degree, spread, extent), {
            "size": n, "weight": w, "density": d, "lindelofDegree": degree,
            "cellularity": d, "character": point, "networkWeight": w, "piWeight": d,
            "piCharacter": point, "tightness": point, "spread": spread, "extent": extent,
            "hereditaryDensity": spread, "hereditaryLindelof": spread,
            "pseudocharacter": int(n > 1) if "t1" in facts else None,
        })
    c.__dict__["_finite_profiles_cache"] = (cache_key, out)
    return dict(out)
