/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Labels
public import TopologyByExample.Theorems.TriangleGroups.Dual.Products
public import Mathlib.Data.Fintype.BigOperators

/-!
# Trace of sums and tensors on orbit chains

A block sum adds traces. Pairing a map with the identity repeats its
diagonal once for every orbit of the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Labels

open Product

variable {G H S T : Type} {a : G → S → S} {b : H → T → T}

private theorem coeff {A B : Type} (p : S → A) (q : T → B) (j : S → T)
    (k : A → B) (hk : Injective k) (h : ∀ s, q (j s) = k (p s))
    (z : Ch S) (i : A) : push q (push j z) (k i) = push p z i := by
  classical
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
  | term x n => simp only [map_zsmul, Finsupp.smul_apply, push_atom, atom_apply, h, hk.eq_iff]

/-- Act on each of the two summands separately. -/
def block (F : Module.End ℤ (Ch S)) (D : Module.End ℤ (Ch T)) :
    Module.End ℤ (Ch (S ⊕ T)) :=
  lin (Sum.elim (fun s ↦ push Sum.inl (F (atom s))) (fun t ↦ push Sum.inr (D (atom t))))

theorem trace_sum {c : G → T → T} (P : Labels a) (Q : Labels c)
    (F : Module.End ℤ (Ch S)) (D : Module.End ℤ (Ch T)) :
    (P.sum Q).trace (block F D) = P.trace F + Q.trace D := by
  let := Fintype.ofFinite P.I
  let := Fintype.ofFinite Q.I
  change (∑ᶠ i : P.I ⊕ Q.I,
    push (Sum.map P.π Q.π) (block F D (atom (Sum.map P.rep Q.rep i))) i) = _
  rw [finsum_eq_sum_of_fintype, Fintype.sum_sum_type, trace, trace, finsum_eq_sum_of_fintype,
    finsum_eq_sum_of_fintype]
  congr 1
  · apply Finset.sum_congr rfl
    intro i _
    simp only [Sum.map_inl, block, lin_atom, Sum.elim_inl]
    exact coeff P.π (Sum.map P.π Q.π) Sum.inl Sum.inl Sum.inl_injective (fun _ ↦ rfl) _ _
  · apply Finset.sum_congr rfl
    intro i _
    simp only [Sum.map_inr, block, lin_atom, Sum.elim_inr]
    exact coeff Q.π (Sum.map P.π Q.π) Sum.inr Sum.inr Sum.inr_injective (fun _ ↦ rfl) _ _

/-- Tensor with the identity on a free group. -/
def tensorId (T : Type) (F : Module.End ℤ (Ch S)) : Module.End ℤ (Ch (S × T)) :=
  lin (fun z ↦ box Prod.mk (F (atom z.1)) (atom z.2))

private theorem pair_atom (x : Ch S) (y : T) :
    box Prod.mk x (atom y) = push (fun s ↦ (s, y)) x := by
  induction x using chain_induction with
  | zero => simp
  | add x z hx hz => simp only [map_add, LinearMap.add_apply, hx, hz]
  | term x n => simp

theorem trace_pair (P : Labels a) (Q : Labels b) (F : Module.End ℤ (Ch S)) :
    (P.pair Q).trace (tensorId T F) = P.trace F * Q.trace LinearMap.id := by
  let := Fintype.ofFinite P.I
  let := Fintype.ofFinite Q.I
  change (∑ᶠ i : P.I × Q.I,
    push (Prod.map P.π Q.π) (tensorId T F (atom (Prod.map P.rep Q.rep i))) i) = _
  rw [finsum_eq_sum_of_fintype, Fintype.sum_prod_type, trace, trace,
    finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [tensorId, Prod.map, lin_atom, pair_atom, LinearMap.id_apply,
    push_atom, Q.section_eq]
  rw [show atom j j = 1 from Finsupp.single_eq_same, mul_one]
  exact coeff P.π (Prod.map P.π Q.π) (fun s ↦ (s, Q.rep j)) (fun i ↦ (i, j))
    (fun _ _ h ↦ congrArg Prod.fst h) (fun _ ↦ Prod.ext rfl (Q.section_eq j)) _ _

end TopologyByExample.TriangleGroups.Dual.Labels
