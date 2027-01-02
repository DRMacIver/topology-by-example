/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.NatEmbedding

/-!
# Bumps on an arbitrary infinite subset

Disjoint open sets in a subspace need not have disjoint lifts. Pick
one point in each, shrink an open lift about that point and remove
earlier closed neighbourhoods. This gives bumps which are pointwise
eventually zero on the entire ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- In a regular Hausdorff space every infinite set meets each member
of some disjoint sequence of open sets. -/
theorem disjoint_meeting [RegularSpace Y] {S : Set Y} (hs : S.Infinite) :
    ∃ U : ℕ → Set Y, (∀ i, IsOpen (U i)) ∧ (∀ i, (S ∩ U i).Nonempty) ∧
      Pairwise (Disjoint on U) := by
  have : Infinite S := hs.to_subtype
  obtain ⟨W, hw, hwo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint S
  choose y hy using fun i ↦ (hw i).nonempty
  choose V hv he using fun i ↦ isOpen_induced_iff.mp (hwo i)
  have hm (i) : (y i).val ∈ V i := (he i).symm.subset (hy i)
  choose C hc hcl hsub using fun i ↦ exists_mem_nhds_isClosed_subset ((hv i).mem_nhds (hm i))
  let U (i) := interior (C i) ∩ ⋂ k ∈ Finset.range i, (C k)ᶜ
  have dis {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) := by
    refine disjoint_left.mpr fun _ hx hx' ↦ ?_
    exact (mem_iInter₂.mp hx'.2 i (Finset.mem_range.mpr h)) (interior_subset hx.1)
  refine ⟨U, fun i ↦ isOpen_interior.inter
    (isOpen_biInter_finset fun k _ ↦ (hcl k).isOpen_compl),
    fun i ↦ ⟨(y i).val, (y i).property, mem_interior_iff_mem_nhds.mpr (hc i), ?_⟩, ?_⟩
  · refine mem_iInter₂.mpr fun k hk hmem ↦ ?_
    have hkw : y i ∈ W k := (he k).subset (hsub k hmem)
    exact disjoint_left.mp (hd (Finset.mem_range.mp hk).ne) hkw (hy i)
  intro i j hij
  exact (lt_or_gt_of_ne hij).elim dis fun h ↦ (dis h).symm

/-- A continuous bump row attains one at distinct points of the
prescribed set, yet is eventually zero at every point of the space. -/
theorem bump_row [CompletelyRegularSpace Y] {S : Set Y} (hs : S.Infinite) :
    ∃ (b : ℕ → C(Y, ℝ)) (y : ℕ → Y), Injective y ∧ (∀ i, y i ∈ S) ∧
      (∀ i, b i (y i) = 1) ∧ ∀ z, ∀ᶠ i in atTop, b i z = 0 := by
  obtain ⟨U, hu, hm, hd⟩ := disjoint_meeting hs
  choose y hy using hm
  choose t ht h0 h1 using fun i ↦
    CompletelyRegularSpace.completely_regular_isOpen _ _ (hu i) (hy i).2
  let b (i) : C(Y, ℝ) :=
    ⟨fun z ↦ 1 - (t i z).val, continuous_const.sub (ht i).subtypeVal⟩
  refine ⟨b, y, fun i j he ↦ by
    by_contra hn
    exact disjoint_left.mp (hd hn) (hy i).2 (he.symm ▸ (hy j).2),
    fun i ↦ (hy i).1, fun i ↦ ?_, fun z ↦ ?_⟩
  · change 1 - (t i (y i)).val = 1
    rw [h0]
    exact sub_zero _
  suffices h : ∀ᶠ i in atTop, z ∉ U i by
    filter_upwards [h] with i hi
    change 1 - (t i z).val = 0
    rw [h1 i hi]
    exact sub_self _
  by_cases he : ∃ i, z ∈ U i
  · obtain ⟨j, hj⟩ := he
    exact (eventually_gt_atTop j).mono fun _ hi ↦ disjoint_left.mp (hd hi.ne) hj
  exact Eventually.of_forall (not_exists.mp he)

end TopologyByExample.SelectionPrinciples
