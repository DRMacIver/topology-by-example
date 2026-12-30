/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Avoidance

/-!
# A countable homogeneous set avoiding stage-dependent finite restrictions

At each step extend the current face, avoiding the union of the countable
exceptional sets and all finite lists from earlier steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [Uncountable E] {C : Set (Finset E)}

/-- Choose a homogeneous transversal. Each chosen vertex avoids the lists of
all the other chosen vertices, including those chosen later. -/
theorem avoiding_sequence (h : IsCccComplex C) (F : ℕ → E → Finset E) :
    ∃ e : ℕ → E, Injective e ∧ (∀ n m, n ≠ m → e n ∉ F m (e m)) ∧
      ∀ p : Finset E, (p : Set E) ⊆ range e → p ∈ C := by
  classical
  choose S hs ha using fun n ↦ avoid h (F n)
  let T := ⋃ n, S n
  have ht : T.Countable := countable_iUnion hs
  let State := {q : Finset E × Finset E // q.1 ∈ C ∧ Disjoint (q.1 : Set E) T}
  have step (n : ℕ) (q : State) : ∃ i ∈ allowed C (F n) q.val.1,
      i ∉ T ∧ i ∉ q.val.1 ∧ i ∉ q.val.2 := by
    by_contra! hno
    apply ha n q.val.1 q.property.1 (q.property.2.mono_right (subset_iUnion S n))
    refine (ht.union (q.val.1.finite_toSet.countable.union
      q.val.2.finite_toSet.countable)).mono ?_
    intro i hi
    by_cases hit : i ∈ T
    · exact Or.inl hit
    by_cases hip : i ∈ q.val.1
    · exact Or.inr (Or.inl hip)
    exact Or.inr (Or.inr (hno i hi hit hip))
  choose v hv hfresh using step
  let advance (n : ℕ) (q : State) : State :=
    ⟨(insert (v n q) q.val.1, q.val.2 ∪ F n (v n q)), (hv n q).1, by
      rw [Finset.coe_insert]
      exact disjoint_insert_left.mpr ⟨(hfresh n q).1, q.property.2⟩⟩
  have he : ∅ ∈ C := h.hereditary (h.singleton_mem (Classical.arbitrary E))
    (Finset.empty_subset _)
  let seq : ℕ → State := Nat.rec ⟨(∅, ∅), he, by simp⟩ advance
  let P (n : ℕ) : Set E := (seq n).val.1
  let G (n : ℕ) : Set E := (seq n).val.2
  let e (n : ℕ) := v n (seq n)
  have hp : Monotone P := monotone_nat_of_le_succ fun n ↦
    Finset.subset_insert (e n) (seq n).val.1
  have hg : Monotone G := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  have old {n m : ℕ} (hnm : n < m) : e n ∈ P m :=
    hp (Nat.succ_le_of_lt hnm) (Finset.mem_insert_self _ _)
  have ne {n m : ℕ} (hnm : n < m) : e n ≠ e m :=
    fun eq ↦ (hfresh m (seq m)).2.1 (show e m ∈ P m from eq ▸ old hnm)
  refine ⟨e, fun n m heq ↦ by
      rcases lt_trichotomy n m with hlt | rfl | hlt
      · exact (ne hlt heq).elim
      · rfl
      · exact (ne hlt heq.symm).elim, ?_, ?_⟩
  · intro n m hne hmem
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact Finset.disjoint_left.mp (hv m (seq m)).2 (old hlt) hmem
    · exact (hfresh n (seq n)).2.2
        (hg (Nat.succ_le_of_lt hlt) (Finset.mem_union_right _ hmem))
  · intro p hsub
    have hub : range e ⊆ ⋃ n, P n := by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨n + 1, old (Nat.lt_succ_self n)⟩
    obtain ⟨n, hn⟩ := hp.directed_le.exists_mem_subset_of_finset_subset_biUnion (hsub.trans hub)
    exact h.hereditary (seq n).property.1 hn

end Punctured

end TopologyByExample.Independence
