/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# A discrete orbit obstructing equinormality

A uniformly discrete orbit may consist of nonisolated points.
If group elements tending to the identity transport arbitrarily
late orbit points to one another, small perturbations of the orbit
give a second closed set. No continuous real function separating
the sets is uniformly continuous with respect to the action.

The argument abstracts the real ℓ⁴ example for Megrelishvili's
Question 3.5(b) by Lucas Wiman. Using a filter finer than the
tail filter accommodates spaces of bounded sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {X G : Type*} [MetricSpace X] [TopologicalSpace G] [One G]

/-- Two closed sets have disjoint saturations, but every continuous
separator has large displacement arbitrarily close to the identity. -/
def HasInseparableClosedSets (act : G → X → X) : Prop :=
  ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ (∀ g h, Disjoint (act g '' A) (act h '' B)) ∧
    ∀ f : X → ℝ, Continuous f → (∀ a ∈ A, f a = 0) → (∀ b ∈ B, f b = 1) →
      ∀ U ∈ 𝓝 (1 : G), ∃ g ∈ U, ∃ x, 1 / 2 < |f (act g x) - f x|

/-- A continuous surjective reparametrization that preserves the
identity transports the obstruction. -/
theorem HasInseparableClosedSets.map {H : Type*} [TopologicalSpace H] [One H]
    {act : G → X → X} {act' : H → X → X}
    (h : HasInseparableClosedSets act) (φ : G → H) (hc : Continuous φ)
    (hs : Function.Surjective φ) (h₁ : φ 1 = 1) (he : ∀ g x, act' (φ g) x = act g x) :
    HasInseparableClosedSets act' := by
  obtain ⟨A, B, ha, hb, hd, hm⟩ := h
  refine ⟨A, B, ha, hb, ?_, fun f hf hA hB U hu ↦ ?_⟩
  · intro g h
    obtain ⟨g, rfl⟩ := hs g
    obtain ⟨h, rfl⟩ := hs h
    rw [show act' (φ g) = act g from funext (he _), show act' (φ h) = act h from funext (he _)]
    exact hd _ _
  · obtain ⟨g, hg, x, hx⟩ := hm f hf hA hB (φ ⁻¹' U)
      ((hc.tendsto 1) (by rwa [h₁]))
    exact ⟨φ g, hg, x, by rwa [he]⟩

/-- Perturb a separated sequence, staying uniformly separated. -/
theorem exists_close_separated_sequence {a : ℕ → X}
    (ha : ∀ i j, i ≠ j → 1 ≤ dist (a i) (a j))
    (hb : ∀ i, ∀ ε : ℝ, 0 < ε → ∃ x, x ≠ a i ∧ dist x (a i) < ε) :
    ∃ b : ℕ → X, IsClosed (range b) ∧ (∀ i, b i ≠ a i ∧ dist (b i) (a i) < 1) ∧
      Tendsto (fun i ↦ dist (b i) (a i)) atTop (𝓝 0) := by
  choose b hn hd using (fun i ↦ hb i (min (1 / 4) (1 / ((i : ℝ) + 1))) (by positivity))
  have h (i) : dist (b i) (a i) < 1 / 4 := (lt_min_iff.mp (hd i)).1
  refine ⟨b, ?_, fun i ↦ ⟨hn i, (h i).trans (by norm_num)⟩,
    squeeze_zero (fun _ ↦ dist_nonneg) (fun i ↦ (lt_min_iff.mp (hd i)).2.le)
      tendsto_one_div_add_atTop_nhds_zero_nat⟩
  refine Metric.isClosed_of_pairwise_le_dist (ε := 1 / 2) (by norm_num) ?_
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
  have hij : i ≠ j := fun e ↦ hne (congrArg b e)
  linarith [ha i j hij, h i, h j, dist_triangle (a i) (b i) (a j),
    dist_triangle (b i) (b j) (a j), dist_comm (a i) (b i)]

/-- A uniform orbit separation and convergence test for failure
of equinormality. -/
theorem hasInseparableClosedSets_of_discrete_orbit
    {act : G → X → X} (hiso : ∀ g, Isometry (act g)) {a : ℕ → X}
    (ha : ∀ i j, i ≠ j → 1 ≤ dist (a i) (a j))
    (hb : ∀ i, ∀ ε : ℝ, 0 < ε → ∃ x, x ≠ a i ∧ dist x (a i) < ε)
    (hd : ∀ g h i j, dist (act g (a i)) (act h (a j)) < 1 → act g (a i) = act h (a j))
    {T : ℕ → ℕ → G} (hm : ∀ i j, act (T i j) (a j) = a i)
    {F : Filter ℕ} [F.NeBot] (hf : F ≤ atTop)
    (ht : Tendsto (fun p : ℕ × ℕ ↦ T p.1 p.2) (F ×ˢ F) (𝓝 1)) :
    HasInseparableClosedSets act := by
  obtain ⟨b, hc, hn, hl⟩ := exists_close_separated_sequence ha hb
  refine ⟨range a, range b, ?_, hc, ?_, ?_⟩
  · refine Metric.isClosed_of_pairwise_le_dist zero_lt_one ?_
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact ha i j (fun e ↦ hne (congrArg a e))
  · intro g h
    rw [Set.disjoint_left]
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩ ⟨_, ⟨j, rfl⟩, he⟩
    have he' : act g (a i) = act h (a j) := hd g h i j (by
      rw [← he, (hiso h).dist_eq]
      exact (hn j).2)
    exact (hn j).1 ((hiso h).injective (he.trans he'))
  · intro f hc hA hB U hu
    obtain ⟨i, hi⟩ := (ht.eventually (eventually_mem_set.mpr hu)).curry.exists
    have hlim : Tendsto (fun j ↦ act (T i j) (b j)) F (𝓝 (a i)) := by
      apply tendsto_iff_dist_tendsto_zero.mpr
      refine (hl.mono_left hf).congr fun j ↦ ?_
      rw [← hm i j, (hiso _).dist_eq]
    have hzero : Tendsto (fun j ↦ f (act (T i j) (b j))) F (𝓝 0) := by
      rw [← hA (a i) (mem_range_self _)]
      exact (hc.tendsto _).comp hlim
    obtain ⟨j, hj, hj'⟩ := (hi.and
      (hzero.eventually_lt_const (show (0 : ℝ) < 1 / 2 by norm_num))).exists
    refine ⟨T i j, hj, b j, ?_⟩
    rw [hB _ (mem_range_self _)]
    linarith [neg_le_abs (f (act (T i j) (b j)) - 1)]

end TopologyByExample.Banach
