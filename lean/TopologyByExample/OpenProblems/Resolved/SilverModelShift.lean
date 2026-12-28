/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelPartitions
import Mathlib.Data.Nat.ModEq

/-!
# Separating two sets of guesses

At each stage take the least cumulative shift which makes the two
possibilities disjoint, including the error from the bits still free.
The proof uses the difference-set bound of Chodounský and Guzmán,
*There are no P-points in Silver extensions*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {𝒩 : Set (Set ℕ)} {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}}

/-- Arithmetic recursion with the least witness satisfying a step relation. -/
theorem build_seq (hA : ArithClosed 𝒩) {R : ℕ × ℕ × ℕ → Prop}
    (hr : Ar 𝒩 R) (he : ∀ n a, ∃ b, R (n, a, b)) :
    ∃ f : ℕ → ℕ, Graph 𝒩 f ∧ f 0 = 0 ∧ ∀ n, R (n, f n, f (n + 1)) := by
  classical
  let f : ℕ → ℕ := Nat.rec 0 (fun n a ↦ Nat.find (he n a))
  refine ⟨f, ?_, rfl, fun n ↦ Nat.find_spec (he n (f n))⟩
  refine graph_rec hA (R := fun n a b ↦ R (n, a, b) ∧ ∀ c : ℕ, c < b → ¬ R (n, a, c))
    (by arith hA [hr]) fun i b ↦ ?_
  exact (Nat.find_eq_iff (he i (f i))).symm

/-- At level n the prediction is in the slalom. -/
def hit (S : ZFSet.{u}) (p : ℕ × ℕ) : Prop :=
  pair (zfNat p.1) (zfNat (p.2 % modulus p.1)) ∈ S

/-- The relation of hitting the slalom belongs to the arithmetic closure. -/
theorem ar_hit (hs : S ∈ M) : Ar (reals M) (hit S) := by
  have h := arithClosed_reals (V := M)
  have hr := ar_pair (M := M) (P := fun i j ↦ pair i j ∈ S) (by zfdef)
  exact hr.comp h (f := fun p : ℕ × ℕ ↦ (p.1, p.2 % modulus p.1))
    (by arith h [Primrec.nat_mod, prim_modulus])

/-- The same base count could give two hits, allowing at most n + 1 extra ones. -/
def clash (S : ZFSet.{u}) (p : ℕ × ℕ) : Prop :=
  ∃ a j k : ℕ, j < p.1 + 2 ∧ k < p.1 + 2 ∧ hit S (p.1, a + j) ∧ hit S (p.1, a + p.2 + k)

omit [TransitiveModel M] in
/-- A full period contains a shift which avoids all clashes. -/
theorem avoid (hs : Slim M ZFSet.omega (fun n ↦ n + 1) S) (n a : ℕ) :
    ∃ b, a ≤ b ∧ b ≤ a + modulus n ∧ ¬ clash S (n, b) := by
  classical
  by_contra! h
  have aux (i : Fin (modulus n)) : ∃ x : ℕ, ∃ j k : Fin (n + 2),
      hit S (n, x + j.val) ∧ hit S (n, x+(a + i.val)+k.val) := by
    obtain ⟨x, j, k, hj, hk, h1, h2⟩ := h (a + i.val) (Nat.le_add_right _ _)
      (Nat.add_le_add_left i.isLt.le _)
    exact ⟨x, ⟨j, hj⟩, ⟨k, hk⟩, h1, h2⟩
  choose x j k he using aux
  let T := slice S n
  let : Fintype T := (Set.finite_of_encard_le_coe (hs.bound n)).fintype
  let code (i : Fin (modulus n)) : (T × Fin (n + 2)) × (T × Fin (n + 2)) :=
    ((⟨_, (he i).1⟩, j i), (⟨_, (he i).2⟩, k i))
  have hinj : Function.Injective code := by
    intro i l e
    obtain ⟨e₁, e₂⟩ := Prod.mk.inj e
    obtain ⟨e₁, hj⟩ := Prod.mk.inj e₁
    obtain ⟨e₂, hk⟩ := Prod.mk.inj e₂
    have e₃ : x i + (j i).val ≡ x l + (j l).val [MOD modulus n] :=
      Forcing.zfNat_injective (congrArg Subtype.val e₁)
    have e₄ : x i + (a + i.val) + (k i).val ≡ x l + (a + l.val) + (k l).val [MOD modulus n] :=
      Forcing.zfNat_injective (congrArg Subtype.val e₂)
    change j i = j l at hj
    change k i = k l at hk
    rw [hj] at e₃
    rw [hk] at e₄
    have e₅ := (e₃.add_right_cancel' _).add_left_cancel (e₄.add_right_cancel' _)
    exact Fin.ext ((e₅.add_left_cancel' _).eq_of_lt_of_lt i.isLt l.isLt)
  have hc : Fintype.card T ≤ n + 1 := by
    have h' : T.encard ≤ ↑(n + 1) := hs.bound n
    rw [Set.encard, ENat.card_eq_coe_fintype_card] at h'
    exact_mod_cast h'
  have hc' := Fintype.card_le_of_injective code hinj
  simp only [Fintype.card_fin, Fintype.card_prod] at hc'
  have hd := Nat.mul_le_mul_right (n + 2) hc
  exact Nat.not_succ_le_self _ (hc'.trans (Nat.mul_le_mul hd hd))

/-- The ground model computes the whole sequence of cumulative shifts. -/
theorem shifts (hs : Slim M ZFSet.omega (fun n ↦ n + 1) S) :
    ∃ t : ℕ → ℕ, Graph (reals M) t ∧ t 0 = 0 ∧ ∀ n,
      t n ≤ t (n + 1) ∧ t (n + 1) ≤ t n + modulus n ∧ ¬ clash S (n, t (n + 1)) := by
  have h := arithClosed_reals (V := M)
  have ht := ar_hit hs.mem
  have hc : Ar (reals M) (clash S) := by
    unfold clash
    arith h [ht]
  exact build_seq h (R := fun p ↦ p.2.1 ≤ p.2.2 ∧ p.2.2 ≤ p.2.1 + modulus p.1 ∧
    ¬ clash S (p.1, p.2.2)) (by arith h [hc, prim_modulus]) (avoid hs)

end TopologyByExample.OpenProblems.Resolved.Silver
