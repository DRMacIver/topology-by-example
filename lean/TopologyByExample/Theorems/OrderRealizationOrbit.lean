/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderFaceOrbit
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Triangulating quotients of order complexes

For any group of order automorphisms of a finite poset, the realization
of the face orbit order is the orbit space of the original realization.
The lift of a chain of orbits is determined by the representative chosen
for its largest member. Thus two lifts differ by a single group element
on their entire supports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.McCord.Realization.Face.Orbit

variable {P : Type*} [PartialOrder P] [Fintype P] (G : Subgroup (P ≃o P))

/-- The two realizations of a face orbit agree precisely on the group orbits. -/
theorem map_eq_iff (w z : Realization (Face P)) :
    map (π G) w = map (π G) z ↔
      ∃ g ∈ G, w = map (iso g : Face P →o Face P) z := by
  constructor
  · intro he
    have hg := congrArg greatestVertex he
    rw [greatestVertex_map, greatestVertex_map] at hg
    obtain ⟨g, hg, ha⟩ := (eq_iff G _ _).mp hg
    have eq : (π G).comp (iso g : Face P →o Face P) = π G :=
      OrderHom.ext _ _ (funext (π_relabel G hg))
    refine ⟨g, hg, (lowerLifts G).unique ?_ ?_⟩
    · rw [← ContinuousMap.comp_apply, ← map_comp, eq, he]
    · rw [greatestVertex_map]
      exact ha
  · rintro ⟨g, hg, rfl⟩
    have eq : (π G).comp (iso g : Face P →o Face P) = π G :=
      OrderHom.ext _ _ (funext (π_relabel G hg))
    rw [← ContinuousMap.comp_apply, ← map_comp, eq]

/-- Subdivide before projecting to the face orbit order. -/
def project : C(Realization P, Realization (Orbit G)) :=
  (map (π G)).comp (subdivision P).symm.toContinuousMap

theorem project_surjective : Function.Surjective (project G) :=
  ((lowerLifts G).surjective (onto G)).comp (subdivision P).symm.surjective

/-- The orbit projections on the original order complex and its subdivision
give the same orbit relation. -/
theorem project_eq_iff (x y : Realization P) :
    project G x = project G y ↔ ∃ g ∈ G, x = map (g : P →o P) y := by
  change map (π G) ((subdivision P).symm x) = map (π G) ((subdivision P).symm y) ↔ _
  rw [map_eq_iff]
  refine exists_congr fun g ↦ and_congr_right fun _ ↦ ?_
  rw [← (subdivision P).injective.eq_iff, Homeomorph.apply_symm_apply,
    subdivision_natural, Homeomorph.apply_symm_apply]

/-- The realization of the order of face orbits is an orbit space. -/
theorem project_quotient : IsQuotientMap (project G) := by
  have : CompactSpace (Realization P) := compactSpace_realization
  have : T2Space (Realization (Orbit G)) := t2Space
  exact (project G).continuous.isClosedMap.isQuotientMap (project G).continuous
    (project_surjective G)

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]
  (f : C(Realization P, Y)) (hs : Function.Surjective f)
  (he : ∀ x y, f x = f y ↔ ∃ g ∈ G, x = map (g : P →o P) y)

/-- A Hausdorff quotient by these orbits is triangulated by the face orbit order. -/
def homeomorph : Realization (Orbit G) ≃ₜ Y := by
  have : CompactSpace (Realization P) := compactSpace_realization
  have hf : IsQuotientMap f := f.continuous.isClosedMap.isQuotientMap f.continuous hs
  let e := Homeomorph.Quotient.congr (rX := Setoid.ker (project G)) (rY := Setoid.ker f)
    (Homeomorph.refl _) fun x y ↦ (project_eq_iff G x y).trans (he x y).symm
  exact (project_quotient G).homeomorph.symm.trans (e.trans hf.homeomorph)

/-- The homeomorphism is compatible with the quotient map. -/
@[simp] theorem homeomorph_project (x : Realization P) :
    homeomorph G f hs he (project G x) = f x := by
  let e := (project_quotient G).homeomorph
  change homeomorph G f hs he (e (Quotient.mk (Setoid.ker (project G)) x)) = f x
  unfold homeomorph
  rw [Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
  rfl

end TopologyByExample.McCord.Realization.Face.Orbit
