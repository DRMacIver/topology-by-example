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


# These are precisely the coordinates of Unfloored.Profile. Its finite
# classification uses actual minima, independently of the infinite floor.
UNFLOORED = {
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
FUNCTIONS = {
    **UNFLOORED,
    "iWeight": Function(
        "i-weight", "iw", "separable-compression",
        "The least size of a family of continuous real-valued functions separating the points. "
        "Evaluating these functions gives a continuous injection into a power of the line.",
        "functionally-hausdorff"),
    "diagonalDegree": Function(
        "Diagonal degree", "Δ", "gdelta-diagonal",
        "The least size of a family of open sets in the square whose intersection is the diagonal.", "t1"),
    "regularDiagonalDegree": Function(
        "Regular diagonal degree", "rΔ", "regular-gdelta-diagonal",
        "The least size of a family of open neighbourhoods of the diagonal in the square "
        "whose closures have intersection exactly the diagonal.", "urysohn"),
    "gdeltaLindelofDegree": Function(
        "Lindelöf degree of the Gδ modification", "Lδ", "lindelof-gdelta-modification",
        "The least bound on the size of a subcover one can select from every cover by Gδ sets."),
    "closedPseudocharacter": Function(
        "Closed pseudocharacter", "ψc", "countable-closed-pseudocharacter",
        "At each point take the least size of a family of open neighbourhoods whose closures have "
        "just that point in common. Take the supremum over points.", "t2"),
    "almostHereditaryLindelof": Function(
        "Almost hereditary Lindelöf degree", "aHL", "almost-hereditarily-lindelof",
        "The least κ such that from each family of open sets one can select at most κ members "
        "whose closures cover the union of the family."),
    "weakLindelofDegree": Function(
        "Weak Lindelöf degree", "wL", "weakly-lindelof",
        "The least bound on the size of a subfamily with dense union one can select from each open cover."),
    "almostLindelofDegree": Function(
        "Almost Lindelöf degree", "aL", "almost-lindelof",
        "The least bound on the size of a subfamily one can select from each open cover "
        "so that the closures of its members cover the space."),
    "compactCoveringNumber": Function(
        "Compact covering number", "covK", "sigma-compact",
        "The least size of a cover of the space by compact subsets."),
    "compactCofinality": Function(
        "Compact cofinality", "cofK", "hemicompact",
        "The least size of a family of compact subsets such that every compact subset "
        "is contained in a member of the family."),
    "omegaLindelofDegree": Function(
        "ω-Lindelöf degree", "ωL", "omega-lindelof",
        "The least bound on the size of a subfamily one can select from every open "
        "ω-cover so that each finite set is still contained in a single member."),
    "kLindelofDegree": Function(
        "k-Lindelöf degree", "kL", "k-lindelof",
        "The least bound on the size of a subfamily one can select from every open "
        "k-cover so that each compact set is still contained in a single member."),
    "kNetworkWeight": Function(
        "k-network weight", "knw", "countable-k-network",
        "The least size of a family of subsets such that, whenever a compact set K lies "
        "in an open set U, some finite union of members contains K and lies in U."),
    "weakExtent": Function(
        "Weak extent", "we", "strongly-star-lindelof",
        "The least bound on the size of a set of points whose star covers the space, "
        "for each open cover. The star is the union of the cover members meeting the set."),
    "starLindelofDegree": Function(
        "Star-Lindelöf degree", "stL", "star-lindelof",
        "The least bound on the number of members one can select from any open cover "
        "so that the union of the cover members meeting the selection covers the space."),
    "openSetCount": Function(
        "Number of open sets", "o", "countably-many-open-sets",
        "The cardinality of the topology, equivalently the number of closed sets."),
    "regularOpenCount": Function(
        "Number of regular open sets", "ro", "countably-many-regular-open-sets",
        "The number of sets equal to the interior of their closure."),
    "clopenCount": Function(
        "Number of clopen sets", "clop", "countably-many-clopen-sets",
        "The number of sets that are both closed and open."),
}
NS = "TopologyByExample.Cardinals."
SMALL = ("zero", "one", "2", "3", "4", "5", "6", "7", "8", "9", "10", "12", "13", "15", "26", "28", "31", "84", "93",
         "377", "676", "2197", "7056", "7224", "13202", "233289", "234255")
CONSTANTS = {
    "zero": "0", "one": "1", **{k: k for k in SMALL[2:]},
    "aleph0": "ℵ₀", "aleph1": "ℵ₁", "aleph2": "ℵ₂", "alephOmega": "ℵω", "alephOmegaSucc": "ℵω⁺",
    "c": "𝔠", "succC": "𝔠⁺",
    "powerOne": "2^ℵ₁", "power": "2^𝔠", "doublePowerOne": "2^(2^ℵ₁)", "doublePower": "2^(2^𝔠)",
    "cofContinuum": "cf(𝔠)", "logPower": "log(2^𝔠)", "sepCountable": "sepω(𝔠)",
    "dominatingReal": "cof(ℕ^𝔠, ≤)", "uniformWeight": "max(𝔠, χ(𝒱))",
    "tower": "𝔱", "bounding": "𝔟", "boundingStar": "𝔟*", "densityZeroCof": "cof(𝒵₀)", "ordinalFanCof": "cof(P)",
    "dominating": "𝔡", "dominatingOne": "𝔡(ω₁)", "hyperCharacter": "χ(𝒰)", "uniformCharacter": "χ(𝒱)",
}
STANDARD = NS + "Standard."
CHARACTERISTICS = "TopologyByExample.CardinalCharacteristics."
SUCCESSORS = (("aleph0", "aleph1"), ("aleph1", "aleph2"), ("alephOmega", "alephOmegaSucc"), ("c", "succC"))
ALEPH_BOUNDS = (
    ("aleph2", "alephOmega", NS + "aleph_two_lt_aleph_omega"),
    ("alephOmega", "alephOmegaSucc", NS + "aleph_omega_lt_succ"),
)
# Relations on the constants. The catalogue verifier checks the indicated bounds on
# each characteristic, including the two fixed choices of ultrafilter.
INTERVALS = {
    "tower": ("aleph1", "bounding", "TopologyByExample.aleph_one_le_towerNumber",
              CHARACTERISTICS + "towerNumber_le_boundingNumber"),
    "bounding": ("aleph1", "dominating", CHARACTERISTICS + "aleph_one_le_boundingNumber",
                 CHARACTERISTICS + "boundingNumber_le_dominatingNumber"),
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
DOMAINS = {k: f.domain for k, f in FUNCTIONS.items() if f.domain}
DOMAIN_LABELS = {
    "t1": "T₁", "t2": "T₂", "urysohn": "Urysohn",
    "functionally-hausdorff": "functionally Hausdorff spaces",
}
_DOMAIN_PROOFS = {
    "separable-compression": NS + "functionallyHausdorff_of_separableCompression",
    "gdelta-diagonal": "TopologyByExample.Cardinals.t1Space_of_gdeltaDiagonal",
    "regular-gdelta-diagonal": "TopologyByExample.RegularGDeltaDiagonal.urysohn",
    "gdelta-points": "TopologyByExample.t1Space_of_gdeltaPoints",
    "countable-closed-pseudocharacter": "TopologyByExample.CountableClosedPseudocharacter.t2",
}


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
    """A weak inequality with signed property guards (e.g. ~t1) and optional bounds."""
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

    @property
    def required_properties(self) -> tuple[str, ...]:
        """Include the domains of every function, even in powers and maxima."""
        guards = dict.fromkeys(self.guards)
        for pair in ((self.left, self.right), *self.needs):
            for expr in pair:
                for name in re.findall(r"[a-zA-Z][a-zA-Z0-9]*", expr):
                    if name in DOMAINS:
                        guards[DOMAINS[name]] = None
        return tuple(guards)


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
    ("pseudocharacter", "closedPseudocharacter", "t2"),
    ("closedPseudocharacter", "character", "t2"),
    ("pseudocharacter", "diagonalDegree", "t1"), ("diagonalDegree", "card", "t1"),
    ("diagonalDegree", "regularDiagonalDegree", "urysohn"),
    ("regularDiagonalDegree", "networkWeight", "urysohn"),
    ("regularDiagonalDegree", "iWeight", "functionally-hausdorff"),
    ("iWeight", "networkWeight", "functionally-hausdorff"),
    ("closedPseudocharacter", "regularDiagonalDegree", "urysohn"),
    ("lindelofDegree", "gdeltaLindelofDegree"), ("gdeltaLindelofDegree", "lindelofDegree", "p-space"),
    ("gdeltaLindelofDegree", "card"), ("card", "gdeltaLindelofDegree", "gdelta-points"),
    ("cellularity", "almostHereditaryLindelof"),
    ("almostLindelofDegree", "almostHereditaryLindelof"),
    ("almostHereditaryLindelof", "hereditaryLindelof"),
    ("almostHereditaryLindelof", "regularOpenCount"),
    ("hereditaryLindelof", "almostHereditaryLindelof", "regular"),
    ("pseudocharacter", "almostHereditaryLindelof", "t2"),
    ("closedPseudocharacter", "almostHereditaryLindelof", "urysohn"),
    ("compactCoveringNumber", "card"), ("compactCoveringNumber", "compactCofinality"),
    ("lindelofDegree", "compactCoveringNumber"),
    ("compactCofinality", "lindelofDegree", "weakly-locally-compact"),
    ("compactCofinality", "card", "anticompact"),
    ("card", "compactCoveringNumber", "anticompact"),
    ("lindelofDegree", "omegaLindelofDegree"), ("omegaLindelofDegree", "kLindelofDegree"),
    ("omegaLindelofDegree", "networkWeight"), ("omegaLindelofDegree", "compactCoveringNumber"),
    ("kLindelofDegree", "compactCofinality"), ("kLindelofDegree", "kNetworkWeight"),
    ("kLindelofDegree", "omegaLindelofDegree", "anticompact"),
    ("networkWeight", "kNetworkWeight"), ("kNetworkWeight", "weight"),
    ("kNetworkWeight", "networkWeight", "anticompact"),
    ("weight", "kNetworkWeight", "locally-compact"),
    ("weakExtent", "density"), ("weakExtent", "spread"), ("weakExtent", "lindelofDegree"),
    ("weakExtent", "extent", "t1"), ("extent", "weakExtent", "collectionwise-hausdorff"),
    ("starLindelofDegree", "weakExtent"), ("starLindelofDegree", "weakLindelofDegree"),
    ("lindelofDegree", "starLindelofDegree", "fully-t4"),
    ("weakLindelofDegree", "cellularity"), ("weakLindelofDegree", "almostLindelofDegree"),
    ("almostLindelofDegree", "lindelofDegree"),
    ("lindelofDegree", "almostLindelofDegree", "regular"),
    ("lindelofDegree", "weakLindelofDegree", "paracompact"),
    ("density", "weakLindelofDegree", "locally-separable"),
    ("cellularity", "weakLindelofDegree", "locally-ccc"),
    ("weight", "weakLindelofDegree", "sigma-locally-finite-base"),
    ("piWeight", "weakLindelofDegree", "sigma-locally-finite-pi-base"),
    ("networkWeight", "lindelofDegree", "sigma-locally-finite-network"),
    ("kNetworkWeight", "lindelofDegree", "sigma-locally-finite-k-network"),
    ("weight", "openSetCount"), ("card", "openSetCount", "t0"),
    ("clopenCount", "regularOpenCount"), ("regularOpenCount", "openSetCount"),
    ("weight", "regularOpenCount", "semiregular"),
    ("weight", "clopenCount", "zero-dimensional"),
    ("piWeight", "regularOpenCount", "quasi-regular"),
    ("clopenCount", "kNetworkWeight", "compact"),
    ("openSetCount", "kNetworkWeight", "noetherian"),
)
RULES = (
    *(Rule(a, b, a + "_le_" + b, *guard) for a, b, *guard in ORDERS),
    Rule("openSetCount", "card", "openSetCount_le_card_of_quasiSober",
         ("hereditarily-connected", "quasi-sober")),
    Rule("openSetCount", "card", "openSetCount_le_card_of_fixedPoint",
         ("hereditarily-connected", "t0", "alexandrov", "fixed-point-property")),
    Rule("weight", "diagonalDegree", "weight_le_diagonalDegree", ("compact", "t2")),
    Rule("lindelofDegree", "clopenCount", "lindelofDegree_le_clopenCount",
         ("locally-lindelof", "para-lindelof")),
    Rule("closedPseudocharacter", "pseudocharacter",
         "closedPseudocharacter_le_pseudocharacter", ("regular", "t1")),
    *(Rule("aleph0", k, "aleph0_le_" + k) for k in FLOORED),
    Rule("card", "cellularity", "Standard.card_le_cellularity_of_almostDiscrete", "almost-discrete"),
    Rule("lindelofDegree", "extent", "Standard.lindelofDegree_le_extent_of_almostDiscrete", "almost-discrete"),
    Rule("piWeight", "cellularity", "Standard.piWeight_le_cellularity_of_scattered", "scattered"),
    Rule("piCharacter", "tightness", "Standard.piCharacter_le_tightness_of_scattered", "scattered"),
    Rule("hereditaryDensity", "spread", "Standard.hereditaryDensity_le_spread_of_scattered", "scattered"),
    Rule("weight", "networkWeight", "Standard.weight_le_networkWeight_of_compact", ("compact", "t2")),
    Rule("character", "pseudocharacter", "Standard.character_le_pseudocharacter_of_compact", ("compact", "t2")),
    Rule("lindelofDegree", "weakExtent", "lindelofDegree_le_weakExtent_of_metaLindelof",
         "meta-lindelof"),
    Rule("lindelofDegree", "starLindelofDegree", "lindelofDegree_le_starLindelofDegree_of_paraLindelof",
         "para-lindelof"),
    Rule("weight", "density", "weight_le_density_of_pointCountableBase", "point-countable-base"),
    Rule("weight", "cellularity", "weight_le_cellularity_of_sigmaDisjointBase", "sigma-disjoint-base"),
    Rule("weight", "weakLindelofDegree", "weight_le_weakLindelofDegree_of_sigmaLocallyCountableBase",
         "sigma-locally-countable-base"),
    Rule("piWeight", "cellularity", "piWeight_le_cellularity_of_denseIsolated", "dense-isolated-points"),
    Rule("piCharacter", "tightness", "piCharacter_le_tightness_of_denseIsolated", "dense-isolated-points"),
    Rule("lindelofDegree", "extent", "lindelofDegree_le_extent_of_vanDouwenD", "van-douwen-d-space"),
    Rule("spread", "extent", "spread_le_extent_of_nodec", ("t0", "nodec", "~has-isolated-point")),
    Rule("hereditaryLindelof", "spread", "hereditaryLindelof_le_spread_of_nodec", "nodec"),
    Rule("lindelofDegree", "spread", "lindelofDegree_le_spread_of_nodec", "nodec"),
    Rule("openSetCount", "c", "openSetCount_le_continuum_of_networkWeight", "",
         (("networkWeight", "aleph0"),)),
    Rule("regularOpenCount", "c", "regularOpenCount_le_continuum_of_density", "",
         (("density", "aleph0"),)),
    Rule("c", "openSetCount", "continuum_le_openSetCount_of_not_scott",
         ("hereditarily-connected", "t0", "alexandrov", "homogeneous", "~scott")),
    Rule("c", "openSetCount", "continuum_le_openSetCount_of_infinite_discrete",
         "~no-infinite-discrete-subspace"),
    Rule("c", "regularOpenCount", "continuum_le_regularOpenCount", "~countably-many-regular-open-sets"),
    Rule("spread", "extent", "spread_le_extent_of_resolvable", ("t-d", "nodec", "resolvable")),
    Rule("piWeight", "extent", "piWeight_le_extent_of_sigmaLocallyFinitePiBase",
         ("t-half", "sigma-locally-finite-pi-base")),
    Rule("weight", "lindelofDegree", "weight_le_of_locallySecondCountable", "locally-second-countable"),
    Rule("networkWeight", "lindelofDegree", "networkWeight_le_of_locallyCountableNetwork",
         "locally-countable-network"),
    Rule("compactCoveringNumber", "lindelofDegree", "compactCoveringNumber_le_of_locallySigmaCompact",
         "locally-sigma-compact"),
    Rule("kNetworkWeight", "lindelofDegree", "kNetworkWeight_le_of_locallyCountableKNetwork",
         ("regular", "locally-countable-k-network")),
    Rule("kNetworkWeight", "lindelofDegree", "kNetworkWeight_le_of_k1_locallyCountableKNetwork",
         ("k1-hausdorff", "locally-countable-k-network")),
    Rule("size", "card", "mk_le_card"),
    Rule("card", "spread", "card_le_spread_of_sigmaDiscrete", "sigma-discrete"),
    Rule("card", "extent", "card_le_extent_of_sigmaClosedDiscrete", "sigma-closed-discrete"),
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
)

# These estimates hold for any common upper bound. The finite profile solver
# instantiates them on named symbols. The query graph can use the maximum
# itself, so the same theorem works for arbitrary expressions and variables.
_COMMON_BOUNDS = (
    ("closedPseudocharacter", "lindelofDegree", "pseudocharacter",
     "closedPseudocharacter_le_of_bounds", ("t2",)),
    ("piWeight", "density", "piCharacter", "piWeight_le_of_density_piCharacter", ()),
    ("weight", "card", "character", "weight_le_of_card_character", ()),
    ("spread", "cellularity", "extent", "spread_le_of_nodec", ("nodec",)),
    ("lindelofDegree", "weakLindelofDegree", "extent", "lindelofDegree_le_of_nodec", ("nodec",)),
)


def _common_bounds(*, maxima: bool) -> tuple[Rule, ...]:
    return tuple(
        Rule(result, k, theorem, guards, ((a, k), (b, k)))
        for result, a, b, theorem, guards in _COMMON_BOUNDS
        for k in ((f"max({a},{b})",) if maxima else SYMBOLS)
        if k not in (*SMALL, result)
    )


MAX_RULES = _common_bounds(maxima=True)
# The query graph has nodes for variable powers. Concrete profiles
# use the continuum thresholds in RULES and the fixed powers in POWERS.
POWER_RULES = (
    Rule("2^lindelofDegree", "clopenCount", "two_pow_lindelofDegree_le_clopenCount_of_not_lindelof",
         ("locally-lindelof", "para-lindelof", "~lindelof")),
    Rule("openSetCount", "2^networkWeight", "openSetCount_le_two_pow_networkWeight"),
    Rule("regularOpenCount", "2^density", "regularOpenCount_le_two_pow_density"),
    Rule("weight", "2^density", "weight_le_two_pow_density", "regular"),
    Rule("card", "2^2^density", "card_le_two_pow_two_pow_density", "t2"),
    Rule("card", "2^max(character,lindelofDegree)", "card_le_two_pow_max_character_lindelofDegree", "t2"),
    Rule("card", "2^max(cellularity,character)", "card_le_two_pow_max_cellularity_character", "t2"),
    Rule("weight", "2^2^max(density,lindelofDegree)",
         "weight_le_two_pow_two_pow_max_density_lindelofDegree", "t2"),
)
QUERY_RULES = RULES + MAX_RULES + POWER_RULES
RULES += _common_bounds(maxima=False)
INPUTS = frozenset(BRIDGES) | {g.removeprefix("~") for r in RULES for g in r.required_properties}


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
    same_args: bool = False


def _res_fn(func: str) -> dict:
    return {"kind": "result_func", "func": func}


def _arg_fn(arg: int, func: str) -> dict:
    return {"kind": "arg_func", "arg": arg, "func": func}


def _max_term(left: dict, right: dict) -> dict:
    return {"kind": "max", "left": left, "right": right}


_EXP_TERM = {"kind": "exp"}

_COMPACT_NUMBERS = ("compactCoveringNumber", "compactCofinality")
_COVER_DEGREES = ("omegaLindelofDegree", "kLindelofDegree")
_CLOSURE_DEGREES = ("weakLindelofDegree", "almostLindelofDegree")
_STAR_DEGREES = ("weakExtent", "starLindelofDegree")
_SUM_MODULES = {
    "gdeltaLindelofDegree": "GDeltaCoverMaps",
    "almostHereditaryLindelof": "AlmostHereditaryMaps",
    **dict.fromkeys(_STAR_DEGREES, "StarMaps"),
    **dict.fromkeys(("openSetCount", "clopenCount", "regularOpenCount"), "OpenFamilySums"),
    **dict.fromkeys(_CLOSURE_DEGREES, "WeakCoverMaps"),
    **dict.fromkeys(("card", "weight", "density", "cellularity", "lindelofDegree", "character"), "Operators"),
    **dict.fromkeys(_COMPACT_NUMBERS, "CompactNumberMaps"),
    "kNetworkWeight": "KNetworkMaps",
    "networkWeight": "NetworkConstructions",
}
_NONEMPTY_PAIR = (("arg0", "empty-space-property", False), ("arg1", "empty-space-property", False))
_NONEMPTY_INSTANCES = tuple(
    f"haveI : Nonempty ({{arg{i}}}) := not_isEmpty_iff.mp (by first | assumption | tauto | grind)"
    for i in range(2)
)


def _mixed_product_laws():
    """Either order of the factors in asymmetric product estimates."""
    for func, bound in (
        ("lindelofDegree", "compactCoveringNumber"),
        *((f, "compactCoveringNumber") for f in _CLOSURE_DEGREES),
        ("omegaLindelofDegree", "compactCoveringNumber"),
        ("kLindelofDegree", "compactCofinality"),
        ("starLindelofDegree", "compactCoveringNumber"),
        ("almostHereditaryLindelof", "networkWeight"),
    ):
        module = "WeakCoverProducts" if func in _CLOSURE_DEGREES else "MixedCoverProducts"
        if func in _STAR_DEGREES:
            module = "StarProducts"
        lemma = f"{NS}{func}_prod_le_{bound}"
        if func == "almostHereditaryLindelof":
            module = "AlmostHereditaryProduct"
            lemma = f"{NS}{func}_prod_le"
        for first, second in ((0, 1), (1, 0)):
            proof = f"{lemma} ({{arg{first}}}) ({{arg{second}}})"
            if first == 1:
                proof = (f"({NS}{func}_homeomorph (Homeomorph.prodComm ({{arg0}}) ({{arg1}}))).le.trans "
                         f"({proof})")
            yield ConstructionCardinalLaw(
                id=f"{func}-prod-{bound}-{second}", operator="product",
                left=_res_fn(func), op="<=",
                right=_max_term(_arg_fn(first, func), _arg_fn(second, bound)),
                desc=f"{func}(A × B) ≤ max({func}({'AB'[first]}), {bound}({'AB'[second]}))",
                lean_lines=(f"have _cb := {proof}",),
                lean_module=NS + module,
            )

    for first, second in ((0, 1), (1, 0)):
        proof = f"{NS}weakExtent_prod_le ({{arg{first}}}) ({{arg{second}}})"
        if first == 1:
            proof = (f"({NS}weakExtent_homeomorph (Homeomorph.prodComm ({{arg0}}) ({{arg1}}))).le.trans "
                     f"({proof})")
        a, b = "AB"[first], "AB"[second]
        yield ConstructionCardinalLaw(
            id=f"weakExtent-prod-{second}", operator="product",
            left=_res_fn("weakExtent"), op="<=",
            right=_max_term(_arg_fn(first, "weakExtent"),
                            _max_term(_arg_fn(second, "density"), _arg_fn(second, "compactCoveringNumber"))),
            desc=f"we(A × B) ≤ max(we({a}), max(d({b}), covK({b})))",
            lean_lines=(f"have _cb := {proof}",),
            lean_module=NS + "StarProducts",
        )


def _quasi_h_closed_laws():
    for func in _CLOSURE_DEGREES:
        for i, j in ((0, 1), (1, 0)):
            proof = f"{NS}{func}_prod_le_of_quasiHClosed ({{arg{i}}}) hq"
            if i == 1:
                proof = (f"({NS}{func}_homeomorph (Homeomorph.prodComm ({{arg0}}) ({{arg1}}))).le.trans "
                         f"({proof})")
            yield ConstructionCardinalLaw(
                id=f"{func}-prod-quasi-h-closed-{j}", operator="product",
                left=_res_fn(func), op="<=", right=_arg_fn(i, func),
                guards=((f"arg{j}", "quasi-h-closed", True),),
                desc=f"{func}(A × B) ≤ {func}({'AB'[i]}) when {'AB'[j]} is quasi-H-closed",
                lean_lines=(
                    f"have hq : TopologyByExample.QuasiHClosedSpace ({{arg{j}}}) := by first | assumption | grind",
                    f"have _cb := {proof}",
                ),
                lean_module=NS + "WeakCoverProducts",
            )


def _maximum_product_laws():
    """Finite products and powers computed from the maximum of the factor invariants."""
    diagonals = ("diagonalDegree", "regularDiagonalDegree", "closedPseudocharacter")
    for func, guard, instance, suffix in (
        ("pseudocharacter", "t1", "T1Space", ""),
        ("closedPseudocharacter", "t2", "T2Space", ""),
        ("diagonalDegree", "t1", "T1Space", ""),
        ("regularDiagonalDegree", "urysohn", "T25Space", ""),
        ("iWeight", "functionally-hausdorff", "TopologyByExample.FunctionallyHausdorffSpace", ""),
        ("networkWeight", "", "", ""),
        ("kNetworkWeight", "regular", "RegularSpace", ""),
        ("kNetworkWeight", "k1-hausdorff", "TopologyByExample.CompactTests.KOneHausdorff", "_of_k1"),
    ):
        tag = "-k1" if suffix else ""
        guards = tuple((f"arg{i}", guard, True) for i in range(2)) if guard else ()
        instances = tuple(
            f"haveI : {instance} ({{arg{i}}}) := by first | infer_instance | assumption | grind"
            for i in range(len(guards))
        )
        if func in DOMAINS:
            sums = "DiagonalSums" if func in diagonals else "PseudocharacterConstructions"
            products = "DiagonalProducts" if func in diagonals else "PseudocharacterConstructions"
            powers = "DiagonalPowers"
            if func == "iWeight":
                sums = products = "IWeightConstructions"
                powers = "IWeightPowers"
            yield ConstructionCardinalLaw(
                id=f"{func}-sum", operator="sum", left=_res_fn(func), op="=",
                right=_max_term(_arg_fn(0, func), _arg_fn(1, func)), guards=guards,
                desc=f"{func}(A ⊕ B) = max({func}(A), {func}(B)) for {guard} factors",
                lean_lines=(*instances, f"have _cb := {NS}{func}_sum ({{arg0}}) ({{arg1}})"),
                lean_module=NS + sums,
            )
            yield _positive_power_law(func, NS + powers, guards[:1], instances[:1])
        else:
            products = _SUM_MODULES[func]
            powers = "NetworkPowers" if func == "kNetworkWeight" else "NetworkConstructions"
        for exact in (False, True):
            product = f"{NS}{func}_prod{'' if exact else '_le'}{suffix}"
            yield ConstructionCardinalLaw(
                id=f"{func}-prod-{'eq' if exact else 'le'}{tag}", operator="product",
                left=_res_fn(func), op="=" if exact else "<=",
                right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
                guards=guards + (_NONEMPTY_PAIR if exact else ()),
                desc=(f"{func} of a product" + (f" of {guard} spaces" if guard else "")
                      + (" with nonempty factors" if exact else "")),
                lean_lines=(
                    *instances, *(_NONEMPTY_INSTANCES if exact else ()),
                    f"have _cb := {product} ({{arg0}}) ({{arg1}})",
                ),
                lean_module=NS + products,
            )
        module = NS + powers
        yield ConstructionCardinalLaw(
            id=f"{func}-countable-power{tag}", operator="countable-power",
            left=_res_fn(func), op="=", right=_arg_fn(0, func),
            guards=guards[:1],
            desc=f"{func}(ℕ → A) = {func}(A)" + (f" for {guard} A" if guard else ""),
            lean_lines=(*instances[:1], f"have _cb := {NS}{func}_countablePower{suffix} ({{arg0}})"),
            lean_module=module,
        )
        yield ConstructionCardinalLaw(
            id=f"{func}-power-le{tag}", operator="power",
            left=_res_fn(func), op="<=", right=_max_term(_EXP_TERM, _arg_fn(0, func)),
            guards=guards[:1],
            desc=f"{func}(A^κ) ≤ max(κ, {func}(A))" + (f" for {guard} A" if guard else ""),
            lean_lines=(
                *instances[:1],
                f"have _cb := {NS}{func}_power_le{suffix} "
                "(Quotient.out (({exp}) : Cardinal.{0})) ({arg0}) "
                f"(κ := max ({{exp}}) ({NS}{func} ({{arg0}}))) "
                "(by rw [Cardinal.mk_out, Cardinal.lift_id]; exact le_max_left _ _) (le_max_right _ _)",
            ),
            lean_module=module,
        )


def _clopen_laws():
    compact = tuple((f"arg{i}", "compact", True) for i in range(2))
    instances = tuple(
        f"haveI : CompactSpace ({{arg{i}}}) := by first | infer_instance | assumption | grind"
        for i in range(2)
    )
    func = "clopenCount"
    yield ConstructionCardinalLaw(
        id="clopenCount-prod-eq", operator="product", left=_res_fn(func), op="=",
        right=_max_term(_arg_fn(0, func), _arg_fn(1, func)), guards=compact + _NONEMPTY_PAIR,
        desc="The clopen count of a product of nonempty compact factors is the maximum",
        lean_lines=(*instances, *_NONEMPTY_INSTANCES,
                    f"have _cb := {NS}clopenCount_prod ({{arg0}}) ({{arg1}})"),
        lean_module=NS + "ClopenRectangles",
    )
    module = NS + "ClopenPowers"
    yield _positive_power_law(func, module)
    yield ConstructionCardinalLaw(
        id="clopenCount-countable-power", operator="countable-power", left=_res_fn(func), op="=",
        right=_arg_fn(0, func), guards=compact[:1],
        desc="A countable power of a compact space preserves the clopen count",
        lean_lines=(instances[0], f"have _cb := {NS}clopenCount_countablePower ({{arg0}})"),
        lean_module=module,
    )
    yield ConstructionCardinalLaw(
        id="clopenCount-power-le", operator="power", left=_res_fn(func), op="<=",
        right=_max_term(_EXP_TERM, _arg_fn(0, func)), guards=compact[:1],
        desc="clop(A^κ) ≤ max(κ, clop(A)) for compact A",
        lean_lines=(
            instances[0],
            f"have _cb : {NS}clopenCount (Quotient.out (({{exp}}) : Cardinal.{{0}}) → ({{arg0}})) ≤ "
            f"max ({{exp}}) ({NS}clopenCount ({{arg0}})) := by\n"
            f"  simpa only [Cardinal.mk_out, Cardinal.lift_id] using {NS}clopenCount_power_le "
            "({arg0}) (Quotient.out (({exp}) : Cardinal.{0}))",
        ),
        lean_module=module,
    )
    yield ConstructionCardinalLaw(
        id="clopenCount-power-ge-exp", operator="power", left=_EXP_TERM, op="<=",
        right=_res_fn(func), guards=(("arg0", "connected", False),),
        desc="κ ≤ clop(A^κ) for disconnected A",
        lean_lines=(
            f"have _cb : ({{exp}}) ≤ {NS}clopenCount "
            "(Quotient.out (({exp}) : Cardinal.{0}) → ({arg0})) := by\n"
            f"  simpa only [Cardinal.mk_out, Cardinal.lift_id] using {NS}lift_mk_le_clopenCount_power "
            "({arg0}) (Quotient.out (({exp}) : Cardinal.{0})) (by first | assumption | tauto | grind)",
        ),
        lean_module=module,
    )


def _modified_product_laws():
    """Projections and the two upper bounds with hypotheses on one factor."""
    func = "gdeltaLindelofDegree"
    module = NS + "GDeltaProductDegree"
    for a, b, side in ((0, 1, "left"), (1, 0, "right")):
        x, y = f"({{arg{a}}})", f"({{arg{b}}})"
        yield ConstructionCardinalLaw(
            id=f"{func}-le-prod-{side}", operator="product", left=_arg_fn(a, func),
            op="<=", right=_res_fn(func), guards=(_NONEMPTY_PAIR[b],),
            desc=f"The {side} projection gives a lower bound on Lδ when the other factor is nonempty",
            lean_lines=(_NONEMPTY_INSTANCES[b], f"have _cb := {NS}{func}_le_prod_{side} "
                        "(X := ({arg0})) (Y := ({arg1}))"),
            lean_module=module,
        )
        comm = "(Homeomorph.prodComm ({arg0}) ({arg1}))"
        proof = f"{NS}{func}_prod_le (X := {x}) (Y := {y}) (by first | assumption | grind)"
        if a:
            proof = f"({NS}{func}_homeomorph {comm}).le.trans ({proof})"
        yield ConstructionCardinalLaw(
            id=f"{func}-prod-le-{side}", operator="product", left=_res_fn(func),
            op="<=", right=_arg_fn(b, func), guards=((f"arg{a}", "lindelof-gdelta-modification", True),),
            desc=f"A Lindelöf Gδ modification on the {side} leaves the other factor as an upper bound",
            lean_lines=(f"have _cb := {proof}",), lean_module=module,
        )
        proof = (f"{NS}{func}_prod_of_gdeltaPoints (X := {x}) (Y := {y}) "
                 "(by first | assumption | grind)")
        if a:
            proof = f"(({NS}{func}_homeomorph {comm}).trans ({proof})).trans (max_comm _ _)"
        yield ConstructionCardinalLaw(
            id=f"{func}-prod-points-{side}", operator="product", left=_res_fn(func), op="=",
            right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
            guards=(*_NONEMPTY_PAIR, (f"arg{a}", "gdelta-points", True)),
            desc=f"Lδ of a nonempty product is the maximum if the {side} factor has Gδ points",
            lean_lines=(*_NONEMPTY_INSTANCES, f"have _cb := {proof}"), lean_module=module,
        )
        proof = f"{NS}lindelofDegree_prod_le_of_pSpace {x} {y}"
        if a:
            proof = f"({NS}lindelofDegree_homeomorph {comm}).le.trans ({proof})"
        yield ConstructionCardinalLaw(
            id=f"lindelofDegree-prod-p-{side}", operator="product",
            left=_res_fn("lindelofDegree"), op="<=", right=_arg_fn(b, "lindelofDegree"),
            guards=((f"arg{a}", "lindelof", True), (f"arg{b}", "p-space", True)),
            desc="A Lindelöf factor does not raise the Lindelöf degree of a P-space",
            lean_lines=(f"haveI : LindelofSpace {x} := by first | infer_instance | assumption | grind",
                        f"haveI : TopologyByExample.PSpace {y} := by first | infer_instance | assumption | grind",
                        f"have _cb := {proof}"),
            lean_module=NS + "ClosedLindelofDegree",
        )


def _knaster_bouquet_laws():
    """Count petals for the covering invariants and keep the base weight for w."""
    lemmas = {
        "KnasterBouquet": {
            "networkWeight": "network", "cellularity": "cellularity", "density": "density",
            "extent": "extent", "spread": "spread", "lindelofDegree": "lindelof",
            "hereditaryDensity": "hereditaryDensity", "hereditaryLindelof": "hereditaryLindelof",
        },
        "KnasterBouquetBases": {"piWeight": "piWeight", "weight": "weight"},
        "KnasterBouquetStars": {
            "starLindelofDegree": "star", "weakExtent": "weakExtent",
            "weakLindelofDegree": "weakLindelof", "almostLindelofDegree": "almostLindelof",
            "almostHereditaryLindelof": "almostHereditaryLindelof",
        },
    }
    for module, functions in lemmas.items():
        for func, lemma in functions.items():
            if func == "weight":
                right = _max_term(_arg_fn(0, "size"), _arg_fn(0, func))
                bound = "max(|X|, w(X))"
            else:
                right, bound = _arg_fn(0, "card"), "max(ℵ₀, |X|)"
            yield ConstructionCardinalLaw(
                id=f"{func}-knaster-bouquet", operator="knaster-bouquet",
                left=_res_fn(func), op="=", right=right,
                desc=f"{FUNCTIONS[func].symbol}(B_K(X)) = {bound}",
                lean_lines=(f"have _cb := TopologyByExample.KnasterDowkerBouquet.{lemma}_eq ({{arg0}})",),
                lean_module=NS + module,
            )


def _marked_extent_laws():
    for op, space in (("private-extension", "PrivateExtension"), ("private-star", "PrivateStar"),
                      ("shared-extension", "SharedExtension")):
        yield ConstructionCardinalLaw(
            id=f"extent-{op}", operator=op, left=_res_fn("extent"), op="=",
            right=_arg_fn(0, "extent"), desc=f"e({op}(X)) = e(X)",
            lean_lines=(f"have _cb := TopologyByExample.{space}.extent_eq ({{arg0}})",),
            lean_module=NS + "MarkedExtent",
        )


def _star_duplication_laws():
    """Both star covering degrees are invariant under inducing surjections."""
    copies = {
        "countable": "IndiscreteNat", "continuum": "IndiscreteReal",
        "power": "IndiscretePowerReal", "super": "IndiscreteSuperReal",
    }
    operations = {
        "kolmogorov-quotient": ("quotient", None),
        "indiscrete-double": ("indiscrete_prod", "IndiscreteBool"),
        "single-point-blowup": ("single", None),
    }
    for size, fibre in copies.items():
        operations[f"indiscrete-{size}-prod"] = ("indiscrete_prod", fibre)
        operations[f"single-point-{size}-blowup"] = ("single_by", fibre)
    for op, (suffix, fibre) in operations.items():
        index = f" (I := TopologyByExample.{fibre})" if fibre else ""
        for func in ("weakExtent", "starLindelofDegree"):
            yield ConstructionCardinalLaw(
                id=f"{func}-{op}", operator=op, left=_res_fn(func), op="=",
                right=_arg_fn(0, func), desc=f"{func}({op}(X)) = {func}(X)",
                lean_lines=(f"have _cb := {NS}{func}_{suffix} ({{arg0}}){index}",),
                lean_module=NS + "StarDuplications",
            )


def _refinement_laws():
    """Cardinal invariants of the α-topology, including the actual finite size."""
    namespace = "TopologyByExample.NowhereDenseRefinement."
    module = "TopologyByExample.Operators.NowhereDenseRefinement"
    for func, source in (
        ("size", "Size"), ("card", "Cardinals"), ("density", "Cardinals"),
        ("cellularity", "Cardinals"), ("piWeight", "Cardinals"),
        ("regularOpenCount", "Covers"), ("clopenCount", "Covers"),
        ("weakLindelofDegree", "Covers"), ("almostLindelofDegree", "Covers"),
    ):
        lemma = "mk_eq" if func == "size" else f"{func}_eq"
        yield ConstructionCardinalLaw(
            id=f"{func}-nowhere-dense-refinement", operator="nowhere-dense-refinement",
            left=_res_fn(func), op="=", right=_arg_fn(0, func),
            desc=f"{func}(Xα) = {func}(X)",
            lean_lines=(f"have _cb := {namespace}{lemma} (X := ({{arg0}}))",),
            lean_module=module + source,
        )
    yield ConstructionCardinalLaw(
        id="piCharacter-nowhere-dense-refinement", operator="nowhere-dense-refinement",
        left=_arg_fn(0, "piCharacter"), op="<=", right=_res_fn("piCharacter"),
        desc="πχ(X) ≤ πχ(Xα)",
        lean_lines=(f"have _cb := {namespace}piCharacter_le (X := ({{arg0}}))",),
        lean_module=module + "Cardinals",
    )


def _infinity_laws():
    for func, bound in (
        ("weight", "compactCofinality"),
        ("character", "compactCofinality"),
        ("pseudocharacter", "compactCoveringNumber"),
    ):
        yield ConstructionCardinalLaw(
            id=f"{func}-one-point-kc", operator="one-point-compactification",
            left=_res_fn(func), op="=", right=_max_term(_arg_fn(0, func), _arg_fn(0, bound)),
            guards=(("arg0", "kc-space", True),),
            desc=f"{func}(OnePoint A) = max({func}(A), {bound}(A)) for KC spaces",
            lean_lines=(
                "haveI : TopologyByExample.KCSpace ({arg0}) := by first | infer_instance | tauto | grind",
                f"have _cb := {NS}{func}_onePoint_eq ({{arg0}})",
            ),
            lean_module=NS + "CompactAtInfinity",
        )
    for func in ("networkWeight", "openSetCount", "regularOpenCount", "clopenCount"):
        op, suffix = ("<=", "_le") if func == "clopenCount" else ("=", "")
        yield ConstructionCardinalLaw(
            id=f"{func}-one-point", operator="one-point-compactification",
            left=_res_fn(func), op=op, right=_arg_fn(0, func),
            desc=f"{func}(OnePoint A) {op} {func}(A)",
            lean_lines=(f"have _cb := {NS}{func}_onePoint{suffix} ({{arg0}})",),
            lean_module=NS + ("CompactAtInfinity" if func == "networkWeight" else "AlgebrasAtInfinity"),
        )


def _open_product_laws():
    for first, second in ((0, 1), (1, 0)):
        for func, bound, module in (
            ("openSetCount", "networkWeight", "OpenProducts"),
            ("clopenCount", "density", "ProductAlgebras"),
            ("regularOpenCount", "piWeight", "ProductAlgebras"),
        ):
            proof = f"{NS}{func}_prod_le ({{arg{first}}}) ({{arg{second}}})"
            if first == 1:
                proof = (f"({NS}{func}_homeomorph (Homeomorph.prodComm ({{arg0}}) ({{arg1}}))).le.trans "
                         f"({proof})")
            yield ConstructionCardinalLaw(
                id=f"{func}-prod-{bound}-{second}", operator="product",
                left=_res_fn(func), op="<=",
                right={"kind": "pow", "base": _arg_fn(first, func), "exp": _arg_fn(second, bound)},
                desc=f"{func}(A × B) ≤ {func}({'AB'[first]}) ^ {bound}({'AB'[second]})",
                lean_lines=(f"have _cb := {proof}",),
                lean_module=NS + module,
            )
        proof = f"{NS}openSetCount_prod_le_of_finite ({{arg{first}}}) ({{arg{second}}}) hfin"
        if first == 1:
            proof = (f"({NS}openSetCount_homeomorph (Homeomorph.prodComm ({{arg0}}) ({{arg1}}))).le.trans "
                     f"({proof})")
        yield ConstructionCardinalLaw(
            id=f"openSetCount-prod-finite-{second}", operator="product",
            left=_res_fn("openSetCount"), op="<=", right=_arg_fn(first, "openSetCount"),
            guards=((f"arg{second}", "finitely-many-open-sets", True),),
            desc=f"o(A × B) ≤ o({'AB'[first]}) when {'AB'[second]} has a finite topology",
            lean_lines=(
                f"have hfin : Finite (TopologicalSpace.Opens ({{arg{second}}})) := "
                "by first | infer_instance | tauto | grind",
                f"have _cb := {proof}",
            ),
            lean_module=NS + "OpenProducts",
        )


def _coordinate_laws():
    modules = {**dict.fromkeys((*_COVER_DEGREES, *_COMPACT_NUMBERS), "CoverRetractions"),
               **dict.fromkeys(_CLOSURE_DEGREES, "WeakCoverMaps"),
               **dict.fromkeys(_STAR_DEGREES, "StarMaps"),
               "kNetworkWeight": "NetworkPowers", "networkWeight": "NetworkConstructions"}
    for func in modules:
        for i, side in enumerate(("left", "right")):
            yield ConstructionCardinalLaw(
                id=f"{func}-le-prod-{side}", operator="product",
                left=_arg_fn(i, func), op="<=", right=_res_fn(func),
                guards=((f"arg{1-i}", "empty-space-property", False),),
                desc=f"{func}({'AB'[i]}) ≤ {func}(A × B) when {'BA'[i]} is nonempty",
                lean_lines=(_NONEMPTY_INSTANCES[1-i],
                            f"have _cb := {NS}{func}_le_prod_{side} ({{arg0}}) ({{arg1}})"),
                lean_module=NS + ("KNetworkMaps" if func == "kNetworkWeight" else modules[func]),
            )
    for func in modules:
        module = NS + modules[func]
        yield ConstructionCardinalLaw(
            id=f"{func}-countable-power-ge", operator="countable-power",
            left=_arg_fn(0, func), op="<=", right=_res_fn(func),
            desc=f"{func}(A) ≤ {func}(ℕ → A)",
            lean_lines=(f"have _cb := {NS}{func}_le_power ({{arg0}}) ℕ",),
            lean_module=module,
        )
        yield _positive_power_law(func, module)


# A comparison with zero or one can certify that the power has a coordinate.
# Give Lean the two conversions explicitly, including for symbolic exponents.
_EXP_NONZERO = (
    "have _cb_nz : (0 : Cardinal) < ({exp}) → ({exp}) ≠ 0 := ne_of_gt",
    "have _cb_ge1 : (1 : Cardinal) ≤ ({exp}) → ({exp}) ≠ 0 := fun h ↦ ne_of_gt (lt_of_lt_of_le zero_lt_one h)",
)


def _positive_power_law(func, module, guards=(), instances=()):
    return ConstructionCardinalLaw(
        id=f"{func}-power-ge-of-pos", operator="power", exp_gt_zero=True,
        left=_arg_fn(0, func), op="<=", right=_res_fn(func),
        guards=guards,
        desc=f"{func}(A) ≤ {func}(A^κ) for positive κ",
        lean_lines=(
            *instances,
            f"have _cb : ({{exp}}) ≠ 0 → {NS}{func} ({{arg0}}) ≤ "
            f"{NS}{func} (Quotient.out (({{exp}}) : Cardinal.{{0}}) → ({{arg0}})) := by\n"
            "  intro hne0\n"
            "  haveI : Nonempty (Quotient.out (({exp}) : Cardinal.{0})) := "
            "Cardinal.mk_ne_zero_iff.mp (by rwa [Cardinal.mk_out])\n"
            f"  exact {NS}{func}_le_power _ _",
            *_EXP_NONZERO,
        ),
        lean_module=module,
    )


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
            lean_module=NS + module,
        )
        for func, module in _SUM_MODULES.items()
    ),
    # Compare two constructions only when the query contains both on the same arguments.
    *(
        ConstructionCardinalLaw(
            id=f"{func}-sum-eq-prod", operator="sum", left=_res_fn(func), op="=",
            right={"kind": "parallel_func", "operator": "product", "func": func},
            guards=_NONEMPTY_PAIR,
            desc=f"{func}(A ⊕ B) = {func}(A × B) for nonempty factors",
            lean_lines=(*_NONEMPTY_INSTANCES,
                        f"have _cb := {NS}{func}_sum_eq_prod ({{arg0}}) ({{arg1}})"),
            lean_module=NS + "CoverDegreeProducts",
        )
        for func in _COVER_DEGREES
    ),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-square", operator="product", left=_res_fn(func), op="=",
            right=_arg_fn(0, func), same_args=True, desc=f"{func}(A × A) = {func}(A)",
            lean_lines=(f"have _cb := {NS}{func}_square ({{arg0}})",),
            lean_module=NS + "CoverDegreeProducts",
        )
        for func in _COVER_DEGREES
    ),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-discrete-tail-extension", operator="discrete-tail-extension",
            left=_res_fn(func), op="=", right=right,
            desc=f"{func}(Dω(X)) = {formula}" if func != "card" else "max(ℵ₀, |Dω(X)|) = max(ℵ₀, |X|)",
            lean_lines=(
                f"have _cb := TopologyByExample.DiscreteTailExtension.{func}_eq (X := ({{arg0}}))",
            ),
            lean_module="TopologyByExample.Operators.DiscreteTailExtensionCardinals",
        )
        for func, right, formula in (
            *((fn, _arg_fn(0, "card"), "max(ℵ₀, |X|)") for fn in ("card", "cellularity", "extent")),
            *((fn, _arg_fn(0, fn), f"{fn}(X)") for fn in ("character", "tightness")),
            ("weight", _max_term(_arg_fn(0, "card"), _arg_fn(0, "character")), "max(|X|, character(X))"),
        )
    ),
    *_refinement_laws(),
    *_knaster_bouquet_laws(),
    *_modified_product_laws(),
    *_marked_extent_laws(),
    *_star_duplication_laws(),
    *_mixed_product_laws(),
    *_quasi_h_closed_laws(),
    *_coordinate_laws(),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-prod-le", operator="product", left=_res_fn(func), op="<=",
            right=_max_term(_arg_fn(0, func), _arg_fn(1, func)),
            desc=f"{func}(A × B) ≤ max({func}(A), {func}(B))",
            lean_lines=(f"have _cb := {NS}{func}_prod_le ({{arg0}}) ({{arg1}})",),
            lean_module=NS + "CompactNumberMaps",
        )
        for func in _COMPACT_NUMBERS
    ),
    *_maximum_product_laws(),
    *_clopen_laws(),
    *(
        ConstructionCardinalLaw(
            id=f"{func}-gdelta-modification", operator="gdelta-modification",
            left=_res_fn(func), op="=", right=_arg_fn(0, original),
            desc=f"{func}(Xδ) = {original}(X)",
            lean_lines=(f"have _cb := {NS}{lemma}_gdeltaModification ({{arg0}})",),
            lean_module=NS + "GDeltaLindelof",
        )
        for func, original, lemma in (
            ("size", "size", "mk"),
            ("lindelofDegree", "gdeltaLindelofDegree", "lindelofDegree"),
            ("gdeltaLindelofDegree", "gdeltaLindelofDegree", "gdeltaLindelofDegree"),
        )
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
            guards=_NONEMPTY_PAIR,
            desc=f"{func}(A × B) = max({func}(A), {func}(B)) for nonempty factors",
            lean_lines=(
                *_NONEMPTY_INSTANCES,
                f"have _cb := TopologyByExample.Cardinals.{func}_prod ({{arg0}}) ({{arg1}})",
            ),
            lean_module=NS + _SUM_MODULES[func],
        )
        for func in ("card", "weight", "character", *_COMPACT_NUMBERS)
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
            *_EXP_NONZERO,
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
    ConstructionCardinalLaw(
        id="pseudocharacter-power-ge-exp",
        operator="power",
        left=_EXP_TERM,
        op="<=",
        right=_res_fn("pseudocharacter"),
        guards=(("arg0", "t1", True), ("arg0", "nondegenerate", True)),
        desc="κ ≤ pseudocharacter(A^κ) for T₁ nondegenerate A",
        lean_lines=(
            "haveI : T1Space ({arg0}) := by first | infer_instance | tauto | grind",
            "haveI : Nontrivial ({arg0}) := by first | infer_instance | tauto | grind",
            "have _cb : (({exp}) : Cardinal.{0}) ≤ TopologyByExample.Cardinals.pseudocharacter (Quotient.out (({exp}) : Cardinal.{0}) → {arg0}) := by\n"
            "  simpa [Cardinal.mk_out] using TopologyByExample.Cardinals.mk_le_pseudocharacter_power (Quotient.out (({exp}) : Cardinal.{0})) ({arg0})",
        ),
        lean_module="TopologyByExample.Cardinals.PseudocharacterConstructions",
    ),
    *_open_product_laws(),
    *_infinity_laws(),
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
    RelationalCardinalLaw("embed-openSetCount", "embeds", "openSetCount", "source_le_target",
                          "Open sets of a subspace are traces of open sets",
                          NS + "openSetCount_le_of_inducing hf.isInducing",
                          lean_module=NS + "OpenSetCount", embed_quals=_eq_quals()),
    RelationalCardinalLaw("open-embed-almostHereditaryLindelof", "embeds", "almostHereditaryLindelof",
                          "source_le_target", "Open subspaces cannot raise almost hereditary Lindelöf degree",
                          NS + "almostHereditaryLindelof_le_of_openEmbedding hf",
                          lean_module=NS + "AlmostHereditaryMaps", embed_quals=_eq_quals(open_=True)),
    RelationalCardinalLaw("surj-almostHereditaryLindelof", "surjects", "almostHereditaryLindelof",
                          "target_le_source", "Continuous images cannot raise almost hereditary Lindelöf degree",
                          NS + "almostHereditaryLindelof_le_of_surjective hf hsurj",
                          lean_module=NS + "AlmostHereditaryMaps", map_quals=_mq_quals()),
    *(
        RelationalCardinalLaw(
            f"embed-{func}", "embeds", func, "source_le_target",
            f"Subspaces inherit bounds on {FUNCTIONS[func].name.lower()}",
            NS + f"{func}_le_of_injective hf.continuous hf.injective",
            lean_module=NS + ("IWeight" if func == "iWeight" else "DiagonalBounds"),
            embed_quals=_eq_quals(),
            guards=(("target", DOMAINS[func], True),),
        )
        for func in ("diagonalDegree", "regularDiagonalDegree", "iWeight")
    ),
    RelationalCardinalLaw("embed-closedPseudocharacter-t2", "embeds", "closedPseudocharacter",
                          "source_le_target", "Closed pseudocharacter is hereditary in Hausdorff spaces",
                          NS + "closedPseudocharacter_le_of_injective hf.continuous hf.injective",
                          lean_module=NS + "ClosedPseudocharacterBounds",
                          embed_quals=_eq_quals(), guards=(("target", "t2", True),)),
    RelationalCardinalLaw("open-embed-regularOpenCount", "embeds", "regularOpenCount", "source_le_target",
                          "An open subspace has at most as many regular open sets",
                          NS + "regularOpenCount_le_of_openEmbedding hf",
                          lean_module=NS + "RegularOpenMaps", embed_quals=_eq_quals(open_=True)),
    RelationalCardinalLaw("dense-embed-regularOpenCount", "embeds", "regularOpenCount", "source_le_target",
                          "Regular open sets extend from dense subspaces",
                          "(" + NS + "regularOpenCount_eq_of_dense hf.isInducing hdense).le",
                          lean_module=NS + "RegularOpenMaps", embed_quals=_eq_quals(dense=True)),
    RelationalCardinalLaw("dense-image-regularOpenCount", "embeds", "regularOpenCount", "target_le_source",
                          "Regular open sets are determined by their traces on a dense set",
                          NS + "regularOpenCount_le_of_denseRange hf.continuous hdense",
                          lean_module=NS + "RegularOpenMaps", embed_quals=_eq_quals(dense=True)),
    *(
        RelationalCardinalLaw(
            f"surj-{func}", "surjects", func, "target_le_source",
            f"The number of {sets} sets does not increase under continuous surjections",
            NS + f"{func}_le_of_surjective hf hsurj",
            lean_module=NS + module, map_quals=_mq_quals(),
        )
        for func, sets, module in (
            ("openSetCount", "open", "OpenSetCount"),
            ("regularOpenCount", "regular open", "RegularOpenMaps"),
            ("clopenCount", "clopen", "OpenAlgebras"),
        )
    ),
    # Bare embeddings: f(X) ≤ f(Y)
    RelationalCardinalLaw("embed-size", "embeds", "size", "source_le_target",
                          "size is monotone under embedding", "Cardinal.mk_le_of_injective hf.injective",
                          embed_quals=_eq_quals()),
    RelationalCardinalLaw("embed-card", "embeds", "card", "source_le_target",
                          "card is monotone under embedding", "TopologyByExample.Cardinals.card_le_of_injective hf.injective",
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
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
                          "TopologyByExample.Cardinals.Standard.character_le_inducing hf.isInducing",
                          lean_module="TopologyByExample.Cardinals.StandardSequentialFan",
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
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
                          embed_quals=_eq_quals(), guards=(("target", "t1", True),)),
    RelationalCardinalLaw("embed-kNetworkWeight", "embeds", "kNetworkWeight", "source_le_target",
                          "k-network weight is monotone under embedding",
                          NS + "kNetworkWeight_le_of_isEmbedding hf",
                          lean_module=NS + "KNetworkWeight", embed_quals=_eq_quals()),
    # Closed embeddings
    RelationalCardinalLaw("closed-embed-gdeltaLindelofDegree", "embeds", "gdeltaLindelofDegree",
                          "source_le_target", "Closed subspaces inherit bounds on Gδ covers",
                          NS + "gdeltaLindelofDegree_le_of_closedEmbedding hf",
                          lean_module=NS + "GDeltaCoverMaps", embed_quals=_eq_quals(closed=True)),
    *(
        RelationalCardinalLaw(
            f"closed-embed-{func}", "embeds", func, "source_le_target",
            f"{func} is monotone under closed embedding",
            f"{NS}{func}_le_of_isClosedEmbedding hf",
            lean_module=NS + ("CompactNumberMaps" if func in _COMPACT_NUMBERS else "CoverDegreeMaps"),
            embed_quals=_eq_quals(closed=True),
        )
        for func in (*_COMPACT_NUMBERS, *_COVER_DEGREES)
    ),
    RelationalCardinalLaw("closed-embed-extent", "embeds", "extent", "source_le_target",
                          "extent is monotone under closed embedding",
                          "TopologyByExample.Cardinals.extent_le_of_isClosedEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.SparseTwin002",
                          embed_quals=_eq_quals(closed=True)),
    RelationalCardinalLaw("closed-embed-lindelofDegree", "embeds", "lindelofDegree", "source_le_target",
                          "lindelofDegree is monotone under closed embedding",
                          "TopologyByExample.Cardinals.Standard.lindelofDegree_le_closedEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.LeafBundle001",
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
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
                          embed_quals=_eq_quals(open_=True)),
    RelationalCardinalLaw("open-embed-piCharacter", "embeds", "piCharacter", "source_le_target",
                          "piCharacter is monotone under open embedding",
                          "TopologyByExample.Cardinals.Standard.piCharacter_le_openEmbedding hf",
                          lean_module="TopologyByExample.Cardinals.StandardLoopCube",
                          embed_quals=_eq_quals(open_=True)),
    # Dense embeddings
    RelationalCardinalLaw("dense-embed-weakLindelofDegree", "embeds", "weakLindelofDegree",
                          "target_le_source", "a dense subspace bounds the weak Lindelöf degree",
                          "TopologyByExample.Cardinals.weakLindelofDegree_le_of_denseRange hf.continuous hdense",
                          lean_module=NS + "WeakCoverMaps", embed_quals=_eq_quals(dense=True)),
    RelationalCardinalLaw("dense-embed-density", "embeds", "density", "target_le_source",
                          "dense subspace has density ≥ ambient density",
                          "TopologyByExample.Cardinals.density_le_of_denseRange hf.continuous hdense",
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
                          embed_quals=_eq_quals(dense=True)),
    RelationalCardinalLaw("dense-embed-cellularity", "embeds", "cellularity", "eq",
                          "dense subspace has same cellularity",
                          "TopologyByExample.Cardinals.cellularity_eq_of_isDenseEmbedding hf hdense",
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
                          embed_quals=_eq_quals(dense=True)),
    # Continuous surjections: f(Y) ≤ f(X)
    RelationalCardinalLaw("surj-size", "surjects", "size", "target_le_source",
                          "size does not increase under continuous surjection",
                          "Cardinal.mk_le_of_surjective hsurj",
                          map_quals=_mq_quals()),
    RelationalCardinalLaw("surj-card", "surjects", "card", "target_le_source",
                          "card does not increase under continuous surjection",
                          "TopologyByExample.Cardinals.card_le_of_surjective hsurj",
                          lean_module="TopologyByExample.Cardinals.MapMonotonicity",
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
            lean_module=f"TopologyByExample.Cardinals.{module}",
            map_quals=_mq_quals(),
        )
        for func, module in (
            ("lindelofDegree", "Operators"),
            ("gdeltaLindelofDegree", "GDeltaCoverMaps"),
            ("omegaLindelofDegree", "CoverDegreeMaps"),
            *((f, "WeakCoverMaps") for f in _CLOSURE_DEGREES),
            *((f, "StarMaps") for f in _STAR_DEGREES),
            ("compactCoveringNumber", "CompactNumberMaps"),
            ("hereditaryDensity", "MapMonotonicity"),
            ("hereditaryLindelof", "MapMonotonicity"),
        )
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
        if self is other or other is _TRAIL_EMPTY:
            return self
        if self is _TRAIL_EMPTY:
            return other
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
        elif len(of) == 2:
            o0, o1 = of
            if o0 in sf:
                f = sf if o1 in sf else (*sf, o1)
            elif o1 in sf or o1 == o0:
                f = (*sf, o0)
            else:
                f = (*sf, o0, o1)
        else:
            f = tuple(dict.fromkeys(sf + of))
        if not sr:
            r = or_
        elif not or_ or sr == or_:
            r = sr
        elif len(or_) == 1:
            r = sr if or_[0] in sr else sr + or_
        elif len(or_) == 2:
            o0, o1 = or_
            if o0 in sr:
                r = sr if o1 in sr else (*sr, o1)
            elif o1 in sr or o1 == o0:
                r = (*sr, o0)
            else:
                r = (*sr, o0, o1)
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
        out = _TRAIL_NEW(Trail)
        _TRAIL_SET_F(out, f)
        _TRAIL_SET_R(out, r)
        _TRAIL_SET_A(out, a)
        return out


_TRAIL_NEW = object.__new__
_TRAIL_SET_F = Trail.facts.__set__
_TRAIL_SET_R = Trail.results.__set__
_TRAIL_SET_A = Trail.axioms.__set__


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


_TRAIL_EMPTY = Trail()
_TRAIL_CARD = Trail(results=(NS + "card",))
_TRAIL_POWER_MONO = Trail(results=("Cardinal.power_le_power_left",))
_TRAIL_SUCC_LE = Trail(results=("Order.succ_le_iff",))
_TRAIL_LT_SUCC = Trail(results=("Order.lt_succ_iff",))


_INDEX = {k: i for i, k in enumerate(SYMBOLS)}
_NAMES = tuple(SYMBOLS)
_N = len(_NAMES)
_PAIRS = tuple((a, b) for a in _NAMES for b in _NAMES)
_SYM_BIT = {k: 1 << i for i, k in enumerate(SYMBOLS)}
_BIT_IDX = {1 << i: i for i in range(_N)}
_BITS = tuple(1 << i for i in range(_N))
_OFFSETS = tuple(i * _N for i in range(_N))
_CONST_IDX = tuple((_INDEX[k], 1 << _INDEX[k], k) for k in CONSTANTS)
_N_CONSTANTS = len(CONSTANTS)
_CONST_MASK = (1 << _N_CONSTANTS) - 1
_CONST_BY_BIT = {cb: (ci, cname) for ci, cb, cname in _CONST_IDX}


class Order:
    """Incremental transitive closure. A strict path beats any weak path."""
    def __init__(self):
        n = _N
        paths_arr: list[tuple[bool, Trail] | None] = [None] * (n * n)
        diag = (False, _TRAIL_EMPTY)
        path_order = [i * n + i for i in range(n)]
        for idx in path_order:
            paths_arr[idx] = diag
        self._paths_arr: list[tuple[bool, Trail] | None] | None = paths_arr
        self._path_order: list[int] | None = path_order
        self._before_arr: list[list[int]] | None = [[i] for i in range(n)]
        self._after_arr: list[list[int]] | None = [[i] for i in range(n)]
        self._reach_arr: list[int] | None = [1 << i for i in range(n)]
        self._strict_arr: list[int] | None = [0] * n
        self._strict_count = 0

    def __getattr__(self, name: str):
        if name not in ("paths", "before", "after"):
            raise AttributeError(name)
        paths_arr = self.__dict__.get("_paths_arr")
        if paths_arr is None:
            raise AttributeError(name)
        pairs, names = _PAIRS, _NAMES
        self.paths = {pairs[idx]: paths_arr[idx] for idx in self._path_order}
        self.before = {names[i]: [names[x] for x in row] for i, row in enumerate(self._before_arr)}
        self.after = {names[i]: [names[x] for x in row] for i, row in enumerate(self._after_arr)}
        return self.__dict__[name]

    def copy(self) -> Order:
        new = Order.__new__(Order)
        if self._reach_arr is None:
            self._init_arrays()
        new._paths_arr = list(self._paths_arr)
        new._path_order = list(self._path_order)
        new._before_arr = [list(v) for v in self._before_arr]
        new._after_arr = [list(v) for v in self._after_arr]
        new._reach_arr = list(self._reach_arr)
        new._strict_arr = list(self._strict_arr)
        new._strict_count = self._strict_count
        return new

    def _init_arrays(self) -> None:
        n = _N
        idx_of = _INDEX
        bits = _BITS
        paths_arr: list[tuple[bool, Trail] | None] = [None] * (n * n)
        path_order: list[int] = []
        reach = [0] * n
        strict_m = [0] * n
        strict_count = 0
        for (a, b), val in self.paths.items():
            ai = idx_of[a]
            bi = idx_of[b]
            idx = ai * n + bi
            paths_arr[idx] = val
            path_order.append(idx)
            bm = bits[bi]
            reach[ai] |= bm
            if val[0]:
                strict_m[ai] |= bm
                strict_count += 1
        before_d = self.before
        after_d = self.after
        self._paths_arr = paths_arr
        self._path_order = path_order
        self._before_arr = [[idx_of[x] for x in before_d[k]] for k in _NAMES]
        self._after_arr = [[idx_of[x] for x in after_d[k]] for k in _NAMES]
        self._reach_arr = reach
        self._strict_arr = strict_m
        self._strict_count = strict_count

    def _add_idx(self, ai: int, bi: int, proof: Trail, strict: bool = False) -> None:
        reach = self._reach_arr
        if reach is None:
            self._init_arrays()
            reach = self._reach_arr
        strict_m = self._strict_arr
        bits = _BITS
        b_bit = bits[bi]
        if (strict_m[ai] if strict else reach[ai]) & b_bit:
            return
        n = _N
        a_bit = bits[ai]
        paths = self._paths_arr
        if reach[bi] & a_bit:
            if strict or (strict_m[bi] & a_bit):
                rev = paths[bi * n + ai]
                raise ValueError(f"inconsistent cardinal bounds: {_NAMES[ai]}, {_NAMES[bi]}, {proof}, {rev}")
        if "paths" in self.__dict__:
            del self.__dict__["paths"]
            self.__dict__.pop("before", None)
            self.__dict__.pop("after", None)
        before = self._before_arr
        after = self._after_arr
        path_order_append = self._path_order.append
        after_b = after[bi]
        after_b_mask = reach[bi]
        after_b_strict = strict_m[bi]
        before_a = tuple(before[ai])
        bit_idx = _BIT_IDX
        offsets = _OFFSETS
        b_off = offsets[bi]
        added_strict = 0
        empty_t = _TRAIL_EMPTY
        if proof is not empty_t and not (proof.facts or proof.results or proof.axioms):
            proof = empty_t
        proof_empty = proof is empty_t
        after_b_items: list[tuple[int, int, bool, Trail, tuple[bool, Trail], tuple[bool, Trail]]] | None = None
        pair_cache: dict[tuple[int, int], Trail] = {}
        pair_get = pair_cache.get
        for x in before_a:
            rx = reach[x]
            stx = strict_m[x]
            base = strict or bool(stx & a_bit)
            if base:
                need = after_b_mask & ~stx
                if not need:
                    continue
                x_off = offsets[x]
                px = paths[x_off + ai][1]
                px_proof = px if proof_empty else (proof if px is empty_t else (px if px is proof else px + proof))
                px_empty = px_proof is empty_t
                after_x = after[x]
                if need & (need - 1) == 0:
                    y = bit_idx[need]
                    idx = x_off + y
                    if not (rx & need):
                        before[y].append(x)
                        after_x.append(y)
                        reach[x] = rx | need
                        path_order_append(idx)
                    strict_m[x] = stx | need
                    added_strict += 1
                    py = paths[b_off + y][1]
                    if py is empty_t or py is px_proof:
                        paths[idx] = (True, px_proof)
                    elif px_empty:
                        paths[idx] = (True, py)
                    else:
                        ck = (id(px_proof), id(py))
                        res = pair_get(ck)
                        if res is None:
                            res = pair_cache[ck] = px_proof + py
                        paths[idx] = (True, res)
                    continue
                if after_b_items is None:
                    after_b_items = [
                        (y, bits[y], pair[0], pair[1], pair, pair if pair[0] else (True, pair[1]))
                        for y in after_b
                        for pair in (paths[b_off + y],)
                    ]
                if px_empty:
                    for y, y_bit, _sy, _py, _pair, true_pair in after_b_items:
                        if not (need & y_bit):
                            continue
                        idx = x_off + y
                        if not (rx & y_bit):
                            before[y].append(x)
                            after_x.append(y)
                            rx |= y_bit
                            path_order_append(idx)
                        stx |= y_bit
                        added_strict += 1
                        paths[idx] = true_pair
                else:
                    px_id = id(px_proof)
                    px_true_pair = (True, px_proof)
                    for y, y_bit, _sy, py, _pair, _true_pair in after_b_items:
                        if not (need & y_bit):
                            continue
                        idx = x_off + y
                        if not (rx & y_bit):
                            before[y].append(x)
                            after_x.append(y)
                            rx |= y_bit
                            path_order_append(idx)
                        stx |= y_bit
                        added_strict += 1
                        if py is empty_t or py is px_proof:
                            paths[idx] = px_true_pair
                        else:
                            ck = (px_id, id(py))
                            res = pair_get(ck)
                            if res is None:
                                res = pair_cache[ck] = px_proof + py
                            paths[idx] = (True, res)
                reach[x] = rx
                strict_m[x] = stx
            else:
                need = (after_b_mask & ~rx) | (after_b_strict & ~stx)
                if not need:
                    continue
                x_off = offsets[x]
                px = paths[x_off + ai][1]
                px_proof = px if proof_empty else (proof if px is empty_t else (px if px is proof else px + proof))
                px_empty = px_proof is empty_t
                after_x = after[x]
                if need & (need - 1) == 0:
                    y = bit_idx[need]
                    pair = paths[b_off + y]
                    sy, py = pair
                    idx = x_off + y
                    if not (rx & need):
                        before[y].append(x)
                        after_x.append(y)
                        reach[x] = rx | need
                        path_order_append(idx)
                    if sy:
                        strict_m[x] = stx | need
                        added_strict += 1
                    if px_empty:
                        paths[idx] = pair
                    elif py is empty_t or py is px_proof:
                        paths[idx] = (sy, px_proof)
                    else:
                        ck = (id(px_proof), id(py))
                        res = pair_get(ck)
                        if res is None:
                            res = pair_cache[ck] = px_proof + py
                        paths[idx] = (sy, res)
                    continue
                if after_b_items is None:
                    after_b_items = [
                        (y, bits[y], pair[0], pair[1], pair, pair if pair[0] else (True, pair[1]))
                        for y in after_b
                        for pair in (paths[b_off + y],)
                    ]
                if px_empty:
                    for y, y_bit, sy, _py, pair, _true_pair in after_b_items:
                        if not (need & y_bit):
                            continue
                        idx = x_off + y
                        if not (rx & y_bit):
                            before[y].append(x)
                            after_x.append(y)
                            rx |= y_bit
                            path_order_append(idx)
                        if sy:
                            stx |= y_bit
                            added_strict += 1
                        paths[idx] = pair
                else:
                    px_id = id(px_proof)
                    px_false_pair = (False, px_proof)
                    px_true_pair = (True, px_proof)
                    for y, y_bit, sy, py, _pair, _true_pair in after_b_items:
                        if not (need & y_bit):
                            continue
                        idx = x_off + y
                        if not (rx & y_bit):
                            before[y].append(x)
                            after_x.append(y)
                            rx |= y_bit
                            path_order_append(idx)
                        if sy:
                            stx |= y_bit
                            added_strict += 1
                        if py is empty_t or py is px_proof:
                            paths[idx] = px_true_pair if sy else px_false_pair
                        else:
                            ck = (px_id, id(py))
                            res = pair_get(ck)
                            if res is None:
                                res = pair_cache[ck] = px_proof + py
                            paths[idx] = (sy, res)
                reach[x] = rx
                strict_m[x] = stx
        if added_strict:
            self._strict_count += added_strict

    def add(self, a: str, b: str, proof: Trail, strict: bool = False) -> None:
        self._add_idx(_INDEX[a], _INDEX[b], proof, strict)

    def compare(self, a: str, b: str, _idx=_INDEX, _bits=_BITS) -> str:
        reach = self._reach_arr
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
        try:
            ai = _idx[a]
            bi = _idx[b]
        except KeyError:
            return "?"
        bm = _bits[bi]
        am = _bits[ai]
        if reach[ai] & bm:
            if reach[bi] & am:
                return "="
            return "<" if (self._strict_arr[ai] & bm) else "≤"
        if reach[bi] & am:
            return ">" if (self._strict_arr[bi] & am) else "≥"
        return "?"

    def _codes_bytes(self) -> bytes:
        """Flat N*N relation code table matching ``NativeOrder._codes`` (0='?', 1='<', 2='≤', 3='>', 4='≥', 5='=')."""
        reach = self._reach_arr
        if reach is None:
            self._init_arrays()
            reach = self._reach_arr
        strict_m = self._strict_arr
        after = self._after_arr
        n = _N
        bits = _BITS
        offsets = _OFFSETS
        out = bytearray(n * n)
        for ai in range(n):
            sa = strict_m[ai]
            am = bits[ai]
            a_off = offsets[ai]
            for bi in after[ai]:
                if reach[bi] & am:
                    out[a_off + bi] = 5
                elif sa & bits[bi]:
                    out[a_off + bi] = 1
                    out[offsets[bi] + ai] = 3
                else:
                    out[a_off + bi] = 2
                    out[offsets[bi] + ai] = 4
        return bytes(out)

    def value(self, key: str) -> Value:
        reach = self._reach_arr
        if reach is None:
            self._init_arrays()
            reach = self._reach_arr
        paths = self._paths_arr
        strict_m = self._strict_arr
        offsets = _OFFSETS
        bits = _BITS
        ki = _INDEX[key]
        k_off = offsets[ki]
        key_bit = bits[ki]
        reach_key = reach[ki]
        strict_key = strict_m[ki]
        const_by_bit = _CONST_BY_BIT
        n_const = _N_CONSTANTS
        lo_mask = 0
        for x in self._before_arr[ki]:
            if x < n_const:
                lo_mask |= bits[x]
        hi_mask = reach_key & _CONST_MASK
        # Under CH, for instance, either name may denote the same value.
        exact_mask = lo_mask & hi_mask
        if exact_mask:
            ci, cname = const_by_bit[exact_mask & -exact_mask]
            return Value(Bound(cname, *paths[offsets[ci] + ki]), Bound(cname, *paths[k_off + ci]))

        # Keep the tightest comparable bound. If several are incomparable
        # the first in display order wins. All remain searchable.
        lo: Bound | None = None
        if lo_mask:
            if lo_mask & (lo_mask - 1) == 0:
                ci, cname = const_by_bit[lo_mask]
                lo = Bound(cname, *paths[offsets[ci] + ki])
            else:
                avail_lo = []
                m = lo_mask
                while m:
                    c_bit = m & -m
                    m ^= c_bit
                    ci, cname = const_by_bit[c_bit]
                    avail_lo.append((ci, c_bit, cname, reach[ci], strict_m[ci], bool(strict_m[ci] & key_bit)))
                for ci, cb, cname, rk, skm, sk in avail_lo:
                    dominated = False
                    for _ji, jb, _jname, rj, _sjm, sj in avail_lo:
                        if (rk & jb) and not (rj & cb):
                            if not sk or sj or (skm & jb):
                                dominated = True
                                break
                    if not dominated:
                        lo = Bound(cname, *paths[offsets[ci] + ki])
                        break

        hi: Bound | None = None
        if hi_mask:
            if hi_mask & (hi_mask - 1) == 0:
                ci, cname = const_by_bit[hi_mask]
                hi = Bound(cname, *paths[k_off + ci])
            else:
                avail_hi = []
                m = hi_mask
                while m:
                    c_bit = m & -m
                    m ^= c_bit
                    ci, cname = const_by_bit[c_bit]
                    avail_hi.append((ci, c_bit, cname, reach[ci], bool(strict_key & c_bit)))
                for ci, cb, cname, rk, sk in avail_hi:
                    dominated = False
                    for ji, jb, _jname, rj, sj in avail_hi:
                        if (rj & cb) and not (rk & jb):
                            if not sk or sj or (strict_m[ji] & cb):
                                dominated = True
                                break
                    if not dominated:
                        hi = Bound(cname, *paths[k_off + ci])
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
    strict = dict.fromkeys(SUCCESSORS, Trail())
    strict.update({(a, b): Trail(results=(proof,)) for a, b, proof in ALEPH_BOUNDS})
    for (a, b), trail in strict.items():
        edges.append((a, b, trail, True))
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
        for k in (a, b):
            if k in DOMAINS and DOMAINS[k] not in facts:
                raise ValueError(f"a {k} computation requires verified {DOMAIN_LABELS[DOMAINS[k]]}")
        tr = Trail(results=(name,))
        add(a, b, tr, op == "<")
        if op == "=":
            add(b, a, tr, False)
    todo = []
    issuperset = facts.issuperset
    for rule, guards, proof in _RULE_TABLE:
        if guards and not issuperset(guards):
            continue
        if rule.needs:
            todo.append((rule, proof))
        else:
            add(rule.left, rule.right, proof, False)
    return unequal, todo


def _premise_edges_idx(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...], add_idx) -> tuple[list, list]:
    """Integer-indexed counterpart of :func:`_premise_edges` for :func:`deduce_reference`."""
    if "@ch" in facts:
        add_idx(_IDX_C, _IDX_ALEPH1, _TRAIL_CH, False)
    if "~@ch" in facts:
        add_idx(_IDX_ALEPH1, _IDX_C, _TRAIL_NCH, True)
    add_idx(_IDX_ZERO, _IDX_SIZE, _TRAIL_EMPTY, False)
    unequal = []
    for pid, npid, domain, ai, bi, a_bit, b_bit, is_eq, yes_strict, no_strict, yes_trail, no_trail in _REF_BRIDGE_TABLE:
        if domain and domain not in facts:
            continue
        if pid in facts:
            add_idx(ai, bi, yes_trail, yes_strict)
            if is_eq:
                add_idx(bi, ai, yes_trail, False)
        elif npid in facts:
            if is_eq:
                unequal.append((ai, bi, a_bit, b_bit, no_trail))
            else:
                add_idx(bi, ai, no_trail, no_strict)
    idx_of = _INDEX
    for a, op, b, name in direct:
        for k in (a, b):
            if k in DOMAINS and DOMAINS[k] not in facts:
                raise ValueError(f"a {k} computation requires verified {DOMAIN_LABELS[DOMAINS[k]]}")
        tr = Trail(results=(name,))
        ai, bi = idx_of[a], idx_of[b]
        add_idx(ai, bi, tr, op == "<")
        if op == "=":
            add_idx(bi, ai, tr, False)
    todo = []
    issuperset = facts.issuperset
    for li, ri, r_bit, guards, proof, needs_idx in _REF_RULE_TABLE:
        if guards and not issuperset(guards):
            continue
        if needs_idx:
            todo.append((li, ri, r_bit, proof, needs_idx))
        else:
            add_idx(li, ri, proof, False)
    return unequal, todo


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

#: Include the domains in proof trails even when a theorem holds without them.
_RULE_TABLE = tuple((rule, guards, Trail(guards, (NS + rule.theorem,)))
                    for rule in RULES for guards in (rule.required_properties,))

#: The consecutive small sizes between which a strict bound on the size moves one step.
_SMALL_STEPS = tuple(zip(SMALL[:4], SMALL[1:5]))

_IDX_ZERO = _INDEX["zero"]
_IDX_ALEPH0 = _INDEX["aleph0"]
_IDX_ALEPH1 = _INDEX["aleph1"]
_IDX_C = _INDEX["c"]
_IDX_SIZE = _INDEX["size"]
_IDX_CARD = _INDEX["card"]
_IDX_UCHAR = _INDEX["uniformCharacter"]
_IDX_UWEIGHT = _INDEX["uniformWeight"]
_OFF_ALEPH0 = _OFFSETS[_IDX_ALEPH0]
_OFF_C = _OFFSETS[_IDX_C]
_OFF_SIZE = _OFFSETS[_IDX_SIZE]
_OFF_UCHAR = _OFFSETS[_IDX_UCHAR]
_BIT_CARD = _BITS[_IDX_CARD]
_BIT_SIZE = _BITS[_IDX_SIZE]

_REF_BRIDGE_TABLE = tuple(
    (
        pid, npid, domain,
        _INDEX[a], _INDEX[b], _BITS[_INDEX[a]], _BITS[_INDEX[b]],
        is_eq, yes_strict, no_strict, yes_trail, no_trail,
    )
    for pid, npid, domain, a, b, is_eq, yes_strict, no_strict, yes_trail, no_trail in _BRIDGE_TABLE
)
_REF_RULE_TABLE = tuple(
    (
        _INDEX[rule.left],
        _INDEX[rule.right],
        _BITS[_INDEX[rule.right]],
        guards,
        proof,
        tuple((_INDEX[a], _BITS[_INDEX[b]], _OFFSETS[_INDEX[a]] + _INDEX[b]) for a, b in rule.needs),
    )
    for rule, guards, proof in _RULE_TABLE
)
_POWERS_IDX = tuple((_INDEX[a], _INDEX[p], _OFFSETS[_INDEX[a]], _BITS[_INDEX[a]], _BITS[_INDEX[p]]) for a, p in POWERS)
_SUCCESSORS_IDX = tuple((_INDEX[a], _INDEX[b], _OFFSETS[_INDEX[a]], _BITS[_INDEX[a]], _BITS[_INDEX[b]]) for a, b in SUCCESSORS)
_SMALL_STEPS_IDX = tuple((_INDEX[a], _INDEX[b], _OFFSETS[_INDEX[a]], _BITS[_INDEX[b]]) for a, b in _SMALL_STEPS)
_SUCC_B_MASK = 0
for _ai, _bi, _ao, _ab, _bb in _SUCCESSORS_IDX:
    _SUCC_B_MASK |= _bb
_POWERS_B_MASK = 0
for _ai, _pi, _ao, _ab, _pb in _POWERS_IDX:
    _POWERS_B_MASK |= _ab


def _close(g: Order, unequal: list, todo: list) -> None:
    """Close ``g`` under the rules of the calculus (the reference for the Rust kernel's
    ``Calculus::close``, which applies the same steps in the same order)."""
    paths = g._paths_arr
    reach = g._reach_arr
    strict_m = g._strict_arr
    path_order = g._path_order
    add_idx = g._add_idx
    offsets = _OFFSETS
    bits = _BITS
    n = _N
    idx_aleph0 = _IDX_ALEPH0
    idx_card = _IDX_CARD
    idx_size = _IDX_SIZE
    idx_c = _IDX_C
    idx_uchar = _IDX_UCHAR
    idx_uweight = _IDX_UWEIGHT
    off_aleph0 = _OFF_ALEPH0
    off_c = _OFF_C
    off_size = _OFF_SIZE
    off_uchar = _OFF_UCHAR
    bit_card = _BIT_CARD
    bit_size = _BIT_SIZE
    powers_idx = _POWERS_IDX
    succ_idx = _SUCCESSORS_IDX
    small_idx = _SMALL_STEPS_IDX
    succ_b_mask = _SUCC_B_MASK
    powers_b_mask = _POWERS_B_MASK
    while True:
        prev_len = len(path_order)
        prev_strict = g._strict_count
        for ai, bi, a_bit, b_bit, proof in unequal:
            if reach[ai] & b_bit:
                add_idx(ai, bi, proof + paths[offsets[ai] + bi][1], True)
            elif reach[bi] & a_bit:
                add_idx(bi, ai, proof + paths[offsets[bi] + ai][1], True)
        if strict_m[idx_aleph0] & bit_card:
            add_idx(idx_card, idx_size, paths[off_aleph0 + idx_card][1] + _TRAIL_CARD)
        for ai, pi, a_off, _a_bit, _p_bit in powers_idx:
            ra = reach[ai]
            if not (ra & powers_b_mask):
                continue
            rp = reach[pi]
            for bi, qi, _b_off, b_bit, q_bit in powers_idx:
                if (ra & b_bit) and not (rp & q_bit):
                    add_idx(pi, qi, paths[a_off + bi][1] + _TRAIL_POWER_MONO)
                    ra = reach[ai]
                    rp = reach[pi]
        m_uw = reach[idx_c] & reach[idx_uchar] & ~reach[idx_uweight]
        m_cd = reach[idx_aleph0] & reach[idx_size] & ~reach[idx_card]
        active_s1 = 0
        for ai, bi, _a_off, _a_bit, _b_bit in succ_idx:
            active_s1 |= strict_m[ai] & ~reach[bi]
        for k in range(n):
            k_bit = bits[k]
            changed = False
            if m_uw & k_bit:
                add_idx(idx_uweight, k, paths[off_c + k][1] + paths[off_uchar + k][1])
                changed = True
            if (reach[idx_aleph0] & k_bit) and (reach[idx_size] & k_bit) and not (reach[idx_card] & k_bit) if changed else (m_cd & k_bit):
                add_idx(idx_card, k, paths[off_aleph0 + k][1] + paths[off_size + k][1] + _TRAIL_CARD)
                changed = True
            if changed:
                active_s1 = 0
                for ai, bi, _a_off, _a_bit, _b_bit in succ_idx:
                    active_s1 |= strict_m[ai] & ~reach[bi]
            if (active_s1 & k_bit) or (strict_m[k] & succ_b_mask):
                k_off = offsets[k]
                for ai, bi, a_off, a_bit, b_bit in succ_idx:
                    if not (reach[bi] & k_bit) and (strict_m[ai] & k_bit):
                        add_idx(bi, k, paths[a_off + k][1] + _TRAIL_SUCC_LE)
                        changed = True
                    if not (reach[k] & a_bit) and (strict_m[k] & b_bit):
                        add_idx(k, ai, paths[k_off + bi][1] + _TRAIL_LT_SUCC)
                        changed = True
            if changed:
                m_uw = reach[idx_c] & reach[idx_uchar] & ~reach[idx_uweight]
                m_cd = reach[idx_aleph0] & reach[idx_size] & ~reach[idx_card]
                active_s1 = 0
                for ai, bi, _a_off, _a_bit, _b_bit in succ_idx:
                    active_s1 |= strict_m[ai] & ~reach[bi]
        for ai, bi, a_off, b_bit in small_idx:
            if strict_m[ai] & bit_size:
                add_idx(bi, idx_size, paths[a_off + idx_size][1])
            if strict_m[idx_size] & b_bit:
                add_idx(idx_size, ai, paths[off_size + bi][1])
        for li, ri, r_bit, proof, needs_idx in todo:
            if not (reach[li] & r_bit):
                for na, nb_bit, _nidx in needs_idx:
                    if not (reach[na] & nb_bit):
                        break
                else:
                    p_acc = proof
                    for _na, _nb_bit, nidx in needs_idx:
                        p_acc = p_acc + paths[nidx][1]
                    add_idx(li, ri, p_acc)
        if prev_len == len(path_order) and prev_strict == g._strict_count:
            break


def _domain_values(facts: frozenset[str], values: dict[str, Value]) -> dict[str, Value]:
    for name, domain in DOMAINS.items():
        if domain not in facts:
            label = DOMAIN_LABELS[domain]
            if "~" + domain in facts:
                values[name] = Value(domain=f"Undefined outside {label}")
            elif domain == "functionally-hausdorff":
                values[name] = Value(domain="Functional Hausdorffness unknown")
            else:
                values[name] = Value(domain=f"{label} status unknown")
    return values


def deduce_reference(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """:func:`deduce` in Python: the reference implementation of the Rust kernel, and what runs
    where the extension lacks it."""
    if any("~" + pid in facts for pid in facts):
        raise ValueError("inconsistent cardinal premises")
    g = _base_order().copy()
    unequal, todo = _premise_edges_idx(facts, direct, g._add_idx)
    _close(g, unequal, todo)
    return Profile(g, _domain_values(facts, {k: g.value(k) for k in FUNCTIONS}))


#: Whether :func:`deduce` closes the order with the Rust kernel (``_query.CardinalCalculus``,
#: ``tbe_kernels::cardinals``) rather than :func:`deduce_reference`. The two give the same
#: profiles (``tests/test_cardinals_native.py``).
NATIVE_CARDINALS = hasattr(_query, "CardinalCalculus")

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
        self._reach_arr = None
        self._strict_arr = None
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

    def value(self, key: str) -> Value:
        if self._dirty:
            return Order.value(self, key)
        closure = self._closure
        if hasattr(closure, "value_const_pair"):
            ki = _INDEX[key]
            floor = _INDEX["zero"] if key == "size" else _INDEX["aleph0"]
            lo_ci, hi_ci = closure.value_const_pair(ki, len(CONSTANTS), floor)
            paths = self.paths
            names = _NAMES
            lo = Bound(names[lo_ci], *paths[names[lo_ci], key]) if lo_ci is not None else None
            hi = Bound(names[hi_ci], *paths[key, names[hi_ci]]) if hi_ci is not None else None
            return Value(lo, hi)
        codes = self._codes
        paths = self.paths
        offsets = _OFFSETS
        ki = _INDEX[key]
        k_off = offsets[ki]
        const_idx = _CONST_IDX
        # code values: 0='?', 1='<', 2='≤', 3='>', 4='≥', 5='='
        for ci, _c_bit, cname in const_idx:
            if codes[offsets[ci] + ki] == 5:
                return Value(Bound(cname, *paths[cname, key]), Bound(cname, *paths[key, cname]))

        lo: Bound | None = None
        avail_lo = []
        for ci, _c_bit, cname in const_idx:
            code = codes[offsets[ci] + ki]
            if code == 1 or code == 2 or code == 5:
                avail_lo.append((ci, offsets[ci], cname, code == 1))
        for ci, c_off, cname, sk in avail_lo:
            dominated = False
            for ji, _j_off, _jname, sj in avail_lo:
                cj = codes[c_off + ji]
                if cj == 1 or cj == 2:
                    if not sk or sj or cj == 1:
                        dominated = True
                        break
            if not dominated:
                lo = Bound(cname, *paths[cname, key])
                break

        hi: Bound | None = None
        avail_hi = []
        for ci, _c_bit, cname in const_idx:
            code = codes[k_off + ci]
            if code == 1 or code == 2 or code == 5:
                avail_hi.append((ci, cname, code == 1))
        for ci, cname, sk in avail_hi:
            dominated = False
            for ji, _jname, sj in avail_hi:
                jc = codes[offsets[ji] + ci]
                if jc == 1 or jc == 2:
                    if not sk or sj or jc == 1:
                        dominated = True
                        break
            if not dominated:
                hi = Bound(cname, *paths[key, cname])
                break

        if lo and not lo.strict and lo.term == ("zero" if key == "size" else "aleph0"):
            lo = None
        return Value(lo, hi)

    def __reduce__(self):
        if self._dirty:
            return _plain_order, (self.paths, self.before, self.after)
        return NativeOrder, (self._closure,)


def _plain_order(paths: dict, before: dict, after: dict) -> Order:
    new = Order.__new__(Order)
    new.paths, new.before, new.after = paths, before, after
    new._reach_arr = None
    new._strict_arr = None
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
        None if rule.needs else (_INDEX[rule.left], _INDEX[rule.right], _packed(proof), False),
        (_INDEX[rule.left], _INDEX[rule.right], _packed(proof), [(_INDEX[a], _INDEX[b]) for a, b in rule.needs])
        if rule.needs else None,
    )
    for rule, guards, proof in _RULE_TABLE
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
        for a, op, b, name in direct:
            if any(k in DOMAINS and DOMAINS[k] not in facts for k in (a, b)):
                return None
            ia, ib = index[a], index[b]
            packed = ((), (name,), ())
            e_add((ia, ib, packed, op == "<"))
            if op == "=":
                e_add((ib, ia, packed, False))
    todo: list = []
    t_add = todo.append
    issuperset = facts.issuperset
    for guards, edge, todo_item in _NATIVE_RULE_TABLE:
        if guards and not issuperset(guards):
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
    calc = _calculus()
    if hasattr(calc, "close_or_err"):
        closure, err = calc.close_or_err(job[0], job[1], job[2], _FUNCTION_KEYS)
        if err is not None:
            ai, bi, (pf, pr, pa), rev_strict, (rf, rr, ra) = err
            proof = Trail(tuple(pf), tuple(pr), tuple(pa))
            rev = (rev_strict, Trail(tuple(rf), tuple(rr), tuple(ra)))
            raise ValueError(f"inconsistent cardinal bounds: {_NAMES[ai]}, {_NAMES[bi]}, {proof}, {rev}")
        if closure is None:
            return None
        return _profile_from_closure(facts, closure)
    closure = calc.close(job[0], job[1], job[2], _FUNCTION_KEYS)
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
    if a in ("weight", "density") and b in INTERVALS:
        if INTERVALS[b][1] == "c":
            upper = INTERVALS[b][3] + (" _" if b == "cofContinuum" else "")
            yield a + "-at-most-c", True, f"{le}.trans ({upper})"
        elif b in ("tower", "bounding"):
            upper = ("TopologyByExample.towerNumber_le_continuum" if b == "tower"
                     else CHARACTERISTICS + "boundingNumber_le_continuum")
            yield a + "-at-most-c", True, f"{le}.trans {upper}"
    if a == "size" and op == "=":
        two = "Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)"
        omega = f"({two}).trans {NS}aleph_two_lt_aleph_omega"
        above_one = {
            "aleph2": two,
            "alephOmega": omega,
            "alephOmegaSucc": f"({omega}).trans {NS}aleph_omega_lt_succ",
            "powerOne": "Cardinal.cantor _",
        }.get(b)
        if above_one:
            yield "cardinality-aleph-one", False, f"ne_of_gt (({above_one}).trans_eq {name}.symm)"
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
            "alephOmega": NS + "aleph0_lt_aleph_omega",
            "alephOmegaSucc": NS + "aleph0_lt_aleph_omega.trans " + NS + "aleph_omega_lt_succ",
            "power": "Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)",
            "powerOne": "Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)",
            "succC": "Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)",
            "dominatingReal": f"Cardinal.aleph0_lt_continuum.trans {STANDARD}continuum_lt_dominatingReal",
        }.get(a)
    if lt:
        yield FUNCTIONS[b].property, False, f"ne_of_gt (lt_of_lt_of_le ({lt}) {le})"


def direct_values(c) -> None:
    """Expose the qualitative form of each input, preserving its declaration."""
    from .content import Value, inherited_values, space_requirements
    from .content_lean import required_axiom_name

    for sid, items in read_computations(c).items():
        sp = c.spaces[sid]
        family = inherited_values(c, sid)
        hypotheses = " ".join(map(required_axiom_name, space_requirements(c, sid)))
        for a, op, b, name in items:
            term = f"({name} {hypotheses})" if hypotheses else name
            for pid, relation, proof in _projections(a, op, b, term):
                if pid not in c.properties or pid in sp.values:
                    continue
                if pid in family and family[pid].status == "lean" and family[pid].value == relation:
                    continue
                bridge = BRIDGES[pid]
                if bridge.domain and not relation:
                    proof = (f"fun h ↦ by have := {_DOMAIN_PROOFS[pid]} h; "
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

        return "".join(compare(self.values[a], self.values[b]) for a in UNFLOORED for b in UNFLOORED)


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
