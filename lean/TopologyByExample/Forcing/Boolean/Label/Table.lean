/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic

/-!
# The ground relation on pairs of conditions

Once the comparison table is available in the ground, no further
coding hypothesis is needed to form the two-stage order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {L : GroundLabels M}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}

/-- Decode a comparison using the stronger first coordinate. -/
def order : ZFSet.{u} :=
  ZFSet.pairSep (fun a b =>
    ∃ p ∈ P.P, ∃ q ∈ P.P, ∃ x ∈ L.X, ∃ y ∈ L.X,
      a = ZFSet.pair p x ∧ b = ZFSet.pair q y ∧ P.Le p q ∧
      ∃ t ∈ ZFSet.prod L.X L.X, t = ZFSet.pair x y ∧ ZFSet.pair p t ∈ F.table)
    (ZFSet.prod P.P L.X) (ZFSet.prod P.P L.X)

theorem order_mem : F.order ∈ M := by
  apply pairSep_mem _ (prod_mem P.P_mem L.mem) (prod_mem P.P_mem L.mem)
  exact (Delta0Pred.bex_const trans P.P_mem (Delta0Pred.bex_const trans P.P_mem
    (Delta0Pred.bex_const trans L.mem (Delta0Pred.bex_const trans L.mem
      ((Delta0Pred.isPair trans nonempty 3 1 4).and
        ((Delta0Pred.isPair trans nonempty 2 0 5).and ((P.delta0_le 3 2).and
          (Delta0Pred.bex_const trans (prod_mem L.mem L.mem)
            ((Delta0Pred.isPair trans nonempty 2 1 0).and
              (Delta0Pred.pair_mem_const trans nonempty F.table_mem 4 0)))))))))).toDefinable

theorem order_subset : F.order ⊆ ZFSet.prod (ZFSet.prod P.P L.X) (ZFSet.prod P.P L.X) := by
  intro w hw
  obtain ⟨_, ha, _, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hw
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

theorem mem_order : ZFSet.pair (ZFSet.pair p x) (ZFSet.pair q y) ∈ F.order ↔
    P.Le p q ∧ x ∈ L.X ∧ y ∈ L.X ∧ ZFSet.pair p (ZFSet.pair x y) ∈ F.table := by
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, p', _, q', _, x', hx, y', hy, rfl, rfl, hpq, t, _, rfl, ht⟩ :=
      ZFSet.mem_pairSep.mp h
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact ⟨hpq, hx, hy, ht⟩
  · rintro ⟨hpq, hx, hy, ht⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hpq.mem_left, hx⟩, _,
      ZFSet.pair_mem_prod.mpr ⟨hpq.mem_right, hy⟩, rfl, _, hpq.mem_left, _, hpq.mem_right,
      x, hx, y, hy, rfl, rfl, hpq, _, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, ht⟩

end BooleanStage

end TopologyByExample.Forcing
