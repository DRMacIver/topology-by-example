/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.IdempotentLimit
public import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# Transferring upper limits of distances to a single self-map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {X ι : Type*} [MetricSpace X] {f : X → X} {a : Stream' ℕ}

/-- Upper limit at most b for the distances between iterates whose
indices are one more than sums from a nonempty finite subsequence. -/
def SumBound (a : Stream' ℕ) (f : X → X) (x y : X) (b : ℝ) : Prop :=
  ∀ r > b, ∀ᶠ n : ℕ in atTop, Hindman.FS a n → dist (f^[n + 1] x) (f^[n + 1] y) ≤ r

/-- An ordinary upper limit bound implies the bound along the
successors of finite sums. -/
theorem sumBound_of_eventually {x y : X} {b : ℝ}
    (h : ∀ r > b, ∀ᶠ n : ℕ in atTop, dist (f^[n] x) (f^[n] y) ≤ r) :
    SumBound a f x y b := by
  intro r hr
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h _ hr)
  exact (eventually_ge_atTop N).mono fun n hn _ ↦ hN _ (hn.trans n.le_succ)

variable [CompactSpace X]

/-- One selected map preserves the fixed points and the continuous
commuting maps and meets all pointwise upper bounds simultaneously. -/
theorem select_metric_limit (ha : ∀ i, 0 < a i) (hf : Continuous f) :
    ∃ g : X → X, (∀ x, g x = x ↔ f x = x) ∧
      (∀ h : X → X, Continuous h → Function.Commute h f → Function.Commute h g) ∧
      ∀ x y b, SumBound a f x y b → dist (g x) (g y) ≤ b := by
  obtain ⟨g, hg, hc, hl⟩ := select_limit ha hf
  refine ⟨g, hg, hc, fun x y b h ↦ ?_⟩
  by_contra! hn
  obtain ⟨r, hr, hr'⟩ := exists_between hn
  exact hr'.not_ge (hl {k | dist (k x) (k y) ≤ r}
    (isClosed_le ((continuous_apply x).dist (continuous_apply y)) continuous_const) (h _ hr))

/-- Commuting families under pointwise asymptotic bounds may be
replaced by commuting nonexpansive maps with the same fixed sets. -/
theorem select_commuting_limits {F : ι → X → X} {a : ι → Stream' ℕ}
    (ha : ∀ i n, 0 < a i n) (hf : ∀ i, Continuous (F i))
    (hm : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, SumBound (a i) (F i) x y (dist x y)) :
    ∃ G : ι → X → X, (∀ i x, G i x = x ↔ F i x = x) ∧
      (∀ i j, Function.Commute (G i) (G j)) ∧
      ∀ i x y, dist (G i x) (G i y) ≤ dist x y := by
  choose G he hc hl using fun i ↦ select_metric_limit (ha i) (hf i)
  have hle (i x y) : dist (G i x) (G i y) ≤ dist x y := hl i _ _ _ (hd i x y)
  have hG (i) : Continuous (G i) := by
    refine LipschitzWith.continuous (K := 1) (LipschitzWith.of_dist_le_mul ?_)
    exact fun x y ↦ by simpa using hle i x y
  exact ⟨G, he, fun i j ↦ hc j _ (hG i) (hc i _ (hf j) (hm j i)).symm, hle⟩

end TopologyByExample.PlanarLipschitz
