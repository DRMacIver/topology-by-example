/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Dimension
public import TopologyByExample.Theorems.Banach.AndersonKadec
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.TietzeExtension

/-!
# Continuous functions on an infinite compact space

Prescribing values at a finite list of distinct points gives all
finite-dimensional quotients of the real function space. For compact
metrizable domains the sup-norm topology is therefore determined by
Anderson–Kadec. This applies to countable compact spaces of every
Cantor–Bendixson rank as well as to uncountable compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {K V : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A finite list of distinct evaluation maps gives a linear surjection. -/
theorem surjective_eval (n : ℕ) {x : Fin n → K} (hx : Function.Injective x) :
    Function.Surjective (fun f : C(K, ℝ) ↦ fun i ↦ f (x i)) := by
  intro v
  have he : IsClosedEmbedding x := continuous_of_discreteTopology.isClosedEmbedding hx
  let g : C(Fin n, ℝ) := ⟨v, continuous_of_discreteTopology⟩
  obtain ⟨f, hf⟩ := g.exists_extension' he
  exact ⟨f, hf⟩

/-- The scalar function space on an infinite compact Hausdorff space has
infinite dimension. -/
theorem infiniteDimensional_continuousMap_real [Infinite K] :
    ¬ FiniteDimensional ℝ C(K, ℝ) := by
  refine infiniteDimensional_of_surjective_pi fun n ↦ ?_
  let x : Fin n ↪ K := Fin.valEmbedding.trans (Infinite.natEmbedding K)
  let f : C(K, ℝ) →ₗ[ℝ] (Fin n → ℝ) :=
    { toFun u i := u (x i)
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
  exact ⟨f, surjective_eval n x.injective⟩

/-- The same conclusion holds for functions with values in any nonzero
real normed space. -/
theorem infiniteDimensional_continuousMap [Infinite K] [Nontrivial V] :
    ¬ FiniteDimensional ℝ C(K, V) := by
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  let L : C(K, ℝ) →ₗ[ℝ] C(K, V) :=
    { toFun f := ⟨fun x ↦ f x • v, f.continuous.smul continuous_const⟩
      map_add' f g := by ext x; exact add_smul _ _ _
      map_smul' c f := by ext x; exact mul_smul _ _ _ }
  have hi : Function.Injective L := by
    intro f g h
    ext x
    exact smul_left_injective ℝ hv (congrArg (fun u : C(K, V) ↦ u x) h)
  intro h
  exact infiniteDimensional_continuousMap_real (K := K) (FiniteDimensional.of_injective L hi)

/-- The sup-norm function space on an infinite compact metrizable domain
with values in a nonzero separable Banach space is a countable product
of real lines up to homeomorphism. -/
theorem continuousMap_homeomorph_realPower [Infinite K] [MetrizableSpace K]
    [Nontrivial V] [CompleteSpace V] [SeparableSpace V] :
    Nonempty (C(K, V) ≃ₜ (ℕ → ℝ)) :=
  homeomorph_realPower infiniteDimensional_continuousMap

/-- The classical space of real continuous functions on the unit interval. -/
theorem unitInterval_continuousMap_homeomorph_realPower :
    Nonempty (C(unitInterval, ℝ) ≃ₜ (ℕ → ℝ)) := by
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  exact continuousMap_homeomorph_realPower

end TopologyByExample.Banach
