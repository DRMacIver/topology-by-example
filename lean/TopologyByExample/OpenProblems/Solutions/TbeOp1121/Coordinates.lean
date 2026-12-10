/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp2578.CountableDependence
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Countable dependence on real powers

Restrict a real-valued function to the compact cubes of bounded height. The union of
their countable supports determines the function everywhere by coordinatewise truncation.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1121

private abbrev Interval (n : ℕ) := Icc (-(n : ℝ)) (n : ℝ)

private def clamp (n : ℕ) (r : ℝ) : Interval n :=
  ⟨max (-(n : ℝ)) (min r n), le_max_left _ _, max_le (by linarith) (min_le_right _ _)⟩

private theorem tendsto_clamp {I : Type} (x : I → ℝ) :
    Tendsto (fun n i => (clamp n (x i)).val) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  obtain ⟨m, hm⟩ := exists_nat_ge |x i|
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop m] with n hn
  have h := abs_le.mp (hm.trans (Nat.cast_le.mpr hn))
  simp [clamp, min_eq_left h.2, max_eq_right h.1]

/-- A continuous real function on any power of the real line depends on countably many
coordinates, including at unbounded elements of the product. -/
theorem countable_dependence {I : Type} {f : (I → ℝ) → ℝ} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ DependsOn f S := by
  let g (n : ℕ) (x : I → Interval n) := f (fun i => (x i).val)
  have hg (n : ℕ) : Continuous (g n) :=
    hf.comp (continuous_pi fun i => continuous_subtypeVal.comp (continuous_apply i))
  choose S hc hs using fun n =>
    CompleteInvariance.exists_countable_dependsOn_of_compactSpace (g n) (hg n)
  refine ⟨⋃ n, S n, countable_iUnion hc, fun x y he => ?_⟩
  have heq (n : ℕ) : g n (fun i => clamp n (x i)) = g n (fun i => clamp n (y i)) :=
    hs n (fun i hi => congrArg (clamp n) (he i (mem_iUnion.mpr ⟨n, hi⟩)))
  exact tendsto_nhds_unique (hf.continuousAt.tendsto.comp (tendsto_clamp x))
    ((hf.continuousAt.tendsto.comp (tendsto_clamp y)).congr (fun n => (heq n).symm))

/-- For a continuous binary operation with real values one countable set controls both
input vectors. -/
theorem binary_dependence {I : Type} {f : (I → ℝ) × (I → ℝ) → ℝ} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y : (I → ℝ) × (I → ℝ),
      (∀ i ∈ S, x.1 i = y.1 i) → (∀ i ∈ S, x.2 i = y.2 i) → f x = f y := by
  let split (u : I ⊕ I → ℝ) := (fun i => u (.inl i), fun i => u (.inr i))
  have hsplit : Continuous split :=
    (continuous_pi fun i => continuous_apply (Sum.inl i : I ⊕ I)).prodMk
      (continuous_pi fun i => continuous_apply (Sum.inr i : I ⊕ I))
  obtain ⟨A, hc, ha⟩ := countable_dependence (hf.comp hsplit)
  let S := (Sum.elim id id : I ⊕ I → I) '' A
  refine ⟨S, hc.image _, fun x y h₁ h₂ => ?_⟩
  apply ha (x := Sum.elim x.1 x.2) (y := Sum.elim y.1 y.2)
  rintro (i | i) hi
  · exact h₁ i (mem_image_of_mem _ hi)
  · exact h₂ i (mem_image_of_mem _ hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp1121
