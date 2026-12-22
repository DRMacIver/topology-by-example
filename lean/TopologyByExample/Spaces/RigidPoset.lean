/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Operators.DecoratedSuspension
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.ProjectionAttach
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.TwoPoleEuler

/-!
# A rigid finite space of Euler characteristic minus one

Three chains with one, two and three points have six points altogether, and no two of these have
the same numbers of points above and below them. So the disjoint union of the chains is rigid. Its
Euler characteristic is three, and its asymmetric suspension is a connected rigid space with nine
points and Euler characteristic minus one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidPoset

open IndependentProjection DecoratedSuspension SpecializationContractions
open CWComplexes hiding HasEuler

/-- A finite chain with its upper sets as open sets. -/
abbrev Chain (n : ℕ) : Type := Topology.WithUpperSet (Fin n)

/-- Disjoint chains with one, two and three points. -/
abbrev Chains : Type := Chain 1 ⊕ Chain 2 ⊕ Chain 3

/-- The asymmetric suspension of the three chains. -/
abbrev Space : Type := AsymmetricSuspension Chains

instance (n : ℕ) : Fintype (Chain n) := inferInstanceAs (Fintype (Fin n))

instance (n : ℕ) : DecidableEq (Chain n) := inferInstanceAs (DecidableEq (Fin n))

/-- The space is finite. -/
instance finite : Finite Space := (OrdinalSumLeft.finite_iff).2 inferInstance

/-- The space is nonempty. -/
instance nonempty : Nonempty Space :=
  ⟨.base (.inl (Topology.WithUpperSet.toUpperSet (0 : Fin 1)))⟩

/-- The value of a point of a chain. -/
private def val {n : ℕ} (a : Chain n) : ℕ := (Topology.WithUpperSet.ofUpperSet a).val

/-- The order on the disjoint chains, in a form suited to computation. -/
private def below : Chains → Chains → Bool
  | .inl a, .inl b => decide (val a ≤ val b)
  | .inr (.inl a), .inr (.inl b) => decide (val a ≤ val b)
  | .inr (.inr a), .inr (.inr b) => decide (val a ≤ val b)
  | _, _ => false

private theorem chain_specializes {n : ℕ} (x y : Chain n) : x ⤳ y ↔ val y ≤ val x :=
  Topology.IsUpperSet.specializes_iff_le

private theorem specializes_iff (x y : Chains) : x ⤳ y ↔ below y x = true := by
  have inl {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (a b : A) :
      (Sum.inl a : A ⊕ B) ⤳ .inl b ↔ a ⤳ b := IsEmbedding.inl.isInducing.specializes_iff
  have inr {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (a b : B) :
      (Sum.inr a : A ⊕ B) ⤳ .inr b ↔ a ⤳ b := IsEmbedding.inr.isInducing.specializes_iff
  have lr {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (a : A) (b : B) :
      ¬ (Sum.inl a : A ⊕ B) ⤳ .inr b := fun h ↦ by
    simpa using h.mem_open isOpen_range_inr ⟨b, rfl⟩
  have rl {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (a : A) (b : B) :
      ¬ (Sum.inr b : A ⊕ B) ⤳ .inl a := fun h ↦ by
    simpa using h.mem_open isOpen_range_inl ⟨a, rfl⟩
  rcases x with x | x | x <;> rcases y with y | y | y <;>
    simp [below, inl, inr, lr, rl, chain_specializes]

private def counts (x : Chains) : ℕ × ℕ :=
  (((Finset.univ : Finset Chains).filter fun y ↦ below y x).card,
    ((Finset.univ : Finset Chains).filter fun y ↦ below x y).card)

private theorem counts_injective : ∀ x y : Chains, counts x = counts y → x = y := by decide

/-- The disjoint chains have only the identity homeomorphism. -/
instance rigid_chains : RigidSpace Chains := by
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ counts_injective _ _ ?_⟩
  have key (a b : Chains) : below (h a) (h b) = below a b := by
    rw [Bool.eq_iff_iff, ← specializes_iff, ← specializes_iff,
      h.isInducing.specializes_iff]
  change (_, _) = (_, _)
  refine congrArg₂ _ ?_ ?_
  · refine (Finset.card_bij (fun y _ ↦ h y) (fun y hy ↦ ?_) (fun a _ b _ e ↦ h.injective e)
      fun y hy ↦ ⟨h.symm y, ?_, h.apply_symm_apply y⟩).symm
    · simpa [key] using hy
    · have e := key (h.symm y) x
      rw [h.apply_symm_apply] at e
      simpa [← e] using hy
  · refine (Finset.card_bij (fun y _ ↦ h y) (fun y hy ↦ ?_) (fun a _ b _ e ↦ h.injective e)
      fun y hy ↦ ⟨h.symm y, ?_, h.apply_symm_apply y⟩).symm
    · simpa [key] using hy
    · have e := key x (h.symm y)
      rw [h.apply_symm_apply] at e
      simpa [← e] using hy

/-- The suspended chains have only the identity homeomorphism. -/
instance rigid : RigidSpace Space := asymmetricSuspension_rigid_iff.2 rigid_chains

/-- The three chains together have Euler characteristic three. -/
theorem chains_euler : HasEuler Chains 3 := by
  have h (n : ℕ) (x : Chain n) (hx : ∀ y : Chain n, x ⤳ y) : HasEuler (Chain n) 1 := by
    have := contractible_of_extremum x (.inr hx)
    have := contractible_acyclic (X := Chain n)
    have := acyclic_rationallyAcyclic (X := Chain n)
    exact hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic
  have h1 := h 1 (Topology.WithUpperSet.toUpperSet 0) fun y ↦
    (chain_specializes _ _).2 (Fin.le_last (Topology.WithUpperSet.ofUpperSet y))
  have h2 := h 2 (Topology.WithUpperSet.toUpperSet 1) fun y ↦
    (chain_specializes _ _).2 (Fin.le_last (Topology.WithUpperSet.ofUpperSet y))
  have h3 := h 3 (Topology.WithUpperSet.toUpperSet 2) fun y ↦
    (chain_specializes _ _).2 (Fin.le_last (Topology.WithUpperSet.ofUpperSet y))
  simpa using h1.sum (h2.sum h3)

/-- The suspended chains have Euler characteristic minus one. -/
theorem euler : HasEuler Space (-1) := by
  have h := (TwoPoleExtension.hasEuler chains_euler).of_homotopyEquiv
    (homotopyEquivTwoPole (A := Unit) (B := VPoset 1) (X := Chains))
  norm_num at h
  exact h

/-- The Euler characteristic does not vanish. -/
theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space := by
  intro h
  have := euler.unique (hasEuler_zero_iff.mpr h)
  omega

/-- Both poles are joined to the nonempty set of points of the chains. -/
instance pathConnected : PathPreconnectedSpace Space := DecoratedSuspension.pathConnected

/-- The space has nine points. -/
theorem card : Nat.card Space = 9 := by
  have h : Nat.card (Unit ⊕ VPoset 1) = 3 := by
    rw [Nat.card_congr (Equiv.sumCongr (Equiv.refl _) (VPoset.equivOption 1)),
      Nat.card_eq_fintype_card]
    rfl
  have h' : Nat.card Chains = 6 := by
    rw [Nat.card_eq_fintype_card]
    rfl
  rw [Nat.card_congr (OrdinalSumLeft.equivSum _ _), Nat.card_sum, h',
    Nat.card_congr (PosetSum.equivSum _ _), h]

end TopologyByExample.RigidPoset
