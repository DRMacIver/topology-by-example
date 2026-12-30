/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Topology.Separation.Regular

/-!
# Finite covers by Lindelöf zero-dimensional subspaces

Complete normality extends a finite partition of a subspace to
disjoint open sets. A cover by n+1 Lindelöf zero-dimensional
subspaces therefore gives covering dimension at most n.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace ZeroLayers

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- A disjoint refinement on a Lindelöf zero-dimensional subspace
can be extended to disjoint open sets in the whole space. -/
theorem disjoint_cover (A : Set X) [LindelofSpace A] [ZeroDimensionalSpace A]
    {m : ℕ} (U : Fin m → Set X) (ho : ∀ i, IsOpen (U i)) (hu : (⋃ i, U i) = univ) :
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      Pairwise (Disjoint on V) ∧ A ⊆ ⋃ i, V i := by
  have hc : (⋃ i, (Subtype.val : A → X) ⁻¹' U i) = univ := by
    rw [← preimage_iUnion, hu, preimage_univ]
  obtain ⟨B, hb, hsub, hcov, horder⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero m _
      (fun i ↦ (ho i).preimage continuous_subtypeVal) hc
  let C (i : Fin m) := Subtype.val '' B i
  have hmiss {i j} (h : i ≠ j) : Disjoint (closure (C i)) (C j) := by
    refine disjoint_left.mpr ?_
    rintro _ hc' ⟨x, hj, rfl⟩
    have h' : x ∈ closure (B i) := closure_subtype.mpr hc'
    obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp h' _ (hb j) hj
    exact h ((ncard_le_one_iff_subsingleton.mp (horder p)) hp' hp)
  have hdis : Pairwise (Disjoint on fun i ↦ 𝓝ˢ (C i)) :=
    fun _ _ h ↦ completely_normal (hmiss h) (hmiss h.symm).symm
  obtain ⟨D, hd, hD⟩ :=
    hdis.exists_mem_filter_basis_of_disjoint (fun i ↦ hasBasis_nhdsSet (C i))
  refine ⟨fun i ↦ D i ∩ U i, fun i ↦ (hd i).1.inter (ho i),
    fun _ ↦ inter_subset_right, fun _ _ h ↦ (hD h).mono inter_subset_left inter_subset_left, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨x, hx⟩ : A) ∈ ⋃ i, B i by rw [hcov]; trivial)
  exact mem_iUnion.mpr ⟨i, (hd i).2 ⟨_, hi, rfl⟩, hsub i hi⟩

/-- A complete normality version of the finite zero-dimensional
cover theorem, with the sharp multiplicity bound. -/
theorem dimension {d : ℕ} (A : Fin (d + 1) → Set X)
    (ha : (⋃ i, A i) = univ)
    (hl : ∀ i, LindelofSpace (A i)) (hz : ∀ i, ZeroDimensionalSpace (A i)) :
    CoveringDimLe X d := by
  intro m U ho hu
  choose V hv hs hd hc using fun i ↦ disjoint_cover (A i) U ho hu
  refine ⟨fun j ↦ ⋃ i, V i j, fun j ↦ isOpen_iUnion fun i ↦ hv i j,
    fun j ↦ iUnion_subset fun i ↦ hs i j, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ x : x ∈ ⋃ i, A i)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc i hi)
    exact mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨i, hj⟩⟩
  let J := {j | x ∈ ⋃ i, V i j}
  choose f hf using fun j : J ↦ mem_iUnion.mp j.property
  have h : Injective f := by
    intro j k he
    exact Subtype.ext (by_contra fun hn ↦
      disjoint_left.mp (hd (f j) hn) (hf j) (he.symm ▸ hf k))
  change Nat.card J ≤ d + 1
  simpa only [Nat.card_fin] using Nat.card_le_card_of_injective f h

end ZeroLayers

end TopologyByExample.LuzinResolution
