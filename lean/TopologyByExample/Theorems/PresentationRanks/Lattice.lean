/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationModel.Fundamental
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullAsphericalTorsionTorus

/-!
# Abelian groups of presentations with independent boundaries

The finite presentation model of such a group is aspherical. When
the group is abelian, the comparison with tori determines its rank
and the Euler characteristic, and gives freeness of the integral
exponent cokernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Module MonoidAlgebra

namespace TopologyByExample.PresentationHomology

open FinitePoset FiniteT0 FinitePoset.Pi1Cert PresentationModel

variable {I J G : Type} [Group G] {a : I → G} {r : J → FreeGroup I}

/-- The cokernel of the signed exponent-sum matrix. -/
abbrev ExponentCokernel (k : Type) [CommRing k] (r : J → FreeGroup I) :=
  (I →₀ k) ⧸ (exponentMap k r).range

/-- The rational rank of the exponent cokernel. -/
abbrev exponentRank (r : J → FreeGroup I) : ℕ := finrank ℚ (ExponentCokernel ℚ r)

/-- A column which vanishes identically is incompatible with
independence of the lifted relators. -/
theorem relator_ne_one (hinj : Injective (boundary ℤ a r)) (j : J) : r j ≠ 1 := by
  intro he
  have h : Finsupp.single j (1 : ℤ[G]) = 0 := by
    apply hinj
    rw [boundary_single, he, deriv_one, smul_zero, map_zero]
  exact one_ne_zero (Finsupp.single_eq_zero.mp h)

namespace Presents

variable (p : Presents a r) (hinj : Injective (boundary ℤ a r))

include p hinj

theorem finite_iff_trivial : Finite G ↔ Subsingleton G := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_⟩, fun _ ↦ Finite.of_subsingleton⟩
  exact (p.eq_one_of_isOfFinOrder hinj (isOfFinOrder_of_finite x)).trans
    (p.eq_one_of_isOfFinOrder hinj (isOfFinOrder_of_finite y)).symm

theorem infinite_of_nontrivial [Nontrivial G] : Infinite G :=
  not_finite_iff_infinite.mp fun hf ↦ not_subsingleton G ((p.finite_iff_trivial hinj).mp hf)

variable [Finite I] [Finite J]

/-- Independent finite presentations admit a finite aspherical model
of height at most two (the height bound is `Diagram.height`). -/
theorem finite_model :
    ∃ D : Diagram I J, AsphericalSpace D.Point ∧ Nonempty (FundamentalGroup D.Point D.root ≃* G) ∧
      ∀ j, FreeGroup.mk (D.word j) = r j := by
  classical
  have hw (j : J) : 0 < (r j).toWord.length := by
    apply List.length_pos_iff.mpr
    intro e
    apply relator_ne_one hinj j
    rw [← FreeGroup.mk_toWord (x := r j), e]
    rfl
  let D : Diagram I J := ⟨fun j ↦ (r j).toWord, hw⟩
  have hm (j : J) : r j = FreeGroup.mk (D.word j) := FreeGroup.mk_toWord.symm
  exact ⟨D, D.aspherical p hm hinj, ⟨D.fundamentalGroup p hm⟩, fun j ↦ (hm j).symm⟩

/-- An abelian group with a finite independent presentation is a lattice
of rank at most two. Its rank, Euler characteristic and integral
freeness are determined by the exponent matrix. -/
theorem abelian (hc : ∀ x y : G, x * y = y * x) :
    exponentRank r ≤ 2 ∧ Nonempty (G ≃* Multiplicative (Fin (exponentRank r) → ℤ)) ∧
    Module.Free ℤ (ExponentCokernel ℤ r) ∧
    1 - (Nat.card I : ℤ) + Nat.card J = if exponentRank r = 0 then 1 else 0 := by
  classical
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  obtain ⟨D, hD, ⟨e⟩, -⟩ := p.finite_model hinj
  have : AbelianFundamentalGroupSpace D.Point :=
    (abelianFundamentalGroupSpace_iff_of_mulEquiv e).mpr hc
  obtain ⟨d, ⟨f⟩, h⟩ := exists_lattice_singularHomologyEquiv D.root
  have hb (n : ℕ) : finrank ℚ (SingularHomology ℚ D.Point n) = d.choose n :=
    (h ℚ n).some.finrank_eq.trans (rationalBetti_productOfCircles _ _)
  let U := regularUniversalCoverOfFiniteT0 D.root
  have hr := (boundary_injective_rat_iff a r).mpr hinj
  have hd : d ≤ 2 := by
    by_contra! he
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (show 3 ≤ d from he)
    have := ModuleCat.isZero_iff_subsingleton.mp (higher_vanishes ℚ U e p hr i)
    have hz := hb (i + 3)
    rw [finrank_zero_of_subsingleton, Nat.choose_self] at hz
    contradiction
  have he : exponentRank r = d :=
    (firstSpaceIso ℚ U e p).toLinearEquiv.symm.finrank_eq.trans
      ((hb 1).trans (Nat.choose_one_right _))
  rw [he]
  refine ⟨hd, ⟨e.symm.trans f⟩, ?_, ?_⟩
  · have := free_singularHomology_of_aspherical_abelian (X := D.Point) 1
    exact Module.Free.of_equiv (firstSpaceIso ℤ U e p).toLinearEquiv
  · have hz := betti_eq ℚ U e p hr
    rw [hb 1, hb 2, Nat.choose_one_right] at hz
    have h' : d = 0 ∨ d = 1 ∨ d = 2 := by omega
    rcases h' with rfl | rfl | rfl <;> simp [Nat.choose] at hz ⊢ <;> omega

theorem balanced_of_trivial [Subsingleton G] : Nat.card I = Nat.card J := by
  obtain ⟨-, ⟨e⟩, -, he⟩ := p.abelian hinj (fun _ _ ↦ Subsingleton.elim _ _)
  have hr : exponentRank r = 0 := by
    by_contra hz
    have : NeZero (exponentRank r) := ⟨hz⟩
    exact not_subsingleton _ e.toEquiv.symm.subsingleton
  rw [ite_eq_left hr] at he
  omega

/-- Unequal numbers of generators and relators force infinitude. -/
theorem infinite_of_unbalanced (hn : Nat.card I ≠ Nat.card J) : Infinite G := by
  by_contra! hf
  have := (p.finite_iff_trivial hinj).mp hf
  exact hn (p.balanced_of_trivial hinj)

theorem nonabelian_of_euler (h₀ : 1 - (Nat.card I : ℤ) + Nat.card J ≠ 0)
    (h₁ : 1 - (Nat.card I : ℤ) + Nat.card J ≠ 1) :
    ¬ ∀ x y : G, x * y = y * x := by
  intro hc
  have h := (p.abelian hinj hc).2.2.2
  split at h
  · exact h₁ h
  · exact h₀ h

theorem nonabelian_of_negative (he : 1 - (Nat.card I : ℤ) + Nat.card J < 0) :
    ¬ ∀ x y : G, x * y = y * x :=
  p.nonabelian_of_euler hinj he.ne (by omega)

theorem nonabelian_of_rank (hr : 2 < exponentRank r) : ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ hr.not_ge (p.abelian hinj hc).1

theorem nonabelian_of_not_free (ht : ¬ Module.Free ℤ (ExponentCokernel ℤ r)) :
    ¬ ∀ x y : G, x * y = y * x :=
  fun hc ↦ ht (p.abelian hinj hc).2.2.1

theorem nonabelian_of_torsion {u : ExponentCokernel ℤ r} {n : ℤ}
    (hu : u ≠ 0) (hn : n ≠ 0) (he : n • u = 0) : ¬ ∀ x y : G, x * y = y * x := by
  apply p.nonabelian_of_not_free hinj
  intro _
  exact hu ((smul_eq_zero.mp he).resolve_left hn)

/-- A vector outside the integral span of the columns whose nonzero
multiple belongs to it gives an obstruction. -/
theorem nonabelian_of_multiple {v : I →₀ ℤ} {n : ℤ}
    (hv : v ∉ (exponentMap ℤ r).range) (hn : n ≠ 0)
    (he : n • v ∈ (exponentMap ℤ r).range) : ¬ ∀ x y : G, x * y = y * x := by
  let f := (exponentMap ℤ r).range.mkQ
  refine p.nonabelian_of_torsion hinj (u := f v) ?_ hn ?_
  · exact fun h ↦ hv ((Submodule.Quotient.mk_eq_zero _).mp h)
  · rw [← map_smul]
    exact (Submodule.Quotient.mk_eq_zero _).mpr he

omit hinj [Finite I] [Finite J] in
theorem commutative_of_generators (h : ∀ i j, Commute (a i) (a j)) :
    ∀ x y : G, x * y = y * x := by
  have lift_commutes (x : G) (hx : ∀ i, Commute x (a i)) (y : G) : Commute x y := by
    obtain ⟨w, rfl⟩ := p.onto y
    induction w with
    | one => rw [map_one]; exact Commute.one_right _
    | of i => rw [FreeGroup.lift_apply_of]; exact hx _
    | inv_of _ h => rw [map_inv]; exact h.inv_right
    | mul _ _ h g => rw [map_mul]; exact h.mul_right g
  exact fun x y ↦ lift_commutes x (fun i ↦ (lift_commutes (a i) (h i) x).symm) y

end Presents

theorem exponentRank_of_zero [Finite I] (h : ∀ j, exponents ℚ (r j) = 0) :
    exponentRank r = Nat.card I := by
  let := Fintype.ofFinite I
  have he : exponentMap ℚ r = 0 := by
    apply Finsupp.lhom_ext'
    intro j
    apply LinearMap.ext
    intro x
    simp [exponentMap, h]
  unfold exponentRank ExponentCokernel
  rw [he, (Submodule.quotEquivOfEqBot _ LinearMap.range_zero).finrank_eq,
    finrank_finsupp_self, Nat.card_eq_fintype_card]

end TopologyByExample.PresentationHomology
