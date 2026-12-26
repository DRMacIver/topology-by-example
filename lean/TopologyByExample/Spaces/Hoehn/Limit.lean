/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Fold
public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# The inverse limit of the turning maps

We keep explicit composites between arbitrary stages. The outer-half
proximity relation is preserved by every such composite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open SequentialInverseLimit

/-- The sequence of maps used to form the continuum. -/
def system (n : ℕ) : C(T, T) := ⟨fold n, continuous_fold n⟩

/-- The five-arm version of Hoehn's example. -/
abbrev Space := Limit (X := fun _ ↦ T) system

/-- A compatible metric on the inverse limit. -/
abbrev metric : MetricSpace Space := TopologicalSpace.metrizableSpaceMetric _

/-- A coordinate projection. -/
abbrev stage (n : ℕ) : C(Space, T) := projection (X := fun _ ↦ T) system n

theorem surjective_stage (n : ℕ) : Surjective (stage n) :=
  surjective_projection (X := fun _ ↦ T) system fold_surjective n

instance : Nontrivial Space := (surjective_stage 0).nontrivial

@[simp] theorem fold_stage (n : ℕ) (x : Space) :
    fold n (stage (n + 1) x) = stage n x := x.property n

theorem image_stage (A : Set Space) (n : ℕ) : fold n '' (stage (n + 1) '' A) = stage n '' A := by
  rw [image_image]
  congr 1
  exact funext (fold_stage n)

/-- Composition from level `n` down to level `k`, extended by the identity for `n ≤ k`. -/
def down (k : ℕ) : ℕ → T → T
  | 0 => id
  | n + 1 => if k ≤ n then down k n ∘ fold n else id

variable {k n : ℕ}

@[simp] theorem down_self (k : ℕ) : down k k = id := by
  cases k with
  | zero => rfl
  | succ k => rw [down, ite_eq_right (by omega)]

theorem down_succ (h : k ≤ n) : down k (n + 1) = down k n ∘ fold n :=
  ite_eq_left h

theorem down_first (h : k < n) : down k n = fold k ∘ down (k + 1) n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ h) with rfl | hn
    · rw [down_succ le_rfl, down_self, down_self, id_comp, comp_id]
    · rw [down_succ hn.le, ih hn, down_succ (show k + 1 ≤ n from hn), comp_assoc]

@[fun_prop] theorem continuous_down (k n : ℕ) : Continuous (down k n) := by
  induction n with
  | zero => exact continuous_id
  | succ n ih =>
    rw [down]
    split
    · exact ih.comp (continuous_fold _)
    · exact continuous_id

theorem down_stage (h : k ≤ n) (x : Space) : down k n (stage n x) = stage k x := by
  induction n, h using Nat.le_induction with
  | base => simp
  | succ n h ih => rw [down_succ h, comp_apply, fold_stage, ih]

theorem Near.down_map (k n : ℕ) {ε : ℝ} {x y : T} (h : Near ε x y) :
    Near ε (down k n x) (down k n y) := by
  induction n generalizing x y with
  | zero => exact h
  | succ n ih =>
    rw [down]
    split
    · exact ih (h.fold_map n)
    · exact h

end TopologyByExample.Hoehn
