/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Elimination
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Incidence numbers of the order complex

The coefficient of a face in the simplicial boundary is a unit, so every
face of a simplex in the support of a cycle belongs to a second simplex
in the support. This gives the local elimination criterion in terms of
incidence data alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.Dual

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomologyR

variable {P : Type*} [PartialOrder P] {k : ℕ}

/-- Signed coefficient of a codimension-one face. -/
def incidence (e : Chain P k) (t : Chain P (k + 1)) : ℤ :=
  boundary ℤ P k (Finsupp.single t 1) e

open Classical in
theorem incidence_erase (e : Chain P k) (t : Chain P (k + 1)) (x : P)
    (hx : x ∈ t.carrier) (he : t.carrier.erase x = e.carrier) :
    incidence e t = OrderHomologyR.sign ℤ t.carrier x := by
  rw [incidence, boundary_single, Finset.sum_apply',
    Finset.sum_eq_single_of_mem x hx]
  · simp [he, vec_eq_single]
  intro y _ ne
  have diff : t.carrier.erase y ≠ e.carrier := by
    intro eq
    have hmem : x ∈ t.carrier.erase y := Finset.mem_erase.mpr ⟨ne.symm, hx⟩
    rw [eq, ← he] at hmem
    exact Finset.notMem_erase _ _ hmem
  rw [Finsupp.smul_apply]
  unfold vec
  split
  · rw [Finsupp.single_eq_of_ne (fun h ↦ diff (congrArg Chain.carrier h.symm)), smul_zero]
  · simp

theorem incidence_zero {e : Chain P k} {t : Chain P (k + 1)}
    (h : ¬e.carrier ⊆ t.carrier) : incidence e t = 0 := by
  classical
  rw [incidence, boundary_single, Finset.sum_apply']
  apply Finset.sum_eq_zero
  intro x _
  rw [Finsupp.smul_apply]
  unfold vec
  split
  · rw [Finsupp.single_eq_of_ne, smul_zero]
    intro eq
    apply h
    rw [congrArg Chain.carrier eq]
    exact Finset.erase_subset _ _
  · simp

theorem incidence_unit {e : Chain P k} {t : Chain P (k + 1)}
    (h : e.carrier ⊆ t.carrier) : incidence e t * incidence e t = 1 := by
  classical
  have card : (t.carrier \ e.carrier).card = 1 := by
    rw [Finset.card_sdiff_of_subset h, t.card_eq, e.card_eq, Nat.add_sub_cancel_left]
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < (t.carrier \ e.carrier).card by omega)
  obtain ⟨ht, he⟩ := Finset.mem_sdiff.mp hx
  have eq : e.carrier = t.carrier.erase x := Finset.eq_of_subset_of_card_le
    (fun a ha ↦ Finset.mem_erase.mpr ⟨fun e' ↦ he (e' ▸ ha), h ha⟩)
    (by rw [Finset.card_erase_of_mem ht, t.card_eq, e.card_eq]; omega)
  rw [incidence_erase e t x ht eq.symm, sign_eq_rankIn, ← mul_pow]
  simp

theorem boundary_coeff (z : ChainSpace ℤ P (k + 1)) (e : Chain P k) :
    boundary ℤ P k z e = ∑ t ∈ z.support, z t * incidence e t := by
  classical
  have hz : z = ∑ t ∈ z.support, z t • Finsupp.single t (1 : ℤ) := by
    simpa [Finsupp.sum, Finsupp.smul_single] using (Finsupp.sum_single z).symm
  conv_lhs => rw [hz, map_sum, Finset.sum_apply']
  simp only [incidence, map_smul, Finsupp.smul_apply, smul_eq_mul]

theorem second_coface (z : ChainSpace ℤ P (k + 1)) (hz : boundary ℤ P k z = 0)
    (e : Chain P k) (r : Chain P (k + 1)) (sub : e.carrier ⊆ r.carrier) (nz : z r ≠ 0) :
    ∃ t, e.carrier ⊆ t.carrier ∧ z t ≠ 0 ∧ t ≠ r := by
  classical
  by_contra! h
  have eq := boundary_coeff z e
  rw [hz, Finsupp.zero_apply, Finset.sum_eq_single_of_mem r (Finsupp.mem_support_iff.mpr nz)] at eq
  · have hu := incidence_unit sub
    exact nz (by rw [← mul_one (z r), ← hu, ← mul_assoc, ← eq, zero_mul])
  · intro t ht ne
    rw [incidence_zero (fun he ↦ ne (h t he (Finsupp.mem_support_iff.mp ht))), mul_zero]

/-- The two incidence terms at a ridge. -/
theorem boundary_pair (z : ChainSpace ℤ P (k + 1)) (e : Chain P k)
    (a b : Chain P (k + 1)) (ne : a ≠ b)
    (only : ∀ t : Chain P (k + 1), e.carrier ⊆ t.carrier → t = a ∨ t = b) :
    boundary ℤ P k z e = z a * incidence e a + z b * incidence e b := by
  classical
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv]; simp only [Finsupp.add_apply]; ring
  | single t m =>
    have h : boundary ℤ P k (Finsupp.single t m) e = m * incidence e t := by
      rw [← mul_one m, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, Finsupp.smul_apply]
      simp only [smul_eq_mul, mul_one, incidence]
    rw [h]
    by_cases eq : t = a
    · subst t
      simp [ne]
    by_cases eq' : t = b
    · subst t
      simp [ne.symm]
    have miss : ¬e.carrier ⊆ t.carrier := fun sub ↦ (only t sub).elim eq eq'
    simp [incidence_zero miss, eq, eq']

namespace Chambers

variable (D : Chambers P (Chain P 4) (Chain P 3))

/-- Build the signed boundary formula from the two incident tetrahedra
and a coherent assignment of signs to the tetrahedra. -/
def orientationOfPair (sgn : Chain P 4 → ℤ) (unit : ∀ t, sgn t * sgn t = 1)
    (sep : ∀ r, D.left r ≠ D.right r)
    (sub : ∀ r, r.carrier ⊆ (D.left r).carrier)
    (only : ∀ r (t : Chain P 4), r.carrier ⊆ t.carrier → t = D.left r ∨ t = D.right r)
    (opp : ∀ r, incidence r (D.left r) * sgn (D.left r) =
      -(incidence r (D.right r) * sgn (D.right r))) :
    D.Orientation (boundary ℤ P 3) where
  sign := sgn
  weight r := incidence r (D.left r) * sgn (D.left r)
  unit := unit
  unit' r := by rw [mul_mul_mul_comm, incidence_unit (sub r), unit, mul_one]
  coeff b r := by
    rw [boundary_pair b r _ _ (sep r) (only r), mul_sub]
    have aux (t : Chain P 4) :
        incidence r t * sgn t * (sgn t * b t) = b t * incidence r t := by
      rw [mul_assoc, ← mul_assoc (sgn t), unit, one_mul, mul_comm]
    rw [aux, opp, neg_mul, aux, sub_neg_eq_add]

/-- Incidence at an edge through a given vertex. -/
def through (x : P) (e : Chain P 2) (r : Chain P 3) : Prop :=
  x ∈ e.carrier ∧ e.carrier ⊆ r.carrier

theorem local_exact (O : D.Orientation (boundary ℤ P 3))
    (sep : ∀ r, D.left r ≠ D.right r) (x : P)
    (star : ∀ r : Chain P 3, x ∈ r.carrier → r ∈ D.star x)
    (s : Finset (Chain P 3)) (first : Peel D.Touch ↑s)
    (second : Peel (through x) (D.star x \ ↑s))
    (z : ChainSpace ℤ P 3) (hz : boundary ℤ P 2 z = 0) :
    ∃ p, D.LocalPrimitive (fun r ↦ O.weight r * z r) x p := by
  refine D.local_of_peel O sep x _ s first second z ?_
  rintro b e r _ ⟨hx, sub⟩ hn
  obtain ⟨t, ht, nz, ne⟩ := second_coface (z - boundary ℤ P 3 b)
    (by rw [map_sub, hz, boundary_boundary, sub_zero]) e r sub hn
  exact ⟨t, star t (ht hx), ⟨hx, ht⟩, nz, ne⟩

assert_standard_axioms local_exact
assert_standard_axioms orientationOfPair

end Chambers

end TopologyByExample.FinitePoset.Dual
