/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Coding
public import TopologyByExample.Forcing.SequentialModels.LeastOrder

/-!
# Recognising a coded copy of an order

For an order on any ambient set, being a coded copy of a given
forcing is equivalent to equality of the order relation with that
defined by a listing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals.Coding

open TransitiveModel NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q P : ForcingPoset V}
variable {X r κ s : ZFSet.{u}}

theorem eq_codedOrder (A : Coding Q P) : Q.le = codedOrder P A.s A.κ := by
  have h : ∀ x y, ZFSet.pair x y ∈ Q.le ↔ ZFSet.pair x y ∈ codedOrder P A.s A.κ := by
    intro x y
    rw [A.lists.mem_codedOrder, ← A.carrier]
    exact ⟨fun h ↦ ⟨(ForcingPoset.Le.mem_left (poset := Q) h),
      ForcingPoset.Le.mem_right (poset := Q) h, (A.copy.le_iff _ (ForcingPoset.Le.mem_left
        (poset := Q) h) _ (ForcingPoset.Le.mem_right (poset := Q) h)).mp h⟩,
        fun ⟨hx, hy, h⟩ ↦ (A.copy.le_iff _ hx _ hy).mpr h⟩
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
    exact (h x y).mp hz
  · obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (A.lists.isOrderOn.1 hz)
    exact (h x y).mpr hz

/-- Recover a coding for an order defined by a listing. -/
def of_lists (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) (hκ : κ ∈ V) (hs : s ∈ V)
    (h : Lists κ s (code P)) (he : r = codedOrder P s κ) :
    Coding (orderPoset hX hr ho) P := by
  subst r
  have hp : (orderPoset hX hr ho).P = coded s κ := by
    ext p
    rw [mem_orderPoset]
    refine ⟨fun h' ↦ (h.mem_codedOrder.mp h'.2).1, fun h' ↦ ?_⟩
    have hm := h.mem_codedOrder.mpr ⟨h', h', .refl (apply_mem_codomain h.isFunc_standsMap h')⟩
    exact ⟨(ZFSet.pair_mem_prod.mp (ho.1 hm)).1, hm⟩
  have hq : orderPoset hX hr ho =
      orderPoset (pairs_mem hκ) (codedOrder_mem hκ hs) h.isOrderOn := by
    refine ForcingPoset.ext (ZFSet.ext fun p ↦ ?_) rfl rfl
    rw [mem_orderPoset, mem_orderPoset]
    exact ⟨fun h' ↦ ⟨(ZFSet.pair_mem_prod.mp (h.isOrderOn.1 h'.2)).1, h'.2⟩,
      fun h' ↦ ⟨(ZFSet.pair_mem_prod.mp (ho.1 h'.2)).1, h'.2⟩⟩
  exact ⟨κ, s, hκ, hs, h, hp, hq.symm ▸ h.isCopy hκ hs⟩

theorem nonempty_iff (hX : X ∈ V) (hr : r ∈ V) (ho : IsOrderOn X r) :
    Nonempty (Coding (orderPoset hX hr ho) P) ↔
      ∃ κ ∈ V, ∃ s ∈ V, Lists κ s (code P) ∧ r = codedOrder P s κ :=
  ⟨fun ⟨A⟩ ↦ ⟨A.κ, A.κ_mem, A.s, A.s_mem, A.lists, A.eq_codedOrder⟩,
    fun ⟨_, hκ, _, hs, h, he⟩ ↦ ⟨of_lists hX hr ho hκ hs h he⟩⟩

end TopologyByExample.Forcing.NoNewReals.Coding
