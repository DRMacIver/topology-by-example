/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Order.Zorn

/-!
# A maximal binary matrix with uncountable fibres

Start with the incidence matrix of finite subsets of a set of size ℵ₁.
Every finite pattern on its columns occurs on uncountably many rows.
Extend the columns maximally subject to this property. A partition of
the rows that leaves every pattern uncountable on both sides would
supply one more column, which is impossible.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

/-- The original column indices. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).ord.ToType

/-- Rows of the incidence matrix. -/
abbrev Row := Finset Index

open Classical in
/-- The entry of a column in a given row. -/
def bit (c : Set Row) (x : Row) : Bool := decide (x ∈ c)

/-- The column recording membership of a fixed index. -/
def col (i : Index) : Set Row := {x | i ∈ x}

/-- Every finite pattern occurs outside any prescribed countable set. -/
def Rich (A : Set (Set Row)) : Prop :=
  ∀ s : Finset (Set Row), (s : Set (Set Row)) ⊆ A → ∀ b : Set Row → Bool,
    ∀ T : Set Row, T.Countable → ∃ x ∉ T, ∀ c ∈ s, bit c x = b c

/-- Size of the initial column set. -/
theorem index_size : #Index = ℵ₁ := mk_ord_toType _

/-- No countable family exhausts the indices. -/
theorem index_uncountable : ℵ₀ < #Index := index_size.symm ▸ aleph0_lt_aleph_one

/-- Size of the matrix in the row direction. -/
theorem row_size : #Row = ℵ₁ := by
  let : Uncountable Index := aleph0_lt_mk_iff.mp index_uncountable
  exact (mk_finset_of_infinite Index).trans index_size

/-- Singleton rows distinguish columns. -/
theorem col_injective : Function.Injective col := by
  intro i j h
  have hmem : ({i} : Row) ∈ col j := h ▸ (show ({i} : Row) ∈ col i by simp [col])
  symm
  simpa [col] using hmem

private theorem initial : Rich (range col) := by
  classical
  intro s hs b T hT
  let I := col ⁻¹' (s : Set (Set Row))
  have hI : I.Finite := s.finite_toSet.preimage col_injective.injOn
  have hsmall : (I ∪ ⋃ x ∈ T, (x : Set Index)).Countable :=
    hI.countable.union (hT.biUnion fun x _ => x.finite_toSet.countable)
  obtain ⟨j, hj⟩ := (ne_univ_iff_exists_notMem _).mp (show I ∪ ⋃ x ∈ T, (x : Set Index) ≠
      Set.univ from fun h => index_uncountable.not_ge (mk_le_aleph0_iff.mpr
        (countable_univ_iff.mp (h ▸ hsmall))))
  let x := insert j (hI.toFinset.filter fun i => b (col i) = true)
  refine ⟨x, fun hx => hj (.inr (mem_biUnion hx (show j ∈ x by simp [x]))), ?_⟩
  intro c hc
  obtain ⟨i, rfl⟩ := hs hc
  have hi : i ∈ I := hc
  have hij : i ≠ j := fun h => hj (.inl (h ▸ hi))
  have hfix : bit (col i) x = decide (i ∈ x) := by
    rw [bit, decide_eq_decide]
    rfl
  rw [hfix]
  simp [x, hij, hi]

private theorem finite_stage (C : Set (Set (Set Row))) (ht : IsChain (· ⊆ ·) C)
    (hne : C.Nonempty) (s : Finset (Set Row)) (hs : (s : Set (Set Row)) ⊆ ⋃₀ C) :
    ∃ A ∈ C, (s : Set (Set Row)) ⊆ A := by
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨A, hA⟩ := hne
    exact ⟨A, hA, by simp⟩
  | @insert c s _ ih =>
    rw [Finset.coe_insert, insert_subset_iff] at hs
    obtain ⟨A, hA, ha⟩ := mem_sUnion.mp hs.1
    obtain ⟨B, hB, hb⟩ := ih hs.2
    rw [Finset.coe_insert]
    rcases ht.total hA hB with h | h
    · exact ⟨B, hB, insert_subset (h ha) hb⟩
    · exact ⟨A, hA, insert_subset ha (hb.trans h)⟩

/-- Extend all incidence columns to a maximal family. -/
theorem matrix : ∃ A, range col ⊆ A ∧ Maximal Rich A := by
  refine zorn_subset_nonempty {A | Rich A} ?_ (range col) initial
  intro C hC ht hne
  refine ⟨⋃₀ C, ?_, fun _ h => subset_sUnion_of_mem h⟩
  intro s hs
  obtain ⟨A, hA, h⟩ := finite_stage C ht hne s hs
  exact (show Rich A from hC hA) s h

/-- A proposed new column must fail to split some pattern. -/
theorem no_split {A : Set (Set Row)} (ha : Maximal Rich A) (B : Set Row)
    (h : ∀ s : Finset (Set Row), (s : Set (Set Row)) ⊆ A → ∀ b : Set Row → Bool,
      ∀ T : Set Row, T.Countable → ∀ r : Bool, ∃ x ∉ T, bit B x = r ∧
        ∀ c ∈ s, bit c x = b c) : False := by
  classical
  have hin : Rich (insert B A) := by
    intro s hs b T hT
    have he : ((s.erase B : Finset (Set Row)) : Set (Set Row)) ⊆ A := by
      intro c hc
      obtain ⟨hne, hc'⟩ := Finset.mem_erase.mp hc
      exact (hs hc').resolve_left hne
    obtain ⟨x, hx, hb, hp⟩ := h _ he b T hT (b B)
    refine ⟨x, hx, fun c hc => ?_⟩
    by_cases heq : c = B
    · exact heq.symm ▸ hb
    exact hp c (Finset.mem_erase.mpr ⟨heq, hc⟩)
  have hB : B ∈ A := ha.2 hin (subset_insert _ _) (mem_insert _ _)
  obtain ⟨x, _, hb, hp⟩ := h {B} (by simp [hB]) (fun _ => false) ∅ countable_empty true
  have he : true = false := hb.symm.trans (hp B (by simp))
  contradiction

end TopologyByExample.OpenProblems.Resolved.StrongExtra
