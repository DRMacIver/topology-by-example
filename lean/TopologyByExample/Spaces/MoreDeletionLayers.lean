/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionExtremal

/-!
# Disjoint countable sets with successive closure inclusions

In an open region where all nonempty open sets are uncountable,
each point is in the closure of the complement of any countable set.
Countable tightness permits iteration of this observation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace Layers

variable {X : Type} [TopologicalSpace X] [CountablyTightSpace X] {W : Set X}

private theorem next (hw : IsOpen W)
    (h : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable)
    {C D : Set X} (hc : C.Countable) (hd : D ⊆ C) (hs : C ⊆ W) :
    ∃ E ⊆ W \ C, E.Countable ∧ D ⊆ closure E := by
  have he (x : D) : ∃ S ⊆ W \ C, S.Countable ∧ x.val ∈ closure S := by
    apply CountablyTightSpace.out
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    by_contra hn
    exact h _ (hv.inter hw) inter_subset_right ⟨_, hx, hs (hd x.property)⟩
      (hc.mono fun y hy ↦ by_contra fun e ↦ hn ⟨y, hy.1, hy.2, e⟩)
  choose S ht ha hm using he
  have : Countable D := (hc.mono hd).to_subtype
  refine ⟨⋃ x, S x, iUnion_subset ht, countable_iUnion ha, fun x hx ↦ ?_⟩
  exact closure_mono (subset_iUnion S ⟨x, hx⟩) (hm _)

/-- Countable disjoint layers can be arranged so that each lies in the
closure of the next. -/
theorem exists_layers (hw : IsOpen W) (hn : W.Nonempty)
    (h : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable) :
    ∃ D : ℕ → Set X, (D 0 ∩ W).Nonempty ∧ (∀ n, (D n).Countable) ∧
      Pairwise (Disjoint on D) ∧ ∀ n, D n ⊆ closure (D (n + 1)) := by
  let I := {p : Set X × Set X | p.1.Countable ∧ p.2 ⊆ p.1 ∧ p.1 ⊆ W}
  have step (p : I) : ∃ q : I, p.val.1 ⊆ q.val.1 ∧ Disjoint p.val.1 q.val.2 ∧
      p.val.2 ⊆ closure q.val.2 := by
    obtain ⟨E, he, hc, hm⟩ :=
      next hw h p.property.1 p.property.2.1 p.property.2.2
    refine ⟨⟨(p.val.1 ∪ E, E), p.property.1.union hc, subset_union_right,
      union_subset p.property.2.2 (he.trans sdiff_subset)⟩, subset_union_left, ?_, hm⟩
    exact disjoint_left.mpr fun _ h₁ h₂ ↦ (he h₂).2 h₁
  choose f hf hd hh using step
  obtain ⟨x, hx⟩ := hn
  let q : I := ⟨({x}, {x}), countable_singleton _, Subset.rfl, singleton_subset_iff.mpr hx⟩
  let A (n : ℕ) := f^[n] q
  have hs (n : ℕ) : A (n + 1) = f (A n) := iterate_succ_apply' _ _ _
  have hm : Monotone (fun n ↦ (A n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ by rw [hs]; exact hf _
  have hlt (i j : ℕ) (hij : i < j) : Disjoint (A i).val.2 (A j).val.2 := by
    cases j with
    | zero => omega
    | succ j =>
      rw [hs]
      exact (hd _).mono_left ((A i).property.2.1.trans (hm (Nat.le_of_lt_succ hij)))
  refine ⟨fun n ↦ (A n).val.2, ⟨x, rfl, hx⟩,
    fun n ↦ (A n).property.1.mono (A n).property.2.1, ?_, fun n ↦ ?_⟩
  · intro i j hij
    rcases lt_or_gt_of_ne hij with h' | h'
    · exact hlt _ _ h'
    exact (hlt _ _ h').symm
  dsimp only
  rw [hs]
  exact hh _

end Layers

end TopologyByExample.CountableDeletion
