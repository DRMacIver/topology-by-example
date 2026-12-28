/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Tactic.Choose

/-!
# Well-ordered covers of discretely Lindelöf spaces

We use the linear Lindelöf argument of Arhangel'skii. In an increasing
open cover with no countable subcover, every Lindelöf subspace is
contained in one member. Recursively choose points avoiding the current
member and a member covering the closure of their predecessors. The
first member containing a chosen point misses all later ones. Hence
the sequence is discrete, but no one member can contain it.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.DiscreteCp

variable {X I : Type} [TopologicalSpace X] [LinearOrder I] [WellFoundedLT I]

private theorem isolated (V : I → Set X) (ho : ∀ i, IsOpen (V i))
    (hm : Monotone V) (hc : ∀ x, ∃ i, x ∈ V i) (p : I → X) (J : Set I)
    (h : ∀ i ∈ J, ∃ k, closure (p '' Iio i) ⊆ V k ∧ p i ∉ V k) :
    IsDiscrete (p '' J) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, hi, rfl⟩
  let m := wellFounded_lt.min {k | p i ∈ V k} (hc _)
  have hmi : p i ∈ V m := wellFounded_lt.min_mem {k | p i ∈ V k} (hc _)
  obtain ⟨k, hk, hn⟩ := h i hi
  refine ⟨V m \ closure (p '' Iio i), (ho m).sdiff isClosed_closure, ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨⟨hj, he⟩, j, hj', rfl⟩
    rcases lt_trichotomy j i with hji | rfl | hij
    · exact (he (subset_closure ⟨j, hji, rfl⟩)).elim
    · rfl
    obtain ⟨l, hl, hl'⟩ := h j hj'
    have hli : p i ∈ V l := hl (subset_closure ⟨i, hij, rfl⟩)
    have hml : m ≤ l := le_of_not_gt (wellFounded_lt.not_lt_min {k | p i ∈ V k} hli)
    exact (hl' (hm hml hj)).elim
  · rintro _ rfl
    exact ⟨⟨hmi, fun he ↦ hn (hk he)⟩, i, hi, rfl⟩

/-- An increasing open cover indexed by a well-order reduces to countably many members. -/
public theorem chain_subcover
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S))
    (V : I → Set X) (ho : ∀ i, IsOpen (V i))
    (hm : Monotone V) (hc : ∀ x, ∃ i, x ∈ V i) :
    ∃ s : Set I, s.Countable ∧ ∀ x, ∃ i ∈ s, x ∈ V i := by
  classical
  by_contra! hn
  obtain ⟨x, -⟩ := hn ∅ countable_empty
  have bound (S : Set X) (hs : IsDiscrete S) : ∃ i, closure S ⊆ V i := by
    obtain ⟨s, hs', hsub⟩ := (hd S hs).elim_countable_subcover V ho
      (fun y _ ↦ mem_iUnion.mpr (hc y))
    obtain ⟨z, hz⟩ := hn s hs'
    obtain ⟨i, hi⟩ := hc z
    refine ⟨i, fun y hy ↦ ?_⟩
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hsub hy)
    exact hm (le_of_not_ge fun hij ↦ hz j hj (hm hij hi)) h
  have pick (i : I) (s : Set X) : ∃ y : X, IsDiscrete s →
      y ∉ V i ∧ ∃ k, closure s ⊆ V k ∧ y ∉ V k := by
    by_cases h : IsDiscrete s
    · obtain ⟨k, hk⟩ := bound s h
      obtain ⟨y, hy⟩ := hn {max i k} (countable_singleton _)
      have hy' := hy (max i k) rfl
      exact ⟨y, fun _ ↦ ⟨fun h ↦ hy' (hm (le_max_left _ _) h), k, hk,
        fun h ↦ hy' (hm (le_max_right _ _) h)⟩⟩
    exact ⟨x, fun d ↦ (h d).elim⟩
  choose q hq using pick
  let step (i : I) (r : ∀ j, j < i → X) := q i (range fun j : Iio i ↦ r j j.property)
  let p : I → X := wellFounded_lt.fix step
  have rec_eq (i : I) : p i = q i (p '' Iio i) := by
    rw [show p i = step i (fun j _ ↦ p j) from wellFounded_lt.fix_eq step i]
    unfold step
    apply congrArg (q i)
    ext y
    simp [mem_image]
  have good (i : I) : p i ∉ V i ∧ ∃ k, closure (p '' Iio i) ⊆ V k ∧ p i ∉ V k := by
    refine wellFounded_lt.induction
      (C := fun l : I ↦ p l ∉ V l ∧ ∃ k, closure (p '' Iio l) ⊆ V k ∧ p l ∉ V k) i ?_
    intro l ih
    have hs := isolated V ho hm hc p (Iio l) (fun j hj ↦ (ih j (mem_Iio.mp hj)).2)
    have h := hq l _ hs
    rw [← rec_eq] at h
    exact h
  obtain ⟨i, hi⟩ := bound _ (isolated V ho hm hc p univ fun j _ ↦ (good j).2)
  exact (good i).1 (hi (subset_closure ⟨i, mem_univ _, rfl⟩))

end TopologyByExample.OpenProblems.Resolved.DiscreteCp
