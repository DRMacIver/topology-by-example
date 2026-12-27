/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Levels
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Labels
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Retract
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Real.Sqrt

/-!
# A lower hemicontinuous field of retracts with no selection

Use a sequence of compact Hausdorff spaces whose covering dimensions
tend to infinity. On each level choose a cover without a shrinking
of the required order, and use it to specify the coordinates allowed
in a positive shell of ℓ¹. The minimum possible norm tends to zero,
so the field extends by the origin at infinity. Continuity there
would force norm less than one on every sufficiently late level,
contrary to the choice of the covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint Metric
open scoped lp

namespace TopologyByExample.Banach.Pixley

variable {K : ℕ → Type*} [∀ n, TopologicalSpace (K n)] [∀ n, CompactSpace (K n)]
  [∀ n, T2Space (K n)]

/-- The compactified sum of compact spaces of sufficiently large
dimensions admits a lower hemicontinuous field of compact retracts
in ℓ¹ with a common displacement estimate but no selection. -/
theorem exists_field (h : ∀ n, ¬ CoveringDimLe (K n) n) :
    ∃ F : OnePoint (Σ n, K n) → Set ℓ¹(ℕ, ℝ), LowerHemicontinuous F ∧
      (∀ x, (F x).Nonempty ∧ IsCompact (F x) ∧ Nonempty (ControlledRetraction (F x))) ∧
      ¬ ∃ f, Continuous f ∧ ∀ x, f x ∈ F x := by
  classical
  have hex (n) : ∃ m, ∃ U : Fin m → Set (K n),
      (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ¬ ∃ V : Fin m → Set (K n),
        (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
          ∀ x, {i : Fin m | x ∈ V i}.ncard ≤ n + 1 := by
    by_contra! hn
    exact h n hn
  choose m U ho huv hno using hex
  let a (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hp (n) : 0 ≤ a n := by unfold a; positivity
  have ha (n) : a n ≤ 1 := div_le_one_of_le₀ (by simp) (by positivity)
  let F (x : OnePoint (Σ n, K n)) : Set ℓ¹(ℕ, ℝ) :=
    x.elim {0} fun z ↦ shell (labels (U z.1) z.2) (a z.1)
  refine ⟨F, lowerHemicontinuous_of_levels
    (fun n ↦ lowerHemicontinuous_shell_labels (ho n) (a n)) ?_, ?_, ?_⟩
  · rintro V hv ⟨_, (rfl : _ = 0), hz⟩
    obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp hv 0 hz
    have ht : Tendsto (fun n ↦ Real.sqrt (a n)) atTop (𝓝 0) := by
      simpa [a] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).sqrt
    filter_upwards [ht.eventually_lt_const hr] with n hn x
    obtain ⟨i, hi⟩ := labels_nonempty (huv n) x
    refine ⟨_, single_mem_shell hi (hp n) (ha n), hs (mem_ball.mpr ?_)⟩
    rw [dist_zero_right, lp.norm_single zero_lt_one, Real.norm_eq_abs,
      abs_of_nonneg (Real.sqrt_nonneg _)]
    exact hn
  · refine OnePoint.forall.mpr ⟨⟨singleton_nonempty _, isCompact_singleton,
      ⟨ControlledRetraction.singleton _⟩⟩, ?_⟩
    rintro ⟨n, x⟩
    obtain ⟨i, hi⟩ := labels_nonempty (huv n) x
    exact ⟨⟨_, single_mem_shell hi (hp n) (ha n)⟩, isCompact_shell _ _,
      ⟨shellRetraction hi (ha n)⟩⟩
  · rintro ⟨f, hf, hm⟩
    have hzero : f ∞ = 0 := hm ∞
    have hsmall : {x | ‖f x‖ < 1} ∈ 𝓝 (∞ : OnePoint (Σ n, K n)) :=
      (isOpen_lt hf.norm continuous_const).mem_nhds (by simp [hzero])
    obtain ⟨n, hn⟩ := (eventually_levels_of_mem_nhds_infty hsmall).exists
    exact hno n (shrinking_of_small_selection ((hf.comp (isOpenEmbedding_sumLevel n).continuous))
      (fun x ↦ hm (sumLevel K n x)) hn)

end TopologyByExample.Banach.Pixley
