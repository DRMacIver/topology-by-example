/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Stabilize
public import TopologyByExample.Forcing.Cichon.System.Over
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Countably closed forcing preserves the countable chain condition

Each antichain of the old order in the extension belongs to the ground
model. To prove this, represent membership by a monotone ground relation.
Densely often the labels it gives are either already inconsistent with
being an antichain, or stable under every strengthening. The generic
filter must meet the latter alternative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IsGeneric

open TransitiveModel ZFSet

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- No new antichains of a ccc order appear after a countably closed forcing. -/
theorem over_antichain (hg : IsGeneric P G) (hP : IsSigmaClosed M.carrier P)
    (hQ : HasCCC M.carrier Q) {A : ZFSet.{u}}
    (hA : A ∈ (M.extend P hg).carrier) (ha : (Q.over hg.base_subset).IsAntichain A) :
    A ∈ M.carrier := by
  obtain ⟨E, hE, hm, he⟩ := exists_decisions M P hg hA Q.P_mem
  let Good (p : ZFSet.{u}) := ∀ x ∈ Q.P, ∀ y ∈ Q.P, x ≠ y →
    pair p x ∈ E → pair p y ∈ E → Q.Incompat x y
  let Stable (p : ZFSet.{u}) := ∀ q ∈ P.P, P.Le q p → ∀ x ∈ Q.P, pair q x ∈ E → pair p x ∈ E
  have d (i j : ℕ) := Delta0Pred.pair_mem_const trans nonempty hE i j
  have hgood : Definable1 M.carrier Good :=
    (Delta0Pred.ball_const trans Q.P_mem (Delta0Pred.ball_const trans Q.P_mem
      ((Delta0Pred.eq nonempty 1 0).not.imp
        ((d 2 1).imp ((d 2 0).imp (Q.delta0_incompat 1 0)))))).toDefinable
  have hstable : Definable1 M.carrier Stable :=
    (Delta0Pred.ball_const trans P.P_mem ((P.delta0_le 0 1).imp
      (Delta0Pred.ball_const trans Q.P_mem ((d 1 0).imp (d 2 0))))).toDefinable
  have hdense : ∀ p ∈ P.P, P.Le p P.one → ∃ q ∈ P.P, P.Le q p ∧ (Good q → Stable q) := by
    intro p hp _
    by_cases h : ∀ q ∈ P.P, P.Le q p → Good q
    · obtain ⟨q, hq, hqp, hs⟩ := Easton.stabilize hP hQ hE hm hp h
      exact ⟨q, hq, hqp, fun _ ↦ hs⟩
    push Not at h
    obtain ⟨q, hq, hqp, hn⟩ := h
    exact ⟨q, hq, hqp, fun h ↦ (hn h).elim⟩
  obtain ⟨p, hp, hs, -⟩ := hg.meets_definable_denseBelow hg.one_mem
    (Q := fun p ↦ Good p → Stable p) (hgood.imp hstable) hdense
  have ht : Stable p := hs fun x hx y hy hn hpx hpy ↦
    ha.2 x ((he x hx).mpr ⟨p, hp, hpx⟩) y ((he y hy).mpr ⟨p, hp, hpy⟩) hn
  have hEq : A = ZFSet.sep (fun x ↦ pair p x ∈ E) Q.P := by
    ext x
    rw [mem_sep]
    refine ⟨fun hx ↦ ⟨ha.1 hx, ?_⟩, fun ⟨hx, hpx⟩ ↦ (he x hx).mpr ⟨p, hp, hpx⟩⟩
    obtain ⟨q, hq, hqx⟩ := (he x (ha.1 hx)).mp hx
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    exact ht r (hg.subset hr) hrp x (ha.1 hx) (hm _ _ _ hrq hqx)
  rw [hEq]
  exact sep_mem_of_definable (P := fun x ↦ pair p x ∈ E)
    ((d 0 1).spec (trans P.P_mem (hg.subset hp))).toDefinable Q.P_mem

/-- The old ccc order is still ccc inside the countably closed extension. -/
theorem over_ccc (hg : IsGeneric P G) (hP : IsSigmaClosed M.carrier P)
    (hQ : HasCCC M.carrier Q) :
    HasCCC (M.extend P hg).carrier (Q.over hg.base_subset) := by
  intro A hA ha
  obtain ⟨f, hf, hi⟩ := hQ A (hg.over_antichain hP hQ hA ha) ha
  exact ⟨f, hg.base_subset hf, hi⟩

end TopologyByExample.Forcing.IsGeneric
