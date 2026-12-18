/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Two dimension tests by embeddings

The upper half-plane and the discrete boundary give countably many
zero-dimensional pieces. An infinite cube contains a closed Hilbert cube.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample
open PolishSpaces

/-- Take a countable decomposition on the open half-plane and add the discrete axis. -/
theorem Niemytzki.countableDimensional : CountableDimensionalSpace Niemytzki := by
  have : FiniteDimensionalSpace (ℝ × ℝ) := plane_finiteDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have ht : CountableDimensionalSpace {q : ℝ × ℝ // 0 < q.2} :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨A, hc, hz⟩ := ht.out
  let B : ℕ → Set Niemytzki
    | 0 => Niemytzki.axis
    | n + 1 => Niemytzki.ofUpper '' A n
  refine ⟨B, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · by_cases hx : x ∈ Niemytzki.axis
    · exact mem_iUnion.mpr ⟨0, hx⟩
    have hr : x ∈ range Niemytzki.ofUpper := by rw [Niemytzki.range_ofUpper]; exact hx
    obtain ⟨y, rfl⟩ := hr
    obtain ⟨n, h⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ y)
    exact mem_iUnion.mpr ⟨n+1, mem_image_of_mem _ h⟩
  · rintro (_ | n)
    · exact (inferInstance : ZeroDimensionalSpace Niemytzki.axis)
    exact (Homeomorph.zeroDimensionalSpace_iff
      (Niemytzki.isOpenEmbedding_ofUpper.isEmbedding.homeomorphImage (A n))).mp (hz n)

/-- Pull back along a surjection of index sets. The Hilbert cube is compact. -/
theorem closedHilbertCube (I : Type) [Infinite I] :
    ∃ f : (ℕ → unitInterval) → I → unitInterval, IsClosedEmbedding f := by
  let j := _root_.Infinite.natEmbedding I
  let p := Function.invFun j
  have hp : Function.Surjective p := (Function.leftInverse_invFun j.injective).surjective
  let f := fun (x : ℕ → unitInterval) (i : I) ↦ x (p i)
  have hc : Continuous f := continuous_pi fun i ↦ continuous_apply _
  exact ⟨f, hc.isClosedEmbedding (fun _ _ h ↦ funext fun j ↦ by
    obtain ⟨i, rfl⟩ := hp j
    exact congrFun h i)⟩

/-- An infinite power of the interval is not weakly infinite-dimensional. -/
theorem cube_not_weaklyInfinite (I : Type) [Infinite I] :
    ¬ WeaklyInfiniteDimensionalSpace (I → unitInterval) := by
  obtain ⟨_, hf⟩ := closedHilbertCube I
  intro h
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hf)

/-- An infinite power of the interval cannot be covered by countably many
zero-dimensional subspaces. -/
theorem cube_not_countableDimensional (I : Type) [Infinite I] :
    ¬ CountableDimensionalSpace (I → unitInterval) := by
  obtain ⟨_, hf⟩ := closedHilbertCube I
  intro h
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding hf.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The continuum cube fails weak infinite dimensionality. -/
theorem continuumCube_not_weaklyInfinite : ¬ WeaklyInfiniteDimensionalSpace ContinuumCube :=
  cube_not_weaklyInfinite unitInterval

/-- The continuum cube fails countable dimensionality. -/
theorem continuumCube_not_countableDimensional : ¬ CountableDimensionalSpace ContinuumCube :=
  cube_not_countableDimensional unitInterval

end TopologyByExample
