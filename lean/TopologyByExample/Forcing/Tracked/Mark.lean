/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Heights

/-!
# One further mark on a branch

A branch whose history fits below a countable ordinal can take any positive
option there. The resulting paths for a fixed option and varying height
will be used to approach the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {p q a b c d i j : ZFSet.{u}}

/-- Add a mark of value `i` at level `a`. -/
def mark (p a i : ZFSet.{u}) := insert (ZFSet.pair a i) p

theorem mark_mem (hp : p ∈ V) (ha : a ∈ V) (hi : i ∈ V) : mark p a i ∈ V :=
  insert_mem (pair_mem ha hi) hp

theorem mark_dom : dom (mark p a i) = insert a (dom p) := dom_insert_pair

theorem mark_dom_sub (hp : dom p ⊆ a) (hab : a ∈ b) (ho : ZFSet.IsOrdinal b) :
    dom (mark p a i) ⊆ b := by
  rw [mark_dom]
  exact fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e ▸ hab)
    fun he ↦ ho.isTransitive.mem_trans (hp he) hab

theorem mark_restrict (h : a ∉ b) : restrict (mark p a i) b = restrict p b := by
  ext z
  rw [mem_restrict, mem_restrict]
  refine and_congr_left fun he ↦ ?_
  obtain ⟨x, hx, y, rfl⟩ := he
  exact ZFSet.mem_insert_iff.trans
    (or_iff_right fun e ↦ h ((ZFSet.pair_inj.mp e).1 ▸ hx))

theorem mark_initial (hp : p ∈ nodes V a) : restrict (mark p a i) a = p :=
  (mark_restrict (ZFSet.mem_irrefl _)).trans (nodes_full hp)

theorem mark_full (hp : p ∈ nodes V a) (hab : a ∈ b) (ho : ZFSet.IsOrdinal b) :
    restrict (mark p a i) b = mark p a i := by
  ext z
  refine ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
  · exact pair_mem_restrict.mpr ⟨hz, hab⟩
  · obtain ⟨c, j, rfl⟩ := (nodes_path hp).fn.1 z hz'
    exact pair_mem_restrict.mpr ⟨hz, ho.isTransitive.mem_trans
      ((mem_nodes.mp hp).2 (mem_dom.mpr ⟨_, hz'⟩)) hab⟩

theorem fresh (hp : p ∈ nodes V a) : a ∉ dom p :=
  fun ha ↦ ZFSet.mem_irrefl _ ((mem_nodes.mp hp).2 ha)

theorem mark_value (hp : p ∈ nodes V a) : apply (mark p a i) a = i :=
  apply_eq_of_mem (isFunction_insert_pair (nodes_path hp).fn (fresh hp)) (ZFSet.mem_insert _ _)

theorem mark_path (hp : p ∈ nodes V a) (ha : a ∈ aleph1In V) (hi : i ∈ labels) (hn : i ≠ ∅) :
    Path V (mark p a i) := by
  have hx := nodes_path hp
  refine ⟨mark_mem hx.mem (trans aleph1In_mem ha) (trans labels_mem hi), ?_,
    isFunction_insert_pair hx.fn (fresh hp), ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    exacts [ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, hx.sub hz']
  · intro h
    obtain ⟨b, hb⟩ := mem_ran.mp h
    rcases ZFSet.mem_insert_iff.mp hb with he | hb'
    · exact hn (ZFSet.pair_inj.mp he).2.symm
    exact hx.pos (mem_ran.mpr ⟨b, hb'⟩)
  · rw [mark_dom]
    intro b hb
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hb'
    · rw [mark_initial hp]
      exact (mem_branches.mp (mem_nodes.mp hp).1).2
    rw [mark_restrict (ZFSet.mem_asymm ((mem_nodes.mp hp).2 hb'))]
    exact hx.prior _ hb'

theorem mark_branch (hp : p ∈ nodes V a) (ha : a ∈ aleph1In V) (hi : i ∈ ZFSet.omega)
    (hn : i ≠ ∅) : mark p a i ∈ branches V := by
  have hl := (mem_branches.mp (mem_nodes.mp hp).1).2
  refine mem_branches.mpr ⟨mark_path hp ha (ZFSet.mem_insert_of_mem _ hi) hn,
    (hl.1.insert (ZFSet.pair a i)).subset fun _ hz ↦ ZFSet.mem_insert_iff.mp hz, ?_⟩
  intro h
  obtain ⟨b, hb⟩ := mem_ran.mp h
  rcases ZFSet.mem_insert_iff.mp hb with he | hb'
  · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).2.symm ▸ hi)
  exact hl.2 (mem_ran.mpr ⟨b, hb'⟩)

theorem mark_end (hp : p ∈ nodes V a) (ha : a ∈ aleph1In V) :
    mark p a ZFSet.omega ∈ ends V := by
  refine mem_ends.mpr ⟨mark_path hp ha (ZFSet.mem_insert _ _) isLimitOrdinal_omega.2.1, ?_⟩
  exact fun h ↦ h.2 (mem_ran.mpr ⟨a, ZFSet.mem_insert _ _⟩)

theorem exists_end (p) (hp : p ∈ branches V) (a) (ha : a ∈ aleph1In V) :
    ∃ x ∈ ends V, restrict x a = restrict p a := by
  have hn := branch_node hp (trans aleph1In_mem ha)
  exact ⟨_, mark_end hn ha, mark_initial hn⟩

theorem mark_neq (hp : p ∈ nodes V a) : mark p a i ≠ p := by
  intro he
  exact fresh hp (mem_dom.mpr ⟨i, he ▸ (show ZFSet.pair a i ∈ mark p a i from
    ZFSet.mem_insert _ _)⟩)

theorem mark_inj (hp : p ∈ nodes V a) (hq : q ∈ nodes V b)
    (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) (he : mark p a i = mark q b j) :
    p = q ∧ a = b ∧ i = j := by
  have h : insert a (dom p) = insert b (dom q) := by
    rw [← mark_dom (i := i), he, mark_dom]
  have hab : a = b := by
    rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hb)
      with h' | h' | h'
    · have hm : b ∈ insert a (dom p) := h.symm ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hm'
      exacts [(ZFSet.mem_irrefl _ h').elim, (ZFSet.mem_asymm h' ((mem_nodes.mp hp).2 hm')).elim]
    · exact h'
    · have hm : a ∈ insert b (dom q) := h ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hm'
      exacts [(ZFSet.mem_irrefl _ h').elim, (ZFSet.mem_asymm h' ((mem_nodes.mp hq).2 hm')).elim]
  subst b
  exact ⟨(mark_initial (i := i) hp).symm.trans (by rw [he, mark_initial hq]), rfl,
    (mark_value (i := i) hp).symm.trans (by rw [he, mark_value hq])⟩

end TopologyByExample.Forcing.Tracked
