/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldBase
public import Mathlib.LinearAlgebra.Dimension.Localization
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.LinearAlgebra.FreeModule.PID

/-!
# Rational rank and cyclic deck groups

Positive-degree Betti numbers are the ranks of integral homology. In
particular, a finitely generated torsion-free first homology group of
rational rank one is infinite cyclic. Every abelian group acting as the
group of a connected covering of such a space is therefore cyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Module Function

namespace TopologyByExample.CWComplexes

universe u v

/-- Rational homology has the same positive-degree rank as integral homology. -/
theorem finrank_rational_eq_integral (X : Type u) [TopologicalSpace X] (n : ℕ) :
    finrank ℚ (SingularHomology ℚ X (n + 1)) = finrank ℤ (SingularHomology ℤ X (n + 1)) := by
  rw [(singularHomologySuccEquivConcrete ℚ X n).finrank_eq,
    (singularHomologySuccEquivConcrete ℤ X n).finrank_eq,
    IsFractionRing.finrank_right_eq ℤ ℚ (ConcreteHSucc ℚ X n)]
  have := localization X n
  exact IsLocalizedModule.finrank_eq (Submonoid.pos ℤ) (castHomology X n)
    (fun _ h ↦ mem_nonZeroDivisors_iff_ne_zero.mpr (ne_of_gt h))

/-- A torsion-free finitely generated integral homology group is free,
with basis indexed by the corresponding Betti number. -/
theorem integralHomology_basis_of_torsionFree {X : Type u} [TopologicalSpace X] (n : ℕ)
    [Module.Finite ℤ (SingularHomology ℤ X (n + 1))]
    (h : ∀ a : SingularHomology ℤ X (n + 1), ∀ k : ℕ, k ≠ 0 → k • a = 0 → a = 0) :
    Nonempty (Module.Basis (Fin (finrank ℚ (SingularHomology ℚ X (n + 1)))) ℤ
      (SingularHomology ℤ X (n + 1))) := by
  have : Module.IsTorsionFree ℤ (SingularHomology ℤ X (n + 1)) := by
    rw [Module.isTorsionFree_iff_smul_eq_zero]
    intro r a hra
    by_cases hr : r = 0
    · exact Or.inl hr
    right
    apply h a r.natAbs (by omega)
    exact natAbs_nsmul_eq_zero.mpr
      ((int_smul_eq_zsmul (SingularHomology ℤ X (n + 1)).isModule r a).symm.trans hra)
  have : Module.Free ℤ (SingularHomology ℤ X (n + 1)) :=
    Module.free_of_finite_type_torsion_free'
  rw [finrank_rational_eq_integral]
  exact ⟨Module.finBasis ℤ _⟩

variable {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] {G : Type v} [CommGroup G]

/-- Every abelian quotient of the fundamental group is a quotient of
first integral homology. -/
theorem quotient_firstHomology {x : X} {f : FundamentalGroup X x →* G} (hf : Surjective f) :
    ∃ g : Multiplicative (SingularHomology ℤ X 1) →* G, Surjective g := by
  have hl : Surjective (Group.Abelianization.lift f) := by
    intro y
    obtain ⟨z, rfl⟩ := hf y
    exact ⟨Group.Abelianization.of z, Group.Abelianization.lift_apply_of f z⟩
  exact ⟨(Group.Abelianization.lift f).comp (hurewiczH1 x).symm.toMonoidHom,
    hl.comp (hurewiczH1 x).symm.surjective⟩

/-- With torsion-free first homology of rank one and finite generation,
every abelian quotient of the fundamental group is cyclic. -/
theorem cyclic_quotient_of_betti_one [Module.Finite ℤ (SingularHomology ℤ X 1)]
    (h : ∀ a : SingularHomology ℤ X 1, ∀ k : ℕ, k ≠ 0 → k • a = 0 → a = 0)
    (h₁ : finrank ℚ (SingularHomology ℚ X 1) = 1)
    {x : X} {f : FundamentalGroup X x →* G} (hf : Surjective f) : IsCyclic G := by
  obtain ⟨g, hg⟩ := quotient_firstHomology hf
  have hb := integralHomology_basis_of_torsionFree (X := X) 0 h
  change Nonempty (Module.Basis (Fin (finrank ℚ (SingularHomology ℚ X 1))) ℤ
    (SingularHomology ℤ X 1)) at hb
  rw [h₁] at hb
  let e : ℤ ≃+ SingularHomology ℤ X 1 :=
    (LinearEquiv.funUnique (Fin 1) ℤ ℤ).symm.trans hb.some.equivFun.symm |>.toAddEquiv
  exact isCyclic_of_surjective (g.comp e.toMultiplicative.toMonoidHom)
    (hg.comp e.toMultiplicative.surjective)

/-- An abelian noncyclic covering group forces first homology torsion
on a compact CW complex of first Betti number one. -/
theorem firstHomology_torsion_of_cover [CompactSpace X] [CWComplexSpace X]
    {E : Type*} [TopologicalSpace E] [PathConnectedSpace E] [MulAction G E]
    {p : E → X} (hp : IsQuotientCoveringMap p G) (hG : ¬IsCyclic G)
    (h₁ : finrank ℚ (SingularHomology ℚ X 1) = 1) :
    ∃ a : SingularHomology ℤ X 1, a ≠ 0 ∧ ∃ n : ℕ, n ≠ 0 ∧ n • a = 0 := by
  by_contra! ht
  have := (cw_compact_finitelyGeneratedHomology (X := X)).fg 1
  let e := Classical.arbitrary E
  have hf := hp.fundamentalGroupToMulOpposite_surjective (x := p e) ⟨e, rfl⟩
  have hc := cyclic_quotient_of_betti_one
    (fun a n hn ha ↦ by_contra fun h ↦ ht a h n hn ha) h₁ hf
  exact hG (isCyclic_of_surjective MulOpposite.opMulEquiv.symm
    MulOpposite.opMulEquiv.symm.surjective)

end TopologyByExample.CWComplexes
