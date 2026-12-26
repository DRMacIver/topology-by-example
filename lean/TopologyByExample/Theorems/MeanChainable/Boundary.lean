/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Diamond
import Mathlib.Tactic.Linarith

/-!
# The boundary obstruction for the diamond

A square extending past the two outer ends of the fold has odd total
crossing count. A symmetric idempotent operation sending the shell away
from the marked point would force that total to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

namespace Diamond

variable {X : Type*} [MetricSpace X] [PreconnectedSpace X] (D : Diamond X)
  {a b : X} {ρ : ℝ}

/-- The crossing count cannot be filled across the inside. -/
theorem no_filling (ha : D.p a ≤ -D.R + 1) (hb : 2 * D.R - 1 ≤ D.p b) (hρ : 0 < ρ)
    {J : X × X → X × X → Bit} (h : ∀ U, Mesh ρ U → ExactOn J U)
    (hj : ∀ x ∉ D.inside, ∀ y, J x y = D.edge x y) : False := by
  have h₀ : ∀ y, (a, y) ∉ D.inside := by
    intro y
    change ¬ |D.p a| + |D.p y - D.R| < D.R - 20
    linarith [neg_le_abs (D.p a), abs_nonneg (D.p y - D.R)]
  have h₁ : ∀ y, (b, y) ∉ D.inside := by
    intro y
    change ¬ |D.p b| + |D.p y - D.R| < D.R - 20
    linarith [le_abs_self (D.p b), abs_nonneg (D.p y - D.R), D.radius_large]
  have h₂ : ∀ x, (x, a) ∉ D.inside := by
    intro x
    change ¬ |D.p x| + |D.p a - D.R| < D.R - 20
    linarith [neg_le_abs (D.p a - D.R), abs_nonneg (D.p x), D.radius_large]
  have h₃ : ∀ x, (x, b) ∉ D.inside := by
    intro x
    change ¬ |D.p x| + |D.p b - D.R| < D.R - 20
    linarith [le_abs_self (D.p b - D.R), abs_nonneg (D.p x)]
  have he : D.e a ≠ D.e b := by
    rw [e, e, ite_eq_right (show ¬ D.t ≤ D.p a by linarith [D.ht, D.radius_large]),
      ite_eq_left (show D.t ≤ D.p b by linarith [D.hw, D.gap, D.radius_large])]
    exact zero_ne_one
  have hf : D.f a = 0 := ite_eq_right (by linarith [D.ht, D.gap, D.radius_large])
  have hg : D.f b = 1 := ite_eq_left (by linarith [D.hw, D.radius_large])
  apply no_square he hρ h
  · intro y y'
    rw [hj _ (h₀ y)]
    simp only [edge, crossing, comp_apply, twice_zero, zero_mul]
  · intro y y'
    rw [hj _ (h₁ y)]
    simp only [edge, crossing, comp_apply, twice_zero, zero_mul]
  · intro x x'
    rw [hj _ (h₂ x)]
    simp only [edge, crossing, comp_apply, hf, mul_zero]
  · intro x x'
    rw [hj _ (h₃ x)]
    simp only [edge, crossing, comp_apply, hg, mul_one]

/-- Local control on the square and the rectangular images is enough. -/
theorem obstruction (ha : D.p a ≤ -D.R + 1) (hb : 2 * D.R - 1 ≤ D.p b) (hρ : 0 < ρ)
    {M : X × X → X × X → X × X} (hs : ∀ x y, M x y = M y x) (hd : ∀ x, M x x = x)
    (hc : ∀ U, Mesh ρ U → D.small U)
    (hp : ∀ U W, Mesh ρ U → Mesh ρ W → D.small (image2 M U W))
    (hm : ∀ x ∈ D.shell, ∀ y ∈ D.shell, M x y ∉ D.mark) : False := by
  have hprod : ∀ U W, Mesh ρ U → Mesh ρ W → U ⊆ D.shell → W ⊆ D.shell →
      ExactOn D.edge (image2 M U W) := by
    intro U W hu hw hU hW
    apply D.exact_away (hp U W hu hw)
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact hm x (hU hx) y (hW hy)
  obtain ⟨J, h, hj⟩ := patch hs hd
    (fun U hu ↦ D.exact_outside (hc U hu)) (fun U hu ↦ D.mixed (hc U hu)) hprod
  exact D.no_filling ha hb hρ h hj

end Diamond

end TopologyByExample.MeanChainable
