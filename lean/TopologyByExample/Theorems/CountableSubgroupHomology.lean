/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSubgroupReflection
public import TopologyByExample.Theorems.SubmaximalFree
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.GroupTheory.FreeGroup.Center
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.RingTheory.Localization.Module
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.Tactic.TypeStar

/-!
# First homology and countable free subgroups

When the countable subgroups of the fundamental groups are free, either
finite first Betti number or commutativity of the fundamental
groups forces the fundamental groups themselves to be finitely generated.
The proof uses the detection of finite generation on countable subgroups
with injective abelianization maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X]
    (hf : ∀ (x : X) (H : Subgroup (FundamentalGroup X x)), Countable H → IsFreeGroup H)
include hf

private theorem fg_pi1_of_basis_bound
    (hb : ∀ (ι : Type u) (f : (ι →₀ ℤ) →ₗ[ℤ] SingularHomology ℤ X 1),
      Function.Injective f → Finite ι) (x : X) : Group.FG (FundamentalGroup X x) := by
  apply fg_of_countable_subgroups
  intro H hc hi
  have := hf x H hc
  let ι := IsFreeGroup.Generators H
  let e := (IsFreeGroup.mulEquiv H).symm.abelianizationCongr.trans
    (freeGroupAbelianizationEquiv ι)
  let q := (HighLeverage.hurewiczH1At x).toMonoidHom.comp
    ((Group.Abelianization.map H.subtype).comp e.symm.toMonoidHom)
  let a : (ι →₀ ℤ) →+ SingularHomology ℤ (pathComponent x) 1 :=
    { toFun := fun v ↦ (q (Multiplicative.ofAdd v)).toAdd
      map_zero' := congrArg Multiplicative.toAdd (map_one q)
      map_add' := fun v w ↦ congrArg Multiplicative.toAdd
        (map_mul q (Multiplicative.ofAdd v) (Multiplicative.ofAdd w)) }
  let q' : (ι →₀ ℤ) →ₗ[ℤ] SingularHomology ℤ (pathComponent x) 1 :=
    { toFun := a
      map_add' := a.map_add
      map_smul' := fun n v ↦ (map_zsmul a n v).trans (int_smul_eq_zsmul _ _ _).symm }
  have hq : Function.Injective q' :=
    (HighLeverage.hurewiczH1At x).injective.comp (hi.comp e.symm.injective)
  have : Finite ι := hb ι ((HighLeverage.singularH1Incl x).comp q')
    ((HighLeverage.singularH1Incl_injective x).comp hq)
  exact Group.fg_of_surjective (f := (IsFreeGroup.mulEquiv H).toMonoidHom)
    (IsFreeGroup.mulEquiv H).surjective

/-- When countable subgroups of fundamental groups are free, finitely generated
first homology forces finitely generated fundamental groups. -/
theorem fg_pi1_of_free_countable_subgroups [Module.Finite ℤ (SingularHomology ℤ X 1)]
    (x : X) : Group.FG (FundamentalGroup X x) := by
  refine fg_pi1_of_basis_bound hf (fun ι f hi ↦ ?_) x
  have : Module.Finite ℤ (ι →₀ ℤ) := Module.Finite.of_injective f hi
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  exact b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)

/-- A finite first Betti number suffices, since each free abelian subgroup
of integral homology embeds into rational homology. -/
theorem fg_pi1_of_free_countable_subgroups_of_finite_betti
    [Module.Finite ℚ (SingularHomology ℚ X 1)] (x : X) :
    Group.FG (FundamentalGroup X x) := by
  refine fg_pi1_of_basis_bound hf (fun ι f hi ↦ ?_) x
  let i := (singularHomologySuccEquivConcrete ℤ X 0).toLinearMap.comp f
  have hinj : Function.Injective i := (singularHomologySuccEquivConcrete ℤ X 0).injective.comp hi
  let L := (castHomology X 0).comp i
  have := localization X 0
  have hL : Function.Injective L := by
    intro a b hab
    obtain ⟨k, hk⟩ := (IsLocalizedModule.eq_iff_exists (Submonoid.pos ℤ) (castHomology X 0)).mp
      (show castHomology X 0 (i a) = castHomology X 0 (i b) from hab)
    rw [Submonoid.smul_def, Submonoid.smul_def, ← map_smul, ← map_smul] at hk
    exact smul_right_injective _ (ne_of_gt (show 0 < (k : ℤ) from k.property)) (hinj hk)
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have h : LinearIndependent ℚ (L ∘ b) :=
    (LinearIndependent.iff_fractionRing ℤ ℚ).mp
      (b.linearIndependent.map' L (LinearMap.ker_eq_bot.mpr hL))
  have : Module.Finite ℚ (ConcreteHSucc ℚ X 0) :=
    Module.Finite.equiv (singularHomologySuccEquivConcrete ℚ X 0)
  exact h.finite

/-- Vanishing first homology forces triviality if all countable subgroups
of the fundamental groups are free. -/
theorem trivial_pi1_of_free_countable_subgroups [h : TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have : Subsingleton (SingularHomology ℤ X 1) := h.out
  refine trivial_pi1_of_free_of_trivialFirstHomology (fun y ↦ ?_) x
  obtain ⟨α, hfin, φ, hφ⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp
    (fg_pi1_of_free_countable_subgroups hf y)
  have : Countable (FundamentalGroup X y) := Function.Surjective.countable hφ
  have := hf y ⊤ inferInstance
  exact IsFreeGroup.ofMulEquiv Subgroup.topEquiv

/-- Commutativity forces finite generation when countable subgroups of
the fundamental groups are free. -/
theorem fg_pi1_of_free_countable_subgroups_of_abelian [h : AbelianFundamentalGroupSpace X]
    (x : X) : Group.FG (FundamentalGroup X x) := by
  apply fg_of_countable_subgroups
  intro H hc _
  have := hf x H hc
  have : IsCyclic H := IsFreeGroup.isCyclic_iff_isMulCommutative.mpr
    (isMulCommutative_iff.mpr fun a b ↦ Subtype.ext (h.out x a b))
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := H)
  rw [Group.fg_iff]
  exact ⟨{g}, by rw [← Subgroup.zpowers_eq_closure, eq_top_iff]; exact fun y _ ↦ hg y,
    Set.finite_singleton _⟩

end TopologyByExample
