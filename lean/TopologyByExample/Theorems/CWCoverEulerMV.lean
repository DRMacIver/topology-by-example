/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Category.ModuleCat.Products

/-!
# Additivity of Euler characteristic

The partial alternating sum in Mayer–Vietoris has a single correction term,
the signed rank of the connecting homomorphism from the next higher degree.
It vanishes once the intersection has no homology in that degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Module

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {z : ℤ}

/-- Alternating sum of Betti numbers up to and including degree `n`. -/
def partialEuler (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1), (-1 : ℤ) ^ k * (finrank K (SingularHomology K X k) : ℤ)

/-- The homology of `X` over `K` is finite-dimensional in total, with Euler
characteristic `z`. -/
structure HasEulerOver (K : Type) [Field K] (X : Type*) [TopologicalSpace X] (z : ℤ) : Prop where
  /-- Finite Betti numbers in every degree. -/
  finite : ∀ n : ℕ, Module.Finite K (SingularHomology K X n)
  /-- Vanishing beyond some dimension. -/
  bounded : ∀ᶠ n in atTop, Subsingleton (SingularHomology K X n)
  /-- Stable alternating sum. -/
  value : ∀ᶠ n in atTop, partialEuler K X n = z

namespace HasEulerOver

variable {K : Type} [Field K]

universe u

theorem unique {w : ℤ} (h : HasEulerOver K X z) (k : HasEulerOver K X w) : z = w := by
  obtain ⟨_, hz, hw⟩ := (h.value.and k.value).exists
  exact hz.symm.trans hw

theorem of_equiv (e : ∀ n : ℕ, SingularHomology K X n ≃ₗ[K] SingularHomology K Y n)
    (h : HasEulerOver K Y z) : HasEulerOver K X z where
  finite n := by
    have := h.finite n
    exact Module.Finite.equiv (e n).symm
  bounded := h.bounded.mono fun n hn ↦ (e n).toEquiv.subsingleton
  value := h.value.mono fun n hn ↦ by
    rw [← hn]
    exact Finset.sum_congr rfl fun k _ ↦ by rw [(e k).finrank_eq]

theorem of_homeomorph (e : X ≃ₜ Y) (h : HasEulerOver K Y z) : HasEulerOver K X z :=
  of_equiv (Homeomorph.singularHomologyEquiv K e) h

theorem of_zero_higher (h0 : Module.Finite K (SingularHomology K X 0))
    (hz : (finrank K (SingularHomology K X 0) : ℤ) = z)
    (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology K X n)) : HasEulerOver K X z where
  finite n := by
    cases n with
    | zero => exact h0
    | succ n =>
      have := h _ (Nat.succ_pos n)
      exact module_finite_of_subsingleton
  bounded := (eventually_ge_atTop 1).mono h
  value := Eventually.of_forall fun n ↦ by
    induction n with
    | zero => simp [partialEuler, hz]
    | succ n ih =>
      have := h _ (Nat.succ_pos n)
      unfold partialEuler at *
      rw [Finset.sum_range_succ, ih]
      simp [Module.finrank_zero_of_subsingleton]

theorem of_acyclic [h : RationallyAcyclicSpace X] : HasEulerOver ℚ X 1 := by
  have := h.pathConnected
  let e := TopologyByExample.pathConnectedSingularHomologyZeroEquiv ℚ (X := X)
  exact of_zero_higher (Module.Finite.equiv e.symm) (by rw [e.finrank_eq]; simp) h.vanish

open AlgebraicTopology CategoryTheory in
theorem of_discrete {Z : Type u} [TopologicalSpace Z] [DiscreteTopology Z] [Finite Z] :
    HasEulerOver K Z (Nat.card Z) := by
  classical
  let := Fintype.ofFinite Z
  let e : SingularHomology K Z 0 ≃ₗ[K] (Z → ULift.{u} K) :=
    (singularHomologyFunctorZeroOfTotallyDisconnectedSpace (ModuleCat.{u} K)
      (ModuleCat.of K (ULift.{u} K)) (TopCat.of Z) ≪≫
      ModuleCat.coprodIsoDirectSum _).toLinearEquiv.trans
        (DirectSum.linearEquivFunOnFintype K Z (fun _ ↦ ULift.{u} K))
  let g : SingularHomology K Z 0 ≃ₗ[K] (Z → K) :=
    e.trans (LinearEquiv.piCongrRight fun _ ↦ ULift.moduleEquiv)
  refine of_zero_higher (Module.Finite.equiv g.symm) ?_
    (fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton K hn)
  rw [g.finrank_eq, finrank_pi, Nat.card_eq_fintype_card]

section Union

variable {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)

private lemma rank_exact {A B C : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [Module K A] [Module K B] [Module K C] [Module.Finite K B]
    {f : A →ₗ[K] B} {g : B →ₗ[K] C} (h : Function.Exact f g) :
    finrank K (LinearMap.range g) + finrank K (LinearMap.range f) = finrank K B := by
  have he : LinearMap.ker g = LinearMap.range f := by ext x; exact h x
  rw [← he, g.finrank_range_add_finrank_ker]

include hu hv hc in
private lemma sum_formula
    (fU : ∀ n, Module.Finite K (SingularHomology K U n))
    (fV : ∀ n, Module.Finite K (SingularHomology K V n))
    (fI : ∀ n, Module.Finite K (SingularHomology K (U ∩ V : Set X) n))
    (fX : ∀ n, Module.Finite K (SingularHomology K X n)) (n : ℕ) :
    partialEuler K X n = partialEuler K U n + partialEuler K V n -
      partialEuler K (U ∩ V : Set X) n + (-1 : ℤ) ^ n *
      (finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) : ℤ) := by
  have h (m : ℕ) :
      (finrank K (SingularHomology K U m) : ℤ) + finrank K (SingularHomology K V m) -
        finrank K (SingularHomology K (U ∩ V : Set X) m) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc m)) =
        finrank K (LinearMap.range (mayerVietorisOut K U V m)) := by
    have := fU m
    have := fV m
    have := fI m
    have := module_finite_prod (R := K) (A₁ := SingularHomology K U m)
      (A₂ := SingularHomology K V m)
    have hl := rank_exact (mayerVietoris_exact_left K hu hv hc m)
    have hm := rank_exact (mayerVietoris_exact_mid K hu hv hc m)
    rw [finrank_prod] at hm
    omega
  induction n with
  | zero =>
    have hh := h 0
    rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero K hu hv hc),
      finrank_top] at hh
    simpa [partialEuler] using hh.symm
  | succ n ih =>
    have := fX (n + 1)
    have hr := rank_exact (mayerVietoris_exact_right K hu hv hc n)
    have hn := h (n + 1)
    have he : (finrank K (SingularHomology K X (n + 1)) : ℤ) =
        finrank K (SingularHomology K U (n + 1)) +
        (finrank K (SingularHomology K V (n + 1)) : ℤ) -
        finrank K (SingularHomology K (U ∩ V : Set X) (n + 1)) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc (n + 1))) +
        finrank K (LinearMap.range (mayerVietorisBoundary K hu hv hc n)) := by omega
    unfold partialEuler at ih ⊢
    simp only [Finset.sum_range_succ _ (n + 1), ih, he, pow_succ]
    ring

include hu hv hc in
/-- Mayer–Vietoris additivity for two open sets with finite total homology. -/
theorem union {a b c : ℤ} (hU : HasEulerOver K U a) (hV : HasEulerOver K V b)
    (hI : HasEulerOver K (U ∩ V : Set X) c) : HasEulerOver K X (a + b - c) := by
  have hX : ∀ n, Module.Finite K (SingularHomology K X n) := by
    intro n
    have := hU.finite n
    have := hV.finite n
    cases n with
    | zero => exact module_finite_prod_surjective _ (mayerVietoris_surjective_zero K hu hv hc)
    | succ n =>
      have := hI.finite n
      exact module_finite_prod_exact _ _ (mayerVietoris_exact_right K hu hv hc n)
  refine ⟨hX, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := eventually_atTop.1 hI.bounded
    filter_upwards [hU.bounded, hV.bounded, eventually_gt_atTop m] with n hn hn' hs
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have := hm k (by omega)
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨w, hw⟩ := (mayerVietoris_exact_right K hu hv hc k (x - y)).mp
      (Subsingleton.elim _ _)
    rw [Subsingleton.elim w 0, map_zero] at hw
    exact sub_eq_zero.mp hw.symm
  · filter_upwards [hU.value, hV.value, hI.value, hI.bounded] with n ha hb hd hn
    rw [sum_formula hu hv hc hU.finite hV.finite hI.finite hX n, ha, hb, hd]
    rw [Module.finrank_zero_of_subsingleton]
    simp

end Union

end HasEulerOver

/-- Euler characteristic computed with rational coefficients. -/
abbrev HasEuler := HasEulerOver ℚ

end TopologyByExample.CWComplexes
