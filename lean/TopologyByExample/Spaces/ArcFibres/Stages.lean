/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Fold

/-!
# Choosing the scales of successive folds

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Radius at a stage together with the maps back to earlier coordinates. -/
structure Stage where
  /-- Maximum displacement of the next bonding map. -/
  size : ℝ
  /-- The displacement scale is positive. -/
  pos : 0 < size
  /-- All scales are small compared with the unit interval. -/
  small : size ≤ 1 / 4
  /-- Composites including the current coordinate. -/
  prev : ℕ → C(I, I)

/-- A scale small enough to control the first n+1 coordinates. -/
def Stage.controls (S : Stage) (n : ℕ) (r : ℝ) : Prop :=
  ∀ i ≤ n, ∀ a b, dist a b ≤ 16 * r → dist (S.prev i a) (S.prev i b) < 1 / (n + 1 : ℝ)

theorem Stage.exists_next (S : Stage) (n : ℕ) :
    ∃ (r : ℝ) (f : C(I, I)), 0 < r ∧ r < S.size / 8 ∧ S.controls n r ∧ Fold S.size r f := by
  let F (x : I) (i : Fin (n + 1)) := S.prev i x
  have hF : Continuous F := continuous_pi fun i ↦ (S.prev i).continuous
  obtain ⟨δ, hδ, hh⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hF)
    _ (show 0 < 1 / (n + 1 : ℝ) by positivity)
  let r := min (δ / 32) (S.size / 16)
  have hs := S.pos
  have hr : 0 < r := by unfold r; positivity
  have h₁ : r ≤ δ / 32 := min_le_left _ _
  have h₂ : r ≤ S.size / 16 := min_le_right _ _
  obtain ⟨f, hf⟩ := exists_fold hs (by linarith [S.small]) hr (by linarith)
  refine ⟨r, f, hr, by linarith, ?_, hf⟩
  intro i hi a b h
  exact (dist_le_pi_dist (F a) (F b) ⟨i, by omega⟩).trans_lt (hh (by linarith))

/-- Choose the entire next stage, recording the recursion of the earlier projections. -/
theorem Stage.next (S : Stage) (n : ℕ) :
    ∃ (T : Stage) (f : C(I, I)), T.size < S.size / 8 ∧ S.controls n T.size ∧
      Fold S.size T.size f ∧ T.prev (n + 1) = .id I ∧
      ∀ i ≤ n, T.prev i = (S.prev i).comp f := by
  obtain ⟨r, f, hr, hr', hc, hf⟩ := S.exists_next n
  let T : Stage := ⟨r, hr, by linarith [S.small], fun i ↦
    if i ≤ n then (S.prev i).comp f else .id I⟩
  exact ⟨T, f, hr', hc, hf, by simp [T], fun i hi ↦ by simp [T, hi]⟩

/-- Data at coordinate n. -/
def stage : ℕ → Stage :=
  Nat.rec ⟨1 / 4, by norm_num, le_rfl, fun _ ↦ .id I⟩ fun n S ↦ (S.next n).choose

/-- The nth bonding map of the decomposed continuum. -/
def bond (n : ℕ) : C(I, I) := ((stage n).next n).choose_spec.choose

/-- The displacement scale at coordinate n. -/
def radius (n : ℕ) := (stage n).size

theorem stage_spec (n : ℕ) : radius (n + 1) < radius n / 8 ∧
    (stage n).controls n (radius (n + 1)) ∧ Fold (radius n) (radius (n + 1)) (bond n) ∧
    (stage (n + 1)).prev (n + 1) = .id I ∧
    ∀ i ≤ n, (stage (n + 1)).prev i = ((stage n).prev i).comp (bond n) :=
  ((stage n).next n).choose_spec.choose_spec

end TopologyByExample.ArcFibres
