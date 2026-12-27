"""Forcing × Open-Problems Discovery Engine.

Cross-joins the machine-checked CTM forcing library
(``lean/TopologyByExample/Forcing/`` and ``Axioms/Independence/``) against the
formalized open-problems catalogue (``notes/open-problems-survey/catalogue.json``,
``lean/TopologyByExample/OpenProblems/``, and ``data/open-problems/solutions/``).

Provides:
- Live introspection of which forcing sentences have Lean faithfulness bridges
  (``ConsistentWithZFC`` / ``IndependentOfZFC``) in ``Axioms/Independence/``.
- Live detection of Lean-level conditional certificates
  (``SplitByConsistentHypotheses``, ``IndependentOfZFC``, ``ConsistentWithZFC``)
  across ``OpenProblems/Conditional/`` and ``OpenProblems/Solutions/``.
- Joint-consistency queries against the machine-checked countable transitive
  models of ZFC.
- Ranked discovery queues:
    * ``unregistered``: Lean-verified certificates or solutions without YAML entries.
    * ``ready-split``: unsolved problems with explicit two-sided axiom hints
      both covered by bridged forcing models.
    * ``bridge-blocked``: unsolved problems whose relevant axioms are proved in
      ``Forcing/`` (some CTM exists) but lack a Lean faithfulness bridge yet.
    * ``single-side``: unsolved problems where one set-theoretic direction is
      known/noted, paired with compatible models for the opposite side.
    * ``missing-models``: demand ranking of forcing notions / large-cardinal
      models not yet in the library.
"""

from __future__ import annotations

import argparse
import collections
import functools
import json
import re
import sys
from contextlib import closing
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable, Mapping, Sequence

from . import REPO_ROOT
from .ambient_survey import row_values
from .content import consistency_covered, derived_cases, evaluate, load_content, space_requirements
from .frontier_queries import FrontierParser, parse_frontier_literals as parse_frontier_literals
from .open_problems import (
    DEFAULT_CATALOGUE_PATH,
    DEFAULT_SOLUTIONS_PATH,
    OpenProblemEntry,
    TIER_ORDER,
    extract_lean_declaration_source,
    is_frontier_module,
    load_open_problems_catalogue,
)

TIER_WEIGHTS: dict[str, float] = {"S": 10.0, "A": 5.0, "B": 2.0, "C": 1.0}


# ---------------------------------------------------------------------------
# Forcing matrix
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class ForcingAxiomSpec:
    """One set-theoretic axiom tracked by the CTM forcing library."""

    id: str
    symbol: str
    name: str
    group: str
    forcing_sentence: str
    forcing_module: str
    lean_prop: str
    zfc_independent_in_forcing: bool = True
    requires_large_cardinal: str = ""
    # Regex patterns matching mentions of this axiom in prose/notes/Lean
    patterns: tuple[str, ...] = ()


@dataclass(frozen=True)
class ForcingModelSpec:
    """One machine-checked countable transitive model in ``Forcing/``."""

    id: str
    number: str
    name: str
    short_name: str
    lean_module: str
    lean_theorem: str
    large_cardinal_assumption: str
    values: Mapping[str, str]  # axiom_id -> "T" | "F" | "?"


FORCING_AXIOMS: tuple[ForcingAxiomSpec, ...] = (
    ForcingAxiomSpec(
        id="ch",
        symbol="CH",
        name="Continuum Hypothesis",
        group="A: Cardinal arithmetic",
        forcing_sentence="chSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="Cardinal.continuum.{0} = Cardinal.aleph 1",
        patterns=(
            r"\bCH\b",
            r"(?<!generali[sz]ed )continuum hypothesis",
            r"\\mathrm\{CH\}",
            r"\\mathsf\{CH\}",
            r"𝔠\s*=\s*ℵ[₁1]",
            r"\bc\s*=\s*aleph_1\b",
            r"2\^\{?\\?aleph_0\}?\s*=\s*\\?aleph_1",
        ),
    ),
    ForcingAxiomSpec(
        id="continuum-aleph-two",
        symbol="c = ℵ₂",
        name="Continuum equals ℵ₂",
        group="A: Cardinal arithmetic",
        forcing_sentence="continuumEqAleph2Sentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="Cardinal.continuum.{0} = Cardinal.aleph 2",
        patterns=(
            r"\bc\s*=\s*aleph_2\b",
            r"𝔠\s*=\s*ℵ[₂2]",
            r"continuum\s*=\s*(?:Cardinal\.)?aleph 2",
            r"2\^\{?\\?(?:aleph_0|omega)\}?\s*=\s*\\?(?:aleph_2|omega_2)",
        ),
    ),
    ForcingAxiomSpec(
        id="continuum-above-aleph-two",
        symbol="ℵ₂ < c",
        name="Continuum exceeds ℵ₂",
        group="A: Cardinal arithmetic",
        forcing_sentence="continuumGtAleph2Sentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="(Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum",
        patterns=(
            r"aleph_2\s*<\s*c\b",
            r"ℵ[₂2]\s*<\s*𝔠",
            r"\bc\s*[≥>=]+\s*aleph_3\b",
            r"2\^\{?ℵ_0\}?\s*[≥>=]+\s*ℵ_3",
        ),
    ),
    ForcingAxiomSpec(
        id="continuum-at-least-aleph-omega",
        symbol="ℵ_ω ≤ c",
        name="Continuum at least ℵ_ω",
        group="A: Cardinal arithmetic",
        forcing_sentence="continuumGeAlephOmegaSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum",
        patterns=(r"aleph_omega\s*<=\s*c\b", r"ℵ_ω\s*≤\s*𝔠", r"continuum.*aleph_omega"),
    ),
    ForcingAxiomSpec(
        id="power-continuum-at-least-aleph-omega",
        symbol="ℵ_ω ≤ 2^c",
        name="Power set of continuum at least ℵ_ω",
        group="A: Cardinal arithmetic",
        forcing_sentence="powerContinuumGeAlephOmegaSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum",
        patterns=(r"aleph_omega\s*<=\s*2\^c", r"ℵ_ω\s*≤\s*2\^𝔠"),
    ),
    ForcingAxiomSpec(
        id="continuum-power-aleph-one",
        symbol="2^{ℵ₁} = c",
        name="2^{ℵ₁} equals the continuum",
        group="A: Cardinal arithmetic",
        forcing_sentence="powerAleph1EqContinuumSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Cardinals",
        lean_prop="2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum",
        patterns=(
            r"2\^\{?(?:\\?aleph_1|ℵ[₁1]|ω[₁1])\}?\s*=\s*(?:c\b|𝔠|2\^\{?(?:\\?aleph_0|ℵ[₀0]|ω)\}?)",
            r"2\^\{?(?:\\?aleph_0|ℵ[₀0])\}?\s*=\s*2\^\{?(?:\\?aleph_1|ℵ[₁1])\}?",
            r"2\^\{?(?:\\?aleph_0|ℵ[₀0])\}?\s*<\s*2\^\{?(?:\\?aleph_1|ℵ[₁1])\}?",
        ),
    ),
    ForcingAxiomSpec(
        id="bounding-number-aleph-one",
        symbol="b = ℵ₁",
        name="Bounding number equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="boundingNumberEqAleph1Sentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1",
        patterns=(
            r"\bb\s*[=<>≤≥]+\s*(?:aleph_1|omega_1|ℵ[₁1]|ω[₁1]|c\b|d\b|𝔠|𝔡)",
            r"𝔟\s*[=<>≤≥]+",
            r"\bboundingNumber\b",
            r"bounding number",
            r"\\mathfrak\{b\}",
        ),
    ),
    ForcingAxiomSpec(
        id="tower-number-aleph-one",
        symbol="t = ℵ₁",
        name="Tower number equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="towerNumberEqAleph1Sentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.towerNumber = Cardinal.aleph 1",
        patterns=(
            r"\bt\s*[=<>≤≥]+\s*(?:aleph_1|omega_1|ℵ[₁1]|ω[₁1])",
            r"𝔱\s*[=<>≤≥]+\s*(?:ℵ[₁1]|ω[₁1])",
            r"\btowerNumber\b",
            r"tower number",
            r"\\mathfrak\{t\}",
        ),
    ),
    ForcingAxiomSpec(
        id="tower-number-continuum",
        symbol="t = c",
        name="Tower number equals the continuum",
        group="B: Cardinal characteristics",
        forcing_sentence="towerNumberEqContinuumSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.towerNumber = Cardinal.continuum",
        patterns=(
            r"\bt\s*[=<>≤≥]+\s*(?:c\b|𝔠)",
            r"𝔱\s*[=<>≤≥]+\s*𝔠",
            r"towerNumber\s*=\s*(?:Cardinal\.)?continuum",
        ),
    ),
    ForcingAxiomSpec(
        id="splitting-number-aleph-one",
        symbol="s = ℵ₁",
        name="Splitting number equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="splittingNumberEqAleph1Sentence",
        forcing_module="TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals",
        lean_prop="TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1",
        patterns=(
            r"\bs\s*[=<>≤≥]+\s*(?:aleph_1|omega_1|ℵ[₁1]|ω[₁1]|c\b|b\b|d\b)",
            r"𝔰\s*[=<>≤≥]+",
            r"\bsplittingNumber\b",
            r"splitting number",
            r"\\mathfrak\{s\}",
        ),
    ),
    ForcingAxiomSpec(
        id="pseudo-intersection-number-continuum",
        symbol="p = c",
        name="Pseudo-intersection number equals the continuum",
        group="B: Cardinal characteristics",
        forcing_sentence="pseudoIntersectionNumberEqContinuumSentence",
        forcing_module="TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals",
        lean_prop="TopologyByExample.CardinalCharacteristics.pseudoIntersectionNumber = Cardinal.continuum",
        patterns=(
            r"\bp\s*[=<>≤≥]+\s*(?:aleph_1|omega_1|ℵ[₁1]|ω[₁1]|c\b|b\b|t\b|𝔠)",
            r"𝔭\s*[=<>≤≥]+",
            r"\bpseudoIntersectionNumber\b",
            r"pseudo-?intersection number",
            r"\\mathfrak\{p\}",
        ),
    ),
    ForcingAxiomSpec(
        id="dominating-number-aleph-one",
        symbol="d = ℵ₁",
        name="Dominating number equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="dominatingNumberEqAleph1Sentence",
        forcing_module="TopologyByExample.Forcing.Examples.RandomAndLargeMA",
        lean_prop="TopologyByExample.CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1",
        patterns=(
            r"\bd\s*[=<>≤≥]+\s*(?:aleph_1|omega_1|ℵ[₁1]|ω[₁1]|c\b|b\b|𝔠)",
            r"𝔡\s*[=<>≤≥]+",
            r"\bdominatingNumber\b",
            r"dominating number",
            r"\\mathfrak\{d\}",
        ),
    ),
    ForcingAxiomSpec(
        id="martins-axiom-sigma-centred",
        symbol="MA(σ-c.)",
        name="Martin's Axiom for σ-centred posets",
        group="C: Forcing axioms",
        forcing_sentence="martinAxiomSigmaCentredSentence",
        forcing_module="TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals",
        lean_prop="TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull",
        patterns=(
            r"MA\s*\(\s*(?:sigma|σ)-?cent(?:er|re)d",
            r"MartinsAxiomSigmaCentred",
            r"σ-?cent(?:er|re)d.*Martin",
        ),
    ),
    ForcingAxiomSpec(
        id="martins-axiom-aleph-one",
        symbol="MA(ℵ₁)",
        name="Martin's Axiom at ℵ₁",
        group="C: Forcing axioms",
        forcing_sentence="martinAxiomAleph1Sentence",
        forcing_module="TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals",
        lean_prop="TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)",
        patterns=(
            r"\bMA(?:\s*\(\s*(?:aleph_1|ω[₁1]|ℵ[₁1]|countable|ccc)\s*\)|_\{?ω[₁1]\}?|_\{?aleph_1\}?|\b)",
            r"Martin'?s\s+[Aa]xiom",
            r"MartinsAxiom",
        ),
    ),
    ForcingAxiomSpec(
        id="oca",
        symbol="OCA",
        name="Open Coloring Axiom",
        group="C: Forcing axioms",
        forcing_sentence="ocaSentence",
        forcing_module="TopologyByExample.Forcing.Examples.OCADefs",
        lean_prop="TopologyByExample.SetTheory.OCA",
        patterns=(r"\bOCA\b", r"Open Coloring Axiom", r"Open Colouring Axiom"),
    ),
    ForcingAxiomSpec(
        id="pfa",
        symbol="PFA",
        name="Proper Forcing Axiom",
        group="C: Forcing axioms",
        forcing_sentence="pfaSentence",
        forcing_module="TopologyByExample.Forcing.Examples.PFAModel",
        lean_prop="TopologyByExample.SetTheory.PFA",
        zfc_independent_in_forcing=False,
        requires_large_cardinal="supercompact cardinal",
        patterns=(r"\bPFA\b", r"Proper Forcing Axiom"),
    ),
    ForcingAxiomSpec(
        id="diamond",
        symbol="◊",
        name="Jensen's Diamond",
        group="D: Combinatorial principles",
        forcing_sentence="diamondSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.OrdinalCombinatorics.Diamond",
        patterns=(r"\bdiamond\b", r"◊", r"◇", r"\\diamondsuit", r"Jensen'?s diamond"),
    ),
    ForcingAxiomSpec(
        id="diamond-for-stationary-systems",
        symbol="◊(S)",
        name="Diamond for stationary systems",
        group="D: Combinatorial principles",
        forcing_sentence="diamondStatSentence",
        forcing_module="TopologyByExample.Forcing.Constructible.DiamondStat.Sentence",
        lean_prop="TopologyByExample.OrdinalCombinatorics.DiamondForStationarySystems",
        zfc_independent_in_forcing=False,
        patterns=(
            r"diamond for stationary",
            r"◊\(S\)",
            r"DiamondForStationarySystems",
            r"\bV\s*=\s*L\b",
        ),
    ),
    ForcingAxiomSpec(
        id="binary-souslin-tree",
        symbol="ST",
        name="Normal binary Souslin tree",
        group="D: Combinatorial principles",
        forcing_sentence="existsBinarySouslinTreeSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.SuslinLine.ExistsBinarySouslinTree",
        patterns=(
            r"\bSouslin\b",
            r"\bSuslin\b",
            r"\bSH\b",
            r"ExistsBinarySouslinTree",
        ),
    ),
    ForcingAxiomSpec(
        id="club-guessing-star",
        symbol="♣*",
        name="Club guessing with cofinal intersections",
        group="D: Combinatorial principles",
        forcing_sentence="clubGuessingStarSentence",
        forcing_module="TopologyByExample.Forcing.Sentences.Reals",
        lean_prop="TopologyByExample.OrdinalCombinatorics.ClubGuessingStar",
        patterns=(
            r"club[- ]guessing",
            r"♣",
            r"\\clubsuit",
            r"Ostaszewski",
            r"ClubGuessingStar",
        ),
    ),
    ForcingAxiomSpec(
        id="nsv-tower",
        symbol="NSV",
        name="NSV ccc tower",
        group="D: Combinatorial principles",
        forcing_sentence="existsNSVTowerSentence",
        forcing_module="TopologyByExample.Forcing.Examples.NSVGammaNModel",
        lean_prop="TopologyByExample.OrdinalCombinatorics.ExistsNSVTower",
        patterns=(r"\bNSV\b", r"ExistsNSVTower", r"Nyikos[-–]Soukup[-–]Veličković"),
    ),
    ForcingAxiomSpec(
        id="sigma-centred-nsv-tower",
        symbol="NSV_σ",
        name="σ-centred NSV tower",
        group="D: Combinatorial principles",
        forcing_sentence="existsSigmaCentredNSVTowerSentence",
        forcing_module="TopologyByExample.Forcing.Examples.SuslinNSVModel",
        lean_prop="TopologyByExample.OrdinalCombinatorics.ExistsSigmaCentredNSVTower",
        zfc_independent_in_forcing=False,
        patterns=(r"ExistsSigmaCentredNSVTower", r"NSV_σ", r"σ-cent(?:er|re)d NSV"),
    ),
    ForcingAxiomSpec(
        id="cohen-two-columns",
        symbol="D₂+coding",
        name="Two-column principle with coded initial families",
        group="D: Combinatorial principles",
        forcing_sentence="cohenTwoColumnsSentence",
        forcing_module="TopologyByExample.Axioms.Independence.CohenTwoColumns",
        lean_prop="TopologyByExample.CompactHausdorff.Cohen.Hypothesis",
        zfc_independent_in_forcing=False,
        patterns=(r"CompactHausdorff\.Cohen\.Hypothesis", r"two-column principle with coded initial families"),
    ),
    ForcingAxiomSpec(
        id="borel-conjecture",
        symbol="BC",
        name="Borel’s conjecture on strong measure zero",
        group="D: Combinatorial principles",
        forcing_sentence="borelConjectureSentence",
        forcing_module="TopologyByExample.Axioms.Independence.BorelConjecture",
        lean_prop="TopologyByExample.SelectionPrinciples.BorelConjecture",
        zfc_independent_in_forcing=False,
        patterns=(
            r"\bBorelConjecture\b",
            r"\bBorel['’]s conjecture\b"
            r"(?!\s+(?:for|on)\s+(?:aspherical|closed|manifolds|[$\x60\\(]*S[_₁(]))",
        ),
    ),
    ForcingAxiomSpec(
        id="miller-principles",
        symbol="Miller",
        name="Reaping, grouping and simultaneous approximation",
        group="D: Combinatorial principles",
        forcing_sentence="millerPrinciplesSentence",
        forcing_module="TopologyByExample.Axioms.Independence.MillerPrinciples",
        lean_prop="TopologyByExample.SelectionPrinciples.MillerPrinciples",
        zfc_independent_in_forcing=True,
        patterns=(r"\bMillerPrinciples\b", r"\bMiller(?:['’]s)?\s+model\b"),
    ),
    ForcingAxiomSpec(
        id="laver-principles",
        symbol="Laver",
        name="Small ω-hitting subfamilies and a large bounding number",
        group="D: Combinatorial principles",
        forcing_sentence="laverPrinciplesSentence",
        forcing_module="TopologyByExample.Axioms.Independence.LaverPrinciples",
        lean_prop="TopologyByExample.Alpha.LaverPrinciples",
        zfc_independent_in_forcing=True,
        patterns=(r"\bLaverPrinciples\b", r"\bLaver(?:['’]s)?\s+model\b"),
    ),
    ForcingAxiomSpec(
        id="meagre-covering-aleph-one",
        symbol="cov(ℳ)=ℵ₁",
        name="Covering number of category equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="meagreCoveringEqAleph1Sentence",
        forcing_module="TopologyByExample.Axioms.Independence.MeagreCovering",
        lean_prop="TopologyByExample.CardinalCharacteristics.meagreCoveringNumber = Cardinal.aleph 1",
        patterns=(
            r"\bcov\s*\(\s*(?:[Mℳ]|\\mathcal\s*\{M\})\s*\)",
            r"\bmeagreCoveringNumber\b",
            r"\bcovering number of (?:the )?(?:category|mea(?:gre|ger) ideal)\b",
        ),
    ),
    ForcingAxiomSpec(
        id="meagre-uniformity-aleph-one",
        symbol="non(ℳ)=ℵ₁",
        name="Uniformity number of category equals ℵ₁",
        group="B: Cardinal characteristics",
        forcing_sentence="meagreUniformityEqAleph1Sentence",
        forcing_module="TopologyByExample.Axioms.Independence.Cichon",
        lean_prop="TopologyByExample.CardinalCharacteristics.meagreUniformityNumber = Cardinal.aleph 1",
        patterns=(
            r"\bnon\s*\(\s*(?:[Mℳ]|\\mathcal\s*\{M\})\s*\)",
            r"\bmeagreUniformityNumber\b",
            r"\buniformity number of (?:the )?(?:category|mea(?:gre|ger) ideal)\b",
        ),
    ),
    ForcingAxiomSpec(
        id="exists-luzin-set",
        symbol="Luzin",
        name="Existence of a Luzin set",
        group="D: Combinatorial principles",
        forcing_sentence="existsLuzinSetSentence",
        forcing_module="TopologyByExample.Axioms.Independence.Cichon",
        lean_prop="TopologyByExample.SetTheory.ExistsLuzinSet",
        patterns=(r"\b(?:Exists|Is)LuzinSet\b", r"\bLu[sz]in[- ]sets?\b"),
    ),
    ForcingAxiomSpec(
        id="gch",
        symbol="GCH",
        name="Generalized Continuum Hypothesis",
        group="A: Cardinal arithmetic",
        forcing_sentence="gchSentence",
        forcing_module="TopologyByExample.Axioms.Independence.DiamondStatGch",
        lean_prop="TopologyByExample.Cardinals.GCH.{0}",
        patterns=(r"\bGCH\b", r"\bgenerali[sz]ed continuum hypothesis\b"),
    ),
)

AXIOM_BY_ID: dict[str, ForcingAxiomSpec] = {a.id: a for a in FORCING_AXIOMS}
AXIOM_ORDER: tuple[str, ...] = tuple(a.id for a in FORCING_AXIOMS)


def _model_values(row: Sequence[str]) -> dict[str, str]:
    assert len(row) == len(AXIOM_ORDER), (len(row), len(AXIOM_ORDER))
    return dict(zip(AXIOM_ORDER, row, strict=True))


# Columns follow AXIOM_ORDER:
# [ch, c=ℵ₂, ℵ₂<c, ℵ_ω≤c, ℵ_ω≤2^c, 2^{ℵ₁}=c, b=ℵ₁, t=ℵ₁, t=c, s=ℵ₁, p=c, d=ℵ₁,
#  MA(σ-c), MA(ℵ₁), OCA, PFA, ◊, ◊(S), ST, ♣*, NSV, NSV_σ, D₂+coding, BC, Miller, Laver,
#  cov(ℳ)=ℵ₁, non(ℳ)=ℵ₁, Luzin, GCH]
# Model 1 has GCHIn. Every other model fails CH except 5a, where
# PowerContinuumGeAlephOmegaIn contradicts gchIn_implies_not_powerContinuumGeAlephOmegaIn.
# See four_models_diagonal_regrouping for Models 2, 9, A, B, and RandomProfile for
# most entries of 9a to 9e. The Cohen proofs
# cohenPoset_not_meagreCoveringEqAleph1In and cohenPoset_existsLuzinSetIn
# also apply to the last forcing in 3 and 5b. CH gives all three positive
# answers. MA(ℵ₁), or MA(σ-centred) with ¬CH, gives large cov(ℳ). For the
# other negative answers use Luzin → small non(ℳ) → small b → small t in
# CichonInternal and FSRandom.Bounding.
# MillerReapingIn implies b=cov(ℳ)=ℵ₁ and rules out MA(ℵ₁), by
# Forcing.Miller.CardinalsReaping and Forcing.Miller.Category.
# MillerApproximationIn rules out CH and d=ℵ₁. For the negative entries
# see Forcing.Miller.CardinalsReaping and Forcing.Miller.Cardinals.
# The models with 2^ℵ₁ > ℵ₂ in LargePower.Models copy the entries which need only CH.
# The Laver principles have ¬ BoundingNumberEqAleph1In as their second conjunct.
FORCING_MODELS: tuple[ForcingModelSpec, ...] = (
    ForcingModelSpec(
        id="model1-L",
        number="1",
        name="Gödel's constructible universe L",
        short_name="L",
        lean_module="TopologyByExample.Forcing.Examples.ModelProfiles",
        lean_theorem="exists_ctm_model1_L_profile",
        large_cardinal_assumption="",
        values=_model_values([
            "T", "F", "F", "F", "F", "F", "T", "T", "T", "T", "T", "T",
            "T", "F", "?", "F", "T", "T", "T", "T", "?", "?", "?", "?", "F", "F",
            "T", "T", "T", "T",
        ]),
    ),
    ForcingModelSpec(
        # CohenSymmetry.hypothesis_extension applies to every generic in this construction.
        id="model2-cohen-aleph2",
        number="2",
        name="Cohen model L[Add(ω, ω₂)]",
        short_name="Cohen(ω₂)",
        lean_module="TopologyByExample.Forcing.Examples.ModelProfiles",
        lean_theorem="exists_ctm_model2_cohen_aleph2_profile",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "T", "T", "?", "T", "?", "F", "F",
            "F", "T", "T", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model3-cohen-aleph-omega",
        number="3",
        name="Cohen model L[Add(ω, ℵ_ω)]",
        short_name="Cohen(ℵ_ω)",
        lean_module="TopologyByExample.Forcing.Examples.ModelProfiles",
        lean_theorem="exists_ctm_model3_cohen_alephOmega_profile",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "F", "T", "T", "T", "T", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "T", "T", "?", "?", "?", "F", "F",
            "F", "T", "T", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model4-ma-aleph1",
        number="4",
        name="Solovay–Tennenbaum MA(ℵ₁) model",
        short_name="MA(ℵ₁)",
        lean_module="TopologyByExample.Forcing.Examples.ModelProfiles",
        lean_theorem="exists_ctm_model4_ma_aleph1_profile",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "F", "T", "F", "T", "F",
            "T", "T", "?", "?", "F", "?", "F", "F", "?", "?", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model5a-ch-large-power",
        number="5a",
        name="Countably closed L[Add(ω₁, ℵ_{ω+1})]",
        short_name="CH+2^c≥ℵ_ω",
        lean_module="TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion",
        lean_theorem="exists_ctm_model5a_full",
        large_cardinal_assumption="",
        values=_model_values([
            "T", "F", "F", "F", "T", "F", "T", "T", "T", "T", "T", "T",
            "T", "F", "?", "F", "T", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "T", "T", "T", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model5b-st-s1-large-2aleph1",
        number="5b",
        name="Two-step L[Add(ω₁, ℵ₃)][Add(ω, ω₂)]",
        short_name="ST+s=ℵ₁+2^{ℵ₁}>c",
        lean_module="TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion",
        lean_theorem="exists_ctm_model5b_full",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "F", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "T", "?", "?", "?", "F", "F",
            "F", "T", "T", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model6-nsv-ma-aleph1",
        number="6",
        name="NSV + MA(ℵ₁) model",
        short_name="MA(ℵ₁)+NSV",
        lean_module="TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion",
        lean_theorem="exists_ctm_model6_full",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "F", "T", "F", "T", "F",
            "T", "T", "F", "F", "F", "?", "F", "F", "T", "?", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model6b-st-ma-sigma-centred-nsv",
        number="6b",
        name="Souslin-preserving σ-centred NSV model",
        short_name="ST+MA(σ-c)+NSV_σ",
        lean_module="TopologyByExample.Forcing.Examples.SuslinNSVModel",
        lean_theorem="exists_ctm_model6b_st_ma_sigma_centred_nsv",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "T", "F", "F", "T", "F", "T", "F",
            "T", "F", "?", "F", "F", "?", "T", "?", "T", "T", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model7a-st-ma-sigma-centred",
        number="7a",
        name="Souslin tree + MA(σ-centred) + ¬CH",
        short_name="ST+MA(σ-c)",
        lean_module="TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion",
        lean_theorem="exists_ctm_model7a_st_ma_sigma_centred",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "F", "T", "F", "T", "F",
            "T", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model7b-st-not-s1-large-2aleph1",
        number="7b",
        name="L[Add(ω₁, ℵ₃)][M^{ω₂}] (p < b, s; 2^{ℵ₁} > c)",
        short_name="ST+p<b,s",
        lean_module="TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion",
        lean_theorem="exists_ctm_model7b_st_not_s1_large_2aleph1",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "F", "F", "?", "?", "F", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "?",
            "?", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        # The theorem gives OCA for sets of size at most ℵ₁ only, so full OCA is unknown here.
        id="model8-oca-ma-aleph1",
        number="8",
        name="OCA(ℵ₁) + MA(ℵ₁) + ¬NSV model",
        short_name="OCA(ℵ₁)+MA(ℵ₁)",
        lean_module="TopologyByExample.Forcing.OCAZFC.Independence",
        lean_theorem="exists_ctm_model8_oca_aleph1_ma_aleph1",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "F", "T", "F", "T", "F",
            "T", "T", "?", "?", "F", "?", "F", "F", "F", "F", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        # The theorem does not give the size of 2^c. The other values follow from MA(ℵ₁),
        # c = 2^ℵ₁ = ℵ₂ and the absence of an NSV tower, as in Model 8.
        id="model8a-oca-ma-aleph1",
        number="8a",
        name="OCA + MA(ℵ₁) + c = ℵ₂, from ZFC",
        short_name="OCA+MA(ℵ₁)",
        lean_module="TopologyByExample.Forcing.OCAZFC.Model",
        lean_theorem="exists_ctm_oca_ma_aleph1",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "T", "F", "F", "T", "F", "T", "F",
            "T", "T", "T", "?", "F", "?", "F", "F", "F", "F", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9-random-aleph2",
        number="9",
        name="Random real model L[Random(ω₂)]",
        short_name="Random(ω₂)",
        lean_module="TopologyByExample.Forcing.Examples.CohenAndRandomTheory",
        lean_theorem="exists_ctm_model9_random_cichon_profile",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "T", "T", "F", "T", "F", "T",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9a-random-over-ch-large-power",
        number="9a",
        name="Random reals over CH with 2^ℵ₁ > ℵ₂",
        short_name="Random(ω₂) over CH, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.RandomExtension.Model",
        lean_theorem="exists_ctm_random_over_ch_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "T", "T", "F", "T", "F", "T",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9b-random-over-cohen",
        number="9b",
        name="Random reals over the Cohen model",
        short_name="Random(ω₂) over Cohen",
        lean_module="TopologyByExample.Forcing.RandomExtension.Model",
        lean_theorem="exists_ctm_random_over_cohen",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "T", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "?", "F",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9c-random-over-cohen-large-power",
        number="9c",
        name="Random reals over the Cohen model with 2^ℵ₁ > ℵ₂",
        short_name="Random(ω₂) over Cohen, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.RandomExtension.Model",
        lean_theorem="exists_ctm_random_over_cohen_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "?", "F",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9d-random-over-ma-sigma-centred",
        number="9d",
        name="Random reals over MA(σ-centred) with a Souslin tree",
        short_name="Random(ω₂) over MA(σ-c)",
        lean_module="TopologyByExample.Forcing.RandomExtension.Model",
        lean_theorem="exists_ctm_random_over_large_bounding",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "T", "F", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "?",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model9e-random-over-large-bounding-large-power",
        number="9e",
        name="Random reals over b > ℵ₁ with 2^ℵ₁ > ℵ₂",
        short_name="Random(ω₂) over b > ℵ₁, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.RandomExtension.Model",
        lean_theorem="exists_ctm_random_over_large_bounding_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "F", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "?",
            "T", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model10-ma-aleph1-large-continuum",
        number="10",
        name="MA(ℵ₁) with large continuum (length ℵ_{ω+1})",
        short_name="MA(ℵ₁)+c≥ℵ_ω",
        lean_module="TopologyByExample.Forcing.Examples.RandomAndLargeMA",
        lean_theorem="exists_ctm_model10_ma_aleph1_large_continuum",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "F", "T", "T", "T", "?", "F", "F", "?", "F", "?", "F",
            "?", "T", "?", "?", "F", "?", "F", "F", "?", "?", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        # borelIn_laver, laverPrinciplesIn_laver and
        # laverIter_preserves_binarySouslinTree apply to every generic here.
        id="model11-laver",
        number="11",
        name="Laver model L[Laver_{ω₂}]",
        short_name="Laver",
        lean_module="TopologyByExample.Forcing.Examples.LaverModel",
        lean_theorem="exists_ctm_model11_laver",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "?", "?", "?", "?", "F",
            "?", "?", "?", "?", "F", "?", "T", "?", "?", "?", "?", "T", "F", "T",
            "?", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model11a-laver-large-power",
        number="11a",
        name="Laver model over CH with 2^ℵ₁ > ℵ₂",
        short_name="Laver, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.LargePower.Models",
        lean_theorem="exists_ctm_laver_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "F", "?", "?", "?", "?", "F",
            "?", "?", "?", "?", "F", "?", "T", "?", "?", "?", "?", "T", "F", "T",
            "?", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model12-pfa",
        number="12",
        name="Baumgartner's PFA model (from a supercompact cardinal)",
        short_name="PFA†",
        lean_module="TopologyByExample.Forcing.Examples.PFAModel",
        lean_theorem="exists_ctm_model12_pfa_of_supercompact_gchAtKappa",
        large_cardinal_assumption="supercompact cardinal (+ GCH at κ for ¬(ℵ_ω ≤ 2^c))",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "F", "F", "T", "F", "T", "F",
            "T", "T", "T", "T", "F", "?", "F", "F", "F", "F", "?", "?", "F", "?",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        # exists_ctm_miller_souslin gives the cardinal arithmetic and the tree.
        id="model13-miller",
        number="13",
        name="Miller model over L",
        short_name="Miller",
        lean_module="TopologyByExample.Forcing.Miller.Model",
        lean_theorem="exists_ctm_model13_miller",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "T", "T", "T", "F", "?", "F", "F",
            "F", "F", "?", "F", "?", "?", "T", "?", "?", "?", "?", "?", "T", "F",
            "T", "?", "?", "F",
        ]),
    ),
    ForcingModelSpec(
        id="model13a-miller-large-power",
        number="13a",
        name="Miller model over CH with 2^ℵ₁ > ℵ₂",
        short_name="Miller, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.LargePower.Models",
        lean_theorem="exists_ctm_miller_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "T", "T", "F", "?", "F", "F",
            "F", "F", "?", "F", "?", "?", "T", "?", "?", "?", "?", "?", "T", "F",
            "T", "?", "?", "F",
        ]),
    ),
    ForcingModelSpec(
        id="modelA-fs-random",
        number="A",
        name="Finite-support iteration of random forcing over L",
        short_name="FS random",
        lean_module="TopologyByExample.Forcing.FSRandom.Model",
        lean_theorem="exists_ctm_modelA_fsRandom",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="modelA1-fs-random-large-power",
        number="A1",
        name="Finite-support iteration of random forcing with 2^ℵ₁ > ℵ₂",
        short_name="FS random, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.LargePower.Models",
        lean_theorem="exists_ctm_fsRandom_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "T", "T", "F", "T", "F", "F",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "F", "F", "F", "F",
        ]),
    ),
    ForcingModelSpec(
        id="modelB-sacks",
        number="B",
        name="Countable-support iteration of Sacks forcing over L",
        short_name="Sacks",
        lean_module="TopologyByExample.Forcing.Sacks.Model",
        lean_theorem="exists_ctm_modelB_sacks",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "F", "T", "T", "T", "F", "T", "F", "T",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "T", "T", "T", "F",
        ]),
    ),
    ForcingModelSpec(
        id="modelB1-sacks-large-power",
        number="B1",
        name="Countable-support iteration of Sacks forcing with 2^ℵ₁ > ℵ₂",
        short_name="Sacks, 2^ℵ₁ > ℵ₂",
        lean_module="TopologyByExample.Forcing.LargePower.Models",
        lean_theorem="exists_ctm_sacks_large_power",
        large_cardinal_assumption="",
        values=_model_values([
            "F", "T", "F", "F", "?", "F", "T", "T", "F", "T", "F", "T",
            "F", "F", "?", "F", "F", "?", "T", "?", "?", "?", "?", "?", "F", "F",
            "T", "T", "T", "F",
        ]),
    ),
)

# Forcing / large-cardinal extensions NOT yet in the library
MISSING_MODEL_PATTERNS: tuple[tuple[str, str, tuple[str, ...]], ...] = (
    (
        "no-q-points",
        "A model with no Q-points",
        (r"no Q-?points",),
    ),
    (
        "mathias-model",
        "Mathias forcing model (h = ℵ₁, Ramsey ultrafilters, b = s = c)",
        (r"\bMathias\b",),
    ),
    (
        "hechler-model",
        "Hechler forcing model (b = d = c, cov(M) = c)",
        (r"\bHechler\b",),
    ),
    (
        "shelah-no-ppoints",
        "Shelah's no-P-points model (creature / Grigorieff / NCF)",
        (r"no P-?points", r"\bNCF\b", r"Near Coherence of Filters"),
    ),
    (
        "mm-bpfa",
        "Martin's Maximum / BPFA / BMM (stationary-set-preserving forcing axioms)",
        (r"\bMM\b", r"Martin'?s Maximum", r"\bBPFA\b", r"\bBMM\b"),
    ),
    (
        "cichon-measure-category",
        "Untracked Cichoń diagram invariants (null ideal, add(M), cof(M))",
        (
            r"\b(?:add|cov|non|cof)\s*\(\s*(?:[N𝒩]|\\mathcal\s*\{N\})\s*\)",
            r"\b(?:add|cof)\s*\(\s*(?:[Mℳ]|\\mathcal\s*\{M\})\s*\)",
        ),
    ),
    (
        "suslin-free-ch",
        "Jensen's CH + SH (Suslin-free CH via countable-support iteration)",
        (r"CH\s*\+\s*SH\b", r"SH\s*\+\s*CH\b", r"Souslin Hypothesis.*CH", r"CH.*Souslin Hypothesis"),
    ),
    (
        "large-cardinal-weakly-strongly-compact",
        "Weakly / strongly compact, measurable, or Woodin cardinal models",
        (r"weakly compact", r"strongly compact", r"measurable cardinal", r"Woodin cardinal", r"supercompact"),
    ),
    (
        "ultrafilter-cardinals-u-i-a-r",
        "Ultrafilter / MAD cardinal separations (u < a, i < a, r < u, a < d)",
        (r"\b[uir]\s*<\s*[adgu]\b", r"\ba\s*<\s*[du]\b", r"\\mathfrak\{[uira]\}"),
    ),
    (
        "determinacy-ad",
        "Axiom of Determinacy (AD / AD+ / PD models)",
        (r"\bAD\^?\+?\b", r"Axiom of Determinacy", r"Projective Determinacy"),
    ),
)


# ---------------------------------------------------------------------------
# Live Lean bridge and conditional-certificate scanner
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class BridgeInfo:
    """Live Lean bridge status for one forcing axiom."""

    axiom_id: str
    bridged: bool
    kind: str  # "independent" | "consistent" | "none"
    declaration: str = ""
    file: str = ""


@dataclass(frozen=True)
class LeanCertificateHit:
    """An existing Lean certificate found for an open problem ID."""

    problem_id: str
    kind: str  # "split" | "independent" | "consistent" | "solution_file"
    declaration: str
    file: str


_DECL_RE = re.compile(
    r"^(?:def|theorem)\s+([A-Za-z0-9_']+)\s*(?:\{[^}]*\}\s*|\([^)]*\)\s*|\[[^\]]*\]\s*)*:\s*\n?\s*"
    r"(IndependentOfZFC|ConsistentWithZFC|ConsistentRelativeToSupercompact|SplitByConsistentHypotheses)\b",
    re.MULTILINE,
)

_TBE_ID_RE = re.compile(r"TBE-OP-(\d{4})")


_BRIDGE_CACHE: dict[tuple[str, str], dict[str, BridgeInfo]] = {}


def scan_axiom_bridges(repo_root: Path = REPO_ROOT) -> dict[str, BridgeInfo]:
    """Scan ``lean/TopologyByExample/Axioms/**/*.lean`` for live bridges."""
    axioms_dir = repo_root / "lean" / "TopologyByExample" / "Axioms"
    cache_key: tuple[str, str] | None = None
    if axioms_dir.is_dir():
        try:
            from . import _query
            sfp = getattr(_query, "stat_fingerprint", None)
        except Exception:
            sfp = None
        if sfp is not None:
            try:
                fp = sfp("axiom-bridges", [str(axioms_dir)])
                cache_key = (str(repo_root.resolve()), fp)
                cached = _BRIDGE_CACHE.get(cache_key)
                if cached is not None:
                    return dict(cached)
            except OSError:
                cache_key = None
    sentence_to_axiom = {a.forcing_sentence: a.id for a in FORCING_AXIOMS}
    found: dict[str, BridgeInfo] = {}

    if axioms_dir.is_dir():
        for lean_file in sorted(axioms_dir.rglob("*.lean")):
            text = lean_file.read_text(encoding="utf-8")
            rel = str(lean_file.relative_to(repo_root))
            # Match def <name> : IndependentOfZFC / ConsistentWithZFC / ConsistentRelativeToSupercompact
            for m in _DECL_RE.finditer(text):
                decl_name, bundle_kind = m.group(1), m.group(2)
                if bundle_kind == "SplitByConsistentHypotheses":
                    continue
                # Inspect the definition body (next ~25 lines) for sentence reference
                snippet = text[m.start() : m.start() + 1200]
                sent_m = re.search(r"sentence\s*:=\s*([A-Za-z0-9_.']+)", snippet)
                if not sent_m:
                    continue
                raw_sent = re.sub(r"\.\{[^}]*\}", "", sent_m.group(1)).rstrip(".")
                sent = raw_sent.split(".")[-1]
                axiom_id = sentence_to_axiom.get(sent)
                if not axiom_id:
                    continue
                if bundle_kind == "IndependentOfZFC":
                    kind = "independent"
                elif bundle_kind == "ConsistentRelativeToSupercompact":
                    kind = "relative-supercompact"
                else:
                    kind = "consistent"
                prev = found.get(axiom_id)
                if prev is None or (prev.kind != "independent" and kind == "independent"):
                    found[axiom_id] = BridgeInfo(
                        axiom_id=axiom_id,
                        bridged=True,
                        kind=kind,
                        declaration=f"TopologyByExample.Forcing.{decl_name}",
                        file=rel,
                    )

    result: dict[str, BridgeInfo] = {}
    for a in FORCING_AXIOMS:
        result[a.id] = found.get(a.id, BridgeInfo(axiom_id=a.id, bridged=False, kind="none"))
    if cache_key is not None:
        if len(_BRIDGE_CACHE) >= 8:
            _BRIDGE_CACHE.clear()
        _BRIDGE_CACHE[cache_key] = dict(result)
    return result


def scan_existing_lean_certificates(
    repo_root: Path = REPO_ROOT,
) -> dict[str, list[LeanCertificateHit]]:
    """Scan ``OpenProblems/Solutions`` and ``OpenProblems/Conditional`` for existing Lean certificates."""
    hits: dict[str, list[LeanCertificateHit]] = collections.defaultdict(list)
    op_root = repo_root / "lean" / "TopologyByExample" / "OpenProblems"

    # 1. Conditional/ directory: docstrings tag TBE-OP-XXXX before each def
    cond_dir = op_root / "Conditional"
    if cond_dir.is_dir():
        for lean_file in sorted(cond_dir.glob("*.lean")):
            text = lean_file.read_text(encoding="utf-8")
            rel = str(lean_file.relative_to(repo_root))
            for m in _DECL_RE.finditer(text):
                decl_name, bundle_kind = m.group(1), m.group(2)
                # Look at preceding 400 chars (docstring) for TBE-OP-XXXX
                pre = text[max(0, m.start() - 450) : m.start()]
                ids = _TBE_ID_RE.findall(pre)
                if not ids:
                    continue
                pid = f"TBE-OP-{ids[-1]}"
                kind = {
                    "SplitByConsistentHypotheses": "split",
                    "IndependentOfZFC": "independent",
                    "ConsistentWithZFC": "consistent",
                    "ConsistentRelativeToSupercompact": "relative-supercompact",
                }[bundle_kind]
                hits[pid].append(
                    LeanCertificateHit(
                        problem_id=pid,
                        kind=kind,
                        declaration=f"TopologyByExample.OpenProblems.Conditional.{decl_name}",
                        file=rel,
                    )
                )

    # 2. Solutions/TbeOpXXXX.lean files
    sol_dir = op_root / "Solutions"
    if sol_dir.is_dir():
        for lean_file in sorted(sol_dir.glob("TbeOp*.lean")):
            stem = lean_file.stem
            if not (stem.startswith("TbeOp") and stem[5:].isdigit()):
                continue
            pid = f"TBE-OP-{stem[5:]}"
            text = lean_file.read_text(encoding="utf-8")
            rel = str(lean_file.relative_to(repo_root))
            mod = f"TopologyByExample.OpenProblems.Solutions.{stem}"
            matched_any = False
            for m in _DECL_RE.finditer(text):
                decl_name, bundle_kind = m.group(1), m.group(2)
                kind = {
                    "SplitByConsistentHypotheses": "split",
                    "IndependentOfZFC": "independent",
                    "ConsistentWithZFC": "consistent",
                    "ConsistentRelativeToSupercompact": "relative-supercompact",
                }[bundle_kind]
                hits[pid].append(
                    LeanCertificateHit(
                        problem_id=pid,
                        kind=kind,
                        declaration=f"{mod}.{decl_name}",
                        file=rel,
                    )
                )
                matched_any = True
            if not matched_any:
                hits[pid].append(
                    LeanCertificateHit(
                        problem_id=pid,
                        kind="solution_file",
                        declaration=mod,
                        file=rel,
                    )
                )

    return dict(hits)


# ---------------------------------------------------------------------------
# Joint consistency query engine
# ---------------------------------------------------------------------------


def parse_literal(token: str) -> tuple[str, bool]:
    """Parse an axiom literal like ``~ch`` or ``bounding-number-aleph-one``."""
    raw = token.strip()
    if raw.startswith("~") or raw.startswith("!"):
        return raw[1:].strip(), False
    if raw.startswith("not-"):
        candidate = raw[4:].strip()
        if candidate in AXIOM_BY_ID:
            return candidate, False
    return raw, True


@dataclass(frozen=True)
class ConsistencyQueryResult:
    """Result of querying joint consistency of axiom literals across the registered CTMs."""

    literals: tuple[tuple[str, bool], ...]
    witnessing_models: tuple[ForcingModelSpec, ...]
    pure_zfc_models: tuple[ForcingModelSpec, ...]
    compatible_uncertain_models: tuple[ForcingModelSpec, ...]
    bridged_axioms: tuple[str, ...]
    unbridged_axioms: tuple[str, ...]

    @property
    def certified_zfc(self) -> bool:
        return bool(self.pure_zfc_models)

    @property
    def certified_with_lc(self) -> bool:
        return bool(self.witnessing_models)


def query_joint_consistency(
    literal_tokens: Sequence[str],
    bridges: Mapping[str, BridgeInfo] | None = None,
    repo_root: Path = REPO_ROOT,
) -> ConsistencyQueryResult:
    """Check which of the registered CTMs satisfy all given axiom literals."""
    if bridges is None:
        bridges = scan_axiom_bridges(repo_root)
    parsed: list[tuple[str, bool]] = []
    for tok in literal_tokens:
        aid, pos = parse_literal(tok)
        if aid not in AXIOM_BY_ID:
            raise ValueError(
                f"Unknown forcing axiom {aid!r}. Known: {', '.join(AXIOM_ORDER)}"
            )
        parsed.append((aid, pos))

    witnessing: list[ForcingModelSpec] = []
    pure_zfc: list[ForcingModelSpec] = []
    uncertain: list[ForcingModelSpec] = []
    for m in FORCING_MODELS:
        ok_definite = True
        contradicted = False
        for aid, pos in parsed:
            want = "T" if pos else "F"
            got = m.values[aid]
            if got != want:
                ok_definite = False
            if got != "?" and got != want:
                contradicted = True
        if ok_definite:
            witnessing.append(m)
            if not m.large_cardinal_assumption:
                pure_zfc.append(m)
        elif not contradicted:
            uncertain.append(m)

    bridged = tuple(sorted({aid for aid, _ in parsed if bridges[aid].bridged}))
    unbridged = tuple(sorted({aid for aid, _ in parsed if not bridges[aid].bridged}))
    return ConsistencyQueryResult(
        literals=tuple(parsed),
        witnessing_models=tuple(witnessing),
        pure_zfc_models=tuple(pure_zfc),
        compatible_uncertain_models=tuple(uncertain),
        bridged_axioms=bridged,
        unbridged_axioms=unbridged,
    )


# ---------------------------------------------------------------------------
# Problem analysis & discovery queues
# ---------------------------------------------------------------------------


_COMPILED_AXIOM_RES: dict[str, tuple[re.Pattern[str], ...]] = {
    a.id: tuple(re.compile(pat, re.IGNORECASE if "CH" not in pat and "MA" not in pat and "PFA" not in pat and "OCA" not in pat and "SH" not in pat and "NSV" not in pat else 0) for pat in a.patterns)
    for a in FORCING_AXIOMS
}


def _combine_patterns(patterns: Sequence[str], *, case_sensitive_keys: bool = True) -> re.Pattern[str]:
    parts: list[str] = []
    for pat in patterns:
        if case_sensitive_keys and ("CH" in pat or "MA" in pat or "PFA" in pat or "OCA" in pat or "SH" in pat or "NSV" in pat):
            parts.append(f"(?-i:{pat})")
        else:
            parts.append(f"(?i:{pat})")
    return re.compile("|".join(parts))


# Case-sensitive anchors checked against raw text (avoids false positives like "which"/"compact"/"locally")
# paired with case-insensitive anchors checked against text.lower().
_AXIOM_CS_ANCHORS: dict[str, tuple[str, ...]] = {
    "ch": ("CH", "ℵ"),
    "gch": ("GCH",),
    "martins-axiom-sigma-centred": ("MA",),
    "martins-axiom-aleph-one": ("MA",),
    "oca": ("OCA",),
    "pfa": ("PFA",),
    "binary-souslin-tree": ("SH",),
    "nsv-tower": ("NSV",),
    "sigma-centred-nsv-tower": ("NSV",),
}

_SMALL_CARD_AXIOMS: frozenset[str] = frozenset({
    "bounding-number-aleph-one",
    "tower-number-aleph-one",
    "tower-number-continuum",
    "splitting-number-aleph-one",
    "pseudo-intersection-number-continuum",
    "dominating-number-aleph-one",
})

_SMALL_CARD_GATE = re.compile(
    r"(?:\b[btspd]\s*[=<>≤≥]|[𝔟𝔱𝔰𝔭𝔡]|\\mathfrak\{[btspd]\}|bounding|tower|splitting|pseudo|dominating)",
    re.IGNORECASE,
)

_V_EQ_L_GATE = re.compile(r"\bV\s*=\s*L\b", re.IGNORECASE)
_CICHON_GATE = re.compile(r"\b(?:add|cov|non|cof)\s*\(", re.IGNORECASE)
_ULTRA_CARD_GATE = re.compile(r"\b[uira]\s*<", re.IGNORECASE)

_AXIOM_ANCHORS: dict[str, tuple[str, ...]] = {
    "ch": ("continuum hypothesis", "aleph_1"),
    "gch": ("continuum hypothesis",),
    "continuum-aleph-two": ("aleph_2", "ℵ", "aleph 2", "omega_2"),
    "continuum-above-aleph-two": ("aleph_2", "ℵ", "aleph_3"),
    "continuum-at-least-aleph-omega": ("aleph_omega", "ℵ_ω"),
    "power-continuum-at-least-aleph-omega": ("aleph_omega", "ℵ_ω"),
    "continuum-power-aleph-one": ("2^",),
    "bounding-number-aleph-one": ("=", "<", ">", "≤", "≥", "bounding", "mathfrak{b}"),
    "tower-number-aleph-one": ("=", "<", ">", "≤", "≥", "tower", "mathfrak{t}"),
    "tower-number-continuum": ("=", "<", ">", "≤", "≥", "towernumber"),
    "splitting-number-aleph-one": ("=", "<", ">", "≤", "≥", "splitting", "mathfrak{s}"),
    "pseudo-intersection-number-continuum": ("=", "<", ">", "≤", "≥", "pseudo", "mathfrak{p}"),
    "dominating-number-aleph-one": ("=", "<", ">", "≤", "≥", "dominating", "mathfrak{d}"),
    "martins-axiom-sigma-centred": ("martin",),
    "martins-axiom-aleph-one": ("martin",),
    "oca": ("open coloring axiom", "open colouring axiom"),
    "pfa": ("proper forcing axiom",),
    "diamond": ("diamond", "◊", "◇"),
    "diamond-for-stationary-systems": ("diamond", "◊(s)"),
    "binary-souslin-tree": ("souslin", "suslin"),
    "club-guessing-star": ("club", "♣", "ostaszewski"),
    "nsv-tower": ("nyikos",),
    "sigma-centred-nsv-tower": (),
    "cohen-two-columns": ("compacthausdorff.cohen.hypothesis", "two-column principle"),
    "borel-conjecture": ("borel",),
    "miller-principles": ("miller",),
    "laver-principles": ("laver",),
    "meagre-covering-aleph-one": ("cov",),
    "meagre-uniformity-aleph-one": ("non", "uniformity"),
    "exists-luzin-set": ("luzin", "lusin"),
}

_MISSING_CS_ANCHORS: dict[str, tuple[str, ...]] = {
    "suslin-free-ch": ("CH", "SH"),
    "determinacy-ad": ("AD",),
}

_MISSING_ANCHORS: dict[str, tuple[str, ...]] = {
    "no-q-points": ("no q",),
    "mathias-model": ("mathias",),
    "hechler-model": ("hechler",),
    "shelah-no-ppoints": ("no p", "ncf", "near coherence"),
    "mm-bpfa": ("mm", "martin", "bpfa", "bmm"),
    "cichon-measure-category": ("cicho",),
    "suslin-free-ch": (),
    "large-cardinal-weakly-strongly-compact": (
        "weakly compact",
        "strongly compact",
        "supercompact",
        "measurable cardinal",
        "woodin cardinal",
    ),
    "ultrafilter-cardinals-u-i-a-r": ("mathfrak{",),
    "determinacy-ad": ("determinacy",),
}

_AXIOM_SCAN: tuple[tuple[str, tuple[str, ...], tuple[str, ...], re.Pattern[str]], ...] = tuple(
    (a.id, _AXIOM_CS_ANCHORS.get(a.id, ()), _AXIOM_ANCHORS.get(a.id, ()), _combine_patterns(a.patterns))
    for a in FORCING_AXIOMS
)

_MISSING_SCAN: tuple[tuple[str, tuple[str, ...], tuple[str, ...], re.Pattern[str]], ...] = tuple(
    (mid, _MISSING_CS_ANCHORS.get(mid, ()), _MISSING_ANCHORS.get(mid, ()), re.compile("|".join(f"(?:{p})" for p in pats)))
    for mid, _desc, pats in MISSING_MODEL_PATTERNS
)

_POS_CLUE_RE = re.compile(
    r"\b(?:consistent(?:ly)?\s+(?:exists?|holds?|yes|realis|construct|built)|"
    r"(?:exists?|holds?|constructed|built|yes|positive)\s+under\b|"
    r"(?:under|assuming)\s+[^.;]{0,50}\b(?:there exists?|holds?|yes|constructed))",
    re.IGNORECASE,
)
_NEG_CLUE_RE = re.compile(
    r"\b(?:refuted\s+(?:under|by|consistently)|fails?\s+under|"
    r"no\s+such\s+[^.;]{0,40}\s+under|ruled\s+out\s+(?:under|by)|"
    r"consistent(?:ly)?\s+(?:fails?|no|false|non-?existence))",
    re.IGNORECASE,
)


@dataclass(frozen=True)
class ProblemForcingProfile:
    """Forcing-library match analysis for one unsolved open problem."""

    entry: OpenProblemEntry
    matched_axioms: tuple[str, ...]
    bridged_axioms: tuple[str, ...]
    unbridged_axioms: tuple[str, ...]
    missing_models: tuple[str, ...]
    has_positive_clue: bool
    has_negative_clue: bool
    existing_lean_certs: tuple[LeanCertificateHit, ...]
    category: str  # "unregistered" | "ready-split" | "bridge-blocked" | "single-side" | "frontier-forcing" | "unmatched"
    priority_score: float
    rationale: str


_SMALL_CARD_WORDS = ("bounding", "tower", "splitting", "pseudo", "dominating", "mathfrak{")
_SMALL_CARD_CHARS = "=<>≤≥𝔟𝔱𝔰𝔭𝔡"
_CICHON_WORDS = ("add", "cov", "non", "cof")
_POS_CLUE_WORDS = ("consistent", "under", "assuming")
_NEG_CLUE_WORDS = ("refuted", "fail", "under", "ruled", "consistent")


@functools.lru_cache(maxsize=16384)
def detect_axioms_in_text(text: str) -> tuple[str, ...]:
    """Return sorted axiom IDs mentioned in ``text``.

    (Some hundred patterns are searched for in each text, and a process that runs the discovery
    more than once sees the same texts again: the answers for the latest texts are kept.)"""
    low = text.lower()
    out: list[str] = []
    small_checked: bool | None = None
    for aid, cs_anchors, ci_anchors, rx in _AXIOM_SCAN:
        if aid in _SMALL_CARD_AXIOMS:
            if small_checked is None:
                has_hint = any(ch in text for ch in _SMALL_CARD_CHARS) or any(w in low for w in _SMALL_CARD_WORDS)
                small_checked = has_hint and (_SMALL_CARD_GATE.search(text) is not None)
            if not small_checked:
                continue
        elif aid == "diamond-for-stationary-systems":
            if "diamond" not in low and "◊(s)" not in low and ("=" not in text or "v" not in low or "l" not in low or _V_EQ_L_GATE.search(text) is None):
                continue
        elif cs_anchors or ci_anchors:
            hit = False
            for tok in cs_anchors:
                if tok in text:
                    hit = True
                    break
            if not hit:
                for tok in ci_anchors:
                    if tok in low:
                        hit = True
                        break
            if not hit:
                continue
        if rx.search(text) is not None:
            out.append(aid)
    return tuple(out)


@functools.lru_cache(maxsize=16384)
def detect_missing_models_in_text(text: str) -> tuple[str, ...]:
    """Return missing-model IDs referenced in ``text`` (the latest answers are kept, as above)."""
    low = text.lower()
    out: list[str] = []
    for mid, cs_anchors, ci_anchors, rx in _MISSING_SCAN:
        if mid == "cichon-measure-category":
            if "cicho" not in low and (
                "(" not in text
                or not any(w in low for w in _CICHON_WORDS)
                or _CICHON_GATE.search(text) is None
            ):
                continue
        elif mid == "ultrafilter-cardinals-u-i-a-r":
            if "mathfrak{" not in low and ("<" not in text or _ULTRA_CARD_GATE.search(text) is None):
                continue
        elif cs_anchors or ci_anchors:
            hit = False
            for tok in cs_anchors:
                if tok in text:
                    hit = True
                    break
            if not hit:
                for tok in ci_anchors:
                    if tok in low:
                        hit = True
                        break
            if not hit:
                continue
        if rx.search(text) is not None:
            out.append(mid)
    return tuple(out)


def analyze_problem(
    entry: OpenProblemEntry,
    bridges: Mapping[str, BridgeInfo],
    lean_certs: Mapping[str, list[LeanCertificateHit]],
) -> ProblemForcingProfile:
    """Classify one open problem against the forcing library."""
    corpus = " \n ".join(
        [
            entry.title,
            entry.statement_prose,
            entry.axioms_or_forcing_note,
            entry.status_notes,
            " ".join(entry.standing_assumptions),
        ]
    )
    matched = detect_axioms_in_text(corpus)
    bridged = tuple(aid for aid in matched if bridges[aid].bridged)
    unbridged = tuple(aid for aid in matched if not bridges[aid].bridged)
    missing = detect_missing_models_in_text(corpus)

    notes_corpus = f"{entry.axioms_or_forcing_note} {entry.status_notes}"
    notes_low = notes_corpus.lower()
    has_pos = (
        ("consistent" in notes_low or "under" in notes_low or "assuming" in notes_low)
        and bool(_POS_CLUE_RE.search(notes_corpus))
    )
    has_neg = (
        ("refuted" in notes_low or "fail" in notes_low or "under" in notes_low or "ruled" in notes_low or "consistent" in notes_low)
        and bool(_NEG_CLUE_RE.search(notes_corpus))
    )
    certs = tuple(lean_certs.get(entry.id, ()))

    tier_w = TIER_WEIGHTS.get(entry.tier, 1.0)
    is_type_c = entry.logical_type == "Type C (Consistency)"
    is_type_b = entry.logical_type == "Type B (Conditional)"
    is_frontier = is_frontier_module(entry.lean_module)

    # Classify into discovery queue
    if certs and not entry.is_solved:
        category = "unregistered"
        score = 1000.0 + entry.importance_score + 10.0 * tier_w
        rationale = f"Already has {len(certs)} Lean certificate(s) ({certs[0].kind}) without a YAML record."
    elif (has_pos and has_neg and len(bridged) >= 1 and not unbridged) or (
        len(bridged) >= 2 and not unbridged and (is_type_b or is_type_c or is_frontier)
    ):
        category = "ready-split"
        score = 500.0 + entry.importance_score + 8.0 * tier_w + 10.0 * len(bridged)
        rationale = (
            f"All matched axioms ({', '.join(AXIOM_BY_ID[a].symbol for a in bridged)}) "
            f"are bridged in Axioms/Independence/."
        )
    elif unbridged and (is_type_b or is_type_c or has_pos or has_neg or is_frontier):
        category = "bridge-blocked"
        score = 350.0 + entry.importance_score + 6.0 * tier_w + 5.0 * len(matched)
        rationale = (
            f"Proved in Forcing/ but needs bridge(s): "
            f"{', '.join(AXIOM_BY_ID[a].symbol for a in unbridged)}."
        )
    elif (has_pos or has_neg) and matched:
        category = "single-side"
        side = "positive" if has_pos else "negative"
        score = 250.0 + entry.importance_score + 4.0 * tier_w
        rationale = (
            f"One-sided ({side}) hint with forcing axiom(s) "
            f"{', '.join(AXIOM_BY_ID[a].symbol for a in matched)}."
        )
    elif is_frontier or (matched and (is_type_b or is_type_c)):
        category = "frontier-forcing"
        score = 150.0 + entry.importance_score + 3.0 * tier_w
        rationale = "Frontier or Type B/C problem touching forcing axioms."
    else:
        category = "unmatched"
        score = float(entry.importance_score)
        rationale = "No direct match to the tracked forcing axioms."

    return ProblemForcingProfile(
        entry=entry,
        matched_axioms=matched,
        bridged_axioms=bridged,
        unbridged_axioms=unbridged,
        missing_models=missing,
        has_positive_clue=has_pos,
        has_negative_clue=has_neg,
        existing_lean_certs=certs,
        category=category,
        priority_score=score,
        rationale=rationale,
    )


@dataclass(frozen=True)
class BridgeBottleneck:
    """Impact ranking for one unbridged forcing axiom."""

    axiom: ForcingAxiomSpec
    bridge: BridgeInfo
    total_unsolved_hits: int
    type_bc_hits: int
    tier_s_hits: int
    tier_a_hits: int
    weighted_score: float
    sample_ids: tuple[str, ...]


@dataclass(frozen=True)
class MissingModelDemand:
    """Demand ranking for one forcing model / large cardinal not yet in ``Forcing/``."""

    model_id: str
    description: str
    total_unsolved_hits: int
    type_bc_hits: int
    tier_s_hits: int
    tier_a_hits: int
    weighted_score: float
    sample_ids: tuple[str, ...]


@dataclass(frozen=True)
class DiscoveryReport:
    """Complete cross-join of the forcing library against the catalogue."""

    total_problems: int
    solved_yaml_count: int
    unsolved_count: int
    unsolved_type_b: int
    unsolved_type_c: int
    matrix_verified_cells: int
    matrix_total_cells: int
    bridges: Mapping[str, BridgeInfo]
    profiles: tuple[ProblemForcingProfile, ...]
    bridge_bottlenecks: tuple[BridgeBottleneck, ...]
    missing_model_demands: tuple[MissingModelDemand, ...]


def run_discovery(
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path = DEFAULT_SOLUTIONS_PATH,
    repo_root: Path = REPO_ROOT,
) -> DiscoveryReport:
    """Run the full Forcing × Open-Problems discovery cross-join."""
    catalogue = load_open_problems_catalogue(
        catalogue_path=catalogue_path,
        solutions_path=solutions_path,
        repo_root=repo_root,
    )
    entries = catalogue.problems
    bridges = scan_axiom_bridges(repo_root)
    lean_certs = scan_existing_lean_certificates(repo_root)

    unsolved = [e for e in entries if not e.is_solved]
    profiles = [analyze_problem(e, bridges, lean_certs) for e in unsolved]
    profiles.sort(
        key=lambda p: (-p.priority_score, TIER_ORDER.get(p.entry.tier, 9), p.entry.rank)
    )

    # Rank unbridged axioms by catalogue demand
    bottlenecks: list[BridgeBottleneck] = []
    for a in FORCING_AXIOMS:
        hits = [p for p in profiles if a.id in p.matched_axioms]
        type_bc = [p for p in hits if p.entry.logical_type != "Type A (ZFC)"]
        tier_s = [p for p in hits if p.entry.tier == "S"]
        tier_a = [p for p in hits if p.entry.tier == "A"]
        wscore = sum(
            TIER_WEIGHTS.get(p.entry.tier, 1.0)
            * (2.0 if p.entry.logical_type != "Type A (ZFC)" else 1.0)
            for p in hits
        )
        bottlenecks.append(
            BridgeBottleneck(
                axiom=a,
                bridge=bridges[a.id],
                total_unsolved_hits=len(hits),
                type_bc_hits=len(type_bc),
                tier_s_hits=len(tier_s),
                tier_a_hits=len(tier_a),
                weighted_score=wscore,
                sample_ids=tuple(p.entry.id for p in hits[:6]),
            )
        )
    bottlenecks.sort(key=lambda b: (b.bridge.bridged, -b.weighted_score))

    # Rank missing forcing models
    mm_desc = {mid: desc for mid, desc, _ in MISSING_MODEL_PATTERNS}
    mm_demands: list[MissingModelDemand] = []
    for mid, desc in mm_desc.items():
        hits = [p for p in profiles if mid in p.missing_models]
        type_bc = [p for p in hits if p.entry.logical_type != "Type A (ZFC)"]
        tier_s = [p for p in hits if p.entry.tier == "S"]
        tier_a = [p for p in hits if p.entry.tier == "A"]
        wscore = sum(
            TIER_WEIGHTS.get(p.entry.tier, 1.0)
            * (2.0 if p.entry.logical_type != "Type A (ZFC)" else 1.0)
            for p in hits
        )
        mm_demands.append(
            MissingModelDemand(
                model_id=mid,
                description=desc,
                total_unsolved_hits=len(hits),
                type_bc_hits=len(type_bc),
                tier_s_hits=len(tier_s),
                tier_a_hits=len(tier_a),
                weighted_score=wscore,
                sample_ids=tuple(p.entry.id for p in hits[:6]),
            )
        )
    mm_demands.sort(key=lambda d: -d.weighted_score)

    verified_cells = sum(
        1 for m in FORCING_MODELS for v in m.values.values() if v in ("T", "F")
    )
    total_cells = len(FORCING_MODELS) * len(FORCING_AXIOMS)

    return DiscoveryReport(
        total_problems=len(entries),
        solved_yaml_count=len(entries) - len(unsolved),
        unsolved_count=len(unsolved),
        unsolved_type_b=sum(1 for e in unsolved if e.logical_type == "Type B (Conditional)"),
        unsolved_type_c=sum(1 for e in unsolved if e.logical_type == "Type C (Consistency)"),
        matrix_verified_cells=verified_cells,
        matrix_total_cells=total_cells,
        bridges=bridges,
        profiles=tuple(profiles),
        bridge_bottlenecks=tuple(bottlenecks),
        missing_model_demands=tuple(mm_demands),
    )


def build_problem_dossier(
    problem_id: str,
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path = DEFAULT_SOLUTIONS_PATH,
    repo_root: Path = REPO_ROOT,
) -> dict[str, Any]:
    """Return a deep forcing-analysis dossier for one ``TBE-OP-XXXX`` problem."""
    catalogue = load_open_problems_catalogue(
        catalogue_path=catalogue_path,
        solutions_path=solutions_path,
        repo_root=repo_root,
    )
    by_id = catalogue.by_id
    if problem_id not in by_id:
        raise KeyError(f"Unknown problem ID: {problem_id}")
    entry = by_id[problem_id]
    bridges = scan_axiom_bridges(repo_root)
    lean_certs = scan_existing_lean_certificates(repo_root)
    profile = analyze_problem(entry, bridges, lean_certs)
    lean_src = extract_lean_declaration_source(entry, repo_root=repo_root)

    # For each matched axiom, show which models make it T vs F
    axiom_models: dict[str, dict[str, Any]] = {}
    for aid in profile.matched_axioms:
        t_models = [m.short_name for m in FORCING_MODELS if m.values[aid] == "T"]
        f_models = [m.short_name for m in FORCING_MODELS if m.values[aid] == "F"]
        b = bridges[aid]
        axiom_models[aid] = {
            "symbol": AXIOM_BY_ID[aid].symbol,
            "bridged": b.bridged,
            "bridge_kind": b.kind,
            "bridge_declaration": b.declaration,
            "forcing_sentence": AXIOM_BY_ID[aid].forcing_sentence,
            "models_true": t_models,
            "models_false": f_models,
        }

    return {
        "id": entry.id,
        "title": entry.title,
        "tier": entry.tier,
        "importance_score": entry.importance_score,
        "logical_type": entry.logical_type,
        "domain": entry.domain,
        "is_solved_yaml": entry.is_solved,
        "lean_name": entry.lean_name,
        "lean_file": entry.lean_file,
        "lean_line": entry.lean_line,
        "statement_prose": entry.statement_prose,
        "axioms_or_forcing_note": entry.axioms_or_forcing_note,
        "status_notes": entry.status_notes,
        "category": profile.category,
        "rationale": profile.rationale,
        "matched_axioms": axiom_models,
        "missing_models": list(profile.missing_models),
        "existing_lean_certs": [
            {"kind": c.kind, "declaration": c.declaration, "file": c.file}
            for c in profile.existing_lean_certs
        ],
        "lean_source": lean_src,
    }


# ---------------------------------------------------------------------------
# Frontier-Mined × Content × Forcing Cross-Join
# ---------------------------------------------------------------------------

@dataclass(frozen=True)
class FrontierWitnessHit:
    """One space in ``content/`` witnessing a FrontierMined problem (in ZFC or conditionally)."""

    space_id: str
    axioms: tuple[str, ...]
    certified_zfc: bool
    all_bridged: bool
    witnessing_models: tuple[str, ...]


@dataclass(frozen=True)
class FrontierObstructionHit:
    """A conditional chain of implications in ``content/`` refuting a FrontierMined problem."""

    theorem_id: str
    lean_declaration: str
    axioms: tuple[str, ...]
    certified_zfc: bool
    all_bridged: bool
    witnessing_models: tuple[str, ...]
    rules: tuple[str, ...] = ()


@dataclass(frozen=True)
class FrontierCrossJoinEntry:
    """Complete space × theorem × forcing cross-join for one unsolved FrontierMined problem."""

    problem_id: str
    title: str
    lean_name: str
    required_literals: tuple[tuple[str, bool], ...]
    zfc_witnesses: tuple[str, ...]
    conditional_witnesses: tuple[FrontierWitnessHit, ...]
    conditional_obstructions: tuple[FrontierObstructionHit, ...]
    existing_lean_certs: tuple[LeanCertificateHit, ...]
    status: str
    form: str = "existential"
    known_sides: tuple[str, ...] = ()
    zfc_rules: tuple[str, ...] = ()


def _check_axioms_against_models(
    axioms: Sequence[str],
    bridges: Mapping[str, BridgeInfo],
) -> tuple[bool, bool, tuple[str, ...]]:
    """Return ``(certified_zfc, all_bridged, witnessing_model_short_names)`` for axiom literals."""
    if not axioms:
        return True, True, ()
    try:
        res = query_joint_consistency(axioms, bridges=bridges)
    except ValueError:
        return False, False, ()
    all_br = not res.unbridged_axioms
    models = tuple(m.short_name for m in res.witnessing_models)
    return res.certified_zfc, all_br, models


def _obstructions(content, assignments):
    """Share one labelled SAT solver across all queries in an axiom context.

    Keep the actual theorem dependencies. A missing space hypothesis cannot
    be supplied by a rule that only applies to spaces satisfying it.
    """
    from .construct import Refutations

    contexts = {tuple(sorted(t.axioms)) for t in content.theorems.values()
                if t.kind == "implication" and t.status == "lean" and t.axioms}
    pending = dict(assignments)
    for axioms in [(), *sorted(contexts, key=lambda a: (len(a), a))]:
        with closing(Refutations(content, axioms)) as ref:
            for pid, lits in list(pending.items()):
                core = ref.refute(lits)
                if not core:
                    continue
                rules = core["rules"]
                used = tuple(sorted({a for r in rules for a in r.get("assumptions", ())}))
                names = tuple(r["theorem"] for r in rules if "theorem" in r)
                yield pid, used, names
                if not used:
                    del pending[pid]


def _witnesses(content, literals, profiles):
    """Require a compatible, Lean-backed row, including assumptions of its arguments."""
    for sid, values, requirements in profiles:
        if any(p in values and values[p] != want for p, want in literals):
            continue
        needed = set(requirements)
        for p, want in literals:
            if p in values:
                continue
            hit = next((case for case in derived_cases(content, sid, p)
                        if case.status == "lean" and case.value == want), None)
            if hit is None:
                break
            needed.update(hit.axioms)
        else:
            if needed and not consistency_covered(content, needed):
                continue
            yield sid, tuple(sorted(needed))


def _construction_witnesses(content, assignments, constructions):
    """Test a family of unconditional recipes against complete signed profiles."""
    from .construction_queries import parse_recipe
    from .content import expr_spaces, expr_str
    from .recipe_validation import validate_unconditional_recipe

    def substitute(expr, sid):
        if isinstance(expr, str):
            return sid if expr == "X" else expr
        op, args = expr
        return op, tuple(substitute(arg, sid) for arg in args)

    for template in dict.fromkeys(map(parse_recipe, constructions)):
        if isinstance(template, str) or "X" not in expr_spaces(template):
            raise ValueError(f"expected a construction with variable X: {expr_str(template)}")
        for sid in content.spaces:
            if space_requirements(content, sid):
                continue
            expr = substitute(template, sid)
            validate_unconditional_recipe(content, expr)
            values = row_values(evaluate(content, expr))
            if values is None:
                continue
            for pid, literals in assignments.items():
                if all(values.get(p) == want for p, want in literals):
                    yield pid, expr_str(expr)


def _new_side(entry, side):
    return side not in entry.known_sides and entry.model_question in ("", side)


def run_frontier_crossjoin(
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path = DEFAULT_SOLUTIONS_PATH,
    repo_root: Path = REPO_ROOT,
    *, constructions: Sequence[str] = (),
) -> list[FrontierCrossJoinEntry]:
    """Look for unrecorded implications and witnesses. Hits still require Lean proofs."""
    catalogue = load_open_problems_catalogue(
        catalogue_path=catalogue_path, solutions_path=solutions_path, repo_root=repo_root,
    )
    content = load_content(repo_root / "content", study_manifests=False)
    if content.problems:
        raise ValueError(content.problems[0])
    parser = FrontierParser.from_content(content)
    questions = {}
    for entry in catalogue.problems:
        if entry.is_solved or not (entry.provenance == "frontier-mined" or is_frontier_module(entry.lean_module)):
            continue
        source = extract_lean_declaration_source(entry, repo_root=repo_root)
        query = parser.parse(source)
        if query:
            questions[entry.id] = entry, query

    bridges = scan_axiom_bridges(repo_root)
    lean_certs = scan_existing_lean_certificates(repo_root)
    profiles = [(sid, values, space_requirements(content, sid))
                for sid in content.spaces
                if (values := row_values(evaluate(content, sid))) is not None]
    assignments = {pid: q.literals for pid, (_, q) in questions.items() if q.form != "named"}
    zfc_rules = {}
    exclusions = collections.defaultdict(list)
    for pid, axioms, names in _obstructions(content, assignments):
        entry, query = questions[pid]
        if not axioms:
            zfc_rules[pid] = names
            continue
        side = "consistent" if query.form == "universal" else "consistent_not"
        if not _new_side(entry, side):
            continue
        if any(set(hit.axioms) <= set(axioms) for hit in exclusions[pid]):
            continue
        reason = next((content.theorems[t] for t in names if t in content.theorems
                       and content.theorems[t].axioms), None)
        czfc, bridged, models = _check_axioms_against_models(axioms, bridges)
        exclusions[pid].append(FrontierObstructionHit(
            reason.id if reason else names[0], (reason.lean or "") if reason else "",
            axioms, czfc, bridged, models, names,
        ))

    constructed = collections.defaultdict(list)
    candidates = {pid: lits for pid, lits in assignments.items() if pid not in zfc_rules}
    for pid, recipe in _construction_witnesses(content, candidates, constructions):
        constructed[pid].append(recipe)

    results = []
    for pid, (entry, query) in questions.items():
        positive = "consistent_not" if query.form == "universal" else "consistent"
        zfc_wits = constructed[pid]
        conditional = {}
        status = "open"
        if query.space:
            row = row_values(evaluate(content, query.space))
            key, sign = query.literals[0]
            if row and key in row and not space_requirements(content, query.space):
                status = "named-true" if row[key] == sign else "named-false"
        elif pid in zfc_rules:
            status = "zfc-implication" if query.form == "universal" else "zfc-excluded"
        else:
            for sid, axioms in _witnesses(content, query.literals, profiles):
                if not axioms:
                    zfc_wits.append(sid)
                elif _new_side(entry, positive) and axioms not in conditional:
                    czfc, bridged, models = _check_axioms_against_models(axioms, bridges)
                    conditional[axioms] = FrontierWitnessHit(sid, axioms, czfc, bridged, models)
            if zfc_wits:
                status = "zfc-counterexample" if query.form == "universal" else "zfc-witnessed"
            elif conditional and exclusions[pid]:
                status = "two-sided-lead"
            elif conditional:
                status = "one-sided-witness"
            elif exclusions[pid]:
                status = "one-sided-obstruction"
        results.append(FrontierCrossJoinEntry(
            problem_id=pid, title=entry.title, lean_name=entry.lean_name,
            required_literals=query.literals, zfc_witnesses=tuple(sorted(zfc_wits)),
            conditional_witnesses=tuple(conditional.values()),
            conditional_obstructions=tuple(exclusions[pid]),
            existing_lean_certs=tuple(lean_certs.get(pid, ())), status=status,
            form=query.form, known_sides=entry.known_sides, zfc_rules=zfc_rules.get(pid, ()),
        ))
    return sorted(results, key=lambda r: (r.status == "open", r.problem_id))


def _format_matrix_text(report: DiscoveryReport) -> str:
    bridged_count = sum(1 for b in report.bridges.values() if b.bridged)
    lines = [
        f"{len(FORCING_MODELS)}-Model × {len(AXIOM_ORDER)}-Axiom Forcing Matrix "
        f"({report.matrix_verified_cells}/{report.matrix_total_cells} verified cells, "
        f"{bridged_count}/{len(FORCING_AXIOMS)} axioms bridged in Axioms/Independence/)",
        "",
        "Bridged axioms:",
    ]
    for a in FORCING_AXIOMS:
        b = report.bridges[a.id]
        status = f"BRIDGED ({b.kind}: {b.declaration})" if b.bridged else "unbridged"
        lines.append(f"  {a.id:38s} {a.symbol:10s} {status}")
    lines.append("")
    lines.append("Models:")
    for m in FORCING_MODELS:
        score = sum(1 for v in m.values.values() if v in ("T", "F"))
        t_syms = [AXIOM_BY_ID[k].symbol for k, v in m.values.items() if v == "T"]
        lc = f" [LC: {m.large_cardinal_assumption}]" if m.large_cardinal_assumption else ""
        lines.append(f"  {m.number:>2s}. {m.short_name:18s} ({score:2d}/{len(AXIOM_ORDER)}){lc}")
        lines.append(f"      True: {', '.join(t_syms)}")
    return "\n".join(lines)


def _format_bridges_text(report: DiscoveryReport) -> str:
    lines = [
        "Forcing Axiom Bridge Impact Ranking (unbridged axioms first):",
        f"{'Axiom ID':38s} {'Sym':9s} {'Status':11s} {'Hits':>5s} {'B/C':>4s} {'S':>3s} {'A':>4s} {'Score':>7s}  Samples",
    ]
    for b in report.bridge_bottlenecks:
        st = b.bridge.kind if b.bridge.bridged else "UNBRIDGED"
        lines.append(
            f"{b.axiom.id:38s} {b.axiom.symbol:9s} {st:11s} "
            f"{b.total_unsolved_hits:5d} {b.type_bc_hits:4d} {b.tier_s_hits:3d} "
            f"{b.tier_a_hits:4d} {b.weighted_score:7.1f}  {', '.join(b.sample_ids[:4])}"
        )
    return "\n".join(lines)


def _format_targets_text(
    profiles: Sequence[ProblemForcingProfile],
    report: DiscoveryReport,
    category: str,
    limit: int,
) -> str:
    counts = collections.Counter(p.category for p in report.profiles)
    lines = [
        f"Catalogue: {report.total_problems} total, {report.solved_yaml_count} solved (YAML), "
        f"{report.unsolved_count} unsolved ({report.unsolved_type_b} Type B, {report.unsolved_type_c} Type C)",
        "Queue sizes: " + ", ".join(f"{k}={counts[k]}" for k in (
            "unregistered", "ready-split", "bridge-blocked", "single-side", "frontier-forcing", "unmatched"
        )),
        f"Showing top {min(limit, len(profiles))} targets (category={category}):",
        "",
    ]
    for p in profiles[:limit]:
        e = p.entry
        syms = ", ".join(AXIOM_BY_ID[a].symbol for a in p.matched_axioms) or "-"
        lines.append(
            f"  {e.id} [{p.category}] Tier {e.tier} ({e.importance_score}) "
            f"{e.logical_type} | {e.title}"
        )
        lines.append(f"    axioms=[{syms}]  {p.rationale}")
    return "\n".join(lines)


def _format_missing_models_text(report: DiscoveryReport) -> str:
    lines = [
        "Demand for additional forcing models and large cardinals",
        f"{'Model / Family':38s} {'Hits':>5s} {'B/C':>4s} {'S':>3s} {'A':>4s} {'Score':>7s}  Samples",
    ]
    for d in report.missing_model_demands:
        lines.append(
            f"{d.model_id:38s} {d.total_unsolved_hits:5d} {d.type_bc_hits:4d} "
            f"{d.tier_s_hits:3d} {d.tier_a_hits:4d} {d.weighted_score:7.1f}  {', '.join(d.sample_ids[:4])}"
        )
    return "\n".join(lines)


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="forcing_discovery",
        description="Cross-join the CTM forcing library with the topology catalogue.",
    )
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_mat = sub.add_parser("matrix", help="Show the forcing matrix and live Lean bridge coverage.")
    p_mat.add_argument("--format", choices=("text", "json"), default="text")

    p_cmp = sub.add_parser("compare", help="Compare conditional implications and named counterexamples.")
    p_cmp.add_argument("models", nargs="*", metavar="MODEL",
                       help="Model numbers (default all). Choose two for individual witnesses, e.g. 12 B.")
    p_cmp.add_argument("--format", choices=("text", "json"), default="text")

    p_con = sub.add_parser("consistent", help="Query joint consistency of axiom literals across the registered CTMs.")
    p_con.add_argument("literals", nargs="+", help="Axiom literals, e.g. ~ch bounding-number-aleph-one ~dominating-number-aleph-one")
    p_con.add_argument("--format", choices=("text", "json"), default="text")

    p_br = sub.add_parser("bridges", help="Rank forcing axioms by open-problem unlock impact.")
    p_br.add_argument("--format", choices=("text", "json"), default="text")

    p_tgt = sub.add_parser("targets", help="Show ranked open-problem discovery queues.")
    p_tgt.add_argument(
        "--category",
        choices=("all", "unregistered", "ready-split", "bridge-blocked", "single-side", "frontier-forcing", "type-b", "type-c"),
        default="all",
    )
    p_tgt.add_argument("--tier", choices=("S", "A", "B", "C"), default=None)
    p_tgt.add_argument("--domain", default=None)
    p_tgt.add_argument("--axiom", default=None, help="Filter to problems mentioning this axiom ID")
    p_tgt.add_argument("--limit", type=int, default=25)
    p_tgt.add_argument("--format", choices=("text", "json"), default="text")

    p_mm = sub.add_parser("missing-models", help="Rank forcing models not yet in the library by catalogue demand.")
    p_mm.add_argument("--format", choices=("text", "json"), default="text")

    p_pr = sub.add_parser("problem", help="Show a deep forcing dossier for one TBE-OP-XXXX problem.")
    p_pr.add_argument("problem_id")
    p_pr.add_argument("--format", choices=("text", "json"), default="text")

    p_fc = sub.add_parser(
        "frontier-crossjoin",
        help="Cross-join unsolved FrontierMined problems against content/ spaces, conditional theorems, and the registered forcing models.",
    )
    p_fc.add_argument("--construct", action="append", default=[], metavar="RECIPE",
                      help="Also test a construction over each unconditional named space X, "
                           "e.g. 'product(X, X)'. Repeat for multiple recipes.")
    p_fc.add_argument("--leads-only", action="store_true", help="Omit queries with no new leads.")
    p_fc.add_argument("--format", choices=("text", "json"), default="text")

    args = parser.parse_args(argv)

    if args.cmd == "compare":
        from .forcing_comparison import compare, format_comparison

        by_number = {m.number: m for m in FORCING_MODELS}
        for number in args.models:
            if number not in by_number:
                p_cmp.error(f"Unknown model {number!r}. Choose from {', '.join(by_number)}.")
        selected = [by_number[n] for n in dict.fromkeys(args.models)] or FORCING_MODELS
        report = compare(load_content(study_manifests=False), selected)
        print(json.dumps(report, ensure_ascii=False, indent=2) if args.format == "json" else format_comparison(report))
        return 0

    if args.cmd == "frontier-crossjoin":
        try:
            rows = run_frontier_crossjoin(constructions=args.construct)
        except ValueError as exc:
            p_fc.error(str(exc))
        if args.leads_only:
            rows = [r for r in rows if r.status != "open"]
        if args.format == "json":
            print(
                json.dumps(
                    [
                        {
                            "problem_id": r.problem_id,
                            "title": r.title,
                            "status": r.status,
                            "form": r.form,
                            "required_literals": r.required_literals,
                            "known_sides": r.known_sides,
                            "zfc_rules": r.zfc_rules,
                            "zfc_witnesses": list(r.zfc_witnesses),
                            "conditional_witnesses": [
                                {
                                    "space_id": w.space_id,
                                    "axioms": list(w.axioms),
                                    "certified_zfc": w.certified_zfc,
                                    "all_bridged": w.all_bridged,
                                    "models": list(w.witnessing_models),
                                }
                                for w in r.conditional_witnesses
                            ],
                            "conditional_obstructions": [
                                {
                                    "theorem_id": o.theorem_id,
                                    "rules": o.rules,
                                    "lean": o.lean_declaration,
                                    "axioms": list(o.axioms),
                                    "certified_zfc": o.certified_zfc,
                                    "all_bridged": o.all_bridged,
                                    "models": list(o.witnessing_models),
                                }
                                for o in r.conditional_obstructions
                            ],
                            "existing_lean_certs": [
                                {"kind": c.kind, "declaration": c.declaration}
                                for c in r.existing_lean_certs
                            ],
                        }
                        for r in rows
                    ],
                    indent=2,
                )
            )
        else:
            counts = collections.Counter(r.status for r in rows)
            print(
                f"FrontierMined × Content × Forcing Cross-Join ({len(rows)} parsed questions): "
                + ", ".join(f"{k}={v}" for k, v in sorted(counts.items()))
            )
            print()
            for r in rows:
                print(f"  {r.problem_id} [{r.status}] {r.title}")
                if r.zfc_rules:
                    print(f"    Inconsistent requirements via {', '.join(r.zfc_rules)}")
                if r.zfc_witnesses:
                    print(f"    ZFC witnesses: {', '.join(r.zfc_witnesses[:4])}")
                for w in r.conditional_witnesses[:3]:
                    br = "bridged" if w.all_bridged else "unbridged"
                    print(
                        f"    + witness: {w.space_id} under [{', '.join(w.axioms)}] "
                        f"({br}, models={', '.join(w.witnessing_models) or 'none'})"
                    )
                for o in r.conditional_obstructions[:2]:
                    br = "bridged" if o.all_bridged else "unbridged"
                    print(
                        f"    - excludes profile via {', '.join(o.rules)} under [{', '.join(o.axioms)}] "
                        f"({br}, models={', '.join(o.witnessing_models) or 'none'})"
                    )
                for c in r.existing_lean_certs:
                    print(f"    * Lean cert [{c.kind}]: {c.declaration}")
        return 0

    if args.cmd == "consistent":
        res = query_joint_consistency(args.literals)
        if args.format == "json":
            print(
                json.dumps(
                    {
                        "literals": [f"{'' if p else '~'}{a}" for a, p in res.literals],
                        "certified_zfc": res.certified_zfc,
                        "certified_with_lc": res.certified_with_lc,
                        "pure_zfc_models": [m.id for m in res.pure_zfc_models],
                        "witnessing_models": [
                            {"id": m.id, "theorem": f"{m.lean_module}.{m.lean_theorem}", "lc": m.large_cardinal_assumption}
                            for m in res.witnessing_models
                        ],
                        "compatible_uncertain_models": [m.id for m in res.compatible_uncertain_models],
                        "bridged_axioms": list(res.bridged_axioms),
                        "unbridged_axioms": list(res.unbridged_axioms),
                    },
                    indent=2,
                )
            )
        else:
            lit_str = " ∧ ".join(f"{'' if p else '¬'}{AXIOM_BY_ID[a].symbol}" for a, p in res.literals)
            print(f"Query: {lit_str}")
            print(f"  Certified in pure ZFC CTMs: {res.certified_zfc} ({len(res.pure_zfc_models)} model(s))")
            for m in res.witnessing_models:
                lc = f" [LC: {m.large_cardinal_assumption}]" if m.large_cardinal_assumption else ""
                print(f"    - Model {m.number} ({m.short_name}): {m.lean_module}.{m.lean_theorem}{lc}")
            if res.compatible_uncertain_models:
                print("  Compatible (has '?' cell): " + ", ".join(m.short_name for m in res.compatible_uncertain_models))
            print(f"  Bridged axioms:   {', '.join(res.bridged_axioms) or 'none'}")
            print(f"  Unbridged axioms: {', '.join(res.unbridged_axioms) or 'none'}")
        return 0

    if args.cmd == "problem":
        dossier = build_problem_dossier(args.problem_id)
        if args.format == "json":
            print(json.dumps(dossier, indent=2))
        else:
            print(f"{dossier['id']} [Tier {dossier['tier']}, score {dossier['importance_score']}] {dossier['title']}")
            print(f"  Type: {dossier['logical_type']} | Domain: {dossier['domain']} | Category: {dossier['category']}")
            print(f"  Lean: {dossier['lean_name']} ({dossier['lean_file']}:{dossier['lean_line']})")
            print(f"  Rationale: {dossier['rationale']}")
            if dossier["axioms_or_forcing_note"]:
                print(f"  Forcing note: {dossier['axioms_or_forcing_note']}")
            if dossier["status_notes"]:
                print(f"  Status notes: {dossier['status_notes']}")
            if dossier["matched_axioms"]:
                print("  Matched forcing axioms:")
                for aid, info in dossier["matched_axioms"].items():
                    st = f"bridged ({info['bridge_kind']})" if info["bridged"] else "UNBRIDGED"
                    print(f"    - {aid} ({info['symbol']}): {st}")
                    print(f"        T in: {', '.join(info['models_true']) or 'none'}")
                    print(f"        F in: {', '.join(info['models_false']) or 'none'}")
            if dossier["existing_lean_certs"]:
                print("  Existing Lean certificates:")
                for c in dossier["existing_lean_certs"]:
                    print(f"    - [{c['kind']}] {c['declaration']} ({c['file']})")
            if dossier["lean_source"]:
                print("  Lean source:")
                for line in dossier["lean_source"].splitlines()[:30]:
                    print(f"    {line}")
        return 0

    report = run_discovery()

    if args.cmd == "matrix":
        if args.format == "json":
            print(
                json.dumps(
                    {
                        "verified_cells": report.matrix_verified_cells,
                        "total_cells": report.matrix_total_cells,
                        "axioms": [
                            {
                                "id": a.id,
                                "symbol": a.symbol,
                                "forcing_sentence": a.forcing_sentence,
                                "bridged": report.bridges[a.id].bridged,
                                "bridge_kind": report.bridges[a.id].kind,
                                "bridge_declaration": report.bridges[a.id].declaration,
                            }
                            for a in FORCING_AXIOMS
                        ],
                        "models": [
                            {
                                "id": m.id,
                                "number": m.number,
                                "name": m.name,
                                "lean_theorem": f"{m.lean_module}.{m.lean_theorem}",
                                "large_cardinal": m.large_cardinal_assumption,
                                "values": dict(m.values),
                            }
                            for m in FORCING_MODELS
                        ],
                    },
                    indent=2,
                )
            )
        else:
            print(_format_matrix_text(report))
        return 0

    if args.cmd == "bridges":
        if args.format == "json":
            print(
                json.dumps(
                    [
                        {
                            "axiom_id": b.axiom.id,
                            "symbol": b.axiom.symbol,
                            "bridged": b.bridge.bridged,
                            "bridge_kind": b.bridge.kind,
                            "total_unsolved_hits": b.total_unsolved_hits,
                            "type_bc_hits": b.type_bc_hits,
                            "tier_s_hits": b.tier_s_hits,
                            "tier_a_hits": b.tier_a_hits,
                            "weighted_score": b.weighted_score,
                            "sample_ids": list(b.sample_ids),
                        }
                        for b in report.bridge_bottlenecks
                    ],
                    indent=2,
                )
            )
        else:
            print(_format_bridges_text(report))
        return 0

    if args.cmd == "missing-models":
        if args.format == "json":
            print(
                json.dumps(
                    [
                        {
                            "model_id": d.model_id,
                            "description": d.description,
                            "total_unsolved_hits": d.total_unsolved_hits,
                            "type_bc_hits": d.type_bc_hits,
                            "tier_s_hits": d.tier_s_hits,
                            "tier_a_hits": d.tier_a_hits,
                            "weighted_score": d.weighted_score,
                            "sample_ids": list(d.sample_ids),
                        }
                        for d in report.missing_model_demands
                    ],
                    indent=2,
                )
            )
        else:
            print(_format_missing_models_text(report))
        return 0

    if args.cmd == "targets":
        profs = list(report.profiles)
        if args.category == "type-b":
            profs = [p for p in profs if p.entry.logical_type == "Type B (Conditional)"]
        elif args.category == "type-c":
            profs = [p for p in profs if p.entry.logical_type == "Type C (Consistency)"]
        elif args.category != "all":
            profs = [p for p in profs if p.category == args.category]
        else:
            profs = [p for p in profs if p.category != "unmatched"]
        if args.tier:
            profs = [p for p in profs if p.entry.tier == args.tier]
        if args.domain:
            profs = [p for p in profs if p.entry.domain == args.domain]
        if args.axiom:
            profs = [p for p in profs if args.axiom in p.matched_axioms]

        if args.format == "json":
            print(
                json.dumps(
                    [
                        {
                            "id": p.entry.id,
                            "title": p.entry.title,
                            "tier": p.entry.tier,
                            "importance_score": p.entry.importance_score,
                            "logical_type": p.entry.logical_type,
                            "domain": p.entry.domain,
                            "category": p.category,
                            "priority_score": p.priority_score,
                            "matched_axioms": list(p.matched_axioms),
                            "bridged_axioms": list(p.bridged_axioms),
                            "unbridged_axioms": list(p.unbridged_axioms),
                            "rationale": p.rationale,
                        }
                        for p in profs[: args.limit]
                    ],
                    indent=2,
                )
            )
        else:
            print(_format_targets_text(profs, report, args.category, args.limit))
        return 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
