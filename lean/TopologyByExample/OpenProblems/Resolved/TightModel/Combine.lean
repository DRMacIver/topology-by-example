/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ListOrder

/-!
# Amalgamation between adjacent levels

To fill a gap it suffices to carry over every test passed by the
upper endpoint. Comparisons of side conditions are separate from
the neighbourhood calculation.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Deck

variable (D : Deck V) {x y z l a b e f i j k p q r w u v α β δ γ : ZFSet.{u}}

/-- Append one new entry to a finite list. -/
theorem insert_list (hp : p ∈ D.lists) (hx : x ∈ D.X) (hf : D.Fits x p) :
    insert x p ∈ D.lists := by
  obtain ⟨hs, hfin, hl⟩ := D.mem_lists.mp hp
  apply D.mem_lists.mpr
  refine ⟨?_, (hfin.insert x).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h, ?_⟩
  · intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | h
    · exact hx
    exact hs h
  intro y hy z hz
  rcases ZFSet.mem_insert_iff.mp hy with rfl | h <;>
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
  · exact D.self _ hx
  · exact hf _ h'
  · exact D.flip (hf _ h)
  · exact hl _ h _ h'

/-- Put together two lists with compatible entries. -/
theorem union_list (hp : p ∈ D.lists) (hq : q ∈ D.lists) (hf : ∀ x ∈ p, D.Fits x q) :
    p ∪ q ∈ D.lists := by
  obtain ⟨hs, hfin, hl⟩ := D.mem_lists.mp hp
  obtain ⟨ht, hg, hr⟩ := D.mem_lists.mp hq
  refine D.mem_lists.mpr ⟨fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ ht h),
    (hfin.union hg).subset fun _ h ↦ ZFSet.mem_union.mp h, ?_⟩
  intro x hx y hy
  rcases ZFSet.mem_union.mp hx with h | h <;> rcases ZFSet.mem_union.mp hy with h' | h'
  · exact hl _ h _ h'
  · exact hf _ h _ h'
  · exact D.flip (hf _ h' _ h)
  exact hr _ h _ h'

/-- When the old list is literally retained only the insertion test remains. -/
theorem le_of_sub (hp : p ∈ D.lists) (hq : q ∈ D.lists) (hs : q ⊆ p) (ht : D.Tracks p q) :
    D.poset.Le p q :=
  D.le_iff.mpr ⟨hp, hq, fun x hx ↦ ⟨x, hs hx, rfl⟩, ht, fun _ _ hf y hy ↦ hf y (hs hy)⟩

/-- A copy matching a retained label is harmless in the insertion test. -/
theorem copy (he : D.label j = D.label i) (hj : j ∈ q)
    (h : D.ht i ⊆ D.ht e) (hn : ¬ D.Pass a e i) :
    ∃ y ∈ q, D.ht i ⊆ D.ht y ∧ D.ht y ⊆ D.ht e ∧ ¬ D.Pass a e y :=
  ⟨j, hj, by rw [D.ht_eq he],
    by rwa [D.ht_eq he], by unfold Pass; rw [he]; exact hn⟩

/-- Entries at new heights above the list need no insertion tests. -/
theorem end_extension (hp : p ∈ D.lists) (hq : q ∈ D.lists) (hs : q ⊆ p)
    (hh : ∀ i ∈ p, ∀ e ∈ q, D.ht i ⊆ D.ht e → ∃ j ∈ q, D.label j = D.label i) :
    D.poset.Le p q := by
  apply D.le_of_sub hp hq hs
  intro a _ e he _ i hi hie hn
  obtain ⟨j, hj, heq⟩ := hh i hi e he hie
  exact D.copy heq hj hie hn

/-- A token at height δ matches any entries at that height already present.
Together with strict bounds for the other entries this suffices to append it. -/
theorem append (hp : p ∈ D.lists) (hx : x ∈ D.X) (hf : D.Fits x p)
    (hh : ∀ y ∈ p, D.ht y ⊆ D.ht x) : D.poset.Le (insert x p) p := by
  refine D.end_extension (D.insert_list hp hx hf) hp (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) ?_
  intro i hi e he hie
  rcases ZFSet.mem_insert_iff.mp hi with rfl | h
  · exact ⟨e, he, D.agree _ (D.entry hp he) _ hx (D.flip (hf _ he))
      (ZFSet.ext fun _ ↦ ⟨fun h ↦ hh _ he h, fun h ↦ hie h⟩)⟩
  exact ⟨i, h, rfl⟩

end Deck

end TopologyByExample.Forcing.LevelSelection
