/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.WithTopology
public import Mathlib.Analysis.Real.Cardinality

/-!
# Finite support extensions of discrete spaces

Every point has a smallest open neighborhood, which is regular open. At a vertex it is
determined by the inclusion of finite supports. Each original point and the empty vertex
are isolated. The original points witness the size of any basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.FiniteSupportExtension

variable {Y : Type*} [TopologicalSpace Y]

/-- A discrete space is anticompact, so its finite support extension is too. -/
theorem anticompact_of_discrete [DiscreteTopology Y] :
    AnticompactSpace (FiniteSupportExtension Y) := by
  have : AnticompactSpace Y := ⟨fun _ h ↦ h.finite_of_discrete⟩
  infer_instance

/-- A finite support extension over a discrete space has open arbitrary intersections. -/
theorem alexandrov_of_discrete [DiscreteTopology Y] :
    AlexandrovDiscrete (FiniteSupportExtension Y) :=
  ⟨fun _ h ↦ isOpen_iff.mpr ⟨isOpen_discrete _, fun F hF x hx ↦
    mem_sInter.mpr fun U hU ↦ (isOpen_iff.mp (h U hU)).2 F (mem_sInter.mp hF U hU) x hx⟩⟩

private theorem isolated_mem {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}
    (hx : IsOpen {x}) (h : x ∈ closure U) : x ∈ U := by
  obtain ⟨y, hxy, hy⟩ := mem_closure_iff.mp h {x} hx rfl
  exact (mem_singleton_iff.mp hxy) ▸ hy

/-- The original points remain isolated if the underlying space is discrete. -/
theorem isOpen_base_singleton [DiscreteTopology Y] (y : Y) :
    IsOpen ({base y} : Set (FiniteSupportExtension Y)) := by
  simpa using isOpenEmbedding_base.isOpenMap {y} (isOpen_discrete _)

/-- The minimal open neighborhood of each point is regular open. -/
theorem semiregular_of_discrete [DiscreteTopology Y] :
    SemiregularSpace (FiniteSupportExtension Y) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun U hu ↦ (show IsRegularOpen U from hu).isOpen) ?_⟩
  rintro (y | F) U hu ho
  · have h := isOpen_base_singleton y
    refine ⟨{base y}, subset_antisymm ?_ h.subset_interior_closure, rfl,
      singleton_subset_iff.mpr hu⟩
    rintro (z | G) hz
    · exact isolated_mem (isOpen_base_singleton z) (interior_subset hz)
    · have hb := (isOpen_iff.mp isOpen_interior).2 G hz (vertex ∅) (by simp)
      have he := isolated_mem isOpen_empty_vertex (interior_subset hb)
      cases mem_singleton_iff.mp he
  · let V := {x : FiniteSupportExtension Y | support x ⊆ F}
    have hv : IsOpen V := isOpen_iff.mpr ⟨isOpen_discrete _,
      fun _ hG _ h ↦ Finset.Subset.trans h hG⟩
    refine ⟨V, subset_antisymm ?_ hv.subset_interior_closure, Finset.Subset.refl _,
      fun x hx ↦ (isOpen_iff.mp ho).2 F hu x hx⟩
    rintro (z | G) hz
    · exact isolated_mem (isOpen_base_singleton z) (interior_subset hz)
    intro z h
    have hb := (isOpen_iff.mp isOpen_interior).2 G hz (base z)
      (Finset.singleton_subset_iff.mpr h)
    have he : support (base z) ⊆ F :=
      isolated_mem (isOpen_base_singleton z) (interior_subset hb)
    exact Finset.singleton_subset_iff.mp he

/-- The extension of an uncountable space cannot be Lindelöf. -/
theorem not_lindelof [Uncountable Y] : ¬LindelofSpace (FiniteSupportExtension Y) := by
  intro h
  have hc : Set.univ ⊆ ⋃ A : Finset Y, chart A := by
    rintro (y | F) _
    · exact mem_iUnion.mpr ⟨∅, trivial⟩
    · exact mem_iUnion.mpr ⟨F, Finset.Subset.refl _⟩
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover chart isOpen_chart hc
  have he : (⋃ A ∈ s, (A : Set Y)) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨A, ha, hA⟩ := mem_iUnion₂.mp (hcov (mem_univ (vertex {y})))
    exact mem_iUnion₂.mpr ⟨A, ha, Finset.singleton_subset_iff.mp hA⟩
  exact not_countable (countable_univ_iff.mp (he ▸ hs.biUnion fun A _ ↦ A.finite_toSet.countable))

/-- The original isolated points yield a disjoint open family. -/
theorem not_ccc_of_discrete [DiscreteTopology Y] [Uncountable Y] :
    ¬∀ S : Set (Set (FiniteSupportExtension Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f (y : Y) := ({base y} : Set (FiniteSupportExtension Y))
  have hi : Function.Injective f := by
    intro x y e
    exact base.inj (Set.singleton_injective e)
  apply not_countable (α := Y)
  apply countable_univ_iff.mp
  apply countable_of_injective_of_countable_image hi.injOn
  rw [image_univ]
  apply h
  · rintro _ ⟨y, rfl⟩
    exact ⟨isOpen_base_singleton y, singleton_nonempty _⟩
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
  exact disjoint_singleton.mpr (fun he ↦ hxy (congrArg singleton he))

/-- A basis must contain each isolated singleton in the original discrete subspace. -/
theorem not_weight_of_discrete [DiscreteTopology Y] (h : 𝔠 < #Y) :
    ¬WeightAtMostContinuum (FiniteSupportExtension Y) := by
  intro hw
  obtain ⟨B, hb, hcard⟩ := hw.out
  have hmem (y : Y) : ({base y} : Set (FiniteSupportExtension Y)) ∈ B := by
    obtain ⟨V, hv, hy, hs⟩ := hb.exists_subset_of_mem_open (mem_singleton _)
      (isOpen_base_singleton y)
    exact subset_antisymm hs (singleton_subset_iff.mpr hy) ▸ hv
  let f : Y → B := fun y ↦ ⟨{base y}, hmem y⟩
  have hi : Function.Injective f := fun _ _ he ↦
    base.inj (Set.singleton_injective (congrArg Subtype.val he))
  exact h.not_ge ((mk_le_of_injective hi).trans hcard)

/-- Over an infinite discrete space countable compactness would force finiteness. -/
theorem not_countablyCompact_of_discrete [DiscreteTopology Y] [Infinite Y] :
    ¬CountablyCompactSpace (FiniteSupportExtension Y) := by
  intro h
  have := anticompact_of_discrete (Y := Y)
  have := UltraconnectedSpace.seqCompact_of_countablyCompact (X := FiniteSupportExtension Y)
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite (FiniteSupportExtension Y))
    finite_of_anticompactSpace_of_seqCompactSpace

end TopologyByExample.FiniteSupportExtension
