/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Ideal

/-!
# Splitting and thinning positive sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

namespace Ideal

variable {X : Type*} (I : Ideal X)

/-- Two disjoint positive sets inside any positive set. -/
theorem split {A : Set X} (ha : ¬I.small A) :
    ∃ E ⊆ A, ∃ G ⊆ A, ¬I.small E ∧ ¬I.small G ∧ Disjoint E G := by
  obtain ⟨R, hr⟩ := I.tests
  let S := {s : Set X × Set X // s.1.Finite ∧ s.2.Finite ∧
    s.1 ⊆ A ∧ s.2 ⊆ A ∧ Disjoint s.1 s.2}
  have step (n : ℕ) (s : S) : ∃ t : S, s.val.1 ⊆ t.val.1 ∧ s.val.2 ⊆ t.val.2 ∧
      (∃ F ⊆ t.val.1, F.Finite ∧ R n F) ∧ (∃ F ⊆ t.val.2, F.Finite ∧ R n F) := by
    obtain ⟨hf, hg, hF, hG, hd⟩ := s.property
    obtain ⟨P, hp, hpf, hpr⟩ := (hr _).mp (I.positive_sdiff ha (I.finite hg)) n
    obtain ⟨Q, hq, hqf, hqr⟩ := (hr _).mp (I.positive_sdiff ha (I.finite (hf.union hpf))) n
    refine ⟨⟨(s.val.1 ∪ P, s.val.2 ∪ Q), hf.union hpf, hg.union hqf,
      union_subset hF (hp.trans sdiff_subset), union_subset hG (hq.trans sdiff_subset),
      disjoint_left.mpr ?_⟩, subset_union_left, subset_union_left,
      ⟨P, subset_union_right, hpf, hpr⟩, ⟨Q, subset_union_right, hqf, hqr⟩⟩
    rintro x hx (hy | hy)
    · exact hx.elim (fun ha ↦ disjoint_left.mp hd ha hy) (fun h ↦ (hp h).2 hy)
    · exact (hq hy).2 hx
  choose nextStage hn using step
  let s : ℕ → S := Nat.rec ⟨(∅, ∅), by simp⟩ nextStage
  let F (n : ℕ) := (s n).val.1
  let G (n : ℕ) := (s n).val.2
  have hm : Monotone F := monotone_nat_of_le_succ fun n ↦ (hn n (s n)).1
  have hk : Monotone G := monotone_nat_of_le_succ fun n ↦ (hn n (s n)).2.1
  refine ⟨⋃ n, F n, iUnion_subset fun n ↦ (s n).property.2.2.1,
    ⋃ n, G n, iUnion_subset fun n ↦ (s n).property.2.2.2.1,
    (hr _).mpr ?_, (hr _).mpr ?_, disjoint_left.mpr ?_⟩
  · intro n
    obtain ⟨P, hp, hpf, hpr⟩ := (hn n (s n)).2.2.1
    exact ⟨P, hp.trans (subset_iUnion F (n + 1)), hpf, hpr⟩
  · intro n
    obtain ⟨P, hp, hpf, hpr⟩ := (hn n (s n)).2.2.2
    exact ⟨P, hp.trans (subset_iUnion G (n + 1)), hpf, hpr⟩
  · intro x hx hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (s (max n m)).property.2.2.2.2
      (hm (le_max_left _ _) hn) (hk (le_max_right _ _) hm')

/-- Stabilize countably many upward closed tests. When a test holds on the
result, it holds on every positive subset after adding a fixed finite set. -/
theorem stable {ι : Type*} [Countable ι] [Nonempty ι]
    (p : ι → Set X → Prop) (hp : ∀ i, Monotone (p i)) {A : Set X} (ha : ¬I.small A) :
    ∃ B ⊆ A, B.Countable ∧ ¬I.small B ∧ ∀ i, p i B →
      ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, ¬I.small E → p i (F ∪ E) := by
  obtain ⟨R, hr⟩ := I.tests
  obtain ⟨e, he⟩ := (Set.countable_univ (α := ι)).exists_eq_range univ_nonempty
  let S := {s : Set X × Set X // s.1.Finite ∧ ¬I.small s.2}
  have step (n : ℕ) (s : S) : ∃ t : S, s.val.1 ⊆ t.val.1 ∧
      t.val.1 ∪ t.val.2 ⊆ s.val.1 ∪ s.val.2 ∧
      (∃ F ⊆ t.val.1, F.Finite ∧ R n F) ∧
      (p (e n) (t.val.1 ∪ t.val.2) →
        ∀ E ⊆ s.val.2, ¬I.small E → p (e n) (s.val.1 ∪ E)) := by
    obtain ⟨N, hN, hi, hh⟩ : ∃ N ⊆ s.val.2, ¬I.small N ∧
        (p (e n) (s.val.1 ∪ N) → ∀ E ⊆ s.val.2, ¬I.small E → p (e n) (s.val.1 ∪ E)) := by
      by_cases h : ∀ E ⊆ s.val.2, ¬I.small E → p (e n) (s.val.1 ∪ E)
      · exact ⟨_, Subset.rfl, s.property.2, fun _ ↦ h⟩
      push Not at h
      obtain ⟨N, hn, hi, hno⟩ := h
      exact ⟨N, hn, hi, fun h ↦ (hno h).elim⟩
    obtain ⟨F, hf, hfin, ht⟩ := (hr _).mp hi n
    have hu : s.val.1 ∪ F ∪ N = s.val.1 ∪ N := by rw [union_assoc, union_eq_self_of_subset_left hf]
    refine ⟨⟨(s.val.1 ∪ F, N), s.property.1.union hfin, hi⟩, subset_union_left,
      ?_, ⟨F, subset_union_right, hfin, ht⟩, ?_⟩
    · exact hu.subset.trans (union_subset_union_right _ hN)
    · exact fun h ↦ hh (hp _ hu.subset h)
  choose nextStage hn using step
  let s : ℕ → S := Nat.rec ⟨(∅, A), finite_empty, ha⟩ nextStage
  let F (n : ℕ) := (s n).val.1
  let M (n : ℕ) := (s n).val.2
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ (hn n (s n)).1
  have hM : Antitone fun n ↦ F n ∪ M n :=
    antitone_nat_of_succ_le fun n ↦ (hn n (s n)).2.1
  let B := ⋃ n, F n
  have hB (m : ℕ) : B ⊆ F m ∪ M m := by
    apply iUnion_subset
    intro n
    rcases le_total n m with h | h
    · exact (hF h).trans subset_union_left
    · exact subset_union_left.trans (hM h)
  have hfi (i : ℕ) : (F i).Finite := (s i).property.1
  refine ⟨B, ?_, countable_iUnion fun n ↦ (hfi n).countable, (hr _).mpr ?_, ?_⟩
  · simpa [F, M, s] using hB 0
  · intro n
    obtain ⟨P, hP, hf, ht⟩ := (hn n (s n)).2.2.1
    exact ⟨P, hP.trans (subset_iUnion F (n + 1)), hf, ht⟩
  · intro i hi
    obtain ⟨n, rfl⟩ := show i ∈ range e from he ▸ mem_univ i
    refine ⟨F n, subset_iUnion F n, hfi n, fun E hE hEi ↦ ?_⟩
    have hsub : E \ F n ⊆ M n := fun _ hx ↦ (hB n (hE hx.1)).resolve_left hx.2
    have hv := (hn n (s n)).2.2.2 (hp _ (hB (n + 1)) hi) _ hsub
      (I.positive_sdiff hEi (I.finite (hfi n)))
    exact hp _ (union_subset_union_right _ sdiff_subset) hv

end Ideal

end TopologyByExample.WeightedRemoval
