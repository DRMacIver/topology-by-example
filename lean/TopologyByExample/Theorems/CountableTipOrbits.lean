/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTip
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Homeomorphisms of the extension by a point with cocountable neighbourhoods

Homeomorphisms extend by sending the added point to the added point.
Adjoining that point to a finite set of orbit representatives therefore
gives a finite set meeting all orbits of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CountableTip

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Pulling back by an injection preserves countability of the omitted set. -/
theorem continuous_extend (e : X ≃ₜ Y) :
    Continuous (X := Space X) (Y := Space Y) e.toEquiv.optionCongr := by
  refine continuous_def.mpr fun U hu ↦ ?_
  obtain ⟨ho, hc⟩ := isOpen_iff.mp hu
  exact isOpen_iff.mpr ⟨ho.preimage e.continuous, fun hp ↦ (hc hp).preimage e.injective⟩

/-- Extend a homeomorphism by taking the new point to the new point. -/
@[expose] def extend (e : X ≃ₜ Y) : Space X ≃ₜ Space Y where
  toEquiv := e.toEquiv.optionCongr
  continuous_toFun := continuous_extend e
  continuous_invFun := continuous_extend e.symm

@[simp] theorem extend_old (e : X ≃ₜ Y) (x : X) : extend e (old x) = old (e x) := rfl

@[simp] theorem extend_tip (e : X ≃ₜ Y) : extend e tip = tip := rfl

/-- A finite set meeting every orbit of the original space suffices
after adjoining the new point. -/
theorem finitelyManyOrbits_of_base [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (Space X) := by
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨insert tip (old '' S), (hs.image _).insert _, ?_⟩
  rintro (_ | x)
  · exact ⟨tip, mem_insert _ _, Homeomorph.refl _, rfl⟩
  · obtain ⟨s, h, e, rfl⟩ := he x
    exact ⟨old s, mem_insert_of_mem _ (mem_image_of_mem _ h), extend e, rfl⟩

/-- For a homogeneous original space the extension has finitely many orbits. -/
theorem finitelyManyOrbits [HomogeneousSpace X] : FinitelyManyOrbitsSpace (Space X) := by
  have : FinitelyManyOrbitsSpace X := HomeoGroups.homogeneous_finitelyManyOrbits
  exact finitelyManyOrbits_of_base

end TopologyByExample.CountableTip
