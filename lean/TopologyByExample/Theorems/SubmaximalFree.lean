/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFundamental
import all TopologyByExample.Theorems.HighLeverageImplications
import Mathlib.GroupTheory.FreeGroup.Center
import Mathlib.Tactic.TypeStar

/-!
# First homology for spaces with free fundamental groups

Each first homology group of a path component is free abelian on
a basis of the corresponding fundamental group. The inclusion
induces an injection even when the component is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

section

variable (hf : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
include hf

/-- A free fundamental group is trivial if first homology vanishes. -/
theorem trivial_pi1_of_free_of_trivialFirstHomology [h : TrivialFirstHomologySpace X]
    (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := hf x
  have : Subsingleton (SingularHomology ℤ X 1) := h.out
  have : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    (HighLeverage.singularH1Incl_injective x).subsingleton
  have : Subsingleton (Multiplicative (SingularHomology ℤ (pathComponent x) 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  have := (HighLeverage.hurewiczH1At x).injective.subsingleton
  exact FinitePoset.subsingleton_of_finite_abelianization_of_isFreeGroup _

/-- A free fundamental group is finitely generated if first homology is. -/
theorem fg_pi1_of_free_of_fg_homology [h : Module.Finite ℤ (SingularHomology ℤ X 1)]
    (x : X) : Group.FG (FundamentalGroup X x) := by
  have := hf x
  let G := FundamentalGroup X x
  let ι := IsFreeGroup.Generators G
  let e := (HighLeverage.hurewiczH1At x).symm.trans
    ((IsFreeGroup.mulEquiv G).symm.abelianizationCongr.trans (freeGroupAbelianizationEquiv ι))
  let e' : SingularHomology ℤ (pathComponent x) 1 ≃ₗ[ℤ] (ι →₀ ℤ) :=
    e.toAdditive.toIntLinearEquiv
  have : Module.Finite ℤ (SingularHomology ℤ (pathComponent x) 1) :=
    Module.Finite.of_injective _ (HighLeverage.singularH1Incl_injective x)
  have : Module.Finite ℤ (ι →₀ ℤ) := Module.Finite.equiv e'
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have : Finite ι := b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)
  exact Group.fg_of_surjective (f := (IsFreeGroup.mulEquiv G).toMonoidHom)
    (IsFreeGroup.mulEquiv G).surjective

/-- Commutativity forces a free fundamental group to be cyclic. -/
theorem cyclic_pi1_of_free_of_abelian [h : AbelianFundamentalGroupSpace X] (x : X) :
    IsCyclic (FundamentalGroup X x) := by
  have := hf x
  exact IsFreeGroup.isCyclic_iff_isMulCommutative.mpr (isMulCommutative_iff.mpr (h.out x))

end

namespace SubmaximalSpace

/-- In a submaximal space, vanishing first homology forces trivial fundamental groups. -/
theorem finite_pi1 [TrivialFirstHomologySpace X] (h : SubmaximalSpace X) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := trivial_pi1_of_free_of_trivialFirstHomology h.free_fundamentalGroup x
  infer_instance

/-- Finite generation of homology implies finite generation of the fundamental groups. -/
theorem fg_pi1_of_homology [hf : FinitelyGeneratedHomologySpace X] (h : SubmaximalSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := hf.fg 1
  exact ⟨fg_pi1_of_free_of_fg_homology h.free_fundamentalGroup⟩

/-- Abelian fundamental groups of a submaximal space are finitely generated. -/
theorem fg_pi1_of_abelian [AbelianFundamentalGroupSpace X] (h : SubmaximalSpace X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := cyclic_pi1_of_free_of_abelian h.free_fundamentalGroup x
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := FundamentalGroup X x)
  rw [Group.fg_iff]
  exact ⟨{g}, by rw [← Subgroup.zpowers_eq_closure, eq_top_iff]; exact fun y _ ↦ hg y,
    Set.finite_singleton _⟩

end SubmaximalSpace

end TopologyByExample
