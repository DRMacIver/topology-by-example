/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMVSum
public import TopologyByExample.Spaces.CWSquareProduct
import Mathlib.RingTheory.FiniteType

/-!
# Killing the stable circle

In degree one the boundary of the first cylinder injects into the pair of
degree-zero groups with sum zero. Thus first homology embeds into a free
module of rank one, and the stable circle is a retract. The second cylinder
kills exactly this class and leaves higher homology unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open FinitePoset FinitePoset.DoubleCylinder FinitePoset.Pi1Cert.Examples
open FinitePoset.HigmanAspherical FinitePoset.HigmanAspherical.FreeSeam
open Function CategoryTheory CylinderMV

variable (R : Type) [CommRing R]

theorem proj_stable_homology (n : ℕ) (x : SingularHomology R circle4Code.Space n) :
    singularHomologyMap R (continuousMap proj) n
      (singularHomologyMap R (continuousMap stable) n x) = x := by
  have h : (continuousMap proj).comp (continuousMap stable) = ContinuousMap.id _ :=
    ContinuousMap.ext proj_stable
  rw [push, h, singularHomologyMap_id, ConcreteCategory.id_apply]

theorem stable_injective (n : ℕ) :
    Injective (singularHomologyMap R (continuousMap stable) n) :=
  LeftInverse.injective (g := singularHomologyMap R (continuousMap proj) n)
    (proj_stable_homology R n)

private def coord : SingularHomology R T 1 →ₗ[R] SingularHomology R B 0 :=
  (LinearMap.fst R _ _).comp ((copies R 0).symm.toLinearMap.comp (delta R f g 0))

variable [Coeff R]

private theorem coord_injective : Injective (coord R) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have hz : delta R f g 0 x = 0 := by
    obtain ⟨⟨a, b⟩, hab⟩ := (copies R 0).surjective (delta R f g 0 x)
    change ((copies R 0).symm (delta R f g 0 x)).1 = 0 at hx
    rw [← hab, LinearEquiv.symm_apply_apply] at hx
    change a = 0 at hx
    have h := (delta_zero R f g 0 x).2
    rw [← hab, fold_copies, hx, zero_add] at h
    rw [← hab, hx, h]
    exact map_zero _
  obtain ⟨a, b, hab⟩ := of_delta_zero R f g 0 x hz
  have := vanish R 1 le_rfl (by decide)
  have := vanish_prod R 1 le_rfl (by decide) (by decide)
  rw [← hab, Subsingleton.elim a 0, Subsingleton.elim b 0, map_zero, map_zero, add_zero]

/-- The two copies of the basepoint supply a circle generating first homology. -/
theorem stable_first : Bijective (singularHomologyMap R (continuousMap stable) 1) := by
  let e := (pathConnectedSingularHomologyZeroEquiv R (X := B)).trans
    (CircleProduct.first R).symm
  have : Module.Finite R (SingularHomology R circle4Code.Space 1) :=
    Module.Finite.equiv (CircleProduct.first R).symm
  let p := singularHomologyMap R (continuousMap proj) 1
  have hs : Surjective p := fun x ↦ ⟨_, proj_stable_homology R 1 x⟩
  have hi := OrzechProperty.injective_of_surjective_of_injective
    (e.toLinearMap.comp (coord R)) p.hom (e.injective.comp (coord_injective R)) hs
  exact ⟨stable_injective R 1, fun x ↦ ⟨p x, hi (proj_stable_homology R 1 (p x))⟩⟩

/-- The second attachment kills the entire first homology of the first cylinder. -/
theorem first_vanish : Subsingleton (SingularHomology R D 1) := by
  have := Coeff.vanish_acyclic R hop_acyclic 1 le_rfl
  suffices h : ∀ z : SingularHomology R D 1, z = 0 from
    ⟨fun x y ↦ (h x).trans (h y).symm⟩
  intro z
  obtain ⟨a, b, hab⟩ := generated R stable attachment 0 (stable_injective R 0) z
  obtain ⟨x, rfl⟩ := (stable_first R).2 a
  rw [← hab, CylinderMV.commute,
    Subsingleton.elim (singularHomologyMap R (continuousMap attachment) 1 x) 0,
    Subsingleton.elim b 0, map_zero, add_zero]

/-- In higher degrees the second attachment induces an isomorphism. -/
theorem attach_iso (n : ℕ) (hn : 1 ≤ n) :
    Bijective (singularHomologyMap R (atLeft stable attachment) (n + 1)) := by
  have := CircleProduct.higher R n hn
  have := Coeff.vanish_acyclic R hop_acyclic (n + 1) (by omega)
  exact left_iso R stable attachment n (stable_injective R n)

end TopologyByExample.CWSquare
