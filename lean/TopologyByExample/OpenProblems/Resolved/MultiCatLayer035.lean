/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.ClubFan
import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Spaces.DiscreteReals
import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.BingMetrization
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.CorsonCcc.Independence
public import TopologyByExample.Theorems.CorsonCompactGroups
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DyadicCardinalCriteria
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LindelofSubparacompact
import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PerfectCardinality
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer035`

DAG-level domain-clustered bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CorsonCcc.lean
section _Consolidated_001

/-!
# Corson compact spaces with the countable chain condition: three catalogue questions

The catalogue asks whether there is a Corson compact space with the countable chain condition
that is not metrizable (TBE-OP-7198), not perfectly normal (TBE-OP-8437), or not first countable
(TBE-OP-9206). Each of the three catalogue statements is equivalent, by a theorem proved in
Lean, to the existence of a ccc complex on an uncountable set, and so, read in the universe
`ZFSet.{0}`, to the sentence `.not smallPrecaliberSentence` of set theory. That sentence holds
in the constructible model and fails in the library's model of Martin's axiom at `ℵ₁`.

Each certificate below is therefore a statement about that one sentence: it is independent of
ZFC, and it is faithful to the catalogue statement in Lean's own universe of sets.

That the existence of a non-metrizable Corson compact space with the countable chain condition
is equivalent to the failure of Martin's axiom at `ℵ₁` follows from a theorem of Leiderman,
Spadaro and Todorcevic on ccc Corson compacta without a dense metrizable subspace, which uses a
theorem of Todorčević and Veličković. The space of a ccc complex on an uncountable set has a point
that is not a `G_δ`, so it is neither first countable nor perfectly normal; this gives the other
two questions.

## References

* A. Leiderman, S. Spadaro, S. Todorcevic, *Dense metrizable subspaces in powers of Corson
  compacta*, Proc. Amer. Math. Soc. 150 (2022), 3177–3187 (arXiv:2403.15799).
* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408, Theorem 3.4.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CorsonCcc

open TopologyByExample.Forcing FrontierMined

/-- Independence certificate for TBE-OP-7198 (a Corson compact space with the countable chain
condition that is not metrizable): the sentence `.not smallPrecaliberSentence` is independent of
ZFC and is faithful to the catalogue statement. -/
def independent7198 : IndependentOfZFC Curated100Frontier7198 :=
  corsonCccNotMetrizableIndependentOfZFC

/-- Independence certificate for TBE-OP-8437 (a Corson compact space with the countable chain
condition that is not perfectly normal): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent8437 : IndependentOfZFC Curated100Frontier8437 :=
  corsonCccNotPerfectlyNormalIndependentOfZFC

/-- Independence certificate for TBE-OP-9206 (a Corson compact space with the countable chain
condition that is not first countable): the sentence `.not smallPrecaliberSentence` is
independent of ZFC and is faithful to the catalogue statement. -/
def independent9206 : IndependentOfZFC Curated100Frontier9206 :=
  corsonCccNotFirstCountableIndependentOfZFC

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-8437 are equivalent. -/
theorem curated100Frontier7198_iff_8437 : Curated100Frontier7198 ↔ Curated100Frontier8437 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_perfectlyNormalSpace

/-- The catalogue statements of TBE-OP-7198 and TBE-OP-9206 are equivalent. -/
theorem curated100Frontier7198_iff_9206 : Curated100Frontier7198 ↔ Curated100Frontier9206 :=
  TopologyByExample.CorsonCcc.existsCccComplex_iff_not_metrizableSpace.symm.trans
    TopologyByExample.CorsonCcc.existsCccComplex_iff_not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.CorsonCcc

end

end _Consolidated_001

-- Source: CuratedRefutations/Misc.lean
section _Consolidated_002

/-!
# Compact groups and extremally disconnected submetrizable spaces

A compact space admitting a compatible topological group structure carries a Haar measure, which
is positive on nonempty open sets, so it satisfies the countable chain condition. A Corson compact
space is compact, Hausdorff and Fréchet–Urysohn, hence countably tight; a compact Hausdorff
countably tight space with the countable chain condition has weight at most `𝔠`, and a Corson
compact space of weight at most `𝔠` has at most `𝔠` points. This answers TBE-OP-8585, 7227,
7224 and 7460 negatively.

An extremally disconnected Hausdorff space is sequentially discrete, and a sequentially discrete
submetrizable space is anticompact. This answers TBE-OP-10448 negatively.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc

open FrontierMined CompactHausdorff

/-! ### Compact groups -/

/-- TBE-OP-8585. A compact space admitting a topological group structure satisfies the countable
chain condition. -/
theorem disproved8585 : ¬ Curated100Frontier8585 := by
  rintro ⟨X, _, _, _, h⟩
  exact h compact_admitsGroup_implies_ccc

/-- TBE-OP-7227. A Corson compact space admitting a topological group structure satisfies the
countable chain condition. -/
theorem disproved7227 : ¬ Curated100Frontier7227 := by
  rintro ⟨X, _, _, _, h⟩
  have := corsonCompact_compact (X := X)
  exact h compact_admitsGroup_implies_ccc

/-- TBE-OP-7224. A Corson compact space admitting a topological group structure has weight at
most `𝔠`. -/
theorem disproved7224 : ¬ Curated100Frontier7224 := by
  rintro ⟨X, _, _, _, h⟩
  exact h CorsonCompactGroups.weightAtMostContinuum

/-- TBE-OP-7460. A Corson compact space admitting a topological group structure has at most
`2 ^ 𝔠` points. -/
theorem disproved7460 : ¬ Curated100Frontier7460 := by
  rintro ⟨X, _, _, _, h⟩
  exact h (cardinalityAtMostContinuum_le_two_to_c CorsonCompactGroups.mk_le_continuum)

/-! ### Extremally disconnected submetrizable spaces -/

/-- TBE-OP-10448. An extremally disconnected submetrizable space is anticompact. -/
theorem disproved10448 : ¬ Curated100Frontier10448 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.Misc

end

end _Consolidated_002

-- Source: FewerThanContinuumCountablyMetacompact.lean
section _Consolidated_003

/-!
# Small spaces that are not countably metacompact: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-8263, 8264, 8413, 8478, 8479, 8480, 8486, 8487, 9171, 9741 and 9678 asks for a
space with fewer than continuum many points that satisfies a separation-type property implying
T₁ and is not countably metacompact. Each is equivalent to the negation of the continuum
hypothesis.

Under the continuum hypothesis such a space is countable, and a countable T₁ space is countably
metacompact. If the continuum hypothesis fails there are two witnesses with `ℵ₁ < 𝔠` points: the
stationary staircase, which is totally separated, and the club fan with countably many apexes,
which is a T₁ P-space. Neither is countably metacompact.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-8263 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally separated and not countably metacompact. -/
theorem iff8263 :
    Curated100Frontier8263 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8263, transported from the certificate for the continuum
hypothesis. -/
def independent8263 : Forcing.IndependentOfZFC Curated100Frontier8263 :=
  Forcing.chIndependentOfZFC.neg.congr iff8263.symm

/-- TBE-OP-8264 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has unique sequential limits and is not countably
metacompact. -/
theorem iff8264 :
    Curated100Frontier8264 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8264, transported from the certificate for the continuum
hypothesis. -/
def independent8264 : Forcing.IndependentOfZFC Curated100Frontier8264 :=
  Forcing.chIndependentOfZFC.neg.congr iff8264.symm

/-- TBE-OP-8413 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is T₁ and not countably metacompact. -/
theorem iff8413 :
    Curated100Frontier8413 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8413, transported from the certificate for the continuum
hypothesis. -/
def independent8413 : Forcing.IndependentOfZFC Curated100Frontier8413 :=
  Forcing.chIndependentOfZFC.neg.congr iff8413.symm

/-- TBE-OP-8478 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is KC and not countably metacompact. -/
theorem iff8478 :
    Curated100Frontier8478 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8478, transported from the certificate for the continuum
hypothesis. -/
def independent8478 : Forcing.IndependentOfZFC Curated100Frontier8478 :=
  Forcing.chIndependentOfZFC.neg.congr iff8478.symm

/-- TBE-OP-8479 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is functionally Hausdorff and not countably metacompact. -/
theorem iff8479 :
    Curated100Frontier8479 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8479, transported from the certificate for the continuum
hypothesis. -/
def independent8479 : Forcing.IndependentOfZFC Curated100Frontier8479 :=
  Forcing.chIndependentOfZFC.neg.congr iff8479.symm

/-- TBE-OP-8480 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has KC square and is not countably metacompact. -/
theorem iff8480 :
    Curated100Frontier8480 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := kcSpace_of_kcSquare (X := X)
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8480, transported from the certificate for the continuum
hypothesis. -/
def independent8480 : Forcing.IndependentOfZFC Curated100Frontier8480 :=
  Forcing.chIndependentOfZFC.neg.congr iff8480.symm

/-- TBE-OP-8486 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Hausdorff and not countably metacompact. -/
theorem iff8486 :
    Curated100Frontier8486 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8486, transported from the certificate for the continuum
hypothesis. -/
def independent8486 : Forcing.IndependentOfZFC Curated100Frontier8486 :=
  Forcing.chIndependentOfZFC.neg.congr iff8486.symm

/-- TBE-OP-8487 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Urysohn and not countably metacompact. -/
theorem iff8487 :
    Curated100Frontier8487 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8487, transported from the certificate for the continuum
hypothesis. -/
def independent8487 : Forcing.IndependentOfZFC Curated100Frontier8487 :=
  Forcing.chIndependentOfZFC.neg.congr iff8487.symm

/-- TBE-OP-9171 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally path disconnected and not countably metacompact. -/
theorem iff9171 :
    Curated100Frontier9171 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := TotallyPathDisconnectedSpace.t1Space
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9171, transported from the certificate for the continuum
hypothesis. -/
def independent9171 : Forcing.IndependentOfZFC Curated100Frontier9171 :=
  Forcing.chIndependentOfZFC.neg.congr iff9171.symm

/-- TBE-OP-9741 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally disconnected and not countably metacompact. -/
theorem iff9741 :
    Curated100Frontier9741 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9741, transported from the certificate for the continuum
hypothesis. -/
def independent9741 : Forcing.IndependentOfZFC Curated100Frontier9741 :=
  Forcing.chIndependentOfZFC.neg.congr iff9741.symm

/-- TBE-OP-9678 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is sequentially discrete and not countably metacompact. -/
theorem iff9678 :
    Curated100Frontier9678 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9678, transported from the certificate for the continuum
hypothesis. -/
def independent9678 : Forcing.IndependentOfZFC Curated100Frontier9678 :=
  Forcing.chIndependentOfZFC.neg.congr iff9678.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact

end

end _Consolidated_003

-- Source: FewerThanContinuumPSpaces.lean
section _Consolidated_004

/-!
# P-spaces with fewer than continuum many points: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-7968, 8126, 9118, 9149, 9324, 9384, 9679, 9841, 9842, 9843 and 10566 asks for a
P-space with fewer than continuum many points that fails a local or countability property. Each
is equivalent to the negation of the continuum hypothesis.

Under the continuum hypothesis such a space is countable, and a countable P-space is
Alexandrov-discrete, hence first and second countable, locally compact, Fréchet–Urysohn, locally
path connected, core-compact, radial and σ-compact. If the continuum hypothesis fails, the club
fan with one apex is a P-space with `ℵ₁ < 𝔠` points that has none of these properties.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-7968 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not first countable. -/
theorem iff7968 :
    Curated100Frontier7968 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_firstCountableTopology⟩

/-- Independence certificate for TBE-OP-7968, transported from the certificate for the continuum
hypothesis. -/
def independent7968 : Forcing.IndependentOfZFC Curated100Frontier7968 :=
  Forcing.chIndependentOfZFC.neg.congr iff7968.symm

/-- TBE-OP-8126 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not second countable. -/
theorem iff8126 :
    Curated100Frontier8126 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_secondCountableTopology⟩

/-- Independence certificate for TBE-OP-8126, transported from the certificate for the continuum
hypothesis. -/
def independent8126 : Forcing.IndependentOfZFC Curated100Frontier8126 :=
  Forcing.chIndependentOfZFC.neg.congr iff8126.symm

/-- TBE-OP-9118 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not radial. -/
theorem iff9118 :
    Curated100Frontier9118 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn CompactHausdorff.frechetUrysohn_radial
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_radialSpace⟩

/-- Independence certificate for TBE-OP-9118, transported from the certificate for the continuum
hypothesis. -/
def independent9118 : Forcing.IndependentOfZFC Curated100Frontier9118 :=
  Forcing.chIndependentOfZFC.neg.congr iff9118.symm

/-- TBE-OP-9149 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally compact. -/
theorem iff9149 :
    Curated100Frontier9149 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9149, transported from the certificate for the continuum
hypothesis. -/
def independent9149 : Forcing.IndependentOfZFC Curated100Frontier9149 :=
  Forcing.chIndependentOfZFC.neg.congr iff9149.symm

/-- TBE-OP-9324 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not weakly locally compact. -/
theorem iff9324 :
    Curated100Frontier9324 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_weaklyLocallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9324, transported from the certificate for the continuum
hypothesis. -/
def independent9324 : Forcing.IndependentOfZFC Curated100Frontier9324 :=
  Forcing.chIndependentOfZFC.neg.congr iff9324.symm

/-- TBE-OP-9384 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not Fréchet–Urysohn. -/
theorem iff9384 :
    Curated100Frontier9384 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_frechetUrysohnSpace⟩

/-- Independence certificate for TBE-OP-9384, transported from the certificate for the continuum
hypothesis. -/
def independent9384 : Forcing.IndependentOfZFC Curated100Frontier9384 :=
  Forcing.chIndependentOfZFC.neg.congr iff9384.symm

/-- TBE-OP-9679 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally path connected. -/
theorem iff9679 :
    Curated100Frontier9679 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyPathConnectedSpace⟩

/-- Independence certificate for TBE-OP-9679, transported from the certificate for the continuum
hypothesis. -/
def independent9679 : Forcing.IndependentOfZFC Curated100Frontier9679 :=
  Forcing.chIndependentOfZFC.neg.congr iff9679.symm

/-- TBE-OP-9841 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not sequential. -/
theorem iff9841 :
    Curated100Frontier9841 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_sequentialSpace⟩

/-- Independence certificate for TBE-OP-9841, transported from the certificate for the continuum
hypothesis. -/
def independent9841 : Forcing.IndependentOfZFC Curated100Frontier9841 :=
  Forcing.chIndependentOfZFC.neg.congr iff9841.symm

/-- TBE-OP-9842 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not core-compact. -/
theorem iff9842 :
    Curated100Frontier9842 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn coreCompactSpace_of_locallyCompactSpace
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_coreCompactSpace⟩

/-- Independence certificate for TBE-OP-9842, transported from the certificate for the continuum
hypothesis. -/
def independent9842 : Forcing.IndependentOfZFC Curated100Frontier9842 :=
  Forcing.chIndependentOfZFC.neg.congr iff9842.symm

/-- TBE-OP-9843 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally connected. -/
theorem iff9843 :
    Curated100Frontier9843 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyConnectedSpace⟩

/-- Independence certificate for TBE-OP-9843, transported from the certificate for the continuum
hypothesis. -/
def independent9843 : Forcing.IndependentOfZFC Curated100Frontier9843 :=
  Forcing.chIndependentOfZFC.neg.congr iff9843.symm

/-- TBE-OP-10566 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not σ-locally compact, which the catalogue states as
not both σ-compact and weakly locally compact. -/
theorem iff10566 :
    Curated100Frontier10566 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn ⟨sigmaCompactSpace_of_countable, inferInstance⟩
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      fun h ↦ ClubFan.not_weaklyLocallyCompactSpace h.2⟩

/-- Independence certificate for TBE-OP-10566, transported from the certificate for the continuum
hypothesis. -/
def independent10566 : Forcing.IndependentOfZFC Curated100Frontier10566 :=
  Forcing.chIndependentOfZFC.neg.congr iff10566.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces

end

end _Consolidated_004

-- Source: IndependentSpaceCells.lean
section _Consolidated_005

/-!
# Independence of seven named-space questions

For each question, the two conditional space theorems identify the answer with a statement
of cardinal arithmetic or its negation. The forcing bridge transports an existing independence
certificate across that equivalence. Its first-order sentence expresses the cardinal statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells

open FrontierMined Forcing

/-- The cardinal criterion for TBE-OP-5549. -/
theorem iff5549 : PartialMatchCantorCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    CantorCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5549. -/
def op5549 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5549.symm

/-- The cardinal criterion for TBE-OP-5550. -/
theorem iff5550 : PartialMatchCantorCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5550. -/
def op5550 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5550.symm

/-- The cardinal criterion for TBE-OP-5612. -/
theorem iff5612 : PartialMatchFranklinRajagopalanPowerHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5612. -/
def op5612 : IndependentOfZFC PartialMatchFranklinRajagopalanPowerHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5612.symm

/-- The cardinal criterion for TBE-OP-5613. -/
theorem iff5613 : PartialMatchFranklinRajagopalanSpaceHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5613. -/
def op5613 : IndependentOfZFC PartialMatchFranklinRajagopalanSpaceHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5613.symm

/-- The cardinal criterion for TBE-OP-5761. -/
theorem iff5761 : PartialMatchStoneCechOmegaOneHasWeightAtMostC ↔
    (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne hn h,
    StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one⟩

/-- The forcing certificate for TBE-OP-5761. -/
def op5761 : IndependentOfZFC PartialMatchStoneCechOmegaOneHasWeightAtMostC :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff5761.symm

/-- The cardinal criterion for TBE-OP-5784. -/
theorem iff5784 : PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    TychonoffCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5784. -/
def op5784 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5784.symm

/-- The cardinal criterion for TBE-OP-5785. -/
theorem iff5785 : PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5785. -/
def op5785 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5785.symm

end TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells

end

end _Consolidated_005

-- Source: OcaBridges.lean
section _Consolidated_006

/-!
# Bridges between the formulations of the Open Coloring Axiom

The library states Todorčević's Open Coloring Axiom in several ways:

* `SetTheory.OCA`: separable metric spaces, open symmetric `K₀`, distinct pairs;
* `OcaTrivial.OCAT`: separable metrizable spaces, open symmetric irreflexive `G`;
* `Opit2Ch18To37.OpenColoringAxiom` and `PearlTopologyProceedings2.OpenColoringAxiom`: the same
  statement as `OCAT`, written out twice (they are definitionally equal to `OCAT`, so
  `Iff.rfl` identifies them);
* `PorterWoodsMonkSetTheory.OCATodorcevicProp`: second countable metrizable spaces, open
  symmetric `K`, distinct pairs.

All of them are equivalent to `SetTheory.OCA`, hence (`SetTheory.ocaBaire_iff_oca`) to the axiom
for subsets of Baire space, `SetTheory.OCABaire`.

## Main results

* `SetTheory.oca_iff_ocat`, `SetTheory.oca_iff_ocaTodorcevicProp`: the equivalences.
* `SetTheory.ocaT_of_ocaBaire` and the further `*_of_ocaBaire` and `ocaBaire_of_*`
  implications.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

open TopologicalSpace

/-- `OCA` for separable metric spaces implies `OCAT`. -/
theorem ocat_of_oca (h : OCA) : OpenProblems.Solutions.OcaTrivial.OCAT := by
  intro X _ hsep hmet G hG hsymm hirr
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  rcases h X G hG hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · refine Or.inl ⟨C, Set.iUnion_eq_univ_iff.mpr (fun x => ?_), fun n x hx y hy => ?_⟩
    · exact Set.mem_iUnion.mp (hC ▸ Set.mem_univ x)
    · by_cases hxy : x = y
      · exact hxy ▸ hirr x
      · exact hChom n x hx y hy hxy

/-- `OCAT` implies `OCA` for separable metric spaces. -/
theorem oca_of_ocat (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCA := by
  intro X _ _ K₀ hK₀ hsymm
  let G : Set (X × X) := K₀ ∩ {p | p.1 ≠ p.2}
  have hG : IsOpen G := hK₀.inter (isOpen_ne_fun continuous_fst continuous_snd)
  have hGsymm : ∀ x y, (x, y) ∈ G → (y, x) ∈ G := fun x y hxy =>
    ⟨hsymm x y hxy.1, fun e => hxy.2 e.symm⟩
  rcases h X inferInstance inferInstance G hG hGsymm (fun x hx => hx.2 rfl) with
    ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · refine Or.inr ⟨C, hC, fun n x hx y hy hxy hK => hChom n x hx y hy ⟨hK, hxy⟩⟩
  · exact Or.inl ⟨H, hH, fun x hx y hy hxy => (hHhom x hx y hy hxy).1⟩

/-- The formulation of `OCA` for separable metric spaces agrees with `OCAT`. -/
theorem oca_iff_ocat : OCA ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  ⟨ocat_of_oca, oca_of_ocat⟩

/-- The two copies of `OpenColoringAxiom` in the library are `OCAT` written out again. -/
theorem opit2OpenColoringAxiom_iff_ocat :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- See `opit2OpenColoringAxiom_iff_ocat`. -/
theorem pearlOpenColoringAxiom_iff_ocat :
    OpenProblems.PearlTopologyProceedings2.OpenColoringAxiom ↔
      OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- `OCA` for separable metric spaces implies Todorčević's formulation on second countable
metrizable spaces. -/
theorem ocaTodorcevicProp_of_oca (h : OCA) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp := by
  intro X _ hsc hmet K hK hsymm
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : SeparableSpace X := inferInstance
  rcases h X K hK hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · exact Or.inl ⟨C, hC, hChom⟩

/-- Todorčević's formulation on second countable metrizable spaces implies `OCA`. -/
theorem oca_of_ocaTodorcevicProp (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) :
    OCA := by
  intro X _ _ K₀ hK₀ hsymm
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  rcases h X inferInstance inferInstance K₀ hK₀ hsymm with ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · exact Or.inr ⟨C, hC, hChom⟩
  · exact Or.inl ⟨H, hH, hHhom⟩

/-- `OCA` for separable metric spaces agrees with `OCATodorcevicProp`. -/
theorem oca_iff_ocaTodorcevicProp :
    OCA ↔ OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ⟨ocaTodorcevicProp_of_oca, oca_of_ocaTodorcevicProp⟩

/-- The axiom for subsets of Baire space implies `OCAT`. -/
theorem ocaT_of_ocaBaire (h : OCABaire) : OpenProblems.Solutions.OcaTrivial.OCAT :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OpenColoringAxiom`. -/
theorem openColoringAxiom_of_ocaBaire (h : OCABaire) :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OCATodorcevicProp`. -/
theorem ocaTodorcevicProp_of_ocaBaire (h : OCABaire) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ocaTodorcevicProp_of_oca (oca_of_ocaBaire h)

/-- `OCAT` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaT (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocat h)

/-- `OCATodorcevicProp` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaTodorcevicProp
    (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocaTodorcevicProp h)

end TopologyByExample.SetTheory

end

end _Consolidated_006

-- Source: SequentiallyDiscreteAnticompact.lean
section _Consolidated_007

/-!
# Sequentially discrete spaces whose compact subsets are finite

A sequentially discrete space is `T₁`. If it is moreover countable, hereditarily Lindelöf,
scattered, radial, linearly ordered, perfectly normal or submetrizable, all its compact subsets
are finite, that is, the space is anticompact. An anticompact space is coherent and
well-filtered, and an anticompact `T₁` space is KC and has KC square. This answers the following
questions of the catalogue negatively, with no set-theoretic hypothesis.

* Countable spaces: TBE-OP-7450 (not anticompact), 7091 (not KC), 7306 (not KC square),
  7060 (not coherent), 7335 (not well-filtered).
* Hereditarily Lindelöf spaces: TBE-OP-8207 (not anticompact), 8467 (not KC), 8442 (not KC
  square), 8191 (not coherent), 8166 (not well-filtered).
* Scattered spaces: TBE-OP-8490 (not anticompact), 8270 (not KC), 8484 (not KC square),
  7875 (not coherent).
* Radial spaces: TBE-OP-8459 (not anticompact), 8454 (not KC), 8662 (not KC square),
  8365 (not coherent), 8333 (not well-filtered).
* Linearly ordered spaces: TBE-OP-8815 (not anticompact).
* Perfectly normal spaces: TBE-OP-9430 (not anticompact).
* Submetrizable spaces: TBE-OP-10116 (not anticompact).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact

open FrontierMined

/-! ### Countable spaces -/

/-- TBE-OP-7450. A countable sequentially discrete space is anticompact. -/
theorem disproved7450 : ¬ Curated100Frontier7450 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_countable

/-- TBE-OP-7091. A countable sequentially discrete space is KC. -/
theorem disproved7091 : ¬ Curated100Frontier7091 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-7306. A countable sequentially discrete space has KC square. -/
theorem disproved7306 : ¬ Curated100Frontier7306 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7060. A countable sequentially discrete space is coherent. -/
theorem disproved7060 : ¬ Curated100Frontier7060 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-7335. A countable sequentially discrete space is well-filtered. -/
theorem disproved7335 : ¬ Curated100Frontier7335 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Hereditarily Lindelöf spaces -/

/-- TBE-OP-8207. A hereditarily Lindelöf sequentially discrete space is anticompact. -/
theorem disproved8207 : ¬ Curated100Frontier8207 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace

/-- TBE-OP-8467. A hereditarily Lindelöf sequentially discrete space is KC. -/
theorem disproved8467 : ¬ Curated100Frontier8467 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8442. A hereditarily Lindelöf sequentially discrete space has KC square. -/
theorem disproved8442 : ¬ Curated100Frontier8442 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8191. A hereditarily Lindelöf sequentially discrete space is coherent. -/
theorem disproved8191 : ¬ Curated100Frontier8191 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8166. A hereditarily Lindelöf sequentially discrete space is well-filtered. -/
theorem disproved8166 : ¬ Curated100Frontier8166 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Scattered spaces -/

/-- TBE-OP-8490. A scattered sequentially discrete space is anticompact. -/
theorem disproved8490 : ¬ Curated100Frontier8490 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

/-- TBE-OP-8270. A scattered sequentially discrete space is KC. -/
theorem disproved8270 : ¬ Curated100Frontier8270 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8484. A scattered sequentially discrete space has KC square. -/
theorem disproved8484 : ¬ Curated100Frontier8484 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7875. A scattered sequentially discrete space is coherent. -/
theorem disproved7875 : ¬ Curated100Frontier7875 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-! ### Radial spaces -/

/-- TBE-OP-8459. A radial sequentially discrete space is anticompact. -/
theorem disproved8459 : ¬ Curated100Frontier8459 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace

/-- TBE-OP-8454. A radial sequentially discrete space is KC. -/
theorem disproved8454 : ¬ Curated100Frontier8454 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8662. A radial sequentially discrete space has KC square. -/
theorem disproved8662 : ¬ Curated100Frontier8662 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8365. A radial sequentially discrete space is coherent. -/
theorem disproved8365 : ¬ Curated100Frontier8365 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8333. A radial sequentially discrete space is well-filtered. -/
theorem disproved8333 : ¬ Curated100Frontier8333 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Linearly ordered, perfectly normal and submetrizable spaces -/

/-- TBE-OP-8815. A sequentially discrete linearly ordered space is anticompact. -/
theorem disproved8815 : ¬ Curated100Frontier8815 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_orderTopology

/-- TBE-OP-9430. A perfectly normal sequentially discrete space is anticompact. -/
theorem disproved9430 : ¬ Curated100Frontier9430 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-10116. A submetrizable sequentially discrete space is anticompact. -/
theorem disproved10116 : ¬ Curated100Frontier10116 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact

end

end _Consolidated_007

-- Source: TbeOp0659.lean
section _Consolidated_008

/-!
# A Fort space that is not a closed continuous image of a topological group

An uncountable discrete space with its point at infinity answers all three cases of
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, Open Problem 5.3.6
(p. 316), in the negative (TBE-OP-0659, TBE-OP-1128 and TBE-OP-1933).

Choose a lift of each isolated point. Closedness forces the lifts to admit a finite colouring
for each identity neighbourhood in which same-coloured lifts are close on both sides.
Applying Ramsey's theorem to the colourings associated to individual fibres gives a product
of three factors that would have to lie in two different fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0659

open Set Filter Function Topology _root_.OnePoint ArhangelskiiTkachenkoGroups1

variable {D : Type*} [TopologicalSpace D] [DiscreteTopology D]

/-- A relation containing a neighbourhood of each diagonal point admits finitely many
centres among the lifts. Each lift is related to one such centre in both directions. -/
private theorem finite_centres {X : Type*} [TopologicalSpace X] {f : X → OnePoint D}
    (hf : Continuous f) (hc : IsClosedMap f) {s : D → X} (hs : ∀ i, f (s i) = ↑i)
    (R : X → X → Prop) (hR : ∀ g, {p : X × X | R p.1 p.2} ∈ 𝓝 (g, g)) :
    ∃ t : Set D, t.Finite ∧ ∀ i, ∃ j : t, R (s i) (s j) ∧ R (s j) (s i) := by
  let apart (i j : D) := ¬(R (s i) (s j) ∧ R (s j) (s i))
  obtain ⟨t, ht⟩ := zorn_subset {t : Set D | t.Pairwise apart} fun c hcs hchain ↦
    ⟨⋃₀ c, (pairwise_sUnion hchain.directedOn).2 (fun _ hu ↦ hcs hu),
      fun _ hu ↦ subset_sUnion_of_mem hu⟩
  have hpair : t.Pairwise apart := ht.1
  refine ⟨t, ?_, ?_⟩
  · -- A neighbourhood of any point meets at most one of these lifts. Even their
    -- closure cannot meet the fibre over infinity.
    have hinfty : ∞ ∉ f '' closure (s '' t) := by
      rintro ⟨g, hg, hfg⟩
      obtain ⟨U, ho, hU, hsq⟩ := exists_nhds_square (hR g)
      obtain ⟨_, hiU, i, hi, rfl⟩ := mem_closure_iff.1 hg U ho hU
      have hne : g ∈ f ⁻¹' ({(i : OnePoint D)}ᶜ) := by
        simpa only [mem_preimage, mem_compl_iff, mem_singleton_iff, hfg] using
          (OnePoint.coe_ne_infty i).symm
      obtain ⟨_, ⟨hjU, hjf⟩, j, hj, rfl⟩ := mem_closure_iff.1 hg _
        (ho.inter (isClosed_singleton.isOpen_compl.preimage hf)) ⟨hU, hne⟩
      have hij : i = j := by
        by_contra hij
        exact hpair hi hj hij ⟨hsq (a := (s i, s j)) ⟨hiU, hjU⟩,
          hsq (a := (s j, s i)) ⟨hjU, hiU⟩⟩
      exact hjf (show f (s j) = ↑i from hij ▸ hs i)
    have hfin := (hc _ isClosed_closure).isOpen_compl.mem_nhds hinfty
    rw [FortSpaces.nhds_infty_eq_cofinite, mem_sup, mem_map, mem_cofinite] at hfin
    exact hfin.1.subset fun i hi ↦ fun h ↦
      h ⟨s i, subset_closure (mem_image_of_mem s hi), hs i⟩
  · intro i
    by_contra! h
    have hi : i ∈ t := ht.mem_of_prop_insert (hpair.insert fun j hj _ ↦
      ⟨fun h' ↦ h ⟨j, hj⟩ h'.1 h'.2, fun h' ↦ h ⟨j, hj⟩ h'.2 h'.1⟩)
    have hii : R (s i) (s i) := mem_of_mem_nhds (hR (s i))
    exact h ⟨i, hi⟩ hii hii

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The lifts are totally bounded for both group uniformities simultaneously. -/
private theorem finite_colouring {f : G → OnePoint D} (hf : Continuous f) (hc : IsClosedMap f)
    {s : D → G} (hs : ∀ i, f (s i) = ↑i) {V : Set G} (hV : V ∈ 𝓝 1) :
    ∃ (n : ℕ) (c : D → Fin n), ∀ i j, c i = c j →
      (s i)⁻¹ * s j ∈ V ∧ s i * (s j)⁻¹ ∈ V := by
  obtain ⟨W, hW, hmul⟩ := exists_nhds_one_split hV
  let R (x y : G) := x⁻¹ * y ∈ W ∧ x * y⁻¹ ∈ W
  have hR (g : G) : {p : G × G | R p.1 p.2} ∈ 𝓝 (g, g) := by
    exact inter_mem ((continuousAt_fst.inv.mul continuousAt_snd).preimage_mem_nhds (by simpa))
      ((continuousAt_fst.mul continuousAt_snd.inv).preimage_mem_nhds (by simpa))
  obtain ⟨t, ht, hcover⟩ := finite_centres hf hc hs R hR
  choose k hk using hcover
  let := ht.fintype
  refine ⟨_, fun i ↦ Fintype.equivFin t (k i), ?_⟩
  intro i j hij
  have he : k i = k j := (Fintype.equivFin t).injective hij
  have hi := (hk i).1
  rw [he] at hi
  have hj := (hk j).2
  exact ⟨by simpa only [mul_assoc, mul_inv_cancel_left] using hmul _ hi.1 _ hj.1,
    by simpa only [mul_assoc, inv_mul_cancel_left] using hmul _ hi.2 _ hj.2⟩

/-- If each point colours all the others with its own finite palette, there is a triangle
such that each of two vertices gives the same colour to the other two. -/
private theorem exists_triangle {ι : Type*} [Uncountable ι] {n : ι → ℕ}
    (c : ∀ i, ι → Fin (n i)) :
    ∃ a k b, a ≠ b ∧ c a k = c a b ∧ c b a = c b k := by
  obtain ⟨m, hm⟩ : ∃ m, {i | n i = m}.Infinite := by
    by_contra! h
    exact (not_countable_univ (α := ι)) ((countable_iUnion fun m ↦ (h m).countable).mono
      fun i _ ↦ mem_iUnion.2 ⟨n i, rfl⟩)
  let u := hm.natEmbedding _
  let e (p : ℕ) := (u p).val
  let d (p q : ℕ) : Fin m := Fin.cast (u p).property (c (e p) (e q))
  obtain ⟨φ, _, hφ, h⟩ := TbeOp3455.exists_strictMono_const fun p q ↦ (d p q, d q p)
  refine ⟨e (φ 0), e (φ 1), e (φ 2), ?_, ?_, ?_⟩
  · exact fun he ↦ (by decide : (0 : ℕ) ≠ 2) (hφ.injective (u.injective (Subtype.ext he)))
  · exact Fin.ext (congrArg (fun x ↦ x.1.val)
      ((h 0 1 (by decide)).trans (h 0 2 (by decide)).symm))
  · exact Fin.ext (congrArg (fun x ↦ x.2.val)
      ((h 0 2 (by decide)).trans (h 1 2 (by decide)).symm))

/-- No topological group maps continuously, closedly and surjectively onto the one-point
compactification of an uncountable discrete space. -/
theorem not_surjective_to_fort [Uncountable D] {f : G → OnePoint D} (hf : Continuous f)
    (hc : IsClosedMap f) : ¬Surjective f := by
  intro hsurj
  choose s hs using fun i : D ↦ hsurj (i : OnePoint D)
  have colours (i : D) : ∃ (m : ℕ) (c : D → Fin m), ∀ j k, c j = c k →
      f (s i * ((s j)⁻¹ * s k)) = ↑i ∧ f (s j * (s k)⁻¹ * s i) = ↑i := by
    have ho := (FortSpaces.isOpen_singleton_coe i).preimage hf
    have hV := (ho.preimage (continuous_const.mul continuous_id : Continuous (s i * ·))).inter
      (ho.preimage (continuous_id.mul continuous_const : Continuous (· * s i)))
    obtain ⟨m, c, h⟩ := finite_colouring hf hc hs (hV.mem_nhds (x := 1) (by simp [hs]))
    exact ⟨m, c, fun j k hjk ↦ ⟨(h j k hjk).1.1, (h j k hjk).2.2⟩⟩
  choose n c h using colours
  obtain ⟨a, k, b, hab, ha, hb⟩ := exists_triangle c
  have ha' := (h a k b ha).1
  have hb' := (h b a k hb).2
  rw [mul_assoc] at hb'
  exact hab (OnePoint.coe_injective (ha'.symm.trans hb'))

/-- The one-point compactification of the discrete reals refutes the Tychonoff case of
Open Problem 5.3.6 (TBE-OP-0659). -/
theorem not_at536TychonoffClosedImageOfGroup : ¬At536TychonoffClosedImageOfGroup := by
  intro h
  have : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  obtain ⟨G, g, t, f, hg, _, hf, hc, hs⟩ :=
    h (OnePoint (WithDiscreteTopology ℝ)) inferInstance inferInstance
  exact not_surjective_to_fort hf hc hs

/-- The same Fort space refutes the regular case of Open Problem 5.3.6 (TBE-OP-1128). -/
theorem not_at536RegularClosedImageOfGroup : ¬At536RegularClosedImageOfGroup := by
  intro h
  apply not_at536TychonoffClosedImageOfGroup
  intro X t hn hX
  exact h X hn inferInstance inferInstance

/-- The same Fort space refutes the Hausdorff case of Open Problem 5.3.6 (TBE-OP-1933). -/
theorem not_at536HausdorffClosedImageOfGroup : ¬At536HausdorffClosedImageOfGroup := by
  intro h
  apply not_at536RegularClosedImageOfGroup
  intro X t hn hr hX
  exact h X hn inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0659

end

end _Consolidated_008

-- Source: TbeOp0769/Codes.lean
section _Consolidated_009

/-!
# TBE-OP-0769. Inseparable supports and countable ranks

The closed universal relation from TbeOp1286 codes both a proposed Borel
separator and its complement. Evaluating both codes at their interleaving
defeats every separator. Repeatedly prune nodes with no remaining immediate
successor in the tree for the first code. Once pruning stabilizes, the
survival of the root detects an infinite branch.

The diagonal argument is related to the inseparability construction in
D. Marker, *Descriptive Set Theory*, §5, Proposition 5.23.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologyByExample.OpenProblems.Solutions.TbeOp1286
open TopologicalSpace Encodable MeasureTheory

/-- Space carrying both codes. -/
abbrev Base := ℕ → Bool

/-- Index for the pruning stages. -/
abbrev Stage := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- Code stored in the even bits. -/
def evenBits (z : Base) : Base := fun n => z (2 * n)

/-- Code stored in the odd bits. -/
def oddBits (z : Base) : Base := fun n => z (2 * n + 1)

/-- Membership in the projection of the coded closed set. -/
def accepts (c z : Base) : Prop := ∃ w, (c, w, z) ∈ D

/-- Points rejected by the first code but accepted by the second. -/
def left : Set Base := {z | ¬accepts (evenBits z) z ∧ accepts (oddBits z) z}

/-- Points accepted by the first code but rejected by the second. -/
def right : Set Base := {z | accepts (evenBits z) z ∧ ¬accepts (oddBits z) z}

private theorem code_of_borel {C : Set Base} (hc : MeasurableSet C) :
    ∃ c, ∀ z, accepts c z ↔ z ∈ C := by
  have : SeparableSpace Base := inferInstance
  have : IsCompletelyMetrizableSpace Base := inferInstance
  have : PolishSpace Base := inferInstance
  obtain ⟨Y, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hc.analyticSet
  rcases isEmpty_or_nonempty Y with h | h
  · refine ⟨fun _ => false, fun z => iff_of_false ?_ (by simp)⟩
    rintro ⟨w, hw⟩
    exact Bool.false_ne_true (hw 0)
  · obtain ⟨g, hg, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
    exact ⟨code (f ∘ g), fun z => (section_code (hf.comp hg) z).trans (by
      rw [hsurj.range_comp])⟩

/-- A Borel separator would disagree with itself at the combined code. -/
theorem inseparable (C : Set Base) (hc : MeasurableSet C)
    (hs : left ⊆ C) (ht : Disjoint right C) : False := by
  obtain ⟨a, ha⟩ := code_of_borel hc
  obtain ⟨b, hb⟩ := code_of_borel hc.compl
  let z := fun i : ℕ => if i % 2 = 0 then a (i / 2) else b (i / 2)
  have he : evenBits z = a := by
    funext n
    simp [evenBits, z]
  have ho : oddBits z = b := by
    funext n
    simp only [oddBits, z, ite_eq_right (show (2 * n + 1) % 2 ≠ 0 by omega)]
    congr 1
    omega
  by_cases h : z ∈ C
  · apply Set.disjoint_left.mp ht _ h
    exact ⟨he.symm ▸ (ha z).mpr h, ho.symm ▸ fun h' => (hb z).mp h' h⟩
  · apply h
    exact hs ⟨he.symm ▸ fun h' => h ((ha z).mp h'), ho.symm ▸ (hb z).mpr h⟩

/-- The first support is nonempty by inseparability. -/
theorem left_nonempty : left.Nonempty := by
  by_contra h
  exact inseparable ∅ MeasurableSet.empty (fun _ hx => (h ⟨_, hx⟩).elim) (disjoint_empty _)

/-- The second support is nonempty by inseparability. -/
theorem right_nonempty : right.Nonempty := by
  by_contra h
  exact inseparable univ MeasurableSet.univ (subset_univ _)
    (Set.disjoint_left.mpr fun _ hx _ => h ⟨_, hx⟩)

/-- Index of the pair of prefixes to be tested at a node. -/
def test (s : List ℕ) (z : Base) : ℕ := encode (s, pre z s.length)

/-- Points whose first code accepts the finite test at the given node. -/
def nodes (s : List ℕ) : Set Base := {z | evenBits z (test s z) = true}

private theorem nodes_borel (s : List ℕ) : MeasurableSet (nodes s) := by
  have ht : Continuous (test s) := by
    exact (continuous_of_discreteTopology
      (f := fun v : Fin s.length → Bool => encode (s, List.ofFn v))).comp
      (show Continuous fun z : Base => fun i : Fin s.length => z i from by fun_prop)
  have he : nodes s = ⋃ k : ℕ, (test s ⁻¹' {k}) ∩ {z : Base | z (2 * k) = true} := by
    ext z
    simp [nodes, evenBits]
  rw [he]
  exact MeasurableSet.iUnion fun k => ((measurableSet_singleton k).preimage ht.measurable).inter
    ((measurableSet_singleton true).preimage (continuous_apply (2 * k)).measurable)

private theorem pre_succ (w : ℕ → ℕ) (n : ℕ) :
    pre w (n + 1) = (pre w n).concat (w n) :=
  List.ofFn_succ' (fun i : Fin (n + 1) => w i)

private theorem branch_iff (z : Base) (w : ℕ → ℕ) :
    (evenBits z, w, z) ∈ D ↔ ∀ n, z ∈ nodes (pre w n) := by
  simp [D, idx, nodes, test]

/-- Points for which an immediate successor remains. -/
def child (A : List ℕ → Set Base) (s : List ℕ) : Set Base := ⋃ k, A (s.concat k)

/-- Points where the node passes its test and has a successor at each earlier level. -/
def survives (a : Stage) (s : List ℕ) : Set Base :=
  nodes s ∩ ⋂ b : Iio a, child (survives b.val) s
termination_by a
decreasing_by exact b.property

private theorem survives_borel (a : Stage) (s : List ℕ) : MeasurableSet (survives a s) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing s with
  | h a ih =>
    rw [survives]
    exact (nodes_borel s).inter <| MeasurableSet.iInter fun b =>
      MeasurableSet.iUnion fun _ => ih b.val (mem_Iio.mp b.property) _

/-- The event that node s is removed at stage a. -/
def event (s : List ℕ) (a : Stage) : Set Base :=
  survives a s \ child (survives a) s

/-- Removal at a fixed stage is a Borel event. -/
theorem event_borel (s : List ℕ) (a : Stage) : MeasurableSet (event s a) :=
  (survives_borel a s).diff (MeasurableSet.iUnion fun _ => survives_borel a _)

private theorem survives_child {s : List ℕ} {a b : Stage} {z : Base}
    (h : a < b) (hz : z ∈ survives b s) : z ∈ child (survives a) s := by
  rw [survives] at hz
  exact mem_iInter.mp hz.2 ⟨a, mem_Iio.mpr h⟩

/-- For each node the stages of removal are mutually exclusive. -/
theorem event_unique (s : List ℕ) (a b : Stage) (z : Base)
    (ha : z ∈ event s a) (hb : z ∈ event s b) : a = b := by
  rcases lt_trichotomy a b with h | h | h
  · exact (ha.2 (survives_child h hb.1)).elim
  · exact h
  · exact (hb.2 (survives_child h ha.1)).elim

private theorem survives_branch {w : ℕ → ℕ} {z : Base} (hw : (evenBits z, w, z) ∈ D)
    (a : Stage) (n : ℕ) : z ∈ survives a (pre w n) := by
  induction a using (wellFounded_lt (α := Stage)).induction generalizing n with
  | h a ih =>
    rw [survives]
    refine ⟨(branch_iff z w).mp hw n, mem_iInter.mpr fun b => ?_⟩
    exact mem_iUnion.mpr ⟨w n, pre_succ w n ▸ ih b.val (mem_Iio.mp b.property) (n + 1)⟩

private theorem branch_of_stability {z : Base} {a : Stage} (hz : z ∈ (⋃ s, event s a)ᶜ)
    (hroot : z ∈ survives a []) : accepts (evenBits z) z := by
  let A := {s : List ℕ | z ∈ survives a s}
  have step (s : A) : ∃ k, s.val.concat k ∈ A := by
    by_contra h
    have hn : z ∉ child (survives a) s.val := fun hc => h (mem_iUnion.mp hc)
    exact hz (mem_iUnion.mpr ⟨s.val, s.property, hn⟩)
  choose pick hn using step
  let path := Nat.rec (motive := fun _ => A) ⟨[], hroot⟩
    (fun _ s => ⟨s.val.concat (pick s), hn s⟩)
  let w := fun n => pick (path n)
  have hp (n) : pre w n = (path n).val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [pre_succ, ih]
  refine ⟨w, (branch_iff z w).mpr ?_⟩
  intro n
  rw [hp]
  have h : z ∈ survives a (path n).val := (path n).property
  rw [survives] at h
  exact h.1

/-- Wherever no node is removed at stage a, a Borel set separates the two supports.
Use the points where the root has already disappeared. -/
theorem separator (a : Stage) :
    ∃ C : Set Base, MeasurableSet C ∧ left ∩ (⋃ s, event s a)ᶜ ⊆ C ∧ Disjoint right C := by
  refine ⟨(survives a [])ᶜ, (survives_borel a []).compl, ?_, ?_⟩
  · exact fun _ h hroot => h.1.1 (branch_of_stability h.2 hroot)
  · refine Set.disjoint_left.mpr ?_
    rintro z ⟨⟨w, hw⟩, _⟩ hz
    exact hz (survives_branch hw a 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769

end

end _Consolidated_009

-- Source: TbeOp6717.lean
section _Consolidated_010

/-!
# Dyadic compacta, cardinal bounds and fixed points

Every compatible metric on a compact space is complete. This identifies TBE-OP-6717
with TBE-OP-5000, whose answer is equivalent to the failure of CH. The independence
certificates use cardinal arithmetic or cardinal characteristic sentences. The equivalences
with the topological statements hold in the ambient universe.

The Cantor cube of weight ℵ₁ embeds in every nonmetrizable dyadic compactum and
realizes the resulting cardinality bound. For the fixed-point questions, the Tychonoff
cube of weight 2^𝔠 gives a nonseparable witness of cardinality greater than 2^𝔠.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6717

open Cardinal TopologicalSpace FrontierMined Forcing

/-- On dyadic compacta the two metrizability requirements agree. -/
theorem iff_row5000 :
    Curated100Frontier6717 ↔
      CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩
    have : CompactSpace X := hd.out.1
    refine ⟨X, t, this, hb, hd, ?_, hd.out.2.1⟩
    intro hm
    exact hn isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · rintro ⟨X, t, -, hb, hd, hn, -⟩
    exact ⟨X, t, hd, fun _ ↦ hn inferInstance, hb⟩

/-- A dyadic compactum omitting βℕ can fail complete metrizability exactly when CH fails. -/
theorem iff6717 : Curated100Frontier6717 ↔ ¬Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hn, hb⟩ hCH
    have : CompactSpace X := hd.out.1
    refine hb (CompactHausdorff.containsBetaNat_of_dyadic_of_ch hCH fun hm ↦ hn ?_)
    exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    exact ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      fun _ ↦ CantorCubeOmegaOne.not_metrizableSpace inferInstance,
      CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch h⟩

/-- Independence of TBE-OP-6717 via the negation of the CH sentence. -/
def op6717 : IndependentOfZFC Curated100Frontier6717 :=
  chIndependentOfZFC.neg.congr iff6717.symm

private theorem continuum_le_two_pow_aleph_one : continuum.{0} ≤ (2 : Cardinal) ^ aleph 1 := by
  rw [← two_power_aleph0]
  exact power_le_power_left (by norm_num) aleph0_lt_aleph_one.le

/-- Every dyadic space of cardinality less than the continuum is first countable. -/
theorem op6836 : ¬Curated100Frontier6836 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn))

/-- The Cantor cube of weight ℵ₁ attains the lower bound for TBE-OP-6843. -/
theorem iff6843 :
    Curated100Frontier6843 ↔ (2 : Cardinal.{0}) ^ aleph 1 = continuum := by
  constructor
  · rintro ⟨X, t, hcard, hd, hn⟩
    exact le_antisymm ((CompactHausdorff.two_pow_aleph_one_le_mk_of_dyadic hn).trans_eq hcard)
      continuum_le_two_pow_aleph_one
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, CantorCubeOmegaOne.mk_space.trans h, this, ?_⟩
    intro hfc
    exact CantorCubeOmegaOne.not_metrizableSpace CompactHausdorff.dyadic_firstCountable_metrizable

/-- Independence of TBE-OP-6843 via the sentence asserting 2^ℵ₁ = 𝔠. -/
def op6843 : IndependentOfZFC Curated100Frontier6843 :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff6843.symm

/-- For dyadic compacta first countability is equivalent to having a σ-locally finite base. -/
theorem iff6997_row5004 :
    Curated100Frontier6997 ↔
      CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩
    have hc : CompactSpace X := hd.out.1
    have ht : T2Space X := hd.out.2.1
    refine ⟨X, t, hc, hd, ?_, hs, ht⟩
    intro hfc
    exact hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp
      CompactHausdorff.dyadic_firstCountable_metrizable)
  · rintro ⟨X, t, hc, hd, hn, hs, ht⟩
    refine ⟨X, t, hd, hs, ?_⟩
    intro hb
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact hn inferInstance

/-- The sequential compactness question is determined by the splitting number. -/
theorem iff6997 : Curated100Frontier6997 ↔ ¬CardinalCharacteristics.splittingNumber = aleph 1 := by
  constructor
  · rintro ⟨X, t, hd, hs, hn⟩ he
    refine CompactHausdorff.not_seqCompactSpace_of_dyadic_of_splittingNumber_eq he
      (fun hm ↦ hn (metrizableSpace_iff_sigmaLocallyFiniteBase.mp hm)) hs
  · intro h
    have := CantorCubeOmegaOne.dyadicSpace
    refine ⟨CantorCubeOmegaOne.Space, inferInstance, this,
      CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one h, fun hb ↦ ?_⟩
    have := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hb
    exact CantorCubeOmegaOne.not_metrizableSpace inferInstance

/-- Independence of TBE-OP-6997 via the negation of the sentence asserting 𝔰 = ℵ₁. -/
def op6997 : IndependentOfZFC Curated100Frontier6997 :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff6997.symm

/-- A dyadic compactum of size below the continuum must be sequentially compact. -/
theorem op7607 : ¬Curated100Frontier7607 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  exact hlt.not_ge (continuum_le_two_pow_aleph_one.trans
    (CompactHausdorff.two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hn))

/-- A nonempty dense-in-itself subset forces a compact Hausdorff space to have size at least 𝔠. -/
theorem op8973 : ¬Curated100Frontier8973 := by
  rintro ⟨X, t, hlt, hd, hn⟩
  have : CompactSpace X := hd.out.1
  have : T2Space X := hd.out.2.1
  apply hn
  refine ⟨fun S hS ↦ ?_⟩
  by_contra hne
  exact hlt.not_ge (CardinalFunctions.PerfectCardinality.continuum_le_cardinal
    ⟨closure S, hS.perfect_closure, (Set.ne_empty_iff_nonempty.mp hne).closure⟩)

/-- The Tychonoff cube of weight 2^𝔠 has the fixed-point property and more than 2^𝔠 points. -/
theorem op9023 : Curated100Frontier9023 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  change ¬ #(Set ℝ → unitInterval) ≤ 2 ^ continuum
  rw [mk_arrow, lift_id, lift_id, mk_set, mk_real, mk_unitInterval]
  have h : 2 ≤ continuum.{0} := mk_bool.ge.trans (mk_le_aleph0.trans aleph0_lt_continuum.le)
  exact not_le_of_gt ((cantor _).trans_le (power_le_power_right h))

/-- The same cube is nonseparable because its weight exceeds the continuum. -/
theorem op10669 : Curated100Frontier10669 := by
  refine ⟨TychonoffCubeTwoToC.Space, inferInstance, TychonoffCubeTwoToC.dyadicSpace,
    fixedPoint_cube _, ?_⟩
  intro hsep
  exact TychonoffCubeTwoToC.not_weightAtMostContinuum
    CompactHausdorff.separable_regular_weightAtMostContinuum

end TopologyByExample.OpenProblems.Solutions.TbeOp6717

end

end _Consolidated_010

-- Source: TsabanDSpace.lean
section _Consolidated_011

/-!
# Tsaban (2026): consistent negative resolution of the D-space problem under CH

This file formalizes Theorem 1.1 and its main covering-property consequences from
Boaz Tsaban, *A consistent solution of the D-space Problem* (arXiv:2609.08039, September 2026):

Assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), there exists a zero-dimensional (hence regular,
`T₁`, `T₂`, `T₃.₅`), hereditarily Lindelöf (hence Lindelöf, paracompact, subparacompact)
topological space `X` that is not a D-space.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this
gives consistent negative answers under CH to:

* `TBE-OP-0012` (`VanDouwenLindelofDSpace`): van Douwen's Lindelöf D-space problem.
* `TBE-OP-0152` (`EisworthHereditarilyLindelofIsDSpace`): hereditarily Lindelöf D-space problem.
* `TBE-OP-0269` (`GruenhageParacompactDSpace`): paracompact Hausdorff D-space problem.
* `TBE-OP-0978` (`GruenhageSubparacompactDSpace`): regular subparacompact D-space problem.

The construction and its properties live in the library module
`TopologyByExample.Spaces.TsabanDSpace` (the space `TopologyByExample.TsabanSpace`); this file
applies them to the catalogue statements.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TsabanDSpace

open SetTheoreticFlagship Opit2Ch01To17 Forcing

/-- Under CH, `VanDouwenLindelofDSpace` (`TBE-OP-0012`) fails. -/
theorem not_vanDouwen_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenLindelofDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance inferInstance)

/-- Under CH, `EisworthHereditarilyLindelofIsDSpace` (`TBE-OP-0152`) fails. -/
theorem not_eisworth_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthHereditarilyLindelofIsDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance hHL)

/-- Under CH, `GruenhageParacompactDSpace` (`TBE-OP-0269`) fails. -/
theorem not_gruenhageParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageParacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have : ParacompactSpace X := ParacompactSpace.of_regularSpace_of_lindelofSpace
  intro h
  exact hnotD (h X inferInstance this)

/-- Under CH, `GruenhageSubparacompactDSpace` (`TBE-OP-0978`) fails. -/
theorem not_gruenhageSubparacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageSubparacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have hSub : IsSubparacompact X :=
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace X
  intro h
  exact hnotD (h X inferInstance inferInstance hSub)

/-- Certified consistency of CH (`𝔠 = ℵ₁`), witnessing that each of the four D-space statements
above is refutable under a hypothesis consistent with ZFC. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TsabanDSpace

end

end _Consolidated_011
