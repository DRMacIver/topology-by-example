/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplittingSpace
public import TopologyByExample.Wip.FiniteT0VoltageProjectivePlane
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sharpness of the twelve-point freeness theorem

A finite group of order greater than one cannot be free, since a free group has no
nontrivial torsion. The thirteen-point projective plane, with fundamental group of
order two, therefore realizes the least possible size for both a nonfree fundamental
group and a finite nontrivial one.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open Pi1Cert.Examples GroupCert.Examples

variable {X : Type} [TopologicalSpace X] [T0Space X] [Finite X]

private theorem not_free_of_finite_nontrivial (G : Type) [Group G] [Finite G] [Nontrivial G] :
    ¬ IsFreeGroup G := by
  intro h
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  exact hg (pow_left_injective (Nat.card_pos (α := G)).ne'
    (show g ^ Nat.card G = 1 ^ Nat.card G by rw [one_pow]; exact pow_card_eq_one'))

/-- A finite nontrivial fundamental group requires at least thirteen points. -/
theorem thirteen_le_of_finite_nontrivial (x : X) [Finite (FundamentalGroup X x)]
    [Nontrivial (FundamentalGroup X x)] : 13 ≤ Nat.card X := by
  by_contra! h
  exact not_free_of_finite_nontrivial _ (free_t0_le_twelve (by omega) x)

/-- The thirteen-point projective plane realizes the bound with a group of order two. -/
theorem plane_group_order :
    Nat.card (FundamentalGroup projectivePlaneCode.Space
      (projectivePlaneTree.rootPoint projectivePlaneTree_check)) = 2 :=
  (Nat.card_congr projectivePlanePi1.toEquiv).trans cyclic2_card.2

/-- Thirteen is the least size of a finite T₀ space with finite nontrivial fundamental group
at some point. -/
theorem least_finite_nontrivial :
    IsLeast {n : ℕ | ∃ (Y : Type) (_ : TopologicalSpace Y), Finite Y ∧ T0Space Y ∧
      Nat.card Y = n ∧ ∃ y : Y, Finite (FundamentalGroup Y y) ∧
        Nontrivial (FundamentalGroup Y y)} 13 := by
  constructor
  · refine ⟨projectivePlaneCode.Space, inferInstance, inferInstance, inferInstance,
      VoltagePlane.card_base, projectivePlaneTree.rootPoint projectivePlaneTree_check, ?_⟩
    have hf := Nat.finite_of_card_ne_zero (ne_of_eq_of_ne plane_group_order (by decide))
    exact ⟨hf, Finite.one_lt_card_iff_nontrivial.mp (by rw [plane_group_order]; decide)⟩
  · rintro n ⟨Y, t, hf, ht, rfl, y, hπ, hn⟩
    exact thirteen_le_of_finite_nontrivial y

/-- Thirteen is also the least size for a nonfree fundamental group. -/
theorem least_nonfree :
    IsLeast {n : ℕ | ∃ (Y : Type) (_ : TopologicalSpace Y), Finite Y ∧ T0Space Y ∧
      Nat.card Y = n ∧ ∃ y : Y, ¬ IsFreeGroup (FundamentalGroup Y y)} 13 := by
  constructor
  · obtain ⟨Y, t, hf, ht, hc, y, hπ, hn⟩ := least_finite_nontrivial.1
    exact ⟨Y, t, hf, ht, hc, y, not_free_of_finite_nontrivial _⟩
  · rintro n ⟨Y, t, hf, ht, rfl, y, hn⟩
    by_contra! h
    exact hn (free_t0_le_twelve (by omega) y)

assert_standard_axioms least_finite_nontrivial
assert_standard_axioms least_nonfree

end TopologyByExample.FinitePoset.SmallSplitting
