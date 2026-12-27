/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Bits
public import TopologyByExample.Theorems.CellLike.FiniteFamily

/-!
# Square-free bases of powers of two

A monomial basis is equivalent to a square-free basis on powers of two
of the original classes. Positive degrees and finite type are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I : Type*} {p : ℕ}

theorem H.pure_pow {x : H X} (hx : Pure p x.val) (n : ℕ) :
    Pure (n * p) (x ^ n).val := by
  induction n with
  | zero => rw [zero_mul, pow_zero]; exact H.pure_one _
  | succ n ih =>
    rw [Nat.succ_mul, pow_succ]
    exact H.pure_mul ih hx

namespace Family

variable (U : Family X I)

/-- The family of all powers of two of a given family. -/
def dyadic : Family X (ℕ × I) where
  deg z := 2 ^ z.1 * U.deg z.2
  val z := U.val z.2 ^ (2 ^ z.1)
  pure z := H.pure_pow (U.pure z.2) _

theorem dyadic_deg (z : ℕ × I) : U.dyadic.deg z = 2 ^ z.1 * U.deg z.2 := rfl

theorem dyadic_val (z : ℕ × I) : U.dyadic.val z = U.val z.2 ^ (2 ^ z.1) := rfl

theorem dyadic_pos (h : ∀ i, 0 < U.deg i) (z : ℕ × I) : 0 < U.dyadic.deg z :=
  Nat.mul_pos (pow_pos (by decide) _) (h _)

theorem dyadic_sum (s : Finset (ℕ × I)) :
    U.powers.deg (decode s) = U.dyadic.simple.deg s := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [decode, powers_deg_zero, simple_deg_empty]
  | @insert z s hz ih =>
    have he : U.powers.deg (decode (insert z s)) = U.dyadic.deg z + U.powers.deg (decode s) := by
      simp only [decode, sum_insert hz, powers, Multiset.map_add, Multiset.map_replicate,
        Multiset.sum_add, Multiset.sum_replicate, smul_eq_mul, dyadic_deg]
    rw [he, ih]
    exact (sum_insert hz).symm

theorem dyadic_prod (s : Finset (ℕ × I)) :
    U.powers.val (decode s) = U.dyadic.simple.val s := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [decode, powers_val_zero, simple_val_empty]
  | @insert z s hz ih =>
    have he : U.powers.val (decode (insert z s)) = U.dyadic.val z * U.powers.val (decode s) := by
      simp only [decode, sum_insert hz, powers, Multiset.map_add, Multiset.map_replicate,
        Multiset.prod_add, Multiset.prod_replicate, dyadic_val]
    rw [he, ih]
    exact (prod_insert hz).symm

theorem dyadic_basis (h : U.powers.Basis) : U.dyadic.simple.Basis :=
  h.transport (binary I) U.dyadic_sum U.dyadic_prod

theorem powers_basis (h : U.dyadic.simple.Basis) : U.powers.Basis := by
  refine h.transport (binary I).symm ?_ ?_
  · intro m
    exact (U.dyadic_sum (encode m)).symm.trans (congrArg _ (decode_encode m))
  · intro m
    exact (U.dyadic_prod (encode m)).symm.trans (congrArg _ (decode_encode m))

theorem dyadic_finite (h : U.LocallyFinite) (hu : ∀ i, 0 < U.deg i) :
    U.dyadic.LocallyFinite := by
  intro n
  let _ := h.through n
  have hb (z : U.dyadic.Index n) : z.val.1 < n ∧ U.deg z.val.2 ≤ n := by
    have he := z.property
    rw [dyadic_deg] at he
    exact ⟨(Nat.lt_two_pow_self).trans_le ((Nat.le_mul_of_pos_right _ (hu z.val.2)).trans_eq he),
      (Nat.le_mul_of_pos_left _ (pow_pos (by decide) _)).trans_eq he⟩
  let t : U.dyadic.Index n → Fin n × U.Through n :=
    fun z ↦ (⟨_, (hb z).1⟩, ⟨_, (hb z).2⟩)
  exact Finite.of_injective t fun _ _ e ↦ Subtype.ext (congrArg (fun z ↦ (z.1.val, z.2.val)) e)

end Family

end TopologyByExample.CellLike
