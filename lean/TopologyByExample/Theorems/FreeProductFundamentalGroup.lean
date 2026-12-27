/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeProductAbelianization
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# Fundamental groups that split as free products

A free product of two nontrivial groups is infinite and nonabelian.
Together with the torsion and abelianization formulas, this determines
five invariants of a path connected space from such a decomposition
at a single point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Monoid
open scoped Monoid.Coprod

namespace TopologyByExample.FreeProductGroup

open FinitePoset.Pi1Cert

universe u

variable {G H : Type u} [Group G] [Group H]

private theorem trivial_iff : Subsingleton (G ∗ H) ↔ Subsingleton G ∧ Subsingleton H := by
  constructor
  · intro _
    exact ⟨(Coprod.inl_injective (M := G) (N := H)).subsingleton,
      (Coprod.inr_injective (M := G) (N := H)).subsingleton⟩
  rintro ⟨_, _⟩
  exact (GroupTheory.coprod_inl_bijective G H).surjective.subsingleton

private theorem comm_iff :
    (∀ a b : G ∗ H, a * b = b * a) ↔
      Subsingleton G ∧ (∀ a b : H, a * b = b * a) ∨
      Subsingleton H ∧ (∀ a b : G, a * b = b * a) := by
  constructor
  · intro h
    rcases subsingleton_or_nontrivial G with hg | hg
    · refine Or.inl ⟨hg, fun a b ↦ (Coprod.inr_injective (M := G)) ?_⟩
      rw [map_mul, map_mul, h]
    rcases subsingleton_or_nontrivial H with hh | hh
    · refine Or.inr ⟨hh, fun a b ↦ (Coprod.inl_injective (N := H)) ?_⟩
      rw [map_mul, map_mul, h]
    obtain ⟨x, hx⟩ := exists_ne (1 : G)
    obtain ⟨y, hy⟩ := exists_ne (1 : H)
    exact (GroupTheory.coprod_not_commute G H hx hy (h _ _)).elim
  rintro (⟨_, h⟩ | ⟨_, h⟩) a b
  · obtain ⟨x, rfl⟩ := (GroupTheory.coprod_inr_bijective G H).surjective a
    obtain ⟨y, rfl⟩ := (GroupTheory.coprod_inr_bijective G H).surjective b
    rw [← map_mul, h, map_mul]
  obtain ⟨x, rfl⟩ := (GroupTheory.coprod_inl_bijective G H).surjective a
  obtain ⟨y, rfl⟩ := (GroupTheory.coprod_inl_bijective G H).surjective b
  rw [← map_mul, h, map_mul]

private theorem finite_iff :
    Finite (G ∗ H) ↔ Subsingleton G ∧ Finite H ∨ Subsingleton H ∧ Finite G := by
  constructor
  · intro hf
    rcases subsingleton_or_nontrivial G with hg | hg
    · exact Or.inl ⟨hg, Finite.of_injective _ (Coprod.inr_injective (M := G))⟩
    rcases subsingleton_or_nontrivial H with hh | hh
    · exact Or.inr ⟨hh, Finite.of_injective _ (Coprod.inl_injective (N := H))⟩
    exact ((GroupTheory.coprod_infinite (G := G) (H := H)).not_finite hf).elim
  rintro (⟨_, _⟩ | ⟨_, _⟩)
  · exact Finite.of_surjective _ (GroupTheory.coprod_inr_bijective G H).surjective
  exact Finite.of_surjective _ (GroupTheory.coprod_inl_bijective G H).surjective

private theorem torsion_iff (G : Type*) [Group G] :
    GroupCert.TorsionFree G ↔ IsMulTorsionFree G := by
  constructor
  · intro h
    refine isMulTorsionFree_iff_not_isOfFinOrder.mpr ?_
    intro x hx he
    obtain ⟨n, hn, hn'⟩ := isOfFinOrder_iff_pow_eq_one.mp he
    exact hx (h x n hn.ne' hn')
  intro _ x n hn hx
  exact (pow_eq_one_iff_left hn).mp hx

variable {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [PathConnectedSpace X] [PathConnectedSpace Y] [PathConnectedSpace Z] {x : X} {y : Y} {z : Z}
    (e : FundamentalGroup Z z ≃* (FundamentalGroup X x ∗ FundamentalGroup Y y))

include e

/-- Simple connectivity requires simple connectivity of both factors. -/
theorem simply : SimplyConnectedSpace Z ↔ SimplyConnectedSpace X ∧ SimplyConnectedSpace Y := by
  rw [simplyConnectedSpace_iff_of_mulEquiv e,
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))]
  exact trivial_iff

/-- An abelian free product requires a trivial factor and an abelian other factor. -/
theorem abelian : AbelianFundamentalGroupSpace Z ↔
    SimplyConnectedSpace X ∧ AbelianFundamentalGroupSpace Y ∨
    SimplyConnectedSpace Y ∧ AbelianFundamentalGroupSpace X := by
  rw [abelianFundamentalGroupSpace_iff_of_mulEquiv e,
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y)),
    abelianFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    abelianFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))]
  exact comm_iff

/-- A finite free product requires a trivial factor and a finite other factor. -/
theorem finite : FiniteFundamentalGroupSpace Z ↔
    SimplyConnectedSpace X ∧ FiniteFundamentalGroupSpace Y ∨
    SimplyConnectedSpace Y ∧ FiniteFundamentalGroupSpace X := by
  rw [finiteFundamentalGroupSpace_iff_of_mulEquiv e,
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y)),
    finiteFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    finiteFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))]
  exact finite_iff

/-- Torsion is absent precisely when it is absent in both factors. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Z ↔
    TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e,
    torsionFreeFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup X x)),
    torsionFreeFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y)),
    torsion_iff, torsion_iff, torsion_iff]
  exact GroupTheory.coprod_torsionFree_iff _ _

/-- The splitting of first integral homology obtained by abelianization. -/
def firstHomology : SingularHomology ℤ Z 1 ≃ₗ[ℤ]
    (SingularHomology ℤ X 1 × SingularHomology ℤ Y 1) :=
  let f := (hurewiczH1 z).symm.trans e.abelianizationCongr
  let g := (GroupTheory.coprodAbelianization _ _).trans
    (((hurewiczH1 x).prodCongr (hurewiczH1 y)).trans (MulEquiv.prodMultiplicative _ _).symm)
  (AddEquiv.toMultiplicative.symm (f.trans g)).toIntLinearEquiv

/-- Vanishing of first integral homology requires vanishing in both factors. -/
theorem first : TrivialFirstHomologySpace Z ↔
    TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y := by
  constructor
  · intro h
    have := h.out
    have := (firstHomology e).surjective.subsingleton
    exact ⟨⟨(Prod.fst_surjective (β := SingularHomology ℤ Y 1)).subsingleton⟩,
      ⟨(Prod.snd_surjective (α := SingularHomology ℤ X 1)).subsingleton⟩⟩
  rintro ⟨hx, hy⟩
  have := hx.out
  have := hy.out
  exact ⟨(firstHomology e).injective.subsingleton⟩

end TopologyByExample.FreeProductGroup
