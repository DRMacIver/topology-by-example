/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
public import Mathlib.Topology.CompactOpen

/-!
# Evaluation on spaces with topological group orbits

Where the open orbits carry group structures and homeomorphisms commute,
their restrictions are translations. Evaluating at one fixed point of
the orbit recovers the multiplier continuously, so the compact-open
evaluation map is jointly continuous on each orbit and hence globally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.Feathered

open CdhLocallyCompact HomeoGroups SemitopologicalGroups

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- Evaluation is jointly continuous whenever the open orbits admit
compatible group structures. -/
theorem continuous_eval_orbits (h : ∀ x : X, AdmitsTopologicalGroupStructure (orbit x)) :
    let _ := compactOpenHomeoTopology X
    Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := by
  let _ := compactOpenHomeoTopology X
  let E (p : (X ≃ₜ X) × X) := p.1 p.2
  change Continuous E
  refine continuous_iff_continuousAt.mpr fun ⟨f, x⟩ ↦ ?_
  let j := Prod.map (id : (X ≃ₜ X) → X ≃ₜ X) (Subtype.val : orbit x → X)
  have hj : IsOpenEmbedding j :=
    IsOpenEmbedding.id.prodMap (clopen_orbit x).isOpen.isOpenEmbedding_subtypeVal
  apply (hj.continuousAt_iff (g := E) (x := (f, ⟨x, mem_orbit_self x⟩))).mp
  have := h x
  obtain ⟨g, _⟩ := AdmitsTopologicalGroupStructure.out (X := orbit x)
  have := CdhOrbits.homogeneous_orbit x
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have : UniquelyHomogeneousSpace (orbit x) := homogeneous_abelian_uniquelyHomogeneous
  let r (a : X ≃ₜ X) : orbit x ≃ₜ orbit x :=
    a.subtype fun _ ↦ (map_mem_orbit_iff a).symm
  have he : Continuous (fun a ↦ r a 1) := by
    apply Continuous.subtype_mk
    exact (continuous_eval_const (1 : orbit x).val (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have eq (a) : r a = Homeomorph.mulLeft (r a 1) :=
    (UniquelyHomogeneousSpace.out 1 (r a 1)).unique rfl (mul_one _)
  suffices Continuous (E ∘ j) from this.continuousAt
  refine (continuous_subtypeVal.comp ((he.comp continuous_fst).mul continuous_snd)).congr ?_
  rintro ⟨a, y⟩
  exact congrArg Subtype.val (DFunLike.congr_fun (eq a).symm y)

/-- Composition is continuous by joint evaluation, and inversion is the
identity because every homeomorphism squares to the identity. -/
theorem compact_open_of_cech [CechCompleteSpace X] : CompactOpenHomeoGroup X := by
  let _ := compactOpenHomeoTopology X
  have he : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) :=
    continuous_eval_orbits fun x ↦ (group_orbit x).1
  constructor
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    apply continuous_induced_rng.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact he.comp ((continuous_snd.comp continuous_fst).prodMk
      (he.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))
  change Continuous (fun f : X ≃ₜ X ↦ f.symm)
  refine continuous_id.congr fun f ↦ ?_
  ext x
  exact f.injective ((involutive_of_cech f x).trans (f.apply_symm_apply x).symm)

end TopologyByExample.Alpha.Feathered
