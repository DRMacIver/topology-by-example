/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.Defs
public import TopologyByExample.Theorems.NovakRecursion
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Cardinal arithmetic for TBE-OP-4200

For `κ = #(K R)`, the cardinal of the disjoint union of the iterated power-set tower above
`R ⊕ ℕ`, we prove `ℵ₀ ≤ κ`, `#R < κ` and `κ ^ ℵ₀ = 2 ^ κ` (`mk_seq_eq`); by König's theorem
`#R` is below the cofinality of `κ ^ ℵ₀` (`mk_lt_cof`), and the family indexing `fam` has at
most `κ ^ ℵ₀` members (`mk_index_le`).

We also prove a Bernstein-type partition (`exists_partition`): given at most `#X` subsets of an
infinite type `X`, there is a map `Z : X → ℤ` each of whose fibres meets every one of the given
sets of full cardinality in a set of full cardinality. This follows Lemma 1 of H. Brandenburg and
A. Mysior, *For every Hausdorff space Y there exists a non-trivial Moore space on which all
continuous functions into Y are constant*, Pacific J. Math. 111 (1984) 1–8, and is proved here
through an injective choice of representatives. The choice of `κ` as the cardinal of the union of
an iterated power-set tower is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.BrandenburgMysior

variable (R : Type)

/-- The cardinal of `K R` is infinite. -/
theorem aleph0_le_mk_K : ℵ₀ ≤ #(K R) := by
  have h : Function.Injective fun n : ℕ => (⟨0, Sum.inr n⟩ : K R) := by
    intro a b hab
    exact Sum.inr_injective (eq_of_heq (Sigma.mk.inj (hab : (⟨0, Sum.inr a⟩ : Σ n, Tower R n) =
      ⟨0, Sum.inr b⟩)).2)
  calc ℵ₀ = #ℕ := mk_nat.symm
    _ ≤ #(K R) := mk_le_of_injective h

/-- The cardinal of `R` is below that of `K R`. -/
theorem mk_lt_mk_K : #R < #(K R) := by
  have h1 : #R ≤ #(Tower R 0) := mk_le_of_injective (f := fun r : R => (Sum.inl r : R ⊕ ℕ))
    Sum.inl_injective
  have h2 : #(Set (Tower R 0)) ≤ #(K R) :=
    mk_le_of_injective (f := fun s : Set (Tower R 0) => (⟨1, s⟩ : K R)) (by
      intro a b hab
      exact eq_of_heq (Sigma.mk.inj (hab : (⟨1, a⟩ : Σ n, Tower R n) = ⟨1, b⟩)).2)
  calc #R ≤ #(Tower R 0) := h1
    _ < 2 ^ #(Tower R 0) := cantor _
    _ = #(Set (Tower R 0)) := mk_set.symm
    _ ≤ #(K R) := h2

/-- The slices of a set of `K R`, one at each level, read as a sequence in `K R`. -/
def slices (A : Set (K R)) : ℕ → K R := fun j => ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩

/-- A set of `K R` is determined by its slices. -/
theorem slices_injective : Function.Injective (slices R) := by
  intro A B hAB
  ext ⟨j, t⟩
  have h0 : (⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ A}⟩ : Σ n, Tower R n) =
      ⟨j + 1, {t : Tower R j | ⟨j, t⟩ ∈ B}⟩ := congrFun hAB j
  have h : ({t : Tower R j | ⟨j, t⟩ ∈ A} : Set (Tower R j)) = {t | ⟨j, t⟩ ∈ B} :=
    eq_of_heq (Sigma.mk.inj h0).2
  exact Set.ext_iff.mp h t

/-- κ^ℵ₀ = 2^κ for κ = #(K R). -/
theorem mk_seq_eq : #(ℕ → K R) = 2 ^ #(K R) := by
  apply le_antisymm
  · rw [← power_def]
    calc #(K R) ^ #ℕ ≤ (2 ^ #(K R)) ^ ℵ₀ := by
          rw [mk_nat]; exact power_le_power_right (cantor _).le
      _ = 2 ^ #(K R) := by rw [← power_mul, mul_aleph0_eq (aleph0_le_mk_K R)]
  · rw [← mk_set]
    exact mk_le_of_injective (slices_injective R)

/-- The type of sequences in `K R` is infinite. -/
theorem aleph0_le_mk_seq : ℵ₀ ≤ #(ℕ → K R) := by
  rw [mk_seq_eq]
  exact (aleph0_le_mk_K R).trans (cantor _).le

/-- König: the target is below the cofinality. -/
theorem mk_lt_cof : #R < (#(ℕ → K R)).ord.cof := by
  rw [mk_seq_eq]
  exact (mk_lt_mk_K R).trans (lt_cof_ord_power (aleph0_le_mk_K R) one_lt_two)

/-- The index family of `fam` is not too large. -/
theorem mk_index_le : #(R → ℕ → Set (List (K R))) ≤ #(ℕ → K R) := by
  have hK := aleph0_le_mk_K R
  have : Infinite (K R) := infinite_iff.mpr hK
  rw [mk_seq_eq, ← power_def, ← power_def, mk_set, mk_list_eq_mk, mk_nat, ← power_mul,
    ← power_mul]
  apply power_le_power_left two_ne_zero
  calc #(K R) * (ℵ₀ * #R) ≤ #(K R) * #(K R) := by
        rw [← mul_assoc, mul_aleph0_eq hK]; exact mul_le_mul' le_rfl (mk_lt_mk_K R).le
    _ = #(K R) := mul_eq_self hK

/-- Lemma 1 (Bernstein-type partition). -/
theorem exists_partition {X I : Type} (hX : ℵ₀ ≤ #X) (G : I → Set X) (hI : #I ≤ #X) :
    ∃ Z : X → ℤ, ∀ i, #(G i) = #X → ∀ l : ℤ, #(↥(G i ∩ Z ⁻¹' {l})) = #X := by
  classical
  let J := {i // #(G i) = #X} × X × ℤ
  have hJ : #J ≤ #(NovakRecursion.Index #X) := by
    rw [mk_ord_toType]
    simp only [J, mk_prod, lift_id, mk_int]
    calc #{i // #(G i) = #X} * (#X * ℵ₀) ≤ #X * (#X * #X) :=
          mul_le_mul' (mk_subtype_le _ |>.trans hI) (mul_le_mul' le_rfl hX)
      _ = #X := by rw [mul_eq_self hX, mul_eq_self hX]
  obtain ⟨e⟩ := (le_def _ _).1 hJ
  let C : NovakRecursion.Index #X → Set X := fun a =>
    if hh : ∃ j, e j = a then G hh.choose.1.val else univ
  have hCe : ∀ j, C (e j) = G j.1.val := by
    intro j
    have hh : ∃ j', e j' = e j := ⟨j, rfl⟩
    simp only [C]
    rw [dite_eq_left_of_eq_true (eq_true hh)]
    exact congrArg (fun j' : J => G j'.1.val) (e.injective hh.choose_spec)
  have hC : ∀ a, #X ≤ #(C a) := by
    intro a
    by_cases hh : ∃ j, e j = a
    · obtain ⟨j, rfl⟩ := hh
      rw [hCe]
      exact j.1.property.ge
    · simp only [C]
      split_ifs
      rw [mk_univ]
  let h : J → X := fun j => NovakRecursion.points #X hX id C hC (e j)
  have hinj : Function.Injective h :=
    (NovakRecursion.points_injective #X hX id C hC).comp e.injective
  have hmem : ∀ j, h j ∈ G j.1.val := by
    intro j
    rw [← hCe]
    exact (NovakRecursion.points_spec #X hX id C hC (e j)).1
  let Z : X → ℤ := fun x => if hx : ∃ j, h j = x then hx.choose.2.2 else 0
  have hZ : ∀ j, Z (h j) = j.2.2 := by
    intro j
    have hx : ∃ j', h j' = h j := ⟨j, rfl⟩
    simp only [Z]
    rw [dite_eq_left_of_eq_true (eq_true hx)]
    exact congrArg (fun j' : J => j'.2.2) (hinj hx.choose_spec)
  refine ⟨Z, fun i hi l => le_antisymm (mk_set_le _) ?_⟩
  let φ : X → ↥(G i ∩ Z ⁻¹' {l}) := fun x =>
    ⟨h (⟨i, hi⟩, x, l), hmem (⟨i, hi⟩, x, l), by simp only [mem_preimage, hZ, mem_singleton_iff]⟩
  refine mk_le_of_injective (f := φ) ?_
  intro x y hxy
  have := hinj (a₁ := (⟨i, hi⟩, x, l)) (a₂ := (⟨i, hi⟩, y, l)) (congrArg Subtype.val hxy)
  exact congrArg (fun p : J => p.2.1) this

end TopologyByExample.BrandenburgMysior
