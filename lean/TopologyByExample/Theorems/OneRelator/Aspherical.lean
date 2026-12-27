/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OneRelator.Magnus
public import TopologyByExample.Theorems.PresentationAsphericity.Aspherical
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# One-relator groups of finite spaces

Magnus induction yields the torsion criterion and the independence of lifted
relators. This settles asphericity for all path-connected height-two finite
spaces with the corresponding Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

namespace TopologyByExample.OneRelator

open PresentationHomology FinitePoset EdgePath Pi1Cert GroupCert

variable {I : Type*} {r : FreeGroup I}

/-- A one-relator group on at least two generators is infinite. -/
theorem infinite [Nontrivial I] (hr : r ≠ 1) : Infinite (Q r) := by
  obtain ⟨m, hm⟩ := exists_essential hr
  obtain ⟨i, hi⟩ := exists_ne m
  let j : Col m := ⟨i, hi⟩
  have h : Injective (fun n : ℕ ↦ FreeGroup.of j ^ n) := by
    intro a b hab
    have := congrArg (expSum j) hab
    simpa only [expSum_pow, expSum_self, mul_one, Nat.cast_inj] using this
  exact Infinite.of_injective _ ((freiheitssatz_injective hm).comp h)

/-- A one-relator group on at least three generators is nonabelian. -/
theorem nonabelian (hr : r ≠ 1) (hc : 3 ≤ Nat.card I) :
    ¬ ∀ a b : Q r, a * b = b * a := by
  classical
  obtain ⟨m, hm⟩ := exists_essential hr
  let := Nat.finite_of_card_ne_zero (α := I) (by omega)
  let := Fintype.ofFinite I
  have ht : Nontrivial (Col m) := by
    apply Fintype.one_lt_card_iff_nontrivial.mp
    rw [Fintype.card_subtype_compl (fun i ↦ i = m), Fintype.card_subtype_eq,
      ← Nat.card_eq_fintype_card]
    omega
  obtain ⟨i, j, hij⟩ := exists_pair_ne (Col m)
  intro h
  apply hij
  apply FreeGroup.eq_of_commute_of_of
  apply freiheitssatz_injective hm
  rw [map_mul, map_mul]
  exact h _ _

/-- The proper powers are precisely the nontrivial relations introducing torsion. -/
theorem torsionFree_iff (hr : r ≠ 1) : TorsionFree (Q r) ↔ NotPower r := by
  constructor
  · intro hf x n hn hx
    have he := order_root hr (by omega : n ≠ 0) hx
    have hg : proj r x ^ n = 1 := by rw [← map_pow, hx, proj_self]
    rw [hf _ n (by omega) hg, orderOf_one] at he
    omega
  · intro h g n hn hg
    exact (presents r).eq_one_of_isOfFinOrder (boundary_injective ℤ hr h)
      (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)

/-- Independence over the integral group ring also detects nonpowers. -/
theorem boundary_injective_iff (hr : r ≠ 1) :
    Injective (boundary ℤ (gen r) (fun _ : Unit ↦ r)) ↔ NotPower r := by
  refine ⟨fun h ↦ (torsionFree_iff hr).mp ?_, boundary_injective ℤ hr⟩
  intro g n hn hg
  exact (presents r).eq_one_of_isOfFinOrder h
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)

section Space

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x₀ : X}
  (e : FundamentalGroup X x₀ ≃* Q r)

include e

theorem not_finiteFundamentalGroupSpace [Nontrivial I] (hr : r ≠ 1) :
    ¬ FiniteFundamentalGroupSpace X := by
  rw [finiteFundamentalGroupSpace_iff_of_mulEquiv e]
  exact (infinite hr).not_finite

theorem not_simplyConnectedSpace [Nontrivial I] (hr : r ≠ 1) :
    ¬ SimplyConnectedSpace X := by
  intro h
  have := (simplyConnectedSpace_iff_of_mulEquiv e).mp h
  exact (infinite hr).not_finite inferInstance

theorem not_abelianFundamentalGroupSpace (hr : r ≠ 1) (hc : 3 ≤ Nat.card I) :
    ¬ AbelianFundamentalGroupSpace X := by
  rw [abelianFundamentalGroupSpace_iff_of_mulEquiv e]
  exact nonabelian hr hc

theorem torsionFreeFundamentalGroupSpace_iff (hr : r ≠ 1) :
    TorsionFreeFundamentalGroupSpace X ↔ NotPower r :=
  (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans (torsionFree_iff hr)

/-- The one-relator test for finite posets with at most three points in each
chain and Euler characteristic equal to two minus the number of generators. -/
theorem aspherical_iff [PartialOrder X] [Topology.IsUpperSet X]
    [Finite X] [T0Space X] [Finite I] (hr : r ≠ 1) (h : HeightTwo X)
    (hc : Nat.card X + Nat.card (Triangle X) + Nat.card I = Nat.card (Edge X) + 2) :
    AsphericalSpace X ↔ NotPower r := by
  constructor
  · intro _
    exact (torsionFreeFundamentalGroupSpace_iff e hr).mp
      torsionFreeFundamentalGroupSpace_of_aspherical
  · intro hn
    refine (presents r).aspherical e (boundary_injective ℤ hr hn) h ?_
    rw [show Nat.card Unit = 1 by simp]
    have := Nat.card_pos (α := X)
    omega

end Space

/-! ### Presentations in the finite-space alphabet -/

/-- A presentation with a single word encoded by integers as in the
finite-space calculations. -/
def recipe (n : ℕ) (w : List ℕ) : Pres := ⟨n, [w]⟩

/-- The presented group in the two notations. -/
def recipeEquiv (n : ℕ) (w : List ℕ) : (recipe n w).Group ≃* Q (evalWord n w) := by
  have he : (recipe n w).relSet = {evalWord n w} := by
    ext u
    change (∃ v ∈ [w], evalWord n v = u) ↔ u = evalWord n w
    constructor
    · rintro ⟨v, hv, hv'⟩
      rw [List.mem_singleton.mp hv] at hv'
      exact hv'.symm
    · exact fun h ↦ ⟨w, List.mem_singleton_self _, h.symm⟩
  unfold Pres.Group
  rw [he]
  exact MulEquiv.refl _

variable {n : ℕ} {w : List ℕ}

theorem recipe_torsionFree_iff (hr : evalWord n w ≠ 1) :
    TorsionFree (recipe n w).Group ↔ test (evalWord n w).toWord = true := by
  rw [test_iff, ← torsionFree_iff hr]
  exact ⟨TorsionFree.of_mulEquiv (recipeEquiv n w).symm,
    TorsionFree.of_mulEquiv (recipeEquiv n w)⟩

theorem recipe_aspherical_iff {X : Type*} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Finite X] [T0Space X] [PathConnectedSpace X] {x₀ : X}
    (e : FundamentalGroup X x₀ ≃* (recipe n w).Group) (hr : evalWord n w ≠ 1)
    (h : HeightTwo X)
    (hc : Nat.card X + Nat.card (Triangle X) + n = Nat.card (Edge X) + 2) :
    AsphericalSpace X ↔ test (evalWord n w).toWord = true := by
  rw [test_iff]
  exact aspherical_iff (e.trans (recipeEquiv n w)) hr h (by rwa [Nat.card_fin])

namespace Examples

/-- The two-generator sample with relation BBAABabaa. -/
def pending : Pres := recipe 2 [3, 3, 1, 1, 3, 0, 2, 0, 0]

theorem pending_notPower : NotPower (evalWord 2 [3, 3, 1, 1, 3, 0, 2, 0, 0]) := by
  rw [← test_iff]
  decide +kernel

theorem pending_torsionFree : TorsionFree pending.Group :=
  (recipe_torsionFree_iff pending_notPower.ne_one).mpr ((test_iff _).mpr pending_notPower)

theorem pending_aspherical {X : Type*} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Finite X] [T0Space X] [PathConnectedSpace X] {x₀ : X}
    (e : FundamentalGroup X x₀ ≃* pending.Group) (h : HeightTwo X)
    (hc : Nat.card X + Nat.card (Triangle X) = Nat.card (Edge X)) : AsphericalSpace X :=
  (recipe_aspherical_iff e pending_notPower.ne_one h (by omega)).mpr
    ((test_iff _).mpr pending_notPower)

/-- The remaining single-word regression examples, including a torus,
a Klein bottle, a genus-two surface and two proper powers. -/
theorem single_word_tests :
    NotPower (evalWord 2 [0, 2, 1, 3]) ∧ NotPower (evalWord 2 [0, 2, 0, 3]) ∧
    NotPower (evalWord 4 [0, 2, 1, 3, 4, 6, 5, 7]) ∧ NotPower (evalWord 1 [0]) ∧
    NotPower (evalWord 3 [4, 2, 0, 4, 2]) ∧ ¬ NotPower (evalWord 1 [0, 0]) ∧
    ¬ NotPower (evalWord 2 [0, 2, 0, 2, 0, 2]) := by
  simp only [← test_iff]
  decide +kernel

end Examples

end TopologyByExample.OneRelator
