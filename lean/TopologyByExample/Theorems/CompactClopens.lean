/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.FunctionallyCountable
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.FunctionallyCountableMetric
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.ClopenSeparators
import Mathlib.Topology.Clopen

/-!
# Finite images of pseudocompact functionally countable F-spaces

Under strong zero-dimensionality and the zero-set F-space condition, an infinite
Tychonoff image gives a map whose image contains a dense sequence in Cantor space.
Pseudocompactness makes this map surjective, ruling out functional countability.
Applying the resulting finiteness theorem to the reals and the clopen image gives
basic disconnectedness and finiteness of the clopen algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroSetFSpace X] [PseudocompactSpace X]

/-- From an infinite Tychonoff image, realise a dense sequence in Cantor space
coordinate by coordinate. Pseudocompactness supplies the remaining points. -/
theorem ZeroSetFSpace.surjective_cantor [StronglyZeroDimensionalSpace X]
    [CompletelyRegularSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    (hi : (range f).Infinite) : ∃ g : X → ℕ → Bool, Continuous g ∧ Surjective g := by
  obtain ⟨x, hx⟩ := ZeroSetFSpace.exists_separated_sequence hf hi
  obtain ⟨d, hd⟩ := exists_dense_seq (ℕ → Bool)
  choose U hu ht using fun i ↦ hx {n | d n i = true}
  let g (y : X) (i : ℕ) := (U i).boolIndicator y
  have hg : Continuous g := continuous_pi fun i ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hu i)
  have he (n) : g (x n) = d n := by
    funext i
    rw [Bool.eq_iff_iff]
    exact ((U i).mem_iff_boolIndicator (x n)).symm.trans (Set.ext_iff.mp (ht i) n)
  have hc : IsCompact (range g) := by
    rw [isCompact_iff_compactSpace]
    have : ParacompactSpace (range g) := paracompactSpace_of_pseudoMetrizableSpace
    have := PseudocompactSpace.of_surjective hg.rangeFactorization rangeFactorization_surjective
    exact compactSpace_of_pseudocompact_metacompact
  refine ⟨g, hg, fun y ↦ hc.isClosed.closure_subset (closure_mono ?_ (hd y))⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨x n, he n⟩

namespace FunctionallyCountable

/-- Functional countability rules out the Cantor image, so every Tychonoff image is finite. -/
theorem finite_image_of_zeroSetF [CompletelyRegularSpace Y] [T2Space Y]
    (h : FunctionallyCountable X) {f : X → Y} (hf : Continuous f) : (range f).Finite := by
  by_contra hi
  have := h.stronglyZeroDimensional
  obtain ⟨g, hg, hs⟩ := ZeroSetFSpace.surjective_cantor hf hi
  have := (h.image hg hs).countable_of_metrizable
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  refine cantor_surjective (fun n ↦ e n ⁻¹' {true}) fun S ↦ ?_
  obtain ⟨n, hn⟩ := he S.boolIndicator
  exact ⟨n, by simp only [hn, preimage_boolIndicator_true]⟩

/-- In particular the clopen image is finite, and so is the clopen algebra. -/
theorem finite_clopens_of_zeroSetF (h : FunctionallyCountable X) :
    {U : Set X | IsClopen U}.Finite :=
  PointwiseFunctionSpace.finite_clopens_of_finite_clopenImage
    (h.finite_image_of_zeroSetF (PointwiseFunctionSpace.toClopenImage X).continuous)

/-- A pseudocompact functionally countable F-space in the zero-set sense
has only countably many clopen sets. -/
theorem countablyManyClopenSets_of_zeroSetF (h : FunctionallyCountable X) :
    CountablyManyClopenSets X :=
  h.finite_clopens_of_zeroSetF.countable.to_subtype

/-- Finite real images make every cozero set closed as well as open. -/
theorem basicallyDisconnected_of_zeroSetF (h : FunctionallyCountable X) :
    BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_finite_real_images fun _ hf ↦ h.finite_image_of_zeroSetF hf

end FunctionallyCountable

end TopologyByExample
