/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Local
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.ShrinkingLemma

/-!
# Gluing countably many local selections

Countable paracompactness gives a locally finite refinement. Grouping
a shrinking of this refinement gives a closed shrinking of the original
cover. For convex values, a partition of unity on the refinement
combines local choices into a continuous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Banach

variable {X E ι : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- A locally finite refinement of a countably indexed open cover,
with a chosen original label for each member of the refinement. -/
theorem exists_tagged_refinement [Countable ι] {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ V : Set (Set X), (∀ v : V, IsOpen v.val) ∧
      (univ ⊆ ⋃ v : V, v.val) ∧ LocallyFinite (fun v : V ↦ v.val) ∧
      ∃ a : V → ι, ∀ v, v.val ⊆ U (a v) := by
  obtain ⟨V, hv, hvc, hfin, href⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range _) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  have hr (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := href _ v.property
    exact ⟨i, hi⟩
  choose a ha using hr
  refine ⟨V, fun v ↦ hv _ v.property, ?_, hfin, a, ha⟩
  intro x hx
  obtain ⟨v, hv, h⟩ := mem_sUnion.mp (hvc.symm ▸ hx : x ∈ ⋃₀ V)
  exact mem_iUnion.mpr ⟨⟨v, hv⟩, h⟩

variable [NormalSpace X]

/-- Closed shrinking of a countable open cover of a normal countably
paracompact space. -/
theorem exists_countable_closed_shrinking [Countable ι] {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ A : ι → Set X, (∀ i, IsClosed (A i)) ∧ (∀ i, A i ⊆ U i) ∧ univ ⊆ ⋃ i, A i := by
  obtain ⟨V, hv, hvc, hfin, a, ha⟩ := exists_tagged_refinement ho hc
  obtain ⟨W, hwc, -, hsub⟩ := exists_subset_iUnion_closure_subset isClosed_univ hv
    (fun x _ ↦ hfin.point_finite x) hvc
  let A (i : ι) := ⋃ v : {v : V // a v = i}, closure (W v.val)
  have hwf : LocallyFinite (fun v ↦ closure (W v)) := hfin.subset hsub
  refine ⟨A, fun i ↦ ?_, fun i ↦ ?_, fun x hx ↦ ?_⟩
  · exact (hwf.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  · refine iUnion_subset fun v ↦ (hsub v.val).trans ?_
    simpa only [v.property] using ha v.val
  · obtain ⟨v, h⟩ := mem_iUnion.mp (hwc hx)
    exact mem_iUnion.mpr ⟨a v, mem_iUnion.mpr ⟨⟨v, rfl⟩, subset_closure h⟩⟩

variable [TopologicalSpace E] [Nonempty E] {F : X → Set E}

/-- It suffices to find local selections on every closed subset of
each member of a countable open cover. -/
theorem HasSelectionCover.of_countable_open_cover [Countable ι] {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i)
    (hs : ∀ i s, IsClosed s → s ⊆ U i → HasSelectionCover F s) :
    HasSelectionCover F univ := by
  obtain ⟨A, hA, hsub, hcov⟩ := exists_countable_closed_shrinking ho hc
  exact (HasSelectionCover.iUnion fun i ↦ hs i _ (hA i) (hsub i)).mono hcov

omit [Nonempty E] in
/-- Local selections of a convex-valued map on a countable open
cover combine into a global continuous selection. -/
theorem HasSelectionCover.exists_continuous_selection [AddCommGroup E] [Module ℝ E]
    [ContinuousAdd E] [ContinuousSMul ℝ E] (h : HasSelectionCover F univ)
    (hcv : ∀ x, Convex ℝ (F x)) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ F x := by
  obtain ⟨U, hu, hcov⟩ := h
  choose f hf hm using fun i ↦ (hu i).2
  obtain ⟨V, hv, hvc, hfin, a, ha⟩ :=
    exists_tagged_refinement (fun i ↦ (hu i).1) hcov
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite
    isClosed_univ _ hv hfin hvc
  refine ⟨fun x ↦ ∑ᶠ v : V, ρ v x • f (a v) x,
    hρ.continuous_finsum_smul hv (fun v ↦ (hf _).mono (ha v)), fun x ↦ ?_⟩
  exact (hcv x).finsum_mem (fun v ↦ ρ.nonneg v x) (ρ.sum_eq_one (mem_univ x))
    (fun v hv ↦ hm _ _ (ha v (hρ v (subset_tsupport _ hv))))

end TopologyByExample.Banach
