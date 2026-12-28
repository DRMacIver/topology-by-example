/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Table

/-!
# Two-step forcing from a coded Boolean order

Use pairs of an actual condition of the first poset and a label.
Composition of comparisons uses the transitivity inequality in the
internal Boolean algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {L : GroundLabels M}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}

theorem entry_refl (hp : p ∈ P.P) (hx : x ∈ L.X) :
    ZFSet.pair p (ZFSet.pair x x) ∈ F.table := by
  apply (F.entry hp ⟨x, hx⟩ ⟨x, hx⟩).mpr
  erw [F.refl]
  exact (P.openCode_top.symm ▸ hp : p ∈ P.openCode ⊤)

theorem entry_one (hp : p ∈ P.P) (hx : x ∈ L.X) :
    ZFSet.pair p (ZFSet.pair x L.one) ∈ F.table := by
  apply (F.entry hp ⟨x, hx⟩ 0).mpr
  erw [F.weakest]
  exact (P.openCode_top.symm ▸ hp : p ∈ P.openCode ⊤)

theorem entry_trans (h : P.Le p q) (hx : x ∈ L.X) (hy : y ∈ L.X) (hz : z ∈ L.X)
    (hxy : ZFSet.pair p (ZFSet.pair x y) ∈ F.table)
    (hyz : ZFSet.pair q (ZFSet.pair y z) ∈ F.table) :
    ZFSet.pair p (ZFSet.pair x z) ∈ F.table := by
  apply (F.entry h.mem_left ⟨x, hx⟩ ⟨z, hz⟩).mpr
  apply ForcingPoset.openCode_subset_iff.mpr (F.trans ⟨x, hx⟩ ⟨y, hy⟩ ⟨z, hz⟩)
  erw [ForcingPoset.openCode_inf (F.rel ⟨x, hx⟩ ⟨y, hy⟩).val (F.rel ⟨y, hy⟩ ⟨z, hz⟩).val]
  exact ZFSet.mem_inter.mpr ⟨(F.entry h.mem_left ⟨x, hx⟩ ⟨y, hy⟩).mp hxy,
    ForcingPoset.openCode_down ((F.entry h.mem_right ⟨y, hy⟩ ⟨z, hz⟩).mp hyz) h⟩

/-- First force with `P`, then with the order on the labels selected by the generic. -/
def total : ForcingPoset M where
  P := ZFSet.prod P.P L.X
  le := F.order
  one := ZFSet.pair P.one L.one
  P_mem := prod_mem P.P_mem L.mem
  le_mem := F.order_mem
  one_mem := pair_mem P.one_mem (trans L.mem L.one_mem)
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, L.one_mem⟩
  le_subset := F.order_subset
  le_refl := by
    intro a ha
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
    exact F.mem_order.mpr ⟨P.le_refl p hp, hx, hx, F.entry_refl hp hx⟩
  le_trans := by
    intro a b c h k
    obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (F.order_subset h)
    have hc := (ZFSet.pair_mem_prod.mp (F.order_subset k)).2
    obtain ⟨p, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨q, -, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨r, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hc
    obtain ⟨hpq, -, -, hxy⟩ := F.mem_order.mp h
    obtain ⟨hqr, -, -, hyz⟩ := F.mem_order.mp k
    exact F.mem_order.mpr ⟨hpq.trans hqr, hx, hz, F.entry_trans hpq hx hy hz hxy hyz⟩
  le_one := by
    intro a ha
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
    exact F.mem_order.mpr ⟨P.le_one p hp, hx, L.one_mem, F.entry_one hp hx⟩

theorem le_iff : F.total.Le (ZFSet.pair p x) (ZFSet.pair q y) ↔
    P.Le p q ∧ x ∈ L.X ∧ y ∈ L.X ∧ ZFSet.pair p (ZFSet.pair x y) ∈ F.table :=
  F.mem_order

end BooleanStage

end TopologyByExample.Forcing
