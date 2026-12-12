/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.Group.Basic

/-!
# The compact-open topology on a sharply transitive group of translations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- On a uniquely homogeneous space admitting a topological group structure,
the compact-open topology makes the homeomorphism group a topological group. -/
theorem compactOpenHomeoGroup_of_unique_group {X : Type*} [TopologicalSpace X]
    [UniquelyHomogeneousSpace X] [AdmitsTopologicalGroupStructure X] :
    CompactOpenHomeoGroup X := by
  obtain ⟨g, h⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have ht : Continuous (fun a : X ↦ Homeomorph.mulLeft a) := by
    apply continuous_induced_rng.mpr
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_mul
  have he : Continuous (fun f : X ≃ₜ X ↦ f 1) :=
    (continuous_eval_const (1 : X) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have eq (f : X ≃ₜ X) : f = Homeomorph.mulLeft (f 1) :=
    (UniquelyHomogeneousSpace.out 1 (f 1)).unique rfl (mul_one _)
  constructor
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    refine (ht.comp ((he.comp continuous_snd).mul (he.comp continuous_fst))).congr ?_
    rintro ⟨f, g⟩
    change Homeomorph.mulLeft (g 1 * f 1) = f.trans g
    conv_rhs => rw [eq f, eq g]
    ext x
    exact mul_assoc _ _ _
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    refine (ht.comp he.inv).congr ?_
    intro f
    change Homeomorph.mulLeft (f 1)⁻¹ = f.symm
    conv_rhs => rw [eq f]
    ext x
    apply (Homeomorph.mulLeft (f 1)).injective
    rw [Homeomorph.apply_symm_apply]
    exact mul_inv_cancel_left _ _

end TopologyByExample
