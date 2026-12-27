/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Raw
public import TopologyByExample.Spaces.Hoehn.Mountain
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Compatible choices of parametrization

At each level, an already chosen interval parametrization is retained.
Approximate synchronization supplies a new parametrization and a map from
the new interval back to the old one. We control the error after projection
to every earlier coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open unitInterval

/-- An endpoint-preserving change of parameter, allowed to backtrack. -/
structure Parameter where
  /-- The continuous change of parameter. -/
  map : C(I, I)
  start : map 0 = 0
  finish : map 1 = 1

theorem Parameter.onto (p : Parameter) : Surjective p.map := by
  intro u
  have h := intermediate_value_univ 0 1 p.map.continuous
  rw [p.start, p.finish] at h
  exact h (show u ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)

/-- Uniform control of the transition to the next parametrization. -/
def Fits (n : ℕ) (p q : Parameter) (g : C(I, I)) : Prop :=
  ∀ k ≤ n, ∀ s, dist (down k (n + 1) (raw (n + 1) (q.map s)))
    (down k n (raw n (p.map (g s)))) ≤ 2 * tolerance n

private theorem modulus (n : ℕ) :
    ∃ δ > 0, ∀ u v : I, dist u v < δ →
      ∀ k ≤ n, dist (down k n (raw n u)) (down k n (raw n v)) < tolerance n := by
  let f (s : I) (i : Fin (n + 1)) := down i.val n (raw n s)
  have hc : Continuous f := continuous_pi fun i ↦
    (continuous_down _ n).comp (raw n).continuous
  obtain ⟨δ, hd, h⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc) (tolerance n) (tolerance_pos n)
  exact ⟨δ, hd, fun u v hu k hk ↦ (dist_le_pi_dist (f u) (f v) ⟨k, by omega⟩).trans_lt (h hu)⟩

theorem next_parameter (n : ℕ) (p : Parameter) : ∃ q g, Fits n p q g := by
  obtain ⟨δ, hd, h⟩ := modulus n
  obtain ⟨a, b, ha, ha', hb⟩ := raw_match n
  obtain ⟨c, g, hc, hc', hg⟩ := approximate_lift p.map b p.start p.finish hd
  let q : Parameter := ⟨a.comp c, by simp [hc, ha], by simp [hc', ha']⟩
  refine ⟨q, g, ?_⟩
  intro k hk s
  have h₁ := ((hb (c s)).down_map k n).dist_le (tolerance_pos n).le
  have h₂ := h _ _ (hg s) k hk
  rw [down_succ hk, comp_apply, two_mul]
  refine (dist_triangle _ (down k n (raw n (b (c s)))) _).trans (add_le_add h₁ ?_)
  rw [dist_comm]
  exact h₂.le

/-- Surjective paths with a summable error bound after all earlier projections. -/
structure Approximation where
  /-- A path covering the star at each level. -/
  path : ℕ → C(I, T)
  /-- Bonding maps between the parameter intervals. -/
  bond : ℕ → C(I, I)
  onto : ∀ n, Surjective (path n)
  error : ∀ n k, k ≤ n → ∀ s, dist (down k (n + 1) (path (n + 1) s))
    (down k n (path n (bond n s))) ≤ 2 * tolerance n

theorem approximation : Nonempty Approximation := by
  choose q g h using next_parameter
  let p : ℕ → Parameter := Nat.rec ⟨ContinuousMap.id _, rfl, rfl⟩ q
  exact ⟨⟨fun n ↦ (raw n).comp (p n).map, fun n ↦ g n (p n),
    fun n ↦ (raw_surjective n).comp (p n).onto, fun n ↦ h n (p n)⟩⟩

end TopologyByExample.Hoehn
