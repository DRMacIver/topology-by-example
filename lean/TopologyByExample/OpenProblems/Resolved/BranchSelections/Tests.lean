/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Select

/-!
# Testing clopen sets with a countable discrete summand

The order on the extra natural-number points supplies isolating rays. A
comparison with a point of the other summand tests membership in a chosen
clopen set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum

namespace Pick

/-- A set or its intersection with one of the two kinds of strict rays. -/
def Cut {X : Type} [TopologicalSpace X] (p : Pick X) (A B : Set X) : Prop :=
  B = A ∨ ∃ y, B = A ∩ p.left y ∨ B = A ∩ p.right y

variable {X : Type} [TopologicalSpace X]

private def natural : Pick ℕ where
  f z := min z.1 z.2
  cont := continuous_of_discreteTopology
  rule := ⟨min_comm, fun x y => min_choice x y⟩

private theorem clopen_tests (D : ℕ → Set X) (hd : ∀ n, IsClopen (D n)) :
    IsClopen {z : X × ℕ | z.1 ∈ D z.2} := by
  have ho (A : ℕ → Set X) (ha : ∀ n, IsOpen (A n)) :
      IsOpen {z : X × ℕ | z.1 ∈ A z.2} := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨x, n⟩ hx
    filter_upwards [prod_mem_nhds ((ha n).mem_nhds hx)
      ((isOpen_discrete ({n} : Set ℕ)).mem_nhds rfl)] with z hz
    exact show z.1 ∈ A z.2 from (show z.2 = n from hz.2).symm ▸ hz.1
  exact ⟨isOpen_compl_iff.mp (ho (fun n => (D n)ᶜ) fun n => (hd n).1.isOpen_compl),
    ho D fun n => (hd n).2⟩

private theorem schedule (D : Set (Set X)) (hc : D.Countable)
    (ho : ∀ A ∈ D, IsClopen A) :
    ∃ F : ℕ → Set X, (∀ n, IsClopen (F n)) ∧ D ⊆ range F ∧
      F 0 = univ ∧ ∀ n, ∃ k > n, F k = ∅ := by
  obtain ⟨g, hg⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  let F (k : ℕ) := if k = 0 then (univ : Set X) else
    if k % 2 = 0 then ∅ else g (k / 2)
  refine ⟨F, ?_, ?_, by simp [F], ?_⟩
  · intro n
    have h : g (n / 2) ∈ insert (∅ : Set X) D := hg ▸ mem_range_self _
    have ht : IsClopen (g (n / 2)) :=
      (mem_insert_iff.mp h).elim (fun e => e.symm ▸ isClopen_empty) (ho _)
    unfold F
    split_ifs
    · exact isClopen_univ
    · exact isClopen_empty
    exact ht
  · intro A hA
    obtain ⟨n, rfl⟩ := show A ∈ range g from hg ▸ mem_insert_of_mem _ hA
    exact ⟨2*n+1, by simp only [F, ite_eq_right (show 2*n+1 ≠ 0 by omega),
      ite_eq_right (show (2*n+1)%2 ≠ 0 by omega), show (2*n+1)/2 = n by omega]⟩
  · intro n
    exact ⟨2*n+2, by omega, by simp [F, show (2*n+2)%2 = 0 by omega]⟩

/-- If countably many clopen sets and their cuts cover the space by compact
sets, the sum with a countable discrete space admits a proper selection. -/
theorem add_tests [T2Space X] (p : Pick X) (D : Set (Set X)) (hc : D.Countable)
    (ho : ∀ A ∈ D, IsClopen A)
    (hcover : ∀ x : X, ∃ A ∈ D, ∃ B, x ∈ B ∧ IsCompact B ∧ p.Cut A B) :
    HasProperlyContWeakSelection (X ⊕ ℕ) := by
  obtain ⟨F, hf, hd, h0, he⟩ := schedule D hc ho
  let C := {z : X × ℕ | z.1 ∈ F z.2}
  have hC : IsClopen C := clopen_tests F hf
  let q := p.join natural C hC
  let l (n : ℕ) := q.left (inr n)
  let r (n : ℕ) := q.right (inr n)
  have hl (x : X) (n : ℕ) : inl x ∈ l n ↔ x ∈ F n :=
    left_join p natural C hC _ _
  have hr (x : X) (n : ℕ) : inl x ∈ r n ↔ x ∉ F n := by
    classical
    by_cases h : x ∈ F n <;> simp [r, q, right, join, C, h]
  have hl' (m n : ℕ) : inr m ∈ l n ↔ m < n := by
    simp [l, q, left, join, natural]
    omega
  have hr' (m n : ℕ) : inr m ∈ r n ↔ n < m := by
    simp [r, q, right, join, natural]
    omega
  have combine {A B : Set (X ⊕ ℕ)} (ha : IsOpen[selectionTopology q.f] A)
      (hb : IsOpen[selectionTopology q.f] B) : IsOpen[selectionTopology q.f] (A ∩ B) :=
    @IsOpen.inter _ (selectionTopology q.f) _ _ ha hb
  have hx : IsOpen[selectionTopology q.f] (range (inl : X → X ⊕ ℕ)) := by
    obtain ⟨k, hk, hfk⟩ := he 0
    have e : range (inl : X → X ⊕ ℕ) = l 0 ∩ r k := by
      ext (x|n)
      · simp [hl, hr, h0, hfk]
      · simp [hl']
    rw [e]
    exact combine (q.open_left _) (q.open_right _)
  have hopen (A : Set X) (hA : A ∈ D) :
      IsOpen[selectionTopology q.f] (inl '' A) := by
    obtain ⟨n, rfl⟩ := hd hA
    have e : inl '' F n = range (inl : X → X ⊕ ℕ) ∩ l n := by
      ext (x|k) <;> simp [hl]
    rw [e]
    exact combine hx (q.open_left _)
  apply q.proper
  rintro (x|n)
  · obtain ⟨A, ha, B, hb, hk, hcut⟩ := hcover x
    refine ⟨inl '' B, mem_image_of_mem _ hb, ?_, hk.image continuous_inl⟩
    rcases hcut with rfl | ⟨y, rfl | rfl⟩
    · exact hopen B ha
    · have e : inl '' (A ∩ p.left y) = inl '' A ∩ q.left (inl y) := by
        ext (z|n) <;> simp [q, join, left]
      rw [e]
      exact combine (hopen A ha) (q.open_left _)
    · have e : inl '' (A ∩ p.right y) = inl '' A ∩ q.right (inl y) := by
        ext (z|n) <;> simp [q, join, right]
      rw [e]
      exact combine (hopen A ha) (q.open_right _)
  · refine ⟨{inr n}, rfl, ?_, isCompact_singleton⟩
    obtain ⟨k, hk, hfk⟩ := he n
    cases n with
    | zero =>
      have e : ({inr 0} : Set (X ⊕ ℕ)) = l k ∩ l 1 := by
        ext (x|m)
        · simp [hl, hfk]
        · simp [hl']; omega
      rw [e]
      exact combine (q.open_left _) (q.open_left _)
    | succ n =>
      have e : ({inr (n+1)} : Set (X ⊕ ℕ)) = l k ∩ (l (n+2) ∩ r n) := by
        ext (x|m)
        · simp [hl, hfk]
        · simp [hl', hr']; omega
      rw [e]
      exact combine (q.open_left _) (combine (q.open_left _) (q.open_right _))

end Pick

end TopologyByExample.OpenProblems.Resolved.BranchSelections
