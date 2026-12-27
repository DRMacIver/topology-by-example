/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# Controlling all smaller scales by two successive ones

Suppose a map carries each curve to another, dilating time by
a common factor. If it increases the distance between two points
at a specified scale by at least a positive amount, control on
two adjacent intervals propagates to the entire tail of the curve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X Y : Type*} [PseudoMetricSpace Y]

/-- Two small adjacent segments suffice to control the remaining curve.
Crossing the prescribed distance would give a point on the preceding
segment or tail whose image distance is too large. -/
theorem dist_lt_on_initial_segment_of_gap {F : ℝ → X → Y} {S : Set X} {p : X → X}
    {G : Y → Y} {K : Set Y} {d s ε δ : ℝ} (hd : 1 < d) (hs : 0 < s) (hε : 0 < ε)
    (hp : MapsTo p S S) (hc : ∀ x ∈ S, ContinuousOn (fun t ↦ F t x) (Ioc 0 s))
    (hm : ∀ t ∈ Ioc 0 s, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t ∈ Ioc 0 s, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    (hgap : ∀ a ∈ K, ∀ b ∈ K, dist a b = ε → ε + δ ≤ dist (G a) (G b))
    (h₁ : ∀ x ∈ S, ∀ t ∈ Icc (s / d) s, dist (F s x) (F t x) < ε)
    (h₂ : ∀ x ∈ S, dist (F (d * s) x) (F s x) < δ) :
    ∀ x ∈ S, ∀ t ∈ Ioc 0 s, dist (F s x) (F t x) < ε := by
  have hd₀ := zero_lt_one.trans hd
  have hs' : s / d ≤ s := div_le_self hs.le hd.le
  have hb (n : ℕ) (x) (hx : x ∈ S) (t) (ht : t ∈ Icc (s / d ^ n) s) :
      dist (F s x) (F t x) < ε := by
    induction n generalizing x t with
    | zero =>
      have ht' : t = s := le_antisymm ht.2 (by simpa using ht.1)
      simpa [ht'] using hε
    | succ n ih =>
      by_cases ht' : s / d ≤ t
      · exact h₁ x hx t ⟨ht', ht.2⟩
      have htt := le_of_not_ge ht'
      have ht₀ := (div_pos hs (pow_pos hd₀ (n + 1))).trans_le ht.1
      have hsub : Icc t (s / d) ⊆ Ioc 0 s :=
        fun _ hu ↦ ⟨ht₀.trans_le hu.1, hu.2.trans hs'⟩
      by_contra! hbad
      have hf : ContinuousOn (fun u ↦ dist (F s x) (F u x)) (Icc t (s / d)) :=
        (continuous_const.dist continuous_id).comp_continuousOn ((hc x hx).mono hsub)
      obtain ⟨u, hu, hu'⟩ := isPreconnected_Icc.intermediate_value
        (right_mem_Icc.mpr htt) (left_mem_Icc.mpr htt) hf
        (show ε ∈ Icc (dist (F s x) (F (s / d) x)) (dist (F s x) (F t x))
          from ⟨(h₁ x hx _ ⟨le_rfl, hs'⟩).le, hbad⟩)
      have g := hgap _ (hm s ⟨hs, le_rfl⟩ x hx) _ (hm u (hsub hu) x hx) hu'
      rw [he _ ⟨hs, le_rfl⟩ x hx, he _ (hsub hu) x hx] at g
      have hu₁ : s / d ^ n ≤ d * u := by
        have h := ht.1.trans hu.1
        rw [pow_succ, ← div_div, div_le_iff₀ hd₀, mul_comm] at h
        exact h
      have hu₂ : d * u ≤ s := by rw [mul_comm]; exact (le_div_iff₀ hd₀).mp hu.2
      have h3 := ih (p x) (hp hx) (d * u) ⟨hu₁, hu₂⟩
      have h4 := dist_triangle (F (d * s) (p x)) (F s (p x)) (F (d * u) (p x))
      linarith [h₂ (p x) (hp hx)]
  intro x hx t ht
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (s / t) hd
  refine hb n x hx t ⟨?_, ht.2⟩
  rw [div_le_iff₀ (pow_pos hd₀ n), mul_comm]
  exact ((div_lt_iff₀ ht.1).mp hn).le

end TopologyByExample
