/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite

/-!
# A separated pair of sets of singleton supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem disjoint_axis {S T : Set (Node I)} (h : Disjoint S T) :
    Disjoint (closure (atom B '' S)) (atom B '' T) := by
  apply Set.disjoint_left.mpr
  rintro _ hx ⟨t, ht, rfl⟩
  obtain ⟨_, hy, s, hs, rfl⟩ := mem_closure_iff.mp hx _ (test_clopen t).isOpen (mem_singleton _)
  exact Set.disjoint_left.mp h hs ((show t = s from hy) ▸ ht)

theorem not_complete (h : ℵ₁ < #I) : ¬CompletelyNormalSpace (Space B) := by
  have : Infinite I := infinite_iff.mpr (aleph0_lt_aleph_one.trans h).le
  have hi : ℵ₁ < #(Node I) := h.trans_eq (node_size I).symm
  obtain ⟨T, _, he⟩ := le_mk_iff_exists_subset.mp
    (hi.le.trans_eq (mk_univ (α := Node I)).symm)
  intro hn
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_axis (B := B) disjoint_compl_right (S := T))
      (disjoint_axis disjoint_compl_left).symm)
  choose K hk hs using fun t : T ↦ basic (hu.mem_nhds (ha (mem_image_of_mem (atom B) t.property)))
  have hc : #(⋃ t, K t) ≤ ℵ₁ := (mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le he.le (ciSup_le' fun t ↦
      (hk t).le_aleph0.trans aleph0_lt_aleph_one.le))
  have hu' := (mk_union_le T (⋃ t, K t)).trans
    ((add_le_add he.le hc).trans_eq (add_eq_self aleph0_lt_aleph_one.le))
  have hmiss : ¬ (Set.univ : Set (Node I)) ⊆ T ∪ ⋃ t, K t := fun hm ↦
    hi.not_ge ((mk_univ (α := Node I)).symm.trans_le ((mk_le_mk_of_subset hm).trans hu'))
  obtain ⟨v, _, hv'⟩ := Set.not_subset.mp hmiss
  have hvT : v ∈ Tᶜ := fun hg ↦ hv' (Or.inl hg)
  obtain ⟨L, hl, hl'⟩ := basic (hv.mem_nhds (hb (mem_image_of_mem (atom B) hvT)))
  obtain ⟨u, huT, huL⟩ := Set.not_subset.mp (show ¬ T ⊆ L from fun hm ↦
    aleph0_lt_aleph_one.not_ge (he.symm.trans_le ((mk_le_mk_of_subset hm).trans hl.le_aleph0)))
  let y : Space B := ⟨{u, v}, finite_mem (by simp)⟩
  have hy : y ∈ box (atom B u) (K ⟨u, huT⟩) := by
    intro t ht
    exact ⟨fun hx ↦ hx.resolve_right fun h' ↦ hv' (Or.inr (mem_iUnion.mpr
      ⟨⟨u, huT⟩, (show t = v from h') ▸ ht⟩)), Or.inl⟩
  have hz : y ∈ box (atom B v) L := fun t ht ↦
    ⟨fun hx ↦ hx.resolve_left fun h' ↦ huL ((show t = u from h') ▸ ht), Or.inr⟩
  exact Set.disjoint_left.mp hd (hs ⟨u, huT⟩ hy) (hl' hz)

end TopologyByExample.ThinBranch
