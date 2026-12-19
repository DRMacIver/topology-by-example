/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionAssembly
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.PiCharacterTransfers
import Mathlib.Tactic.FinCases
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.NetworkKernels
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.OrdinalExamples
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle026
import TopologyByExample.Theorems.TinyBundle046
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Theorems.WeakSphere
import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Inputs from open extensions

The adjoined point has just one neighbourhood. In particular it makes the
extension compact and contractible, while an open subspace still carries
the prescribed cardinal and convergence properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection.Bottom

variable {X : Type} [TopologicalSpace X] {t : List ℕ}

/-- Facts about the original space that are needed before adding a point.
The local path condition is imposed on the extension, including at the new point. -/
structure Base (X : Type) [TopologicalSpace X] (t : List ℕ) : Prop where
  /-- The local arc condition, including the new point. -/
  arcs : LocallyInjectivelyPathConnectedSpace (OpenExtension X) ↔ 4 ∉ t
  /-- Radiality passes to the open extension. -/
  radial : RadialSpace X
  /-- The selection property is hereditary and the new point is first countable. -/
  alpha : Alpha.Space .three (OpenExtension X) ↔ 12 ∉ t
  /-- Adding a point does not affect the size comparison. -/
  size : #X < 2 ^ 𝔠 ↔ 15 ∉ t
  /-- The weight bound is tested on the original space. -/
  weight : WeightAtMostContinuum X ↔ 17 ∉ t
  /-- The original space will be dense and open. -/
  baire : BaireSpace X
  /-- Countable π-character is tested on the original space. -/
  piChar : CountablePiCharacter X ↔ 21 ∉ t
  /-- The only subspaces with nontrivial separation requirements lie in the old part. -/
  normal : CompletelyNormalSpace X
  /-- A singleton can be added to the countable cover. -/
  dim : CountableDimensionalSpace X
  /-- Compact tests at the new point are vacuous. -/
  group : CompactOpenHomeoGroup X

omit [TopologicalSpace X] in
/-- Adjoining one point preserves the strict cardinal bound. -/
theorem size_iff : #(OpenExtension X) < 2 ^ 𝔠 ↔ #X < 2 ^ 𝔠 := by
  refine ⟨fun h ↦ (mk_le_of_injective OpenExtension.some_injective).trans_lt h, fun h ↦ ?_⟩
  change #(Option X) < 2 ^ 𝔠
  rw [mk_option]
  have hc := aleph0_le_continuum.trans (cantor 𝔠).le
  exact add_lt_of_lt hc h (one_lt_aleph0.trans_le hc)

open CWComplexes

private theorem finite_rational (Y : Type) [TopologicalSpace Y] [ContractibleSpace Y] :
    FiniteRationalHomology Y := by
  have h := contractible_rationallyAcyclic (X := Y)
  refine ⟨⟨1, h.vanish⟩, fun n ↦ ?_⟩
  cases n with
  | zero =>
    have := h.pathConnected
    exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := Y) ℚ).symm
  | succ n =>
    have := h.vanish (n + 1) (Nat.succ_le_succ (Nat.zero_le n))
    exact module_finite_of_subsingleton

/-- The open extension alone supplies the requested changes when an H-space
is required. -/
theorem Base.openInputs [Nonempty X] (b : Base X t) (h₅ : 5 ∈ t) (h₁₄ : 14 ∈ t)
    (allowed : ∀ k ∈ t, k ∈ [4, 5, 12, 14, 15, 17, 21]) :
    Inputs (Generators.changes t) := by
  have outside (k : ℕ) (hk : k ∉ [4, 5, 12, 14, 15, 17, 21]) : k ∉ t :=
    fun h ↦ hk (allowed k h)
  have := b.normal
  have := GapTransfers.contractibleSpace_openExtension (X := X)
  have := contractible_acyclic (X := OpenExtension X)
  have := OpenExtension.hasFocalPoint (X := X)
  have := hasClosedPoint_openExtension (X := X)
  have := para_of_lindelof (X := OpenExtension X)
  have := PolishSpaces.dimAtMostOne_of_ultraconnected (X := OpenExtension X)
  have := stronglyConnected_basicallyDisconnected (X := OpenExtension X)
  refine ⟨OpenExtension X, inferInstance, finiteClopens_of_preconnected _,
    fun _ ↦ finite_rational _, fun i hi ↦ ?_⟩
  fin_cases i
  · exact iff_of_true SatV3.collectionwiseNormalSpace_of_ultraconnected (outside 1 (by decide))
  · exact iff_of_true PolishSpaces.dimAtMostOne_finiteDimensional (outside 2 (by decide))
  · exact iff_of_true LocalHomotopy.weak_of_simple (outside 3 (by decide))
  · exact b.arcs
  · exact iff_of_false (fun _ : ClosedRetracts (OpenExtension X) ↦
      OpenExtension.not_t1Space (X := X) t1_of_closedRetracts) (not_not.mpr h₅)
  · exact iff_of_true meta_of_para (outside 6 (by decide))
  · exact iff_of_true VanDouwenDSpace.of_focal_closed (outside 7 (by decide))
  · exact iff_of_true (OpenExtension.radial_iff.mpr b.radial) (outside 8 (by decide))
  · exact iff_of_true simplyConnected_abelianFundamentalGroup (outside 9 (by decide))
  · exact iff_of_true shrinking_of_normal_paracompact (outside 10 (by decide))
  · exact (hi (by decide)).elim
  · exact b.alpha
  · exact (hi (by decide)).elim
  · exact iff_of_true openExtension_admitsHSpace h₁₄
  · exact size_iff.trans b.size
  · exact iff_of_false GapTransfers.not_closedDiscreteContinuum_openExtension
      (outside 16 (by decide))
  · exact OpenExtension.weight_iff.trans b.weight
  · exact (hi (by decide)).elim
  · exact iff_of_true (OpenExtension.baireSpace_iff.mpr b.baire) (outside 19 (by decide))
  · exact iff_of_true (LocalHomotopy.semi_of_weak LocalHomotopy.weak_of_contractible)
      (outside 20 (by decide))
  · exact CountablePiCharacter.openExtension.trans b.piChar
  · exact iff_of_true acyclic_trivialFirstHomology (outside 22 (by decide))
  · exact iff_of_true basicallyDisconnected_cozeroComplemented (outside 23 (by decide))
  · exact (hi (by decide)).elim
  · exact iff_of_true acyclic_torsionFreeHomology (outside 25 (by decide))
  · exact iff_of_true WeaklyLindelofSpace.of_lindelof (outside 26 (by decide))
  · exact iff_of_true (inferInstance : CompletelyNormalSpace (OpenExtension X))
      (outside 27 (by decide))
  · exact (hi (by decide)).elim
  · exact iff_of_true (inferInstance : CompactlyCoherentSpace (OpenExtension X))
      (outside 29 (by decide))
  · exact iff_of_true acyclic_finitelyGeneratedHomology (outside 30 (by decide))
  · exact iff_of_true (OpenExtension.countableDimensional_iff.mpr b.dim) (outside 31 (by decide))
  · exact iff_of_true (HomeoGroups.openExtension_compactOpenHomeoGroup_iff.mpr b.group)
      (outside 32 (by decide))

open CompactHausdorff PolishSpaces

/-- The open ordinal part is totally disconnected and has a point without a
countable local π-base. Local injective path connectedness would force it
to be discrete. -/
theorem ordinal (k : ℕ) (hk : k = 14 ∨ k = 23) : Base (OnePoint OmegaOne) [4, 5, k, 21] := by
  have := OmegaOnePlusOne.ordinalTopology
  have : RadialMore.WellBased (OnePoint OmegaOne) := OrdinalTopologySpace.wellBased_of_ordinal
  obtain ⟨o, ht⟩ := orderable_of_ordinal (X := OnePoint OmegaOne)
  have ha := Alpha.one_openExtension_iff.mpr Alpha.ordinal
  have hc := omegaOnePlusOne_cardinalityAtMostContinuum
  refine ⟨iff_of_false ?_ (by simp), linearlyOrderable_radial ⟨o, ht⟩,
    iff_of_true (Alpha.two_three (Alpha.half_two (Alpha.one_half ha))) ?_,
    iff_of_true (hc.trans_lt (cantor 𝔠)) ?_,
    iff_of_true (compact_t2_cardinalityAtMostContinuum_weight hc) ?_, inferInstance,
    iff_of_false (fun _ : CountablePiCharacter (OnePoint OmegaOne) ↦
      OmegaOnePlusOne.not_firstCountableTopology CountablePiCharacter.first_of_wellBased)
      (by simp), inferInstance, zeroDimensional_countableDimensional,
    HomeoGroups.compact_t2_compactOpenHomeoGroup⟩
  · intro _
    have := OpenExtension.locallyPathConnectedSpace_iff.mp
      (inferInstance : LocallyPathConnectedSpace (OpenExtension (OnePoint OmegaOne)))
    have := TotallyPathDisconnectedSpace.discreteTopology (X := OnePoint OmegaOne)
    exact OmegaOnePlusOne.not_firstCountableTopology inferInstance
  all_goals simp; omega

end TopologyByExample.IndependentProjection.Bottom

namespace TopologyByExample.IndependentProjection

/-- Open extension of the compact ordinal interval. -/
theorem inputs_bottomOrdinal : Inputs (Generators.changes [4, 5, 14, 21]) :=
  (Bottom.ordinal 14 (.inl rfl)).openInputs (by decide) (by decide) (by simp)

end TopologyByExample.IndependentProjection
