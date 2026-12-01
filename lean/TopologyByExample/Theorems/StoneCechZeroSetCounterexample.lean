/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.UnitInterval

/-!
# Zero-set inverse images need not be membership closed sets

The final inverse-image equality in Steen–Seebach, second edition, Example 110,
item 6, fails even for a discrete countable domain and a singleton zero-set in
the unit interval. The reciprocal sequence supplies a concrete counterexample.
This does not contradict the continuous-extension theorem itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechConstruction

/-- Every subset of the discrete naturals is a zero-set. -/
theorem nat_every_set_is_zeroSet (A : Set ℕ) :
    ∃ f : ℕ → ℝ, Continuous f ∧ f ⁻¹' {0} = A := by
  classical
  refine ⟨fun n ↦ if n ∈ A then 0 else 1, continuous_of_discreteTopology, ?_⟩
  ext n
  simp only [mem_preimage, mem_singleton_iff]
  split_ifs <;> simp_all

/-- A continuous map to the unit interval can have a zero-set inverse image
whose membership closed set differs from the inverse image under its extension. -/
theorem exists_zeroSet_inverseImage_failure :
    ∃ f : ℕ → unitInterval,
      Continuous f ∧ Continuous (Ultrafilter.extend f) ∧
      (Ultrafilter.extend f ∘ pure = f) ∧
      (∃ g : unitInterval → ℝ, Continuous g ∧ g ⁻¹' {0} = {0}) ∧
      f ⁻¹' {0} = ∅ ∧
      (Ultrafilter.extend f) ⁻¹' {0} ≠
        {u : Ultrafilter ℕ | f ⁻¹' {0} ∈ u} := by
  let f : ℕ → unitInterval := fun n ↦ ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)).mpr
      exact le_add_of_nonneg_left (Nat.cast_nonneg n)⟩
  have hf (n) : f n ≠ 0 := by
    intro hn
    have he := congrArg Subtype.val hn
    have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact hp.ne' he
  have hz : f ⁻¹' {0} = ∅ := by
    ext n
    simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
    exact hf n
  have ht : Tendsto f atTop (𝓝 0) :=
    tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat
  have he : Ultrafilter.extend f (hyperfilter ℕ) = 0 :=
    ultrafilter_extend_eq_iff.mpr (ht.mono_left Nat.hyperfilter_le_atTop)
  refine ⟨f, continuous_of_discreteTopology, continuous_ultrafilter_extend f,
    ultrafilter_extend_extends f, ?_, hz, ?_⟩
  · refine ⟨Subtype.val, continuous_subtypeVal, ?_⟩
    ext x
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  · intro h
    have hm : hyperfilter ℕ ∈ (Ultrafilter.extend f) ⁻¹' {0} := he
    rw [h] at hm
    change f ⁻¹' {0} ∈ hyperfilter ℕ at hm
    rw [hz] at hm
    exact (hyperfilter ℕ).empty_notMem hm

end TopologyByExample.StoneCechConstruction
