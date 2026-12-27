/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Approximation

/-!
# Producing a closed embedding by successive approximations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.Banach.Shrinking

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] {P : (X → Y) → Prop}

/-- Choose the entire sequence of refinements. -/
theorem CanApproximate.exists_stages (h : CanApproximate P) (a : Stage P) :
    ∃ s : ℕ → Stage P, s 0 = a ∧
      ∀ n, (s n).Refines (s (n + 1)) (1 / ((n : ℝ) + 1)) := by
  choose d hd using fun (n : ℕ) (b : Stage P) ↦ Stage.exists_refinement h b
    (ε := 1 / ((n : ℝ) + 1)) (by positivity)
  exact ⟨Nat.rec a d, rfl, fun n ↦ hd n _⟩

variable [CompleteSpace X] [CompleteSpace Y]

/-- The limit is a closed embedding with the initial error bound. -/
theorem Stage.exists_limit {a : ℕ → Stage P}
    (hs : ∀ n, (a n).Refines (a (n + 1)) (1 / ((n : ℝ) + 1)))
    (hb : ∀ y, (a 0).r y ≤ 1) :
    ∃ g : X → Y, IsClosedEmbedding g ∧ TendstoUniformly (fun n ↦ (a n).f) g atTop ∧
      ∀ x, dist ((a 0).f x) (g x) ≤ (a 0).r ((a 0).f x) := by
  obtain ⟨g, hg, hu⟩ := Frechet.geometric_limit (fun n ↦ (a n).f) (fun n ↦ (a n).cont)
    (fun n x ↦ ((hs n).1 x).trans ((half_le_self ((a n).pos _).le).trans
      (allowance hs hb x n)))
  have hm (n x) : dist ((a n).f x) (g x) ≤ (a n).r ((a n).f x) := by
    apply le_of_tendsto (tendsto_const_nhds.dist (hu.tendsto_at x))
    filter_upwards [eventually_ge_atTop n] with m hnm
    exact (le_add_of_nonneg_right ((a m).pos ((a m).f x)).le).trans
      (dist_add_allowance hs x hnm)
  refine ⟨g, isClosedEmbedding_of_atScale hg fun ε hε y ↦ ?_, hu, hm 0⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨V, hv, he⟩ := (hs n).2.2 g (hm _) y
  exact ⟨V, hv, fun _ _ hx hy ↦ (he _ _ hx hy).trans hn⟩

/-- Arbitrarily fine approximations at one scale give closed embeddings
arbitrarily near the initial map. The embedding belongs to the uniform
closure of the chosen class. -/
theorem CanApproximate.exists_isClosedEmbedding (h : CanApproximate P)
    {f : X → Y} (hf : P f) (hc : Continuous f)
    {U : Set (Y × Y)} (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U) :
    ∃ g : X → Y, IsClosedEmbedding g ∧ (∀ x, (f x, g x) ∈ U) ∧
      ∃ a : ℕ → X → Y, (∀ n, P (a n)) ∧ TendstoUniformly a g atTop := by
  obtain ⟨r, hr, hp, -, hu⟩ := Frechet.exists_tolerance ho hd
  let b : Stage P := ⟨f, hf, hc, fun y ↦ min (r y) 1, hr.min continuous_const,
    fun y ↦ lt_min (hp _) zero_lt_one⟩
  obtain ⟨a, ha, hs⟩ := h.exists_stages b
  obtain ⟨g, he, ht, hg⟩ := Stage.exists_limit hs (fun y ↦ by rw [ha]; exact min_le_right _ _)
  refine ⟨g, he, fun x ↦ ?_, fun n ↦ (a n).f, fun n ↦ (a n).mem, ht⟩
  rw [ha] at hg
  have hle : dist (f x) (g x) ≤ r (f x) := (hg x).trans (min_le_left _ _)
  exact hu (f x) _ _ (by rw [dist_self]; linarith [hp (f x)]) (by linarith [hp (f x)])

end TopologyByExample.Banach.Shrinking
