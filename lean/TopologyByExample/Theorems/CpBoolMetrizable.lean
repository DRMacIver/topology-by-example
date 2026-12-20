/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolSequential
import TopologyByExample.Theorems.ExtensionTransfers

/-!
# Sequential pointwise spaces with metrizable targets

A closed embedding of the target induces a closed embedding of pointwise
function spaces. Applying this to a pair of points reduces sequentiality
on zero-dimensional domains to Boolean functions. The γ-property of
the domain then gives the Fréchet–Urysohn property for any metrizable target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Compose a continuous function with a continuous map of its target. -/
@[expose] def postcomp (j : C(Y, Z)) (f : PointwiseFunctionSpace X Y) :
    PointwiseFunctionSpace X Z := ⟨j.comp f.toContinuousMap⟩

/-- Postcomposition is continuous for pointwise convergence. -/
theorem continuous_postcomp (j : C(Y, Z)) : Continuous (postcomp (X := X) j) :=
  continuous_induced_rng.mpr (continuous_pi fun x ↦ j.continuous.comp (continuous_eval x))

/-- A closed embedding of the target induces a closed embedding of pointwise
function spaces. -/
theorem isClosedEmbedding_postcomp (j : C(Y, Z)) (hj : IsClosedEmbedding j) :
    IsClosedEmbedding (postcomp (X := X) j) := by
  have hp : IsClosedEmbedding (fun f : X → Y ↦ j ∘ f) :=
    IsClosedEmbedding.piMap fun _ : X ↦ hj
  have he : IsEmbedding (postcomp (X := X) j) :=
    .of_comp (continuous_postcomp j) isEmbedding_toFun.continuous
      (hp.isEmbedding.comp isEmbedding_toFun)
  have hr : range (postcomp (X := X) j) =
      toFun ⁻¹' range (fun f : X → Y ↦ j ∘ f) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩
      exact ⟨f.toFun, rfl⟩
    · rintro ⟨f, hf⟩
      change j ∘ f = g.toFun at hf
      have hc : Continuous f := hj.isInducing.continuous_iff.mpr (by
        rw [hf]
        exact g.toContinuousMap.continuous)
      exact ⟨⟨⟨f, hc⟩⟩, isEmbedding_toFun.injective hf⟩
  exact ⟨he, hr.symm ▸ hp.isClosed_range.preimage isEmbedding_toFun.continuous⟩

/-- A nontrivial T₁ target contains a closed two-point subspace,
so sequentiality descends to Boolean functions. -/
theorem sequential_bool_of_sequential [T1Space Y] [Nontrivial Y]
    (h : SequentialSpace (PointwiseFunctionSpace X Y)) :
    SequentialSpace (PointwiseFunctionSpace X Bool) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let j : C(Bool, Y) := ⟨fun i ↦ if i then a else b, continuous_of_discreteTopology⟩
  have hi : Function.Injective j := by
    intro i k h
    cases i <;> cases k
    · rfl
    · exact (hab h.symm).elim
    · exact (hab h).elim
    · rfl
  exact PointExtension.sequential_closed
    (isClosedEmbedding_postcomp j (.of_continuous_injective_isClosedMap j.continuous hi
      (fun s _ ↦ ((Set.toFinite s).image _).isClosed)))

/-- On a zero-dimensional domain, a sequential pointwise function space
into a metrizable target is Fréchet–Urysohn. -/
theorem frechet_of_sequential_of_zeroDimensional (hx : ZeroDimensionalSpace X)
    (hy : MetrizableSpace Y)
    (h : SequentialSpace (PointwiseFunctionSpace X Y)) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  rcases subsingleton_or_nontrivial Y with hY | hY
  · have : Subsingleton (PointwiseFunctionSpace X Y) :=
      ⟨fun _ _ ↦ isEmbedding_toFun.injective (Subsingleton.elim _ _)⟩
    infer_instance
  have := sequential_bool_of_sequential h
  exact frechet_iff_gerlitsNagy_of_zeroDimensional.mpr
    ((frechet_iff_gerlitsNagy_of_zeroDimensional (Y := Bool)).mp frechet_of_sequential_bool)

end TopologyByExample.PointwiseFunctionSpace
