/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianOrbitCore
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CountableOpenOrbits
import all TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SharpOrbits

/-!
# Abelian homeomorphism groups with open orbits

An element moving a point moves its whole orbit. Patching such elements
yields a fixed-point-free homeomorphism unless a singleton orbit exists.
Each orbit is uniquely homogeneous, which forces discreteness on a totally
disconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- An abelian homeomorphism group with open orbits on a totally disconnected
space forces the discrete topology. -/
theorem discrete_of_abelian_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have ho : IsClopen (orbit x) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := abelianHomeomorphismGroup_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit x
  have := homogeneous_abelian_uniquelyHomogeneous (X := orbit x)
  have : DiscreteTopology (orbit x) := by
    by_cases h : PreconnectedSpace (orbit x)
    · have : Subsingleton (orbit x) := subsingleton_of_preconnected_totallyDisconnected
      infer_instance
    exact uniquelyHomogeneous_disconnected_discrete h
  let y : orbit x := ⟨x, mem_orbit_self x⟩
  simpa [y] using ho.isOpen.isOpenMap_subtypeVal _ (isOpen_discrete ({y} : Set (orbit x)))

/-- Open orbits, commutativity and the homeomorphism fixed-point property
force an isolated point. -/
theorem hasIsolatedPoint_of_abelian_openOrbits_hfpp [HomeomorphismFixedPointProperty X] :
    HasIsolatedPoint X := by
  classical
  constructor
  by_contra! hn
  let q := Quotient.mk (homeoOrbitSetoid X)
  have ho (x) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = orbit x :=
      Set.ext fun _ ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have step (u : Quotient (homeoOrbitSetoid X)) : ∃ f : X ≃ₜ X, ∀ y, q y = u → f y ≠ y := by
    obtain ⟨x, rfl⟩ := Quotient.mk_surjective u
    obtain ⟨f, hf⟩ : ∃ f : X ≃ₜ X, f x ≠ x := by
      by_contra! h
      have he : orbit x = {x} := Subset.antisymm
        (by rintro _ ⟨e, rfl⟩; exact h e) (singleton_subset_iff.mpr (mem_orbit_self _))
      exact hn x (he ▸ (show IsOpen (orbit x) from OpenOrbitsSpace.out x))
    refine ⟨f, fun y hy ↦ ?_⟩
    obtain ⟨g, rfl⟩ := Quotient.exact hy.symm
    have he : f (g x) = g (f x) := congrArg (fun e : X ≃ₜ X ↦ e x)
      (AbelianHomeomorphismGroup.out g f)
    rw [he]
    exact fun h ↦ hf (g.injective h)
  choose f hf using step
  have hq (g : X ≃ₜ X) (x : X) : q (g x) = q x := Eq.symm (Quotient.sound ⟨g, rfl⟩)
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hq, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hq, Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_choose q ho f
      continuous_invFun := continuous_choose q ho (fun u ↦ (f u).symm) }
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out e
  exact hf (q x) x rfl hx

end TopologyByExample.HomeoGroups
