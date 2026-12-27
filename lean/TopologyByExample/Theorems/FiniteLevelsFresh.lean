/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Fin.Tuple.Basic

/-!
# Picking a finite transversal avoiding prescribed finite sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FiniteLevels

/-- One may choose from finitely many uncountable sets avoiding every
cross prohibition. The sets need not be disjoint. -/
theorem fresh {D : Type} (B : D → Set D) (hb : ∀ d, (B d).Finite)
    (m : ℕ) (A : Fin m → Set D) (ha : ∀ i, ¬(A i).Countable) :
    ∃ f : Fin m → D, (∀ i, f i ∈ A i) ∧ ∀ i j, i ≠ j → f i ∉ B (f j) := by
  classical
  induction m with
  | zero => exact ⟨Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  | succ m ih =>
    have hi : (A 0).Infinite := fun h ↦ ha 0 h.countable
    let p := hi.natEmbedding _
    let S := ⋃ n, B (p n).val
    have hs : S.Countable := countable_iUnion fun n ↦ (hb _).countable
    have aux (i : Fin m) : ¬(A i.succ \ S).Countable := by
      intro hc
      apply ha i.succ
      refine (hc.union hs).mono fun x hx ↦ ?_
      by_cases h : x ∈ S
      · exact .inr h
      exact .inl ⟨hx, h⟩
    obtain ⟨f, hf, hg⟩ := ih (fun i ↦ A i.succ \ S) aux
    have ht := finite_iUnion fun i ↦ hb (f i)
    obtain ⟨d, ⟨n, rfl⟩, hd⟩ := (infinite_range_of_injective
      (show Injective (fun n ↦ (p n).val) from Subtype.val_injective.comp p.injective)
      ).exists_notMem_finite ht
    refine ⟨Fin.cons (p n).val f, ?_, ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact (p n).property
      | succ i => exact (hf i).1
    intro i j hne
    cases i using Fin.cases <;> cases j using Fin.cases
    · exact (hne rfl).elim
    · next j => exact fun h ↦ hd (mem_iUnion.mpr ⟨j, h⟩)
    · next i => exact fun h ↦ (hf i).2 (mem_iUnion.mpr ⟨n, h⟩)
    · next i j => exact hg i j fun h ↦ hne (congrArg Fin.succ h)

end TopologyByExample.FiniteLevels
