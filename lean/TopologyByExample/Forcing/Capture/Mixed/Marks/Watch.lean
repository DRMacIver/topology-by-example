/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Watching a target

Adjoin a promise by exhibiting a level where it has room. For a
tree with no marks one can use the constant promise consisting
of all its singleton node sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A F H S T Z : ZFSet.{u}} {a c d h i j p q s t u v x y z α β γ : ZFSet.{u}}

/-- A promise with room at a level above the marks can be recorded. -/
theorem Condition.record (h : Condition P A a F) (hz : Promise P A Z)
    (hβ : β ∈ aleph1In V) (hb : Bound a β) (hr : Room P Z a β) :
    Condition P A a (insert Z F) := by
  obtain ⟨α, hα, hl, hs⟩ := h.room
  obtain ⟨γ, hγ, hαγ, hβγ⟩ := exists_aleph1In_upper hα hβ
  refine ⟨⟨h.within, h.apart, fun c hc ↦ ?_, γ, hγ, hl.raise hαγ, fun W hw ↦ ?_⟩,
    h.marks, h.nodes, h.small, insert_mem hz.mem h.family, fun W hw ↦ ?_,
    isCountableIn_insert hz.mem h.family h.countable⟩
  · obtain ⟨W, hw, hh⟩ := h.watches _ hc
    exact ⟨_, ZFSet.mem_insert_of_mem _ hw, hh⟩
  · rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
    · exact hr.raise hz hb hγ hβγ
    exact (hs _ hw).raise (h.promise hw) hl hγ hαγ
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
  · exact mem_promises.mpr hz
  exact h.promises hw

/-- The unconditional promise for a tree. -/
def watch (P : ForcingPoset V) (T : ZFSet.{u}) := ZFSet.prod P.P (single V T)

/-- The entries of the unconditional promise are singletons. -/
theorem gives_watch (ht : T ∈ trees V) :
    Gives (watch P T) p α s ↔ p ∈ P.P ∧ ∃ x ∈ T, dom x = α ∧ s = {ZFSet.pair T x} :=
  ZFSet.pair_mem_prod.trans (and_congr_right fun _ ↦ mem_single ht)

/-- The constant code is a promise on the given family of trees. -/
theorem watch_promise (P : ForcingPoset V) (ht : T ∈ trees V) (ha : T ∈ A) :
    Promise P A (watch P T) := by
  have hS := (mem_trees.mp ht).2
  obtain ⟨-, hs⟩ := mem_proms.mp (single_mem ht)
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hS.2.1
  obtain ⟨z, hz, hdz, -⟩ := exists_restrict hS hx (omega_subset_aleph1In ZFSet.omega_zero)
    (ZFSet.empty_subset _)
  have he : z = ∅ := by
    ext a
    refine ⟨fun h ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨i, j, rfl⟩ := (tree_isFunction hS hz).1 _ h
    exact (ZFSet.notMem_empty _ (hdz ▸ (show i ∈ dom z from mem_dom.mpr ⟨_, h⟩))).elim
  subst z
  have hZ : {ZFSet.pair T ∅} ∈ fins V := (ZFSet.pair_mem_prod.mp
    (hs.1 ((mem_single ht).mpr ⟨_, hz, rfl, rfl⟩))).2
  refine ⟨⟨prod_mem P.P_mem (mem_proms.mp (single_mem ht)).1, fun v hv ↦ ?_,
    fun p q t hqp hv ↦ ?_⟩, ⟨_, hZ, ?_, fun p hp β _ t _ hh ↦ ?_⟩,
    fun p _ β hb t ht hh ↦ ?_, fun p hp β hb t ht hh γ hγ hle ↦ ?_⟩
  · obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hv
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hs.1 hu⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hqp.mem_left, (ZFSet.pair_mem_prod.mp hv).2⟩
  · exact fun c hc ↦ ⟨_, ha, _, hz, ZFSet.mem_singleton.mp hc⟩
  · obtain ⟨-, y, -, -, rfl⟩ := (gives_watch ht).mp hh
    exact fun c hc ↦ ⟨_, ZFSet.mem_singleton.mpr rfl,
      ZFSet.mem_singleton.mp hc ▸ nodeLe_pair.mpr ⟨rfl, ZFSet.empty_subset _⟩⟩
  · exact (hs.2 _ hb _ ht (ZFSet.pair_mem_prod.mp hh).2).1
  obtain ⟨s, hs, hs', hst⟩ := (hs.2 _ hb _ ht (ZFSet.pair_mem_prod.mp hh).2).2 _ hγ hle
  exact ⟨p, hp, .refl hp, s, hs, ZFSet.pair_mem_prod.mpr ⟨hp, hs'⟩, hst⟩

/-- The empty tree label is enough to identify all nodes of a target. -/
theorem WatchesTree.change (h : WatchesTree P Z (ZFSet.pair T x)) :
    WatchesTree P Z (ZFSet.pair T y) := by
  intro p hp α hα s hs he
  obtain ⟨d, hd, _, _, h', S, z, rfl, rfl⟩ := h _ hp _ hα _ hs he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨_, hd, sameTree_pair.mpr rfl⟩

/-- A condition can be extended to watch any specified target tree. -/
theorem Condition.watch (h : Condition P A a F) (ht : T ∈ trees V) (ha : T ∈ A) :
    ∃ H, F ⊆ H ∧ Condition P A a H ∧ ∃ Z ∈ H, WatchesTree P Z (ZFSet.pair T ∅) := by
  by_cases hmark : ∃ x, ZFSet.pair T x ∈ a
  · obtain ⟨x, hx⟩ := hmark
    obtain ⟨Z, hz, hZ⟩ := h.watches _ hx
    exact ⟨F, fun _ h ↦ h, h, Z, hz, hZ.change⟩
  have hS := (mem_trees.mp ht).2
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hS.2.1
  obtain ⟨α, hα, hb, -⟩ := h.room
  obtain ⟨β, hβ, hαβ, hxβ⟩ := exists_aleph1In_upper hα (hS.isOrdinal_dom hx)
  obtain ⟨y, hy, hdy, -⟩ := hS.2.2.2.2.1 x hx β hβ hxβ
  have hy' := (mem_single ht).mpr ⟨y, hy, hdy, rfl⟩
  refine ⟨insert (CaptureMarks.watch P T) F, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
    h.record (watch_promise P ht ha) hβ (hb.raise hαβ) ?_, _, ZFSet.mem_insert _ _,
    fun p _ γ _ t _ he ↦ ?_⟩
  · intro p hp
    refine ⟨_, hp, .refl hp, _, (pair_mem_pairSep.mp hy').2.1,
      ZFSet.pair_mem_prod.mpr ⟨hp, hy'⟩, fun c hc d hd hdc ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp hc
    obtain ⟨_, z, rfl, _, _, h', rfl, -⟩ := hdc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact hmark ⟨_, hd⟩
  obtain ⟨-, z, -, -, rfl⟩ := (gives_watch ht).mp he
  exact ⟨_, ZFSet.mem_singleton.mpr rfl, sameTree_pair.mpr rfl⟩

end TopologyByExample.Forcing.CaptureMarks
