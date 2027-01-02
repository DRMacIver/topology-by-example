/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottBoundedSequence
public import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Spaces.DoubleArrowCantor
import TopologyByExample.Theorems.CompactAntichainSize

/-!
# Cantor space and the compact antichains of the bounded example

Each antichain contains a closed subspace mapping continuously onto Cantor
space. The whole antichain has only constant maps to Hausdorff spaces,
and in the other direction even the image of any second-countable space
under a continuous map into the antichain is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottSequences

/-- The image of a single sequence would converge to every value of
the map. In a Hausdorff space this forces a constant map. -/
theorem Antichains.UniversalLimits.constant {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {A : Set X} (ha : UniversalLimits A)
    {f : A → Y} (hf : Continuous f) (x y : A) : f x = f y := by
  obtain ⟨a, -, hr, ht⟩ := ha
  let u (n : ℕ) : A := ⟨a n, hr (mem_range_self _)⟩
  have conv (z : A) : Tendsto u atTop (𝓝 z) := tendsto_subtype_rng.mpr (ht z z.property)
  exact tendsto_nhds_unique ((hf.tendsto x).comp (conv x)) ((hf.tendsto y).comp (conv y))

namespace Bounded

open Topology.WithUpper

variable {Z : Type*} [TopologicalSpace Z] {i : ℕ}

/-- Reading both orders at the diagonal coordinate recovers continuity
into the ordinary order topology of the double arrow. -/
private theorem read_diagonal {g : Z → DoubleArrow}
    (h : Continuous (fun z ↦ splitCopy i (g z))) : Continuous g := by
  have hi := (continuous_apply i).comp (continuous_snd.comp h)
  have up : Continuous (fun z ↦ toUpper (g z)) := by
    simpa only [Function.comp_def, splitCopy, Split.copy, ite_true] using continuous_fst.comp hi
  have down : Continuous (fun z ↦ toUpper (OrderDual.toDual (g z))) := by
    simpa only [Function.comp_def, splitCopy, Split.copy, ite_true] using continuous_snd.comp hi
  exact OrderTopology.continuous_iff.mpr fun x ↦
    ⟨(isOpen_Ioi (a := toUpper x)).preimage up,
      (isOpen_Ioi (a := toUpper (OrderDual.toDual x))).preimage down⟩

/-- All second-countable domains have only countable continuous images
in the antichain, including its copy of the double arrow. -/
theorem countable_range_of_continuous [SecondCountableTopology Z]
    {f : Z → layer i} (hf : Continuous f) : (range f).Countable := by
  let p := Subtype.val ∘ f
  let S := p ⁻¹' range (splitCopy i)
  choose g hg using fun z : S ↦ (show ∃ d, splitCopy i d = p z.val from z.property)
  have hc : Continuous g := by
    apply read_diagonal (i := i)
    simp_rw [hg]
    exact (continuous_subtypeVal.comp hf).comp continuous_subtypeVal
  have hd := (DoubleArrow.countable_range_of_continuous hc).image (splitCopy i)
  apply ((countable_range (sequence i)).union hd).preimage Subtype.val_injective |>.mono
  rintro _ ⟨z, rfl⟩
  rcases (f z).property with h | h
  · exact .inl h
  exact .inr ⟨g ⟨z, h⟩, mem_range_self _, hg _⟩

/-- Each compact antichain has a relatively closed subspace mapping onto
Cantor space. Such a surjection cannot extend to the whole antichain,
and there is no embedded copy of Cantor space in it. -/
theorem layer_cantor (i : ℕ) :
    (∃ F : Set (layer i), IsClosed F ∧
      ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f) ∧
    (∀ f : layer i → ℕ → Bool, Continuous f → ∀ x y, f x = f y) ∧
    (∀ f : (ℕ → Bool) → layer i, Continuous f → (range f).Countable) ∧
    ¬ ContainsCantorSet (layer i) := by
  obtain ⟨-, -, first, -, -, -, -, hl, -⟩ := bounded_sequence
  obtain ⟨hk, -, ha, hs, -, -, hlim⟩ := hl i
  refine ⟨?_, fun _ hf ↦ hlim.constant hf, fun _ hf ↦ countable_range_of_continuous hf, ?_⟩
  · rcases compact_antichain_dichotomy hk ha with h | ⟨-, h⟩
    · have hle := Cardinal.le_aleph0_iff_set_countable.mpr h
      rw [hs] at hle
      exact (Cardinal.aleph0_lt_continuum.not_ge hle).elim
    exact h
  rintro ⟨f, hf⟩
  have hle := Cardinal.le_aleph0_iff_set_countable.mpr
    (countable_range_of_continuous hf.continuous)
  rw [Cardinal.mk_range_eq _ hf.injective, show Cardinal.mk (ℕ → Bool) = Cardinal.continuum
    by simp] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end Bounded

end TopologyByExample.ScottSequences
