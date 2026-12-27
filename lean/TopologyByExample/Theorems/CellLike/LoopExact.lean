/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FiniteLift
public import TopologyByExample.Theorems.CellLike.LoopMap

/-!
# Exactness after looping

Lift a cycle through the loop projection. If its boundary is
a top square, the square root is again a cycle. Correcting the
lift by the top square of a primitive for that root gives a cycle
before looping. Exactness at two adjacent terms therefore implies
exactness at the first of them after looping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P Q R S : Generators} {p q n : ℕ}
  {u : P.Map Q} {v : Q.Map R} {w : R.Map S}

theorem Map.consecutive (h : w.comp v = 0) (x : Q.V p) :
    w.atDegree p (v.atDegree p x) = 0 := by
  rw [← comp_at, h, zero_at]

theorem Map.root_cycle (h : w.comp v = 0) {x : Q.V (p + p)} {y : R.V p}
    (he : R.apply (SqOp.top p) y = v.atDegree _ x) : w.atDegree p y = 0 := by
  apply S.top_injective p
  rw [map_zero, ← w.natural, he, consecutive h]

theorem Map.cycle_lift (h : w.comp v = 0)
    (he : ∀ k, n = k + 1 + k → Fills v w (k + 1))
    {x : Q.loop.V n} (hx : v.loop.atDegree n x = 0) :
    ∃ y : Q.V (n + 1), v.atDegree _ y = 0 ∧ Q.down n y = x := by
  obtain ⟨y, rfl⟩ := Q.down_surjective n x
  rw [v.loop_down] at hx
  rcases split_parity n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · exact ⟨y, down_odd hx, rfl⟩
  · obtain ⟨z, hz⟩ := down_even hx
    have hcycle : w.atDegree _ z = 0 := root_cycle h hz
    obtain ⟨a, rfl⟩ := he k rfl z hcycle
    refine ⟨y + Q.apply (SqOp.top (k + 1)) a, ?_, ?_⟩
    · rw [map_add, v.natural, hz, twice_zero]
    · rw [map_add, down_top a, add_zero]

theorem Fills.loop (hu : Fills u v (n + 1)) (hw : w.comp v = 0)
    (hv : ∀ k, n = k + 1 + k → Fills v w (k + 1)) : Fills u.loop v.loop n := by
  intro x hx
  obtain ⟨y, hy, rfl⟩ := Map.cycle_lift hw hv hx
  obtain ⟨z, rfl⟩ := hu _ hy
  exact ⟨P.down n z, u.loop_down _⟩

theorem Bounded.loop (hu : Bounded u v) (hv : Bounded v w) (hw : w.comp v = 0) :
    Bounded u.loop v.loop := by
  obtain ⟨m, hm⟩ := hu
  obtain ⟨l, hl⟩ := hv
  refine ⟨m + l + l, fun n hn ↦ ?_⟩
  exact (hm (n + 1) (by omega)).loop hw (fun k h ↦ hl (k + 1) (by omega))

theorem Fills.loop_bottom (hu : Fills u v (n + 1)) (hv : v = 0) :
    Fills u.loop v.loop n := by
  subst v
  intro x _
  obtain ⟨y, rfl⟩ := Q.down_surjective _ x
  obtain ⟨z, rfl⟩ := hu y rfl
  exact ⟨P.down n z, u.loop_down _⟩

theorem Bounded.loop_bottom (hu : Bounded u v) (hv : v = 0) :
    Bounded u.loop v.loop := by
  obtain ⟨m, hm⟩ := hu
  exact ⟨m, fun n hn ↦ (hm _ (hn.trans (Nat.le_succ _))).loop_bottom hv⟩

end Generators

end TopologyByExample.CellLike
