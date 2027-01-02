/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Kernels
public import TopologyByExample.Theorems.BorelGaps.Codes
public import TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# From an enumeration to the characteristic function of a subset

Repeating each bit on a whole fibre gives a continuous reduction
even for enumerations of the ground set with repetitions. For
Fréchet–Urysohn spaces the neighbourhood tests give the full
orthogonal by allowing finite errors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Function MeasureTheory TallIdeal

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Transfer analytic positive codes from an enumeration. -/
theorem analytic_limitIdeal (hf : Surjective f)
    (hc : AnalyticSet (codes (convergingFamily x f))) :
    AnalyticSet (incidence (limitIdeal x)) := by
  have := hf.countable
  have : PolishSpace (X → Bool) := {}
  let g (u : X → Bool) := u ∘ f
  have he : incidence (limitIdeal x) = g ⁻¹' TallIdeal.codes (convergingFamily x f) := by
    ext u
    change Converges x {y | u y = true} ↔ Converges x (f '' (f ⁻¹' {y | u y = true}))
    rw [image_preimage_eq _ hf]
  rw [he]
  exact hc.preimage (f := g) (continuous_pi fun n ↦ continuous_apply (f n))

/-- Missing a neighbourhood depends only on the selected values. -/
theorem avoidingFamily_iff {S : Set ℕ} :
    S ∈ avoidingFamily x f ↔ f '' S ∈ avoidance x := by
  rw [mem_avoidance]
  constructor
  · rintro ⟨U, hu, hs⟩
    refine mem_of_superset hu ?_
    rintro _ hy ⟨n, hn, rfl⟩
    exact hs n hn hy
  exact fun h ↦ ⟨_, h, fun n hn hy ↦ hy (mem_image_of_mem f hn)⟩

/-- Transfer the neighbourhood tests from an enumeration. -/
theorem analytic_avoidance (hf : Surjective f)
    (hc : AnalyticSet (codes (avoidingFamily x f))) :
    AnalyticSet (incidence (avoidance x)) := by
  have := hf.countable
  have : PolishSpace (X → Bool) := {}
  let g (u : X → Bool) := u ∘ f
  have he : incidence (avoidance x) = g ⁻¹' TallIdeal.codes (avoidingFamily x f) := by
    ext u
    change {y | u y = true} ∈ avoidance x ↔ f ⁻¹' {y | u y = true} ∈ avoidingFamily x f
    rw [avoidingFamily_iff, image_preimage_eq _ hf]
  rw [he]
  exact hc.preimage (f := g) (continuous_pi fun n ↦ continuous_apply (f n))

/-- The full orthogonal on a Fréchet–Urysohn space is analytic
whenever the avoidance family is analytic. -/
theorem analytic_orth_limitIdeal [Countable X] [FrechetUrysohnSpace X]
    (ha : AnalyticSet (incidence (avoidance x))) :
    AnalyticSet (incidence (orth (limitIdeal x))) := by
  classical
  have : PolishSpace (X → Bool) := {}
  let g (H : Finset X) (u : X → Bool) (y : X) := if y ∈ H then false else u y
  have hg (H : Finset X) : Continuous (g H) := by
    refine continuous_pi fun y ↦ ?_
    by_cases h : y ∈ H
    · simpa [g, h] using
        (continuous_const : Continuous fun _ : X → Bool ↦ false)
    simpa [g, h] using (continuous_apply y : Continuous fun u : X → Bool ↦ u y)
  have he : incidence (orth (limitIdeal x)) = ⋃ H, g H ⁻¹' incidence (avoidance x) := by
    ext u
    change {y | u y = true} ∈ orth (limitIdeal x) ↔ _
    rw [test_iff_finite_deletion, mem_iUnion]
    refine exists_congr fun H ↦ ?_
    have hs : {y | u y = true} \ ↑H = {y | g H u y = true} := by
      ext y
      by_cases h : y ∈ H <;> simp [g, h]
    rw [hs]
    rfl
  rw [he]
  exact AnalyticSet.iUnion fun H ↦ ha.preimage (hg H)

end TopologyByExample.Alpha.Transversal.Separation
