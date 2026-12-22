/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.ConnectedLongPlankCorkscrew
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.Wallace.FullTopologyMain
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
import TopologyByExample.Theorems.SparseTwin054
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer052`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ExploitAudit/CuratedCompactUniformUltrafilter.lean
section _Consolidated_001

/-!
# Curated frontier rows witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ

Each row below asks for a space with three listed properties; the space
`TopologyByExample.CompactUniformUltrafilterOmegaOne` has them, by its recorded properties and the
library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10007Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X]
    [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
theorem derive10007Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10007Rule2 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10007Rule3 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
theorem derive10007Rule4 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
theorem derive10007 (X : Type) [t : TopologicalSpace X] (h0 : ¬(BaireSpace X)) (h1 :
    TopologyByExample.BiconnectedSpace X) (h2 : LocallyConnectedSpace X) (h3 :
    ¬(TopologicalSpace.SeparableSpace X)) (h4 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h5 : PreirreducibleSpace X := (@derive10007Rule1 X t h4 h2 h1)
  have h6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h0 (@derive10007Rule4 X
      t hx))
  have h7 : ¬(DiscreteTopology X) := (fun hx ↦ h6 (@derive10007Rule3 X t hx))
  have h8 : ¬(Subsingleton X) := (fun hx ↦ h7 (@derive10007Rule2 X t hx))
  have h9 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h8 (@derive10007Rule0 X t h5 h4 hx))
  exact ⟨h1, h3, h9⟩

/-- TBE-OP-10007: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10007 : Curated100Frontier10007 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10007 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩

theorem derive10200Rule0 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace
    X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
theorem derive10200Rule1 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X]
    [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
theorem derive10200Rule2 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10200Rule3 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10200Rule4 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
theorem derive10200Rule5 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
theorem derive10200 (X : Type) [t : TopologicalSpace X] (h0 : ¬(BaireSpace X)) (h1 :
    TopologyByExample.BiconnectedSpace X) (h2 : LocallyConnectedSpace X) (h3 :
    ¬(TopologicalSpace.SeparableSpace X)) (h4 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h5 : TopologyByExample.CountableDenseHomogeneousSpace X := (@derive10200Rule0 X t h3)
  have h6 : PreirreducibleSpace X := (@derive10200Rule2 X t h4 h2 h1)
  have h7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h0 (@derive10200Rule5 X
      t hx))
  have h8 : ¬(DiscreteTopology X) := (fun hx ↦ h7 (@derive10200Rule4 X t hx))
  have h9 : ¬(Subsingleton X) := (fun hx ↦ h8 (@derive10200Rule3 X t hx))
  have h10 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h9 (@derive10200Rule1 X t h6 h4 hx))
  exact ⟨h1, h5, h10⟩

/-- TBE-OP-10200: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10200 : Curated100Frontier10200 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10200 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩


theorem derive10414 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : ¬(TopologyByExample.HasCountableDispersionSet X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨h0, h1⟩

/-- TBE-OP-10414: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10414 : Curated100Frontier10414 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10414 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet⟩

theorem derive9183Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
theorem derive9183Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9183 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : LocallyConnectedSpace X) (h2 : ¬(TopologicalSpace.SeparableSpace X)) (h3 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (ExtremallyDisconnected X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) := by
  have h4 : PreirreducibleSpace X := (@derive9183Rule1 X t h3 h1 h0)
  have h5 : ExtremallyDisconnected X := (@derive9183Rule0 X t h4)
  exact ⟨h0, h5, h2⟩

/-- TBE-OP-9183: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op9183 : Curated100Frontier9183 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive9183 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter

end

end _Consolidated_001

-- Source: FewerThanContinuumDisconnected.lean
section _Consolidated_002

/-!
# Small functionally Hausdorff spaces are totally separated: nine catalogue rows

A functionally Hausdorff space with fewer than continuum many points is totally separated, hence
totally disconnected and totally path disconnected, and a Hausdorff space with fewer than
continuum many points is totally path disconnected. This refutes

* TBE-OP-8620, TBE-OP-8949, TBE-OP-8473 (fewer than continuum many points, functionally
  Hausdorff, not totally separated / totally disconnected / totally path disconnected);
* TBE-OP-9185, TBE-OP-8670 (countable, functionally Hausdorff, not totally separated / totally
  disconnected);
* TBE-OP-9607, TBE-OP-10074, TBE-OP-9233 (fewer than continuum many points, submetrizable, not
  totally separated / totally disconnected / totally path disconnected);
* TBE-OP-8680 (fewer than continuum many points, Urysohn, not totally path disconnected).

The arguments are standard counting arguments; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8620 fails: a functionally Hausdorff space with fewer than continuum many points is
totally separated. -/
theorem disproved8620 : ¬ Curated100Frontier8620 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-8949 fails: a functionally Hausdorff space with fewer than continuum many points is
totally disconnected. -/
theorem disproved8949 : ¬ Curated100Frontier8949 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8473 fails: a functionally Hausdorff space with fewer than continuum many points is
totally path disconnected. -/
theorem disproved8473 : ¬ Curated100Frontier8473 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8670 fails: a countable functionally Hausdorff space is totally disconnected. -/
theorem disproved8670 : ¬ Curated100Frontier8670 := by
  rintro ⟨X, _, _, _, hn⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  exact hn inferInstance

/-- TBE-OP-9185 fails: a countable functionally Hausdorff space is totally separated. -/
theorem disproved9185 : ¬ Curated100Frontier9185 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn totallySeparatedSpace_of_countable

/-- TBE-OP-9607 fails: a submetrizable space with fewer than continuum many points is totally
separated. -/
theorem disproved9607 : ¬ Curated100Frontier9607 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-10074 fails: a submetrizable space with fewer than continuum many points is totally
disconnected. -/
theorem disproved10074 : ¬ Curated100Frontier10074 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-9233 fails: a submetrizable space with fewer than continuum many points is totally
path disconnected. -/
theorem disproved9233 : ¬ Curated100Frontier9233 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8680 fails: a Urysohn space with fewer than continuum many points is totally path
disconnected. -/
theorem disproved8680 : ¬ Curated100Frontier8680 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_mk_lt_continuum hlt)

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected

end

end _Consolidated_002

-- Source: GenericPoints.lean
section _Consolidated_003

/-!
# Adjoining generic points to obtain arc-connected spaces

Adjoin to B a set G of points belonging to every nonempty open set.
The old space is closed. When G is a singleton and B is totally disconnected
we get a dispersion point. When G has size continuum every nonempty open
set is arc-connected. Indeed, inject the interior of an interval into G,
avoiding the two prescribed endpoints. A proper closed set can only meet
the resulting arc at the endpoints.

This construction preserves the P-space property. The closed copy of B
supplies obstructions to radiality, countable tightness and local compactness.
A large discrete B supplies obstructions to small weight and limit point
compactness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.GenericPoints

open FrontierMined

private inductive X (B G : Type)
  | base (b : B)
  | generic (g : G)

open X

variable {B G : Type} [TopologicalSpace B]

private instance : TopologicalSpace (X B G) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (U.Nonempty → ∀ g, generic g ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter U V h k :=
    ⟨h.1.inter k.1, fun ⟨x, hx, hy⟩ g ↦ ⟨h.2 ⟨x, hx⟩ g, k.2 ⟨x, hy⟩ g⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, U, hu, hx⟩ g
      exact mem_sUnion.mpr ⟨_, hu, (hs U hu).2 ⟨x, hx⟩ g⟩

private def extend (G : Type) (U : Set B) : Set (X B G) :=
  {x | match x with
    | base b => b ∈ U
    | generic _ => True}

private theorem extend_open (G : Type) {U : Set B} (h : IsOpen U) : IsOpen (extend G U) :=
  ⟨h, fun _ _ ↦ trivial⟩

private theorem closed_base : IsClosedEmbedding (base : B → X B G) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ h ↦ h.1
  · exact fun _ _ e ↦ base.inj e
  · intro U h
    have he : (base '' U : Set (X B G))ᶜ = extend G Uᶜ := by
      ext x
      cases x <;> simp [extend]
    rw [← isOpen_compl_iff, he]
    exact extend_open _ h.isOpen_compl

private instance [PSpace B] : PSpace (X B G) where
  isOpen_of_isGδ U h := by
    refine ⟨isOpen_of_isGδ (h.preimage closed_base.continuous), ?_⟩
    obtain ⟨u, hu, rfl⟩ := h.eq_iInter_nat
    rintro ⟨x, hx⟩ g
    exact mem_iInter.mpr fun i ↦ (hu i).2 ⟨x, mem_iInter.mp hx i⟩ g

private instance [DiscreteTopology B] : AlexandrovDiscrete (X B G) where
  isOpen_sInter S hs := by
    refine ⟨isOpen_discrete _, ?_⟩
    rintro ⟨x, hx⟩ g
    exact mem_sInter.mpr fun U hu ↦ (hs _ hu).2 ⟨x, mem_sInter.mp hx U hu⟩ g

private instance [Nonempty G] : PreirreducibleSpace (X B G) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨g⟩ := ‹Nonempty G›
    exact ⟨generic g, trivial, hu.2 ⟨x, hx⟩ g, hv.2 ⟨y, hy⟩ g⟩

private instance [TotallyDisconnectedSpace B] : HasDispersionPoint (X B Unit) where
  exists_point := by
    have he : ({generic ()}ᶜ : Set (X B Unit)) = range base := by
      ext x
      cases x <;> simp
    exact ⟨_, he.symm ▸ closed_base.isEmbedding.isTotallyDisconnected_range.mpr inferInstance⟩

private theorem generic_arcs {Y : Type} [TopologicalSpace Y] (f : ℝ → Y)
    (hi : Function.Injective f) (hg : ∀ U : Set Y, IsOpen U → U.Nonempty → ∀ r, f r ∈ U) :
    InjectivelyPathConnectedSpace Y where
  exists_injective_path x y hxy := by
    classical
    have bound (z : Y) : ∃ b : ℝ, ∀ t > b, f t ≠ z := by
      by_cases hz : z ∈ range f
      · obtain ⟨r, rfl⟩ := hz
        exact ⟨r, fun t ht ↦ hi.ne ht.ne'⟩
      exact ⟨0, fun t _ e ↦ hz ⟨t, e⟩⟩
    obtain ⟨a, ha⟩ := bound x
    obtain ⟨b, hb⟩ := bound y
    let r (t : I) := (max a b + 1) + t.val
    have h₁ (t : I) : f (r t) ≠ x := ha _ (by dsimp [r]; linarith [le_max_left a b, t.property.1])
    have h₂ (t : I) : f (r t) ≠ y := hb _ (by dsimp [r]; linarith [le_max_right a b, t.property.1])
    let p (t : I) := if t = 0 then x else if t = 1 then y else f (r t)
    have hp : Continuous p := by
      refine continuous_def.mpr fun U ho ↦ ?_
      rcases U.eq_empty_or_nonempty with rfl | hu
      · simp only [preimage_empty, isOpen_empty]
      rw [← isClosed_compl_iff]
      have hs : (p ⁻¹' U)ᶜ ⊆ {0, 1} := by
        intro t ht
        by_contra hn
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
        exact ht (show p t ∈ U by simpa only [hn.1, ↓reduceIte, hn.2, p] using hg U ho hu (r t))
      exact ((finite_singleton (1 : I)).insert 0 |>.subset hs).isClosed
    refine ⟨⟨⟨p, hp⟩, by simp only [↓reduceIte, p], by simp only [one_ne_zero, ↓reduceIte, p]⟩, ?_⟩
    intro t u e
    change p t = p u at e
    unfold p at e
    split at e <;> split at e
    all_goals grind only

private instance : InjectivelyPathConnectedSpace (X B ℝ) :=
  generic_arcs generic (fun _ _ e ↦ generic.inj e) (fun _ ho ↦ ho.2)

private instance : LocallyInjectivelyPathConnectedSpace (X B ℝ) where
  exists_open x U ho hx := by
    let f (r : ℝ) : U := ⟨generic r, ho.2 ⟨x, hx⟩ r⟩
    refine ⟨U, ho, hx, Subset.rfl, generic_arcs f ?_ ?_⟩
    · exact fun _ _ e ↦ generic.inj (congrArg Subtype.val e)
    · rintro V hv ⟨z, hz⟩ r
      obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
      exact hw.2 ⟨z.val, hz⟩ r

private theorem core_base [h : CoreCompactSpace (X B G)] : CoreCompactSpace B where
  exists_wayBelowOpen U hu x hx := by
    obtain ⟨V, hv, hxv, hvu⟩ := h.exists_wayBelowOpen _ (extend_open G hu) (base x) hx
    refine ⟨base ⁻¹' V, hv.1, hxv, fun _ hy ↦ hvu.1 hy, ?_⟩
    intro S ho hs
    have hc : extend G U ⊆ ⋃₀ (extend G '' S) := by
      rintro (y | g) hy
      · obtain ⟨W, hw, hwy⟩ := mem_sUnion.mp (hs hy)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hwy⟩
      · obtain ⟨W, hw, _⟩ := mem_sUnion.mp (hs hx)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, trivial⟩
    have hopen : ∀ W ∈ extend G '' S, IsOpen W := by
      rintro _ ⟨W, hw, rfl⟩
      exact extend_open _ (ho _ hw)
    obtain ⟨F, hf, hfin, hcov⟩ := hvu.2 _ hopen hc
    let g (W : Set (X B G)) := base ⁻¹' W
    refine ⟨g '' F, ?_, hfin.image _, ?_⟩
    · rintro _ ⟨W, hw, rfl⟩
      obtain ⟨Z, hz, rfl⟩ := hf hw
      exact hz
    · intro y hy
      obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hcov hy)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hyw⟩

private abbrev P := OmegaOneOmegaTwoPSpace
private abbrev A := X P ℝ
private abbrev D := X P Unit
private abbrev Beta := X (Ultrafilter ℕ) ℝ

private instance : PSpace P := OmegaOneOmegaTwoPSpace.pSpace
private instance : TotallyDisconnectedSpace P := OmegaOneOmegaTwoPSpace.totallyDisconnectedSpace

private theorem not_radial : ¬RadialSpace (X P G) := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace
    (CompactHausdorff.radialSpace_of_embedding (closed_base (G := G)).isEmbedding)

private theorem not_discrete : ¬DiscreteTopology P := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace CompactHausdorff.frechetUrysohn_radial

private theorem not_tight : ¬CountablyTightSpace A := by
  intro h
  have ht : CountablyTightSpace P :=
    CompactHausdorff.countablyTightSpace_of_embedding (closed_base (G := ℝ)).isEmbedding
  apply not_discrete
  refine discreteTopology_iff_forall_isClosed.mpr fun S ↦ isClosed_of_closure_subset ?_
  intro x hx
  obtain ⟨C, hc, hcount, hxc⟩ := ht.out S x hx
  rw [(PSpace.isClosed_of_countable hcount).closure_eq] at hxc
  exact hc hxc

private theorem not_seq : ¬SequentialSpace A :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace A := by
  intro h
  have : WeaklyLocallyCompactSpace P := (closed_base (G := ℝ)).weaklyLocallyCompactSpace
  exact not_discrete PSpace.discreteTopology_of_weaklyLocallyCompactSpace

private theorem not_core : ¬CoreCompactSpace A := by
  intro h
  have : CoreCompactSpace P := core_base (G := ℝ)
  exact not_discrete PSpace.discreteTopology_of_coreCompactSpace

private instance : ContainsBetaNat Beta := ⟨⟨_, closed_base.isEmbedding⟩⟩

private structure Large where
  val : Set ℝ

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private abbrev Big := X Large ℝ

private theorem not_weight : ¬WeightAtMostContinuum Big := by
  intro h
  obtain ⟨S, hs, hcard⟩ := h.out
  have aux (b : Large) : ∃ U : S, base b ∈ U.val ∧ U.val ⊆ extend ℝ {b} := by
    obtain ⟨U, hu, hb, he⟩ := hs.exists_subset_of_mem_open
      (show base b ∈ extend ℝ {b} from rfl) (extend_open ℝ (isOpen_discrete _))
    exact ⟨⟨U, hu⟩, hb, he⟩
  choose f hf using aux
  have hi : Function.Injective f := by
    intro a b e
    exact (hf b).2 (show base a ∈ (f b).val by rw [← e]; exact (hf a).1)
  have hl := Cardinal.mk_le_of_injective (hi.comp
    (show Function.Injective Large.mk from fun _ _ e ↦ congrArg Large.val e))
  rw [mk_set, mk_real] at hl
  exact (cantor _).not_ge (hl.trans hcard)

private theorem not_limit : ¬∀ s : Set Big, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hi : Function.Injective (base : Large → Big) := fun _ _ e ↦ base.inj e
  have : Infinite Large := Infinite.of_injective (fun r : ℝ ↦ Large.mk {r})
    (fun _ _ e ↦ singleton_injective (congrArg Large.val e))
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  cases x with
  | base b =>
    obtain ⟨_, ⟨hm, a, rfl⟩, hn⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete ({b} : Set Large))).mem_nhds rfl)
    exact hn (congrArg base (show a = b from hm))
  | generic g =>
    obtain ⟨_, ⟨hm, a, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete (∅ : Set Large))).mem_nhds trivial)
    exact hm

public section

/-- TBE-OP-8839. Arc-connected, contains $βℕ$, extremally disconnected. -/
theorem op8839 : Curated100Frontier8839 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9204. Contains $βℕ$, hyperconnected, locally arc-connected. -/
theorem op9204 : Curated100Frontier9204 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9524. Countable dispersion set, $P$-space, not radial. -/
theorem op9524 : Curated100Frontier9524 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9649. Dispersion point, $P$-space, not radial. -/
theorem op9649 : Curated100Frontier9649 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9833. Arc-connected, extremally disconnected, not weight at most $𝔠$. -/
theorem op9833 : Curated100Frontier9833 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-9969. Biconnected, $P$-space, not radial. -/
theorem op9969 : Curated100Frontier9969 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10100. Hyperconnected, locally arc-connected, not weight at most $𝔠$. -/
theorem op10100 : Curated100Frontier10100 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10553. Arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10553 : Curated100Frontier10553 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10637. Locally arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10637 : Curated100Frontier10637 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10724. Arc-connected, $P$-space, not countably tight. -/
theorem op10724 : Curated100Frontier10724 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10761. Locally arc-connected, $P$-space, not locally compact. -/
theorem op10761 : Curated100Frontier10761 :=
  ⟨A, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_weak inferInstance)⟩

/-- TBE-OP-10791. Locally arc-connected, $P$-space, not countably tight. -/
theorem op10791 : Curated100Frontier10791 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10820. Arc-connected, $P$-space, not sequential. -/
theorem op10820 : Curated100Frontier10820 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10861. Locally arc-connected, $P$-space, not sequential. -/
theorem op10861 : Curated100Frontier10861 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10916. Alexandrov, arc-connected, not limit point compact. -/
theorem op10916 : Curated100Frontier10916 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10918. Alexandrov, arc-connected, not weight at most $𝔠$. -/
theorem op10918 : Curated100Frontier10918 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10932. Arc-connected, $P$-space, not radial. -/
theorem op10932 : Curated100Frontier10932 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10933. Arc-connected, $P$-space, not weakly locally compact. -/
theorem op10933 : Curated100Frontier10933 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-10934. Arc-connected, $P$-space, not weight at most $𝔠$. -/
theorem op10934 : Curated100Frontier10934 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10937. Arc-connected, $P$-space, not limit point compact. -/
theorem op10937 : Curated100Frontier10937 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10962. Contains $βℕ$, extremally disconnected, locally arc-connected. -/
theorem op10962 : Curated100Frontier10962 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-11004. Locally arc-connected, $P$-space, not radial. -/
theorem op11004 : Curated100Frontier11004 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-11005. Locally arc-connected, $P$-space, not weakly locally compact. -/
theorem op11005 : Curated100Frontier11005 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-11042. Locally arc-connected, $P$-space, not core compact. -/
theorem op11042 : Curated100Frontier11042 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_core⟩

end

end TopologyByExample.OpenProblems.Solutions.GenericPoints

end _Consolidated_003

-- Source: PolLight.lean
section _Consolidated_004

/-!
# Functions with finite images on the fibers of a light map

A function on a compact space can separate two prescribed points and take at most
two values on each fiber. First separate on one fiber by a clopen set. Thicken the
set to an open set whose frontier misses that fiber. Multiply its indicator by a
continuous function pulled back from the target and vanishing on the frontier.

The real functions taking finitely many values on each fiber form a subalgebra.
By Stone–Weierstrass they are uniformly dense. Retraction to the interval preserves
finiteness of the images. This also gives the existence assertion of TBE-OP-3323.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolLight

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def finiteOnFibers (f : X → Y) : Subalgebra ℝ C(X, ℝ) where
  carrier := {u | ∀ y, (u '' (f ⁻¹' {y})).Finite}
  zero_mem' y := (finite_singleton 0).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  one_mem' y := (finite_singleton 1).subset <| by rintro _ ⟨x, _, rfl⟩; rfl
  algebraMap_mem' r y := (finite_singleton r).subset <| by
    rintro _ ⟨x, _, rfl⟩
    simp only [ContinuousMap.algebraMap_apply, smul_eq_mul, mul_one, mem_singleton_iff]
  add_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· + ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩
  mul_mem' {u v} hu hv y := by
    refine ((hu y).image2 (· * ·) (hv y)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨u x, mem_image_of_mem u hx, v x, mem_image_of_mem v hx, rfl⟩

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

omit [CompactSpace Y] in
private theorem frontier_misses_fiber (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) {a b : X} (hne : a ≠ b) :
    ∃ U : Set X, a ∈ U ∧ b ∉ U ∧ f a ∉ f '' frontier U := by
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  obtain ⟨F, hF, hx, hb⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero (hd (f a))
    (isClosed_singleton (X := S) (x := x)) (isClosed_singleton.preimage
      (continuous_subtypeVal : Continuous (Subtype.val : S → X)) (t := {b}))
    (disjoint_singleton_left.mpr fun h ↦ hne (mem_singleton_iff.mp h))
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, hU, hFU, hcl⟩ := normal_exists_closure_subset (hc F hF.isClosed)
    (hc _ hF.compl.isClosed).isOpen_compl (disjoint_left.mp hdis)
  refine ⟨U ∩ {b}ᶜ, ⟨hFU (mem_image_of_mem _ (hx (mem_singleton x))), hne⟩,
    fun h ↦ h.2 rfl, ?_⟩
  rintro ⟨z, hz, he⟩
  let t : S := ⟨z, he⟩
  by_cases ht : t ∈ F
  · have hzU : z ∈ U ∩ {b}ᶜ :=
      ⟨hFU (mem_image_of_mem _ ht), fun h ↦ disjoint_left.mp hb ht h⟩
    exact hz.2 ((hU.inter isClosed_singleton.isOpen_compl).interior_eq.symm ▸ hzU)
  · exact hcl (closure_mono inter_subset_left hz.1) ⟨t, ht, rfl⟩

/-- Two specified distinct points can be given values one and zero while every
fiber has image contained in a two-point set including zero. -/
theorem exists_two_values (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y}))
    {a b : X} (hne : a ≠ b) :
    ∃ u : C(X, unitInterval), u a = 1 ∧ u b = 0 ∧
      ∀ y, ∃ t : unitInterval, u '' (f ⁻¹' {y}) ⊆ {0, t} := by
  classical
  obtain ⟨U, ha, hb, hmiss⟩ := frontier_misses_fiber hf hd hne
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ isClosed_frontier) isClosed_singleton (disjoint_singleton_right.mpr hmiss)
  let v (y : Y) : unitInterval := ⟨w y, hw y⟩
  let u (z : X) := if z ∈ U then v (f z) else 0
  have hu : Continuous u := by
    refine Continuous.if ?_ ((w.continuous.subtype_mk _).comp hf) continuous_const
    intro z hz
    exact Subtype.ext (hw₀ (mem_image_of_mem _ hz))
  refine ⟨⟨u, hu⟩, ?_, ?_, fun y ↦ ⟨v y, ?_⟩⟩
  · change u a = 1
    rw [show u a = v (f a) from ite_eq_left ha]
    exact Subtype.ext (hw₁ (mem_singleton _))
  · exact ite_eq_right hb
  · rintro _ ⟨z, hz, rfl⟩
    change u z ∈ ({0, v y} : Set unitInterval)
    have he : f z = y := hz
    simp only [u, he]
    split <;> simp

/-- Continuous real functions with finite image on each fiber are uniformly dense. -/
theorem dense_real (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, ℝ) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  have hsep : (finiteOnFibers f).SeparatesPoints := by
    intro a b hne
    obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
    let g : C(X, ℝ) := ⟨fun x ↦ u x, u.continuous.subtypeVal⟩
    refine ⟨g, ⟨g, ?_, rfl⟩, ?_⟩
    · intro y
      obtain ⟨t, ht⟩ := hu y
      have hfin := ((finite_singleton t).insert (0 : unitInterval)).subset ht
      have hf' := hfin.image (Subtype.val : unitInterval → ℝ)
      rw [image_image] at hf'
      exact hf'
    · change (u a : ℝ) ≠ (u b : ℝ)
      simp only [ha, Icc.coe_one, hb, Icc.coe_zero, ne_eq, one_ne_zero, not_false_eq_true]
  exact fun u ↦ ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints
    (finiteOnFibers f) hsep u

/-- The approximation theorem with values in the unit interval. -/
theorem dense_interval (hf : Continuous f) (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    Dense {u : C(X, unitInterval) | ∀ y, (u '' (f ⁻¹' {y})).Finite} := by
  let r : C(ℝ, unitInterval) := ⟨projIcc 0 1 zero_le_one, continuous_projIcc⟩
  have hs : Function.Surjective (r.comp : C(X, ℝ) → C(X, unitInterval)) := by
    intro u
    refine ⟨⟨fun x ↦ u x, u.continuous.subtypeVal⟩, ?_⟩
    ext x
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one (u x).property)
  apply (hs.denseRange.dense_image r.continuous_postcomp (dense_real hf hd)).mono
  rintro _ ⟨u, hu, rfl⟩ y
  simpa only [image_image, Function.comp_def, ContinuousMap.coe_comp] using (hu y).image r

/-- The existence question TBE-OP-3323, with two points distinguished even when
they belong to the same fiber. -/
theorem proved : Opit1GeneralContinuaAlgCp.PolZeroDimFiberMapNontrivialZeroDimRealFunction := by
  intro X Y _ _ hn _ _ _ _ f hf _ hd
  obtain ⟨a, b, hne⟩ := exists_pair_ne X
  obtain ⟨u, ha, hb, hu⟩ := exists_two_values hf hd hne
  refine ⟨u, u.continuous, ⟨a, b, by simp [ha, hb]⟩, fun y ↦ ?_⟩
  obtain ⟨t, ht⟩ := hu y
  have : Finite ↥(u '' (f ⁻¹' {y})) :=
    (((finite_singleton t).insert (0 : unitInterval)).subset ht).to_subtype
  exact TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero

end TopologyByExample.OpenProblems.Solutions.PolLight

end

end _Consolidated_004

-- Source: TbeOpBatch39.lean
section _Consolidated_005

/-!
# Batch 39 open-problem solutions (7 problems)

Four are recorded from this module (`TBE-OP-10431`, `10477`, `10710` and `10744`). The theorems
for `TBE-OP-9508`, `9466` and `9725` are alternative proofs of problems already recorded from
other proofs.

* Disproves `TBE-OP-9508` via `TopologyByExample.Theorems.AlexandrovGroup`: every
  Alexandrov-discrete topological group is extremally disconnected.
* Resolves `TBE-OP-9466`, `TBE-OP-10431`, `TBE-OP-10477`, `TBE-OP-10710`, and `TBE-OP-10744` via
  the punctured cone over `ω₁ + 1`: `((OnePoint OmegaOne × unitInterval) / (t = 0)) \ {[(∞, 1)]}`,
  which is locally compact Hausdorff (hence locally relatively compact), contractible (hence simply
  connected and arc connected), and not countably paracompact (hence not paracompact and not
  `σ`-compact).
* Resolves `TBE-OP-9725` via `(OnePoint LongRay × unitInterval) \ {(∞, 1)}`, which is locally
  connected, locally compact Hausdorff (hence locally relatively compact), and not countably
  paracompact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.Batch39

/-! ### Part 1: Disproof of `TBE-OP-9508` -/

/-- Solution to TBE-OP-9508. -/
theorem tbeOp9508 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9508 := by
  rintro ⟨X, _, ⟨g, hg⟩, _, hnotED⟩
  exact hnotED (@extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup X g _ hg _)

/-! ### Part 2: Punctured cone over `ω₁ + 1` (5 problems) -/

private def coneSetoid : Setoid (OnePoint OmegaOne × unitInterval) where
  r p q := (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2)
  iseqv :=
    ⟨fun _ ↦ Or.inr ⟨rfl, rfl⟩,
     fun h ↦ h.elim (fun ⟨h1, h2⟩ ↦ Or.inl ⟨h2, h1⟩) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h1.symm, h2.symm⟩),
     fun h1 h2 ↦ by
       rcases h1 with ⟨ha, hb⟩ | ⟨ha, hb⟩
       · rcases h2 with ⟨_, hc⟩ | ⟨_, hc⟩
         · exact Or.inl ⟨ha, hc⟩
         · exact Or.inl ⟨ha, hc ▸ hb⟩
       · rcases h2 with ⟨hb', hc⟩ | ⟨hc, hd⟩
         · exact Or.inl ⟨hb.trans hb', hc⟩
         · exact Or.inr ⟨ha.trans hc, hb.trans hd⟩⟩

private abbrev ConeOmegaOne : Type := Quotient coneSetoid

private def qmk (p : OnePoint OmegaOne × unitInterval) : ConeOmegaOne :=
  Quotient.mk coneSetoid p

private def coneHeight : ConeOmegaOne → unitInterval :=
  Quotient.lift Prod.snd fun _ _ h ↦ h.elim (fun ⟨h1, h2⟩ ↦ h1.trans h2.symm) (fun h ↦ h.2)

private lemma continuous_coneHeight : Continuous coneHeight :=
  continuous_snd.quotient_lift _

private lemma qmk_eq_iff {p q : OnePoint OmegaOne × unitInterval} :
    qmk p = qmk q ↔ (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2) :=
  Quotient.eq

private lemma isOpen_qmk_image_pos {U : Set (OnePoint OmegaOne)} (hUo : IsOpen U) :
    IsOpen (qmk '' (U ×ˢ Ioi (0 : unitInterval))) := by
  rw [isOpen_coinduced]
  have hpre : qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))) = U ×ˢ Ioi (0 : unitInterval) := by
    ext ⟨x, t⟩
    simp only [mem_preimage, mem_image, mem_prod, mem_Ioi]
    constructor
    · rintro ⟨⟨y, s⟩, ⟨hyU, hspos⟩, heq⟩
      rcases qmk_eq_iff.mp heq with ⟨hs0, _⟩ | ⟨rfl, rfl⟩
      · exact absurd hs0 hspos.ne'
      · exact ⟨hyU, hspos⟩
    · intro h
      exact ⟨(x, t), h, rfl⟩
  change IsOpen (qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))))
  rw [hpre]
  exact hUo.prod isOpen_Ioi

private lemma cone_t2 : T2Space ConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ hab ↦ ?_) hab
  by_cases hts : t = s
  · subst hts
    have htpos : (0 : unitInterval) < t := by
      rcases eq_or_lt_of_le t.property.1 with h0 | hpos
      · exact absurd (qmk_eq_iff.mpr (Or.inl ⟨Subtype.ext h0.symm, Subtype.ext h0.symm⟩)) hab
      · exact hpos
    have hxy : x ≠ y := fun h ↦ hab (qmk_eq_iff.mpr (Or.inr ⟨h, rfl⟩))
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
    refine ⟨qmk '' (U ×ˢ Ioi 0), qmk '' (V ×ˢ Ioi 0),
      isOpen_qmk_image_pos hUo, isOpen_qmk_image_pos hVo,
      ⟨(x, t), ⟨hxU, htpos⟩, rfl⟩, ⟨(y, t), ⟨hyV, htpos⟩, rfl⟩, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨⟨x', t'⟩, ⟨hx'U, ht'pos⟩, rfl⟩ ⟨⟨y', s'⟩, ⟨hy'V, hs'pos⟩, heq⟩
    rcases qmk_eq_iff.mp heq with ⟨hs'0, _⟩ | ⟨rfl, rfl⟩
    · exact hs'pos.ne' (congrArg Subtype.val hs'0)
    · exact disjoint_left.mp hdisj hx'U hy'V
  · obtain ⟨U, V, hUo, hVo, htU, hsV, hdisj⟩ := t2_separation hts
    exact ⟨coneHeight ⁻¹' U, coneHeight ⁻¹' V,
      hUo.preimage continuous_coneHeight, hVo.preimage continuous_coneHeight,
      htU, hsV, hdisj.preimage coneHeight⟩

private abbrev PuncturedConeOmegaOne : Type := {q : ConeOmegaOne // q ≠ qmk (OnePoint.infty, 1)}

private lemma puncturedCone_t2 : T2Space PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  exact inferInstance

private lemma puncturedCone_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  have ho : IsOpen ({qmk (OnePoint.infty, 1)}ᶜ : Set ConeOmegaOne) :=
    isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedConeOmegaOne :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedConeOmegaOne := inferInstance
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  exact inferInstance

private def coneScale (s : unitInterval) : ConeOmegaOne → ConeOmegaOne :=
  Quotient.lift (fun p ↦ qmk (p.1, s * p.2)) fun p q h ↦ by
    rcases h with ⟨hp, hq⟩ | ⟨h1, h2⟩
    · exact qmk_eq_iff.mpr (Or.inl ⟨by simp only [hp, mul_zero], by simp only [hq, mul_zero]⟩)
    · exact qmk_eq_iff.mpr (Or.inr ⟨h1, by rw [h2]⟩)

private lemma eq_one_of_mul_eq_one {a b : unitInterval} (h : a * b = 1) : b = 1 :=
  Subtype.ext (le_antisymm b.property.2 (by
    have h1 : (a : ℝ) * (b : ℝ) = 1 := congrArg Subtype.val h
    change (1 : ℝ) ≤ (b : ℝ)
    nlinarith [a.property.1, a.property.2, b.property.1]))

private lemma continuous_coneScale :
    Continuous (fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) := by
  have : T2Space ConeOmegaOne := cone_t2
  have hcont : Continuous (Prod.map (id : unitInterval → unitInterval) qmk) :=
    continuous_id.prodMap continuous_quot_mk
  have hq : Topology.IsQuotientMap (Prod.map (id : unitInterval → unitInterval) qmk) :=
    hcont.isClosedMap.isQuotientMap hcont
      (Function.Surjective.prodMap Function.surjective_id Quotient.mk_surjective)
  rw [hq.continuous_iff]
  have hcomp : ((fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) ∘
      Prod.map id qmk) = fun p ↦ qmk (p.2.1, p.1 * p.2.2) := rfl
  rw [hcomp]
  exact continuous_quot_mk.comp (continuous_fst.comp continuous_snd |>.prodMk
    (continuous_fst.mul (continuous_snd.comp continuous_snd)))

private lemma coneScale_ne_top (s : unitInterval) (q : PuncturedConeOmegaOne) :
    coneScale s q.val ≠ qmk (OnePoint.infty, 1) := by
  rcases q with ⟨q, hne⟩
  refine Quotient.inductionOn q (fun ⟨x, t⟩ hne ↦ ?_) hne
  intro h
  rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hst⟩
  · exact one_ne_zero h10
  · exact hne (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hst⟩))

private lemma puncturedCone_contractible : ContractibleSpace PuncturedConeOmegaOne := by
  let apex : PuncturedConeOmegaOne := ⟨qmk (OnePoint.infty, 0), fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, h01⟩
    · exact one_ne_zero h10
    · exact zero_ne_one h01⟩
  refine ⟨⟨⟨ContinuousMap.const _ (), ContinuousMap.const _ apex, ⟨{
    toFun := fun p ↦ ⟨coneScale p.1 p.2, coneScale_ne_top p.1 p.2⟩
    continuous_toFun := Continuous.subtype_mk
      (continuous_coneScale.comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))) _
    map_zero_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inl ⟨by simp only [zero_mul], rfl⟩)
    map_one_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩) }⟩, ⟨ContinuousMap.Homotopy.refl _⟩⟩⟩⟩

private lemma puncturedCone_simplyConnected : SimplyConnectedSpace PuncturedConeOmegaOne := by
  have : ContractibleSpace PuncturedConeOmegaOne := puncturedCone_contractible
  exact inferInstance

private lemma puncturedCone_injectivelyPathConnected : InjectivelyPathConnectedSpace
    PuncturedConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  rcases a with ⟨a, ha⟩
  rcases b with ⟨b, hb⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ ha hb hab ↦ ?_) ha hb hab
  have hne_pair : ¬((t = 0 ∧ s = 0) ∨ (x = y ∧ t = s)) := fun h ↦
    hab (Subtype.ext (qmk_eq_iff.mpr h))
  by_cases ht0 : t = 0
  · subst ht0
    have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦
      hne_pair (Or.inl ⟨rfl, Subtype.ext h.symm⟩)
    let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
      ⟨qmk (y, u * s), fun h ↦ by
        rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hus⟩
        · exact one_ne_zero h10
        · exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, eq_one_of_mul_eq_one hus⟩))⟩
    refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
      (continuous_const.prodMk (continuous_id.mul continuous_const))) _⟩,
      Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp only [zero_mul], rfl⟩)),
      Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp only [one_mul]⟩))⟩, ?_⟩
    intro u₁ u₂ hu
    have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
    change (u₁ : ℝ) * (s : ℝ) = (u₂ : ℝ) * (s : ℝ) at hval
    exact Subtype.ext (mul_right_cancel₀ hspos.ne' hval)
  · by_cases hs0 : s = 0
    · subst hs0
      have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
        ⟨qmk (x, unitInterval.symm u * t), fun h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hut⟩
          · exact one_ne_zero h10
          · exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hut⟩))⟩
      refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
        (continuous_const.prodMk (unitInterval.continuous_symm.mul continuous_const))) _⟩,
        Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp only [unitInterval.symm_zero, one_mul]⟩)),
        Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩))⟩, ?_⟩
      intro u₁ u₂ hu
      have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
      change (1 - (u₁ : ℝ)) * (t : ℝ) = (1 - (u₂ : ℝ)) * (t : ℝ) at hval
      have h1 := mul_right_cancel₀ htpos.ne' hval
      exact Subtype.ext (by linarith)
    · have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦ hs0 (Subtype.ext h.symm)
      by_cases hxy : x = y
      · subst hxy
        have hts : (t : ℝ) ≠ (s : ℝ) := fun h ↦ hne_pair (Or.inr ⟨rfl, Subtype.ext h⟩)
        let f : unitInterval → unitInterval := fun u ↦
          ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
            by nlinarith [u.property.1, u.property.2, t.property.1, s.property.1],
            by nlinarith [u.property.1, u.property.2, t.property.2, s.property.2]⟩
        have hf_cont : Continuous f := Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _
        have hne_top : ∀ u : unitInterval, qmk (x, f u) ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hfu⟩
          · exact one_ne_zero h10
          · subst hx
            have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
              ha (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 fun h1 ↦
              hb (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hfu' : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) = 1 := congrArg Subtype.val hfu
            have hle_max : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) ≤ max (t : ℝ) (s : ℝ) := by
              nlinarith [u.property.1, u.property.2, le_max_left (t : ℝ) (s : ℝ),
                le_max_right (t : ℝ) (s : ℝ)]
            have hmax_lt : max (t : ℝ) (s : ℝ) < 1 := max_lt ht_lt hs_lt
            linarith
        refine ⟨⟨⟨fun u ↦ ⟨qmk (x, f u), hne_top u⟩,
          Continuous.subtype_mk (continuous_quot_mk.comp (continuous_const.prodMk hf_cont)) _⟩,
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩)),
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
        change (1 - (u₁ : ℝ)) * (t : ℝ) + (u₁ : ℝ) * (s : ℝ) =
          (1 - (u₂ : ℝ)) * (t : ℝ) + (u₂ : ℝ) * (s : ℝ) at hval
        have hmul : ((u₁ : ℝ) - (u₂ : ℝ)) * ((s : ℝ) - (t : ℝ)) = 0 := by linarith
        rcases mul_eq_zero.mp hmul with h1 | h2
        · exact Subtype.ext (by linarith)
        · exact absurd (by linarith) hts
      · -- Two-piece arc through the apex
        let g : unitInterval → ConeOmegaOne := fun u ↦
          if h : (u : ℝ) ≤ 1 / 2 then
            qmk (x, ⟨(1 - 2 * (u : ℝ)) * (t : ℝ),
              by nlinarith [u.property.1, t.property.1],
              by nlinarith [u.property.1, t.property.1, t.property.2]⟩)
          else
            qmk (y, ⟨(2 * (u : ℝ) - 1) * (s : ℝ),
              by nlinarith [u.property.2, s.property.1],
              by nlinarith [u.property.2, s.property.1, s.property.2]⟩)
        have hg_cont : Continuous g := by
          have h1 : ContinuousOn (fun u : unitInterval ↦
              qmk (x, ⟨max 0 ((1 - 2 * (u : ℝ)) * (t : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.1, t.property.1, t.property.2])⟩))
              {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max ((continuous_const.sub
                (continuous_const.mul continuous_subtypeVal)).mul
                  continuous_const)) _))).continuousOn
          have h2 : ContinuousOn (fun u : unitInterval ↦
              qmk (y, ⟨max 0 ((2 * (u : ℝ) - 1) * (s : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.2, s.property.1, s.property.2])⟩))
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max (((continuous_const.mul continuous_subtypeVal).sub
                continuous_const).mul continuous_const)) _))).continuousOn
          have hcl1 : IsClosed {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            isClosed_le continuous_subtypeVal continuous_const
          have hcl2 : IsClosed {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            isClosed_le continuous_const continuous_subtypeVal
          have hunion : {u : unitInterval | (u : ℝ) ≤ 1 / 2} ∪
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} = univ := by
            ext u; simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]; exact le_total _ _
          rw [← continuousOn_univ, ← hunion]
          refine ContinuousOn.union_of_isClosed ?_ ?_ hcl1 hcl2
          · refine h1.congr fun u hu ↦ ?_
            have hu' : (u : ℝ) ≤ 1 / 2 := hu
            dsimp only [g]
            rw [dite_eq_left hu']
            exact congrArg qmk (Prod.ext rfl (Subtype.ext
              (max_eq_right (by nlinarith [t.property.1])).symm))
          · refine h2.congr fun u hu ↦ ?_
            by_cases heq : (u : ℝ) = 1 / 2
            · dsimp only [g]
              rw [dite_eq_left (le_of_eq heq)]
              exact qmk_eq_iff.mpr
                (Or.inl ⟨Subtype.ext (by simp [heq]), Subtype.ext (by simp [heq])⟩)
            · have hgt : ¬(u : ℝ) ≤ 1 / 2 := not_le.mpr (lt_of_le_of_ne hu (Ne.symm heq))
              dsimp only [g]
              rw [dite_eq_right hgt]
              exact congrArg qmk (Prod.ext rfl (Subtype.ext
                (max_eq_right (by nlinarith [s.property.1])).symm))
        have hg_ne : ∀ u : unitInterval, g u ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          dsimp only [one_div, g] at h
          split_ifs at h with hu
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hval⟩
            · exact one_ne_zero h10
            · have hval' : (1 - 2 * (u : ℝ)) * (t : ℝ) = 1 := congrArg Subtype.val hval
              have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (show (1 : ℝ) ≤ (t : ℝ) by
                nlinarith [u.property.1, t.property.1, t.property.2]))
              exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, ht1⟩))
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hval⟩
            · exact one_ne_zero h10
            · have hval' : (2 * (u : ℝ) - 1) * (s : ℝ) = 1 := congrArg Subtype.val hval
              have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (show (1 : ℝ) ≤ (s : ℝ) by
                nlinarith [u.property.2, s.property.1, s.property.2]))
              exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, hs1⟩))
        refine ⟨⟨⟨fun u ↦ ⟨g u, hg_ne u⟩, Continuous.subtype_mk hg_cont _⟩,
          Subtype.ext (by
            have h0 : ((0 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_left h0]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩)),
          Subtype.ext (by
            have h1 : ¬((1 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_right h1]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hgu : g u₁ = g u₂ := congrArg Subtype.val hu
        dsimp only [one_div, g] at hgu
        split_ifs at hgu with h1 h2
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (1 - 2 * (u₁ : ℝ)) * (t : ℝ) = (1 - 2 * (u₂ : ℝ)) * (t : ℝ) at hval
          have h12 := mul_right_cancel₀ htpos.ne' hval
          exact Subtype.ext (by linarith)
        · rcases qmk_eq_iff.mp hgu with ⟨_, hz⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₂ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h2' : 1 / 2 < (u₂ : ℝ) := not_le.mp h2
            nlinarith
          · exact absurd hxy' hxy
        · rcases qmk_eq_iff.mp hgu with ⟨hz, _⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₁ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h1' : 1 / 2 < (u₁ : ℝ) := not_le.mp h1
            nlinarith
          · exact absurd hxy'.symm hxy
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (2 * (u₁ : ℝ) - 1) * (s : ℝ) = (2 * (u₂ : ℝ) - 1) * (s : ℝ) at hval
          have h12 := mul_right_cancel₀ hspos.ne' hval
          exact Subtype.ext (by linarith)

private lemma puncturedCone_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedConeOmegaOne := by
  intro hcp
  let U₀ : Set PuncturedConeOmegaOne :=
    {p | p.val ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0) ∨
      (coneHeight p.val : ℝ) < 1 / 2}
  let Un : ℕ → Set PuncturedConeOmegaOne := fun n ↦
    {p | (coneHeight p.val : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ := by
    have h1 : IsOpen {q : ConeOmegaOne |
        q ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0)} :=
      isOpen_qmk_image_pos isClosed_singleton.isOpen_compl
    have h2 : IsOpen {q : ConeOmegaOne | (coneHeight q : ℝ) < 1 / 2} :=
      (isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight
    exact (h1.union h2).preimage continuous_subtypeVal
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    ((isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight).preimage
      continuous_subtypeVal
  let 𝒰 : Set (Set PuncturedConeOmegaOne) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨q, hq⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    refine Quotient.inductionOn q (fun ⟨x, t⟩ hq ↦ ?_) hq
    by_cases ht : (t : ℝ) < 1 / 2
    · exact ⟨U₀, Or.inl rfl, Or.inr ht⟩
    · by_cases hx : x = OnePoint.infty
      · subst hx
        have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
          hq (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
        refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
        change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
        have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
        have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
        have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
          rw [div_lt_iff₀ hpos2]
          have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
          nlinarith
        linarith
      · have htpos : (0 : unitInterval) < t := by
          change (0 : ℝ) < (t : ℝ); linarith
        exact ⟨U₀, Or.inl rfl, Or.inl ⟨(x, t), ⟨hx, htpos⟩, rfl⟩⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (2 : ℝ) ≤ (n : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
         have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := by
           exact one_div_le_one_div_of_le (by norm_num) this
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ, qmk (OnePoint.infty, tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, ht1⟩
    · exact one_ne_zero h10
    · have : 1 - 1 / ((n : ℝ) + 2) = 1 := congrArg Subtype.val ht1
      have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱,
      (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ V ∧
      ∃ α : OmegaOne, ∀ β : OmegaOne, α < β →
        ∀ hne : qmk ((β : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1),
          (⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ : PuncturedConeOmegaOne) ∈ V := by
    intro n
    have hmem : (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hpre_o : IsOpen ((fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V)) := by
      have : T2Space ConeOmegaOne := cone_t2
      have hVo' : IsOpen (Subtype.val '' V) :=
        isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
      exact hVo'.preimage (continuous_quot_mk.comp (continuous_id.prodMk continuous_const))
    have hinf_mem : (OnePoint.infty : OnePoint OmegaOne) ∈
        (fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨qmk (OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    obtain ⟨α, hα⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
      (hpre_o.mem_nhds hinf_mem)
    refine ⟨V, hV𝒱, hnV, α, fun β hαβ hne ↦ ?_⟩
    obtain ⟨p, hpV, hpval⟩ := hα β hαβ
    have hpeq : p = ⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ := Subtype.ext hpval
    exact hpeq ▸ hpV
  choose V hV𝒱 hnV α hα using hpick
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let αstar : OmegaOne := Order.succ α₀
  have hα_lt : ∀ n : ℕ, α n < αstar := fun n ↦
    lt_of_le_of_lt (hα₀ ⟨n, rfl⟩) (Order.lt_succ α₀)
  have hstar_ne : qmk ((αstar : OnePoint OmegaOne), 1) ≠ qmk (OnePoint.infty, 1) := fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨h10, _⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  have hstar_tn_ne : ∀ n : ℕ,
      qmk ((αstar : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩ :
      PuncturedConeOmegaOne)) atTop (𝓝 ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_quot_mk.comp
      (continuous_const.prodMk continuous_id)).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedConeOmegaOne) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩,
      hα n αstar (hα_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exfalso
      rcases hVu (hnV n) with ⟨⟨x, t⟩, ⟨hxinf, _⟩, heq⟩ | hlt
      · rcases qmk_eq_iff.mp heq with ⟨_, htn0⟩ | ⟨hxeq, _⟩
        · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
          have h0 : 1 - 1 / ((n : ℝ) + 2) = 0 := congrArg Subtype.val htn0
          linarith
        · exact hxinf hxeq
      · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
        change 1 - 1 / ((n : ℝ) + 2) < 1 / 2 at hlt
        linarith
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨qmk (OnePoint.infty, tn m), htn_ne m⟩ : PuncturedConeOmegaOne) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

private lemma puncturedCone_not_paracompact : ¬ParacompactSpace PuncturedConeOmegaOne := fun _ ↦
  puncturedCone_not_countablyParacompact inferInstance

private lemma puncturedCone_not_sigmaCompact :
    ¬SigmaCompactSpace PuncturedConeOmegaOne := fun _ ↦ by
  have : T2Space PuncturedConeOmegaOne := puncturedCone_t2
  have : LocallyRelativelyCompactSpace PuncturedConeOmegaOne :=
    puncturedCone_locallyRelativelyCompact
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  have : LindelofSpace PuncturedConeOmegaOne := inferInstance
  exact puncturedCone_not_paracompact inferInstance

/-! ### Part 3: Punctured `OnePoint LongRay × unitInterval` (`TBE-OP-9725`) -/

private abbrev PuncturedLongRaySquare : Type :=
  {p : OnePoint LongRay × unitInterval // p ≠ (OnePoint.infty, 1)}

private lemma puncturedLongRay_locallyConnected :
    LocallyConnectedSpace PuncturedLongRaySquare := by
  have h1 : LocallyConnectedSpace (OnePoint LongRay) :=
    ConnectedLongPlankCorkscrew.locallyConnectedSpace_closedLongRay
  have h2 : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hprod : LocallyConnectedSpace (OnePoint LongRay × unitInterval) := by
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun ⟨x, t⟩ W hW ↦ ?_
    obtain ⟨W', hW'sub, hW'o, hxt⟩ := mem_nhds_iff.mp hW
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, htU₂, hsub⟩ := isOpen_prod_iff.mp hW'o x t hxt
    obtain ⟨V₁, hV₁sub, hV₁o, hxV₁, hV₁c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h1 x U₁ (hU₁o.mem_nhds hxU₁)
    obtain ⟨V₂, hV₂sub, hV₂o, htV₂, hV₂c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h2 t U₂ (hU₂o.mem_nhds htU₂)
    exact ⟨V₁ ×ˢ V₂, ((prod_mono hV₁sub hV₂sub).trans hsub).trans hW'sub, hV₁o.prod hV₂o,
      ⟨hxV₁, htV₂⟩, hV₁c.prod hV₂c⟩
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  exact ho.locallyConnectedSpace

private lemma puncturedLongRay_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedLongRaySquare := by
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedLongRaySquare :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedLongRaySquare := inferInstance
  have : RegularSpace PuncturedLongRaySquare := inferInstance
  exact inferInstance

private lemma puncturedLongRay_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedLongRaySquare := by
  intro hcp
  let U₀ : Set PuncturedLongRaySquare := {p | p.val.1 ≠ OnePoint.infty}
  let Un : ℕ → Set PuncturedLongRaySquare := fun n ↦
    {p | (p.val.2 : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ :=
    isClosed_singleton.isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    isOpen_Iio.preimage (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
  let 𝒰 : Set (Set PuncturedLongRaySquare) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨⟨x, t⟩, hne⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hx : x = OnePoint.infty
    · subst hx
      have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
        hne (Prod.ext rfl (Subtype.ext h1))
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
      refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
      change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
      have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
      have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
      have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
        rw [div_lt_iff₀ hpos2]
        have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
        nlinarith
      linarith
    · exact ⟨U₀, Or.inl rfl, hx⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
           one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ,
      ((OnePoint.infty : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦ by
    have : 1 - 1 / ((n : ℝ) + 2) = 1 :=
      congrArg (fun p : OnePoint LongRay × unitInterval ↦ (p.2 : ℝ)) h
    have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱, (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ V ∧
      ∃ a : LongRay, ∀ b : LongRay, a < b →
        ∀ hne : ((b : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1),
          (⟨((b : OnePoint LongRay), tn n), hne⟩ : PuncturedLongRaySquare) ∈ V := by
    intro n
    have hmem : (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hVo' : IsOpen (Subtype.val '' V) :=
      isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
    have hpre_o : IsOpen ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V)) :=
      hVo'.preimage (continuous_id.prodMk continuous_const)
    have hinf_mem : (OnePoint.infty : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨(OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    have hcomp : IsCompact (OnePoint.some ⁻¹'
        ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V))ᶜ : Set LongRay) :=
      ((OnePoint.isOpen_iff_of_mem hinf_mem).mp hpre_o).2
    obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover (fun b : LongRay ↦ Iio b)
      (fun _ ↦ isOpen_Iio) (fun y _ ↦ mem_iUnion.mpr (exists_gt y))
    refine ⟨V, hV𝒱, hnV, F.sup id, fun b hb hne ↦ ?_⟩
    have hb_in : (b : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) := by
      by_contra hnot
      obtain ⟨d, hdF, hbd⟩ := mem_iUnion₂.mp (hF hnot)
      exact not_lt_of_ge (Finset.le_sup (f := id) hdF) (lt_trans hb hbd)
    obtain ⟨p, hpV, hpval⟩ := hb_in
    exact (Subtype.ext hpval : p = ⟨((b : OnePoint LongRay), tn n), hne⟩) ▸ hpV
  choose V hV𝒱 hnV a ha using hpick
  obtain ⟨a₀, ha₀⟩ := LongRay.bddAbove_of_countable (countable_range a)
  obtain ⟨astar, hastar⟩ := exists_gt a₀
  have ha_lt : ∀ n : ℕ, a n < astar := fun n ↦ lt_of_le_of_lt (ha₀ ⟨n, rfl⟩) hastar
  have hstar_ne : ((astar : OnePoint LongRay), (1 : unitInterval)) ≠ (OnePoint.infty, 1) := fun h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  have hstar_tn_ne : ∀ n : ℕ, ((astar : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩ :
      PuncturedLongRaySquare)) atTop (𝓝 ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_const.prodMk continuous_id).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedLongRaySquare) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩,
      ha n astar (ha_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exact absurd rfl (hVu (hnV n))
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨(OnePoint.infty, tn m), htn_ne m⟩ : PuncturedLongRaySquare) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

/-! ### Solutions to 6 Open Problems from Parts 2 & 3 -/

/-- Solution to TBE-OP-9466. -/
theorem tbeOp9466 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9466 :=
  ⟨PuncturedConeOmegaOne, inferInstance, (haveI := puncturedCone_t2
    haveI := puncturedCone_injectivelyPathConnected
    .of_injectivelyPathConnectedSpace),
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-9725. -/
theorem tbeOp9725 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9725 :=
  ⟨PuncturedLongRaySquare, inferInstance, puncturedLongRay_locallyConnected,
    puncturedLongRay_locallyRelativelyCompact, puncturedLongRay_not_countablyParacompact⟩

/-- Solution to TBE-OP-10431. -/
theorem tbeOp10431 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10431 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10477. -/
theorem tbeOp10477 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10477 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_sigmaCompact⟩

/-- Solution to TBE-OP-10710. -/
theorem tbeOp10710 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10710 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_locallyRelativelyCompact,
    puncturedCone_simplyConnected, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10744. -/
theorem tbeOp10744 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10744 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch39

end

end _Consolidated_005

-- Source: TbeOpOmegaOneOmegaTwoPSpace.lean
section _Consolidated_006

/-!
# Non-radial P-space witnesses from `OmegaOneOmegaTwoPSpace`

`TopologyByExample.OmegaOneOmegaTwoPSpace` is a P-space that is not radial and satisfies
`FullyT4Space ∧ T1Space`, `FunctionallyHausdorffSpace`, `CompletelyRegularSpace`,
`TotallyDisconnectedSpace`, `SemiregularSpace`, `Cardinal.mk X ≤ 2 ^ Cardinal.continuum`,
`T25Space`, `HereditarilyParacompactSpace`, `CompletelyNormalSpace`, and `ScatteredSpace`.
This resolves `TBE-OP-9241`, `9332`, `9386`, `9699`, `9982`, `10446`, `10998`, `11106` and
`11123` positively in ZFC. It also gives a second ZFC witness for `TBE-OP-10203`, which is
credited to a separate solution using the club fan.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

/-- Resolution of `TBE-OP-9241`: `OmegaOneOmegaTwoPSpace` is a fully `T₄` `T₁` non-radial
P-space. -/
theorem curated100Frontier9241 : Curated100Frontier9241 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, ⟨fullyT4Space, inferInstance⟩, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9332`: `OmegaOneOmegaTwoPSpace` is a functionally Hausdorff non-radial
P-space. -/
theorem curated100Frontier9332 : Curated100Frontier9332 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, functionallyHausdorffSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9386`: `OmegaOneOmegaTwoPSpace` is a completely regular non-radial
P-space. -/
theorem curated100Frontier9386 : Curated100Frontier9386 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyRegularSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9699`: `OmegaOneOmegaTwoPSpace` is a totally disconnected non-radial
P-space. -/
theorem curated100Frontier9699 : Curated100Frontier9699 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, totallyDisconnectedSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9982`: `OmegaOneOmegaTwoPSpace` is a semiregular non-radial P-space. -/
theorem curated100Frontier9982 : Curated100Frontier9982 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, semiregularSpace, not_radialSpace⟩

/-- A second witness for `TBE-OP-10203` (credited elsewhere): `OmegaOneOmegaTwoPSpace` is a
non-radial P-space of cardinality at most `2 ^ 𝔠`. -/
theorem curated100Frontier10203 : Curated100Frontier10203 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, card_le_two_pow_continuum, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10446`: `OmegaOneOmegaTwoPSpace` is a `T₂.₅` non-radial P-space. -/
theorem curated100Frontier10446 : Curated100Frontier10446 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, t25Space, not_radialSpace⟩

/-- Resolution of `TBE-OP-10998`: `OmegaOneOmegaTwoPSpace` is a hereditarily paracompact
non-radial P-space. -/
theorem curated100Frontier10998 : Curated100Frontier10998 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, hereditarilyParacompactSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11106`: `OmegaOneOmegaTwoPSpace` is a completely normal non-radial
P-space. -/
theorem curated100Frontier11106 : Curated100Frontier11106 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyNormalSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11123`: `OmegaOneOmegaTwoPSpace` is a scattered non-radial P-space. -/
theorem curated100Frontier11123 : Curated100Frontier11123 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, scatteredSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

end

end _Consolidated_006

-- Source: Wallace/FreeTransport.lean
section _Consolidated_007

/-!
# Transporting a group topology between free abelian groups of the same rank

A free abelian group `G` on a family `ι : ℝ → G` (in the sense of the universal property) is
isomorphic to `Multiplicative (J →₀ ℤ)` whenever `J` has the cardinality of `ℝ`. Pulling back a
Hausdorff countably compact group topology along such an isomorphism gives one on `G`. This
reduces the two catalogue statements on countably compact free abelian groups in ZFC
(Tkachenko's question in Comfort's chapter of *Open Problems in Topology*, Question 3C.1, and
Tomita's question in Pearl's list, S22) to a single topology on `J →₀ ℤ`. That topology is the
one Fraga and Rodrigues construct in ZFC on `ContinuumIndex →₀ ℤ` (arXiv:2608.17317, preprint),
`ContinuumIndex` being the initial ordinal of `𝔠` viewed as a well-ordered type.

## Main results

* `tkachenko_of_topology`: a Hausdorff countably compact group topology on `J →₀ ℤ`, with
  `#J = #ℝ`, gives `TkachenkoFreeAbelianContinuumCountablyCompactZfc`.
* `pearlS22_of_topology`: the same data on any nonempty `J` gives
  `PearlS22FreeAbelianGroupCountablyCompactZfc`.
* `continuumFreeGroup_topology`: the Fraga–Rodrigues topology is a Hausdorff countably compact
  group topology on `ContinuumIndex →₀ ℤ`; `mk_continuumIndex_eq_mk_real`: `#ContinuumIndex = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Topology Cardinal

namespace TopologyByExample.Wallace

variable {J : Type}

/-- The canonical generator `ofAdd (single j 1)` of `Multiplicative (J →₀ ℤ)`. -/
noncomputable def freeGen (j : J) : Multiplicative (J →₀ ℤ) :=
  Multiplicative.ofAdd (Finsupp.single j 1)

/-- The homomorphism out of `Multiplicative (J →₀ ℤ)` sending each generator `freeGen j` to
`f j`. -/
noncomputable def freeLift {G : Type} [CommGroup G] (f : J → G) :
    Multiplicative (J →₀ ℤ) →* G :=
  AddMonoidHom.toMultiplicativeLeft
    (Finsupp.liftAddHom fun j => zmultiplesHom (Additive G) (Additive.ofMul (f j)))

@[simp]
theorem freeLift_freeGen {G : Type} [CommGroup G] (f : J → G) (j : J) :
    freeLift f (freeGen j) = f j := by
  simp only [freeLift, AddMonoidHom.toMultiplicativeLeft, Equiv.coe_fn_mk,
      Finsupp.liftAddHom_apply, freeGen, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd,
      zmultiplesHom_apply, zero_smul, Finsupp.sum_single_index, one_smul, toMul_ofMul]

/-- Two homomorphisms out of `Multiplicative (J →₀ ℤ)` agreeing on the generators agree. -/
theorem freeHom_ext {H : Type} [Group H] {φ ψ : Multiplicative (J →₀ ℤ) →* H}
    (h : ∀ j, φ (freeGen j) = ψ (freeGen j)) : φ = ψ := by
  refine MonoidHom.ext fun x => ?_
  obtain ⟨x, rfl⟩ := Multiplicative.ofAdd.surjective x
  induction x using Finsupp.induction_linear with
  | zero => simp only [ofAdd_zero, map_one]
  | add a b ha hb => simp only [ofAdd_add, map_mul, ha, hb]
  | single j n =>
    have hs : Multiplicative.ofAdd (Finsupp.single j n) = freeGen j ^ n := by
      rw [freeGen, ← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hs, map_zpow, map_zpow, h]

/-- A group free on `ι : I → G` is isomorphic to `Multiplicative (J →₀ ℤ)` when `I ≃ J`. -/
noncomputable def freeMulEquiv {I G : Type} [CommGroup G] (ι : I → G)
    (hfree : ∀ (H : Type) [CommGroup H] (f : I → H), ∃! φ : G →* H, ∀ i, φ (ι i) = f i)
    (e : I ≃ J) : G ≃* Multiplicative (J →₀ ℤ) :=
  let φ : G →* Multiplicative (J →₀ ℤ) :=
    Classical.choose (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))
  have hφ : ∀ i, φ (ι i) = freeGen (e i) :=
    (Classical.choose_spec (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))).1
  let ψ : Multiplicative (J →₀ ℤ) →* G := freeLift fun j => ι (e.symm j)
  MonoidHom.toMulEquiv φ ψ
    (by
      obtain ⟨_, _, huniq⟩ := hfree G ι
      exact (huniq (ψ.comp φ) fun i => by simp [ψ, hφ]).trans
        (huniq (MonoidHom.id G) fun _ => rfl).symm)
    (freeHom_ext fun j => by simp [ψ, hφ])

/-- Pulling back a Hausdorff countably compact group topology on `Multiplicative (J →₀ ℤ)` along
a group isomorphism `f : G ≃* Multiplicative (J →₀ ℤ)`. -/
theorem exists_topology_of_mulEquiv {G : Type} [CommGroup G]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t)
    (f : G ≃* Multiplicative (J →₀ ℤ)) :
    ∃ tG : TopologicalSpace G,
      @IsTopologicalGroup G tG _ ∧ @T2Space G tG ∧ @CountablyCompactSpace G tG := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  let tG : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hind : IsInducing f := ⟨rfl⟩
  have _ : T2Space (Multiplicative (J →₀ ℤ)) := ht2
  have hcont_symm : Continuous f.symm := by
    rw [hind.continuous_iff]
    simpa only [MulEquiv.self_comp_symm] using continuous_id
  refine ⟨tG, isTopologicalGroup_induced (f : G →* Multiplicative (J →₀ ℤ)),
    (IsEmbedding.mk hind f.injective).t2Space, ?_⟩
  refine ⟨?_⟩
  have hH : IsCountablyCompact (Set.univ : Set (Multiplicative (J →₀ ℤ))) :=
    isCountablyCompact_univ_iff.mpr (inferInstanceAs (CountablyCompactSpace (J →₀ ℤ)))
  simpa only [Set.image_univ, EquivLike.range_eq_univ] using hH.image hcont_symm

/-- A Hausdorff countably compact group topology on `J →₀ ℤ` with `#J = #ℝ` answers
Tkachenko's question (Comfort, Question 3C.1) as formalized in the catalogue. -/
theorem tkachenko_of_topology (hJ : #J = #ℝ)
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  intro G _ ι hfree
  have e : ℝ ≃ J := (Cardinal.eq.mp hJ.symm).some
  exact exists_topology_of_mulEquiv t htg ht2 hcc (freeMulEquiv ι hfree e)

/-- A Hausdorff countably compact group topology on `J →₀ ℤ`, `J` nonempty, answers Tomita's
question (Pearl, S22) as formalized in the catalogue. -/
theorem pearlS22_of_topology [Nonempty J]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  refine ⟨J, Multiplicative (J →₀ ℤ), inferInstance, inferInstance, freeGen, inferInstance,
    ?_, inferInstance, inferInstanceAs (T2Space (J →₀ ℤ)),
    inferInstanceAs (CountablyCompactSpace (J →₀ ℤ))⟩
  intro H _ f
  refine ⟨freeLift f, freeLift_freeGen f, fun φ hφ => freeHom_ext fun j => ?_⟩
  rw [hφ, freeLift_freeGen]

section Continuum

open TriangularPreprocess

/-- A Hausdorff countably compact group topology on `ContinuumIndex →₀ ℤ` exists
(Fraga–Rodrigues). -/
theorem continuumFreeGroup_topology :
    ∃ t : TopologicalSpace (ContinuumIndex →₀ ℤ),
      @IsTopologicalAddGroup (ContinuumIndex →₀ ℤ) t _ ∧ @T2Space (ContinuumIndex →₀ ℤ) t ∧
        @CountablyCompactSpace (ContinuumIndex →₀ ℤ) t :=
  ⟨continuumFullSeparationPackage.initialTopology,
    continuumFullSeparationPackage.initial_isTopologicalAddGroup,
    continuumFullSeparationPackage.initial_t2Space,
    continuumFullSeparationPackage.initial_countablyCompactSpace⟩

/-- The index type `ContinuumIndex` has the cardinality of `ℝ`. -/
theorem mk_continuumIndex_eq_mk_real : #ContinuumIndex = #ℝ := by
  rw [mk_continuumIndex, Cardinal.mk_real]

instance : Nonempty ContinuumIndex :=
  haveI := continuumIndex_infinite
  inferInstance

end Continuum

end TopologyByExample.Wallace

end

end _Consolidated_007
