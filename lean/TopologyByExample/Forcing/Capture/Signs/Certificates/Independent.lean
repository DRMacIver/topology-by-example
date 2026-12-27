/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Binary
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Linarith

/-!
# Columns with distinct short sums

In a large enough finite abelian group one can choose a word at each position so that
the sum of a small set of positions determines the set. Thus a small set of exceptional
group characters is accounted for by a small number of exceptional positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

variable {ι G : Type*} [AddCommGroup G] {q : ℕ} {S : Finset ι} {x : ι → G}

/-- No two sets of at most `q` selected columns have the same sum. -/
def DistinctSums (S : Finset ι) (q : ℕ) (x : ι → G) : Prop :=
  ∀ A ⊆ S, ∀ B ⊆ S, A.card ≤ q → B.card ≤ q → (∑ a ∈ A, x a) = ∑ b ∈ B, x b → A = B

private def total (x : ι → G) (a : Fin q → Option ι) : G :=
  ∑ i, (a i).elim 0 x

private theorem represents (x : ι → G) (A : Finset ι) (ha : A.card ≤ q) :
    ∃ a : Fin q → Option ι, total x a = ∑ i ∈ A, x i := by
  classical
  induction q generalizing A with
  | zero =>
    have he := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ha)
    exact ⟨fun _ ↦ none, by simp [he, total]⟩
  | succ q ih =>
    rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha'⟩
    · exact ⟨fun _ ↦ none, by simp [total]⟩
    obtain ⟨v, hv⟩ := ih (A.erase a) (by rw [Finset.card_erase_of_mem ha']; omega)
    refine ⟨Fin.cons (some a) v, ?_⟩
    rw [total, Fin.sum_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, Option.elim_some]
    rw [← Finset.add_sum_erase _ _ ha', ← hv]
    rfl

variable [Fintype ι] [Fintype G]

private theorem reserve (q : ℕ) (x : ι → G)
    (h : (Fintype.card ι + 1) ^ q * (Fintype.card ι + 1) ^ q < Fintype.card G) :
    ∃ t : G, ∀ A B : Finset ι, A.card ≤ q → B.card ≤ q →
      t + (∑ a ∈ A, x a) ≠ ∑ b ∈ B, x b := by
  classical
  let I := Fin q → Option ι
  let f (z : I × I) := total x z.1 - total x z.2
  have hs : (Finset.univ.image f).card < (Finset.univ : Finset G).card := by
    refine Finset.card_image_le.trans_lt ?_
    simpa [I, Fintype.card_prod] using h
  obtain ⟨t, _, ht⟩ := Finset.exists_mem_notMem_of_card_lt_card hs
  refine ⟨t, fun A B ha hb he ↦ ht ?_⟩
  obtain ⟨a, ha⟩ := represents x A ha
  obtain ⟨b, hb⟩ := represents x B hb
  refine Finset.mem_image.mpr ⟨(b, a), Finset.mem_univ _, ?_⟩
  exact (show total x b - total x a = t by rw [ha, hb, ← he, add_sub_cancel_right])

omit [Fintype ι] [Fintype G] in
private theorem extend [DecidableEq ι] {i : ι} (hx : DistinctSums S q x)
    {t : G} (ht : ∀ A B : Finset ι, A.card ≤ q → B.card ≤ q →
      t + (∑ a ∈ A, x a) ≠ ∑ b ∈ B, x b) :
    DistinctSums (insert i S) q (Function.update x i t) := by
  let y := Function.update x i t
  have hfix (A : Finset ι) (ha : i ∉ A) : (∑ a ∈ A, y a) = ∑ a ∈ A, x a :=
    Finset.sum_congr rfl fun a h ↦ Function.update_of_ne (show a ≠ i from fun he ↦ ha (he ▸ h)) _ _
  have hnew (A : Finset ι) (ha : i ∈ A) :
      (∑ a ∈ A, y a) = t + ∑ a ∈ A.erase i, x a := by
    rw [← Finset.add_sum_erase A y ha, hfix _ (Finset.notMem_erase _ _)]
    simp [y]
  have hsub (A : Finset ι) (ha : A ⊆ insert i S) : A.erase i ⊆ S :=
    fun j h ↦ (Finset.mem_insert.mp (ha (Finset.mem_erase.mp h).2)).resolve_left
      (Finset.mem_erase.mp h).1
  have hkeep (A : Finset ι) (ha : A ⊆ insert i S) (h : i ∉ A) : A ⊆ S :=
    Finset.erase_eq_of_notMem h ▸ hsub A ha
  intro A ha B hb hA hB he
  change (∑ a ∈ A, y a) = ∑ a ∈ B, y a at he
  have hA' := (Finset.card_le_card (Finset.erase_subset i A)).trans hA
  have hB' := (Finset.card_le_card (Finset.erase_subset i B)).trans hB
  by_cases ha' : i ∈ A
  · rw [hnew _ ha'] at he
    by_cases hb' : i ∈ B
    · rw [hnew _ hb'] at he
      have he' := hx _ (hsub _ ha) _ (hsub _ hb) hA' hB' (add_left_cancel he)
      exact (Finset.insert_erase ha').symm.trans ((congrArg (insert i) he').trans
        (Finset.insert_erase hb'))
    rw [hfix _ hb'] at he
    exact (ht _ _ hA' hB he).elim
  rw [hfix _ ha'] at he
  by_cases hb' : i ∈ B
  · rw [hnew _ hb'] at he
    exact (ht _ _ hB' hA he.symm).elim
  rw [hfix _ hb'] at he
  exact hx _ (hkeep _ ha ha') _ (hkeep _ hb hb') hA hB he

/-- Construct columns by avoiding the earlier differences. -/
theorem distinctSums_of_card (q : ℕ)
    (h : (Fintype.card ι + 1) ^ q * (Fintype.card ι + 1) ^ q < Fintype.card G) :
    ∃ x : ι → G, DistinctSums Finset.univ q x := by
  classical
  suffices ∀ S : Finset ι, ∃ x : ι → G, DistinctSums S q x from this _
  intro S
  induction S using Finset.induction_on with
  | empty => exact ⟨fun _ ↦ 0, fun _ ha _ hb _ _ _ ↦ by simp_all⟩
  | @insert i S _ ih =>
    obtain ⟨x, hx⟩ := ih
    obtain ⟨t, ht⟩ := reserve q x h
    exact ⟨_, extend (i := i) hx ht⟩

omit [Fintype ι] [Fintype G] in
/-- Remove at most `q` columns per exceptional group element. -/
theorem DistinctSums.remove (hx : DistinctSums S q x) (E : Finset G) :
    ∃ D ⊆ S, D.card ≤ q * E.card ∧
      ∀ A ⊆ S, A.card ≤ q → A.Nonempty → Disjoint A D → (∑ a ∈ A, x a) ∉ E := by
  classical
  let C := S.powerset.filter fun A ↦ A.card ≤ q ∧ (∑ a ∈ A, x a) ∈ E
  have hc : C.card ≤ E.card := by
    refine Finset.card_le_card_of_injOn (fun A ↦ ∑ a ∈ A, x a) (fun _ h ↦
      (Finset.mem_filter.mp h).2.2) ?_
    intro A ha B hb he
    obtain ⟨ha, hA, -⟩ := Finset.mem_filter.mp ha
    obtain ⟨hb, hB, -⟩ := Finset.mem_filter.mp hb
    exact hx _ (Finset.mem_powerset.mp ha) _ (Finset.mem_powerset.mp hb) hA hB he
  refine ⟨C.biUnion id, ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨A, hA, ha⟩ := Finset.mem_biUnion.mp ha
    exact Finset.mem_powerset.mp (Finset.mem_filter.mp hA).1 ha
  · calc
      _ ≤ ∑ A ∈ C, A.card := Finset.card_biUnion_le
      _ ≤ ∑ _A ∈ C, q := Finset.sum_le_sum fun _ h ↦ (Finset.mem_filter.mp h).2.1
      _ = C.card * q := by simp
      _ ≤ _ := by rw [mul_comm]; exact Nat.mul_le_mul_left _ hc
  · rintro A ha hA ⟨a, ha'⟩ hd he
    exact Finset.disjoint_left.mp hd ha' (Finset.mem_biUnion.mpr
      ⟨A, Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr ha, hA, he⟩, ha'⟩)

end TopologyByExample.Forcing.CaptureSmall
