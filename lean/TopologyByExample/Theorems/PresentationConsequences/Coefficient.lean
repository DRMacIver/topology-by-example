/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Derivative
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Data.Rat.Cast.CharZero

/-!
# Changing the coefficient ring in a presentation boundary

Mapping the coefficients of a Fox derivative gives the derivative after base
change. For the passage from integral to rational coefficients we also clear
denominators in any finite relation, so independence is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function MonoidAlgebra

namespace TopologyByExample.PresentationHomology

namespace BaseChange

variable {I J G : Type*} [Group G] {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S)

/-- Apply a coefficient homomorphism to each entry of a chain. -/
def coeff : (I →₀ R[G]) →+ (I →₀ S[G]) :=
  Finsupp.mapRange.addMonoidHom (mapRingHom G f).toAddMonoidHom

theorem coeff_apply (v : I →₀ R[G]) (i : I) : coeff f v i = mapRingHom G f (v i) := rfl

theorem coeff_single (i : I) (x : R[G]) :
    coeff f (Finsupp.single i x) = Finsupp.single i (mapRingHom G f x) :=
  Finsupp.mapRange_single (hf := (mapRingHom G f).map_zero)

theorem coeff_injective (hf : Injective f) :
    Injective (coeff (I := I) (G := G) f) :=
  Finsupp.mapRange_injective _ (mapRingHom G f).map_zero
    (MonoidAlgebra.map_injective f.toAddMonoidHom hf)

theorem coeff_smul (x : R[G]) (v : I →₀ R[G]) :
    coeff f (x • v) = mapRingHom G f x • coeff f v := by
  ext i : 1
  rw [coeff_apply, Finsupp.smul_apply, Finsupp.smul_apply, coeff_apply, smul_eq_mul,
    smul_eq_mul, map_mul]

theorem coeff_of (g : G) : mapRingHom G f (of R G g) = of S G g := by
  rw [of_apply, mapRingHom_single, map_one, of_apply]

variable (a : I → G) (r : J → FreeGroup I)

theorem coeff_deriv (x : FreeGroup I) : coeff f (deriv R a x) = deriv S a x := by
  induction x with
  | one => rw [deriv_one, deriv_one, map_zero]
  | of i => rw [deriv_of, deriv_of, coeff_single, map_one]
  | inv_of i hi =>
    rw [deriv_inv, deriv_inv, map_neg, coeff_smul, coeff_of, hi]
  | mul x y hx hy =>
    rw [deriv_mul, deriv_mul, map_add, coeff_smul, coeff_of, hx, hy]

theorem coeff_boundary (v : J →₀ R[G]) :
    coeff f (boundary R a r v) = boundary S a r (coeff f v) := by
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero, map_zero]
  | add _ _ hv hw => rw [map_add, map_add, map_add, map_add, hv, hw]
  | single j y =>
    rw [boundary_single, coeff_smul, coeff_deriv, coeff_single, boundary_single]

variable {a r}

theorem injective (hf : Injective f) (h : Injective (boundary S a r)) :
    Injective (boundary R a r) := by
  intro v w he
  apply coeff_injective f hf
  apply h
  rw [← coeff_boundary, ← coeff_boundary, he]

section Clearing

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- A positive integral multiple of every target element lifts. -/
def Clears (p : A →+ B) : Prop := ∀ y : B, ∃ n : ℕ, n ≠ 0 ∧ ∃ x : A, p x = n • y

theorem Clears.finsupp {p : A →+ B} (hp : Clears p) :
    Clears (Finsupp.mapRange.addMonoidHom (ι := I) p) := by
  intro y
  induction y using Finsupp.induction_linear with
  | zero => exact ⟨1, one_ne_zero, 0, by rw [map_zero, smul_zero]⟩
  | single i b =>
    obtain ⟨n, hn, a, ha⟩ := hp b
    refine ⟨n, hn, Finsupp.single i a, ?_⟩
    change Finsupp.mapRange p p.map_zero (Finsupp.single i a) = _
    rw [Finsupp.mapRange_single, ha, Finsupp.smul_single]
  | add v w hv hw =>
    obtain ⟨n, hn, x, hx⟩ := hv
    obtain ⟨m, hm, y, hy⟩ := hw
    refine ⟨n * m, mul_ne_zero hn hm, m • x + n • y, ?_⟩
    rw [map_add, map_nsmul, map_nsmul, hx, hy, smul_add, ← mul_smul, ← mul_smul, mul_comm m]

theorem Clears.groupRing {f : R →+* S} (hf : Clears f.toAddMonoidHom) :
    Clears (mapRingHom G f).toAddMonoidHom := by
  intro y
  obtain ⟨n, hn, x, hx⟩ := hf.finsupp y.coeff
  exact ⟨n, hn, ofCoeff x, MonoidAlgebra.coeff_injective hx⟩

theorem clears_rat : Clears (Int.castRingHom ℚ).toAddMonoidHom := by
  intro y
  refine ⟨y.den, y.den_nz, y.num, ?_⟩
  change (y.num : ℚ) = y.den • y
  rw [nsmul_eq_mul, Rat.den_mul_eq_num]

end Clearing

theorem injective_of_clears [CharZero S] [IsDomain S] (hf : Injective f)
    (hc : Clears f.toAddMonoidHom) (h : Injective (boundary R a r)) :
    Injective (boundary S a r) := by
  rw [injective_iff_map_eq_zero]
  intro v hv
  obtain ⟨n, hn, x, hx⟩ := hc.groupRing.finsupp v
  change coeff f x = n • v at hx
  have he : x = 0 := by
    apply h
    apply coeff_injective f hf
    rw [coeff_boundary, hx, map_nsmul, hv, smul_zero, map_zero, map_zero]
  rw [he, map_zero] at hx
  ext i g
  have hg := congrArg (fun v : J →₀ S[G] ↦ (v i).coeff g) hx.symm
  change n • (v i).coeff g = (0 : S) at hg
  rw [nsmul_eq_mul] at hg
  exact (mul_eq_zero.mp hg).resolve_left (Nat.cast_ne_zero.mpr hn)

end BaseChange

open BaseChange

/-- Integral and rational lifted boundaries are injective simultaneously. -/
theorem boundary_injective_rat_iff {I J G : Type*} [Group G] (a : I → G) (r : J → FreeGroup I) :
    Injective (boundary ℚ a r) ↔ Injective (boundary ℤ a r) :=
  ⟨BaseChange.injective (Int.castRingHom ℚ) Int.cast_injective,
    injective_of_clears (Int.castRingHom ℚ) Int.cast_injective clears_rat⟩

end TopologyByExample.PresentationHomology
