/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSixUnion
public import TopologyByExample.Wip.FiniteT0FastHigmanCross
public import TopologyByExample.Wip.FiniteT0FastHigman

/-!
# Integral homology of the aspherical Higman product union

Transfer acyclicity from the checked core to the opposite model and apply
the two-cylinder calculation without enumerating points in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.HigmanAspherical

open FastHigman

theorem hop_acyclic : AcyclicSpace hopCode.Space := by
  obtain ⟨e⟩ := hom
  exact (sameWeakHomotopyCoordinates_hop .acyclic rfl).mpr
    ((CWComplexes.acyclicSpace_iff_of_homotopyEquiv e).mp
      (blocksData.agrees.acyclic.mpr rfl))

theorem cross_homology :
    Nonempty (SingularHomology ℤ cross 3 ≃ₗ[ℤ] ℤ) ∧
      ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology ℤ cross n) := by
  have := hop_acyclic.pathConnected
  exact sixUnion seam_open (homeomorphOfOrderIso seam.orderIso) hop_acyclic.vanish

assert_standard_axioms cross_homology

variable {T : Type} [TopologicalSpace T] [PathConnectedSpace T]

theorem sphere_values (pi : (⟨false, false, false, true⟩ : Pi1Cert.Pi1Values).Agrees T)
    (ha : AsphericalSpace T) (hom : Nonempty (SingularHomology ℤ T 3 ≃ₗ[ℤ] ℤ) ∧
      ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology ℤ T n)) :
    (⟨false, true, false, false, true, false, false, true, true⟩ : HomotopyValues).Agrees T := by
  obtain ⟨⟨e⟩, hv⟩ := hom
  have free : TorsionFreeHomologySpace T := by
    constructor
    intro n x k hk hx
    suffices h : Nonempty (SingularHomology ℤ T n ≃ₗ[ℤ] ℤ) ∨
        Subsingleton (SingularHomology ℤ T n) by
      rcases h with ⟨⟨f⟩⟩ | hs
      · apply f.injective
        have hf := congrArg f hx
        rw [map_nsmul, map_zero, nsmul_eq_mul] at hf
        exact (mul_eq_zero.mp hf).resolve_left (by exact_mod_cast hk) |>.trans (map_zero f).symm
      · exact hs.elim _ _
    by_cases hn : n = 0
    · subst n
      exact Or.inl ⟨pathConnectedSingularHomologyZeroEquiv ℤ⟩
    by_cases ht : n = 3
    · subst n
      exact Or.inl ⟨e⟩
    exact Or.inr (hv n (by omega) ht)
  have no : ¬ AcyclicSpace T := by
    intro h
    have := h.vanish 3 (by decide)
    exact zero_ne_one (e.symm.injective (Subsingleton.elim _ _))
  have nq : ¬ RationallyAcyclicSpace T := fun _ ↦
    no CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic
  exact ⟨pi.simplyConnected, iff_of_true ha rfl,
    pi.abelianFundamentalGroup, pi.finiteFundamentalGroup,
    pi.torsionFreeFundamentalGroup, iff_of_false no Bool.false_ne_true,
    iff_of_false nq Bool.false_ne_true, iff_of_true free rfl,
    iff_of_true ⟨hv 1 le_rfl (by decide)⟩ rfl⟩

theorem cross_values :
    (⟨false, true, false, false, true, false, false, true, true⟩ : HomotopyValues).Agrees
      cross := by
  have := cross_connected
  exact sphere_values cross_pi1Values cross_aspherical cross_homology

assert_standard_axioms cross_values

theorem sphere_euler (hom : Nonempty (SingularHomology ℚ T 3 ≃ₗ[ℚ] ℚ) ∧
    ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology ℚ T n)) :
    EulerCharacteristicZeroSpace T := by
  obtain ⟨⟨e⟩, hv⟩ := hom
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := T) ℚ
  refine ⟨4, fun n hn ↦ hv n (by omega) (by omega), ?_, ?_⟩
  · intro n
    by_cases hn : n = 0
    · subst n
      exact Module.Finite.equiv e₀.symm
    by_cases ht : n = 3
    · subst n
      exact Module.Finite.equiv e.symm
    have : Subsingleton (SingularHomology ℚ T n) := hv n (by omega) ht
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  · have h₃ : Module.finrank ℚ (SingularHomology ℚ T 3) = 1 :=
      e.finrank_eq.trans (Module.finrank_self ℚ)
    have h₁ : Subsingleton (SingularHomology ℚ T 1) := hv 1 le_rfl (by decide)
    have h₂ : Subsingleton (SingularHomology ℚ T 2) := hv 2 (by decide) (by decide)
    have h₀ := e₀.finrank_eq.trans (Module.finrank_self ℚ)
    norm_num [Finset.sum_range_succ, h₀, h₃, Module.finrank_zero_of_subsingleton]

theorem cross_euler : EulerCharacteristicZeroSpace cross := by
  have := hop_acyclic
  have := hop_acyclic.pathConnected
  have := cross_connected
  have hq : RationallyAcyclicSpace hopCode.Space := CWComplexes.acyclic_rationallyAcyclic
  exact sphere_euler (sixUnion seam_open (homeomorphOfOrderIso seam.orderIso) hq.vanish)

assert_standard_axioms cross_euler

end TopologyByExample.FinitePoset.HigmanAspherical
