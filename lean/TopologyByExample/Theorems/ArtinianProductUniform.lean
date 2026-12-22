/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInjective
public import TopologyByExample.Theorems.IndiscretePointActions
import all TopologyByExample.Theorems.InseparableActions
import Mathlib.Tactic.TypeStar

/-!
# Products with uniform indiscrete fibres

Counting indistinguishable pairs and restricting to a single fibre
control the symmetry group. A small open fibre obstructs local injective
path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

universe u

namespace TopologyByExample.IndiscreteProd

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I]

/-- With nontrivial indiscrete fibres, a countable group forces a finite base. -/
theorem finite_base [CountableHomeomorphismGroup (X × I)] :
    Finite X ∨ Subsingleton I := by
  rcases subsingleton_or_nontrivial I with hs | hn
  · exact Or.inr hs
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  have h : Inseparable i j := indiscrete_iff_forall_inseparable.mp inferInstance i j
  refine Or.inl (finite_univ_iff.mp ?_)
  apply Set.Finite.of_finite_image (f := fun x : X ↦ (x, i)) _ (fun _ _ _ _ e ↦ congrArg Prod.fst e)
  apply (HomeoGroups.finite_inseparable_points (X := X × I)).subset
  rintro _ ⟨x, _, rfl⟩
  exact ⟨(x, j), fun he ↦ hij (congrArg Prod.snd he.symm), (Inseparable.refl x).prod h⟩

/-- If the base is rigid and the group of the fibre is abelian, all the
homeomorphisms commute fibrewise. -/
theorem abelian_fibres [RigidSpace X] [AbelianHomeomorphismGroup I] :
    AbelianHomeomorphismGroup (X × I) := by
  constructor
  intro f g
  refine Homeomorph.ext fun ⟨x, i⟩ ↦ ?_
  let act (e : X × I ≃ₜ X × I) : I ≃ₜ I :=
    { toFun j := (e (x, j)).2
      invFun j := (e.symm (x, j)).2
      left_inv j := by
        have he : (x, (e (x, j)).2) = e (x, j) := Prod.ext (fst_eq e x j).symm rfl
        exact congrArg Prod.snd ((congrArg e.symm he).trans (e.symm_apply_apply _))
      right_inv j := by
        have he : (x, (e.symm (x, j)).2) = e.symm (x, j) :=
          Prod.ext (fst_eq e.symm x j).symm rfl
        exact congrArg Prod.snd ((congrArg e he).trans (e.apply_symm_apply _))
      continuous_toFun := continuous_of_indiscreteTopology
      continuous_invFun := continuous_of_indiscreteTopology }
  have he (e : X × I ≃ₜ X × I) (j : I) : e (x, j) = (x, act e j) :=
    Prod.ext (fst_eq e x j) rfl
  change g (f (x, i)) = f (g (x, i))
  rw [he f i, he g i, he g, he f]
  exact Prod.ext rfl (congrArg (fun a : I ≃ₜ I ↦ a i)
    (AbelianHomeomorphismGroup.out (act f) (act g)))

/-- Over an isolated point, a small indiscrete fibre must be a singleton
if the product is locally injectively path connected. -/
theorem small_fibre [HasIsolatedPoint X] [LocallyInjectivelyPathConnectedSpace (X × I)]
    (hi : #I < 𝔠) : Subsingleton I := by
  by_contra hn
  have : Nontrivial I := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  let U : Set (X × I) := range fun j : I ↦ (x, j)
  have hu : IsOpen U := by
    have he : U = Prod.fst ⁻¹' {x} := by
      ext ⟨a, b⟩
      simp [U, eq_comm]
    rw [he]
    exact hx.preimage continuous_fst
  have hs : #U < 𝔠 := mk_range_le.trans_lt hi
  have hc := LocallyInjectivelyPathConnectedSpace.isClopen_singleton_of_small_open
    hu hs (show (x, i) ∈ U from mem_range_self _)
  exact (point_obstructions (X := X) (I := I)).1 ⟨(x, i), hc.2⟩

end TopologyByExample.IndiscreteProd
