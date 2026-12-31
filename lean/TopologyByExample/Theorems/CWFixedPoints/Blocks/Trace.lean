/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Base

/-!
# A block cuts each original edge finitely often

Induct on downward closed families inside a block. On adding a cell of
greatest dimension its nonconstant wall can only meet the previous
closed cells and the graph. This is the situation of the gap argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cells

variable {X : Type} [TopologicalSpace X] [T2Space X] (C : Cells X) {B D : Set C.H}
  (e : C.low.E)

private theorem add_cell (hb : B ∈ C.blocks) {i : C.H} (hi : i ∈ B)
    (hs : C.below B i ⊆ D)
    (hf : (Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body D)).Finite) :
    (Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body (insert i D))).Finite := by
  have := (C.disk i).boundary_connected
  have h (hn : (range (C.disk i).wall).Nontrivial) :
      range (C.disk i).wall ⊆ C.low.space ∪ C.body D :=
    (C.wall_subset hb hi hn).trans (union_subset_union subset_rfl (C.body_mono hs))
  have hr := C.low.finite_new_frontier e (C.compact_body D).isClosed h hf
  apply hr.subset
  have he : C.body (insert i D) = (C.disk i).cell ∪
      (C.body D ∪ range (C.disk i).wall) := by
    rw [C.body_insert, (C.disk i).whole_eq, union_assoc, union_comm (range _)]
  rintro t ⟨ht, hf⟩
  have hc := (C.compact_body (insert i D)).isClosed.preimage (C.low.edge e).continuous
  have ht' := frontier_subset_iff_isClosed.mpr hc hf
  rw [he] at ht' hf
  have hn : C.low.edge e t ∉ (C.disk i).cell := fun hx ↦
    disjoint_left.mp (C.away i) hx (C.low.on_edge e (Ioo_subset_Icc_self ht))
  exact ⟨ht, subset_closure (ht'.resolve_left hn), fun hx ↦
    hf.2 (interior_mono (preimage_mono subset_union_right) hx)⟩

theorem finite_frontier (hb : B ∈ C.blocks) :
    (Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body B)).Finite := by
  classical
  suffices ∀ D : Finset C.H, (D : Set C.H) ⊆ B →
      (∀ i ∈ D, C.below B i ⊆ (D : Set C.H)) →
      (Ioo 0 1 ∩ frontier (C.low.edge e ⁻¹' C.body D)).Finite by
    have h := this (toFinite B).toFinset
    rw [(toFinite B).coe_toFinset] at h
    exact h subset_rfl fun _ _ _ hx ↦ hx.1
  intro D
  induction D using Finset.strongInductionOn with
  | _ D ih =>
    intro hs hD
    by_cases hne : D.Nonempty
    · obtain ⟨i, hi, hmax⟩ := D.exists_max_image (fun j ↦ (C.disk j).dim) hne
      have hdel (k : C.H) (hk : k ∈ D) : C.below B k ⊆ (D.erase i : Finset C.H) := by
        intro j hj
        refine Finset.mem_erase.mpr ⟨?_, hD k hk hj⟩
        rintro rfl
        exact hj.2.not_ge (hmax k hk)
      have hsub : (D.erase i : Set C.H) ⊆ (D : Set C.H) := Finset.erase_subset _ _
      have hprev := ih (D.erase i) (Finset.erase_ssubset hi)
        (hsub.trans hs) (fun k hk ↦ hdel k (hsub hk))
      have h := C.add_cell e hb (hs hi) (hdel i hi) hprev
      rw [← Finset.coe_insert, Finset.insert_erase hi] at h
      exact h
    rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.coe_empty, C.body_empty]
    simp

end TopologyByExample.FixedPointIndex.Cells
