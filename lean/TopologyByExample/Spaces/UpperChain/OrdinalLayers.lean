/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalLayers
public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Preservation
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# A countable-dimensional pseudoradial space without isolated points containing βℕ

Place the ordinal layers below the Scott chain. The lower subspace remains closed
and the new points contribute only countably many singleton subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace UpperChain

variable {K : Type} [TopologicalSpace K]

/-- Adding the Scott chain preserves countable dimension. -/
theorem countableDimensional_of_lower (h : CountableDimensionalSpace K) :
    CountableDimensionalSpace (Point K) := by
  obtain ⟨A, hA, hZ⟩ := h.out
  let B : ℕ ⊕ NatTopScottSpace → Set (Point K)
    | .inl n => Point.lower '' A n
    | .inr x => {Point.upper x}
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ NatTopScottSpace)
  refine ⟨B ∘ f, eq_univ_of_forall fun z ↦ ?_, fun n ↦ ?_⟩
  · cases z with
    | lower x =>
      obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ n, A n by rw [hA]; trivial)
      obtain ⟨n, hn⟩ := hf (.inl m)
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact ⟨x, hm, rfl⟩⟩
    | upper x =>
      obtain ⟨n, hn⟩ := hf (.inr x)
      exact mem_iUnion.mpr ⟨n, by simp [hn, B]⟩
  · change ZeroDimensionalSpace (B (f n))
    cases f n with
    | inl m =>
      exact PolishSpaces.zeroDimensionalSpace_image lowerEmbedding.isInducing (hZ m)
    | inr x =>
      change ZeroDimensionalSpace ({Point.upper x} : Set (Point K))
      infer_instance

end UpperChain

namespace OrdinalLayerChain

/-- The ordinal layers over the ultrafilters, below a countable Scott chain. -/
abbrev Space := UpperChain.Point OrdinalLayers.Space

/-- The closed lower subspace already contains the ultrafilters on the naturals. -/
theorem contains : ContainsBetaNat Space := by
  obtain ⟨f, hf⟩ := OrdinalLayers.contains.out
  exact ⟨_, UpperChain.lowerEmbedding.isEmbedding.comp hf⟩

/-- The countable-dimensional lower subspace suffices. -/
theorem dimension : CountableDimensionalSpace Space :=
  UpperChain.countableDimensional_of_lower OrdinalLayers.countableDimensional

/-- Well-ordered nets still detect closure. -/
theorem pseudo : RadialMore.Pseudo Space :=
  UpperChain.pseudoradial OrdinalLayers.pseudoradial

/-- Compact generation passes from the lower subspace. -/
theorem generated : CompactlyGeneratedSpace Space :=
  UpperChain.generated_of_lower OrdinalLayers.k2

/-- The points are topologically distinguishable. -/
theorem t0 : T0Space Space := by
  have := OrdinalLayers.t0
  exact UpperChain.t0

/-- Every nonempty irreducible closed set has a generic point. -/
theorem sober : QuasiSober Space := by
  have := OrdinalLayers.sober
  exact UpperChain.quasiSober

end OrdinalLayerChain

end TopologyByExample
