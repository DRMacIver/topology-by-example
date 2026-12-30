/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSubgroupReflection
public import TopologyByExample.Theorems.SubmaximalFree
import all TopologyByExample.Theorems.HighLeverageImplications
import Mathlib.GroupTheory.FreeGroup.Center
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.Tactic.TypeStar

/-!
# First homology and countable free subgroups

When the countable subgroups of the fundamental groups are free, either
finite generation of first homology or commutativity of the fundamental
groups forces the fundamental groups themselves to be finitely generated.
The proof uses the detection of finite generation on countable subgroups
with injective abelianization maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]
    (hf : ∀ (x : X) (H : Subgroup (FundamentalGroup X x)), Countable H → IsFreeGroup H)
include hf

/-- When countable subgroups of fundamental groups are free, finitely generated
first homology forces finitely generated fundamental groups. -/
theorem fg_pi1_of_free_countable_subgroups [Module.Finite ℤ (SingularHomology ℤ X 1)]
    (x : X) : Group.FG (FundamentalGroup X x) := by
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
  have : Module.Finite ℤ (SingularHomology ℤ (pathComponent x) 1) :=
    Module.Finite.of_injective _ (HighLeverage.singularH1Incl_injective x)
  have : Module.Finite ℤ (ι →₀ ℤ) := Module.Finite.of_injective q' hq
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have : Finite ι := b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)
  exact Group.fg_of_surjective (f := (IsFreeGroup.mulEquiv H).toMonoidHom)
    (IsFreeGroup.mulEquiv H).surjective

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
