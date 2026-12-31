/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Union

/-!
# The decisions depend only on earlier coordinates

A table at a coordinate refers to earlier conditions only. Every
colour agreement used before a cut in the iteration is thus retained
on restricting the condition to that initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c e p q r t v x y z B : ZFSet.{u}}
  {D : Edges.{u}}

/-- Restriction to the coordinates strictly before a. -/
def part (V : Set ZFSet.{u}) [TransitiveModel V] (p a : ZFSet.{u}) :=
  restrict p (ZFSet.prod a (aleph1In V))

theorem mark_part : mark c x v ∈ part V p a ↔ mark c x v ∈ p ∧ c ∈ a ∧ x ∈ aleph1In V := by
  rw [mark, part, pair_mem_restrict, ZFSet.pair_mem_prod]

theorem part_mem (hp : p ∈ V) (ha : a ∈ V) : part V p a ∈ V :=
  restrict_mem hp (prod_mem ha aleph1In_mem)

theorem part_sub : part V p a ⊆ p := fun _ h ↦ (mem_restrict.mp h).1

theorem part_mono (h : p ⊆ q) : part V p a ⊆ part V q a :=
  fun _ hx ↦ mem_restrict.mpr ((mem_restrict.mp hx).imp_left fun ht ↦ h ht)

theorem part_in (hab : a ⊆ b) : part V p a ⊆ part V p b := by
  intro x hx
  obtain ⟨h, y, hy, v, rfl⟩ := mem_restrict.mp hx
  obtain ⟨c, hc, i, hi, rfl⟩ := ZFSet.mem_prod.mp hy
  exact mark_part.mpr ⟨h, hab hc, hi⟩

theorem part_part (hab : a ⊆ b) : part V (part V p b) a = part V p a :=
  restrict_restrict_of_subset fun _ h ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hab hx, hy⟩

theorem section_sub (ht : t ⊆ entries V a) (h : t ⊆ p) : t ⊆ part V p a := by
  intro x hx
  obtain ⟨y, hy, v, _, rfl⟩ := ZFSet.mem_prod.mp (ht hx)
  exact pair_mem_restrict.mpr ⟨h hx, hy⟩

theorem part_id (hp : p ⊆ entries V a) : part V p a = p :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ part_sub h, fun h ↦ section_sub hp (fun _ h ↦ h) h⟩

theorem function_union (hp : IsFunction p) (hq : IsFunction q)
    (h : ∀ x y z, ZFSet.pair x y ∈ p → ZFSet.pair x z ∈ q → y = z) :
    IsFunction (p ∪ q) := by
  refine ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hp.1 x) (hq.1 x), fun x y z hy hz ↦ ?_⟩
  rcases ZFSet.mem_union.mp hy with hy | hy <;> rcases ZFSet.mem_union.mp hz with hz | hz
  · exact hp.2 _ _ _ hy hz
  · exact h _ _ _ hy hz
  · exact (h _ _ _ hz hy).symm
  · exact hq.2 _ _ _ hy hz

theorem compat_part (hp : IsFunction p) (ht : t ⊆ entries V a)
    (h : IsFunction (part V p a ∪ t)) : IsFunction (p ∪ t) := by
  refine function_union hp (sub_function h (right_union _ _)) fun _ _ _ hy hz ↦
    h.2 _ _ _ (left_union _ _ ?_) (right_union _ _ hz)
  exact pair_mem_restrict.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (ht hz)).1⟩

theorem entries_mono (hab : a ⊆ b) : entries V a ⊆ entries V b := by
  intro x hx
  obtain ⟨y, hy, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨c, hc, i, hi, rfl⟩ := ZFSet.mem_prod.mp hy
  exact mem_entries.mpr ⟨⟨hab hc, hi⟩, hv⟩

namespace Edges

/-- The table at each coordinate mentions only conditions strictly before it. -/
structure Tables (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (B b : ZFSet.{u}) :
    Prop where
  /-- The index of the tables. -/
  mem : B ∈ V
  /-- Every listed positive decision uses an earlier condition. -/
  earlier : ∀ c ∈ b, ∀ t ∈ ran (apply B c), D.Legal V B c t

theorem Tables.prefix (h : D.Tables V B b) (hab : a ⊆ b) : D.Tables V B a :=
  ⟨h.mem, fun _ hc ↦ h.earlier _ (hab hc)⟩

theorem Tables.same (h : D.Tables V B b) (hp : IsFunction p)
    (ha : ZFSet.IsOrdinal a) (hab : a ⊆ b) (hc : c ∈ a)
    (hs : Same B c p x y) : Same B c (VariableLadders.part V p a) x y := by
  have hu (t) (ht : t ∈ ran (apply B c)) : t ⊆ entries V a :=
    fun _ hx ↦ entries_mono (ha.subset_of_mem hc) ((h.earlier _ (hab hc) _ ht).sub hx)
  have hy (z) (hz : Yes B c p z) : Yes B c (VariableLadders.part V p a) z := by
    obtain ⟨t, ht, hh, ht'⟩ := hz
    exact ⟨t, ht, hh, section_sub (hu t ht) ht'⟩
  have hn (z) (hz : No B c p z) : No B c (VariableLadders.part V p a) z :=
    fun t ht hh hf ↦ hz _ ht hh (compat_part hp (hu t ht) hf)
  exact hs.imp (fun h ↦ ⟨hy _ h.1, hy _ h.2⟩) (fun h ↦ ⟨hn _ h.1, hn _ h.2⟩)

theorem Legal.prefix (hp : D.Legal V B b p) (h : D.Tables V B b) (ham : a ∈ V)
    (ha : ZFSet.IsOrdinal a) (hab : a ⊆ b) : D.Legal V B a (VariableLadders.part V p a) := by
  have hm := part_mem hp.mem ham
  refine ⟨hm, ?_, isCountableIn_of_subset hm hp.mem part_sub hp.count,
    isFunction_restrict hp.fn, fun c hc e he ↦ ?_⟩
  · intro x hx
    obtain ⟨hx', y, hy, v, rfl⟩ := mem_restrict.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hp.sub hx')).2⟩
  · obtain ⟨k, hk, ho⟩ := hp.obeys _ (hab hc) _ he
    exact ⟨k, hk, fun _ hi hki _ hv hx ↦ (ho _ hi hki _ hv (part_sub hx)).imp_right
      (h.same hp.fn ha hab hc)⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
