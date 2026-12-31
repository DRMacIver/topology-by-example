/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWRegularTrace
import all TopologyByExample.Theorems.AlphaWRegularTrace

/-!
# Closing under countable sets attached to finite tuples

Every point of the generated set needs only finitely many generators.
The same holds simultaneously for the entries of any finite tuple.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.WSpace

variable {X : Type*}

/-- Close a set under a rule assigning countably many new elements
to every finite tuple of previously generated elements. -/
theorem generated_sets (E : (n : ℕ) → (Fin n → X) → Set X)
    (he : ∀ n t, (E n t).Countable) :
    ∃ H : Set X → Set X, Monotone H ∧ (∀ A, A ⊆ H A) ∧
      (∀ A, A.Countable → (H A).Countable) ∧
      (∀ A (n : ℕ) (t : Fin n → X), (∀ i, t i ∈ H A) → E n t ⊆ H A) ∧
      ∀ A (n : ℕ) (t : Fin n → X), (∀ i, t i ∈ H A) →
        ∃ F ⊆ A, F.Finite ∧ ∀ i, t i ∈ H F := by
  let good (D : Set X) := ∀ n (t : Fin n → X), (∀ i, t i ∈ D) → E n t ⊆ D
  let H (A : Set X) := {x | ∀ D, A ⊆ D → good D → x ∈ D}
  have hm : Monotone H := fun _ _ h _ hx D hd hg ↦ hx D (h.trans hd) hg
  have hi (A : Set X) : A ⊆ H A := fun _ hx _ hd _ ↦ hd hx
  have hg (A : Set X) : good (H A) :=
    fun n t ht _ hx D hd hg ↦ hg n t (fun i ↦ ht i D hd hg) hx
  let B (A : Set X) := {x | ∃ F ⊆ A, F.Finite ∧ x ∈ H F}
  have step (A : Set X) (n : ℕ) (t : Fin n → X) (ht : ∀ i, t i ∈ B A) :
      ∃ F ⊆ A, F.Finite ∧ ∀ i, t i ∈ H F := by
    choose F hs hf hx using ht
    exact ⟨⋃ i, F i, iUnion_subset hs, finite_iUnion hf,
      fun i ↦ hm (subset_iUnion F i) (hx i)⟩
  have hB (A : Set X) : H A ⊆ B A := by
    intro x hx
    refine hx _ (fun y hy ↦ ⟨{y}, singleton_subset_iff.mpr hy, finite_singleton _, hi _ rfl⟩)
      (fun n t ht z hz ↦ ?_)
    obtain ⟨F, hs, hf, ht'⟩ := step A n t ht
    exact ⟨F, hs, hf, hg F n t ht' hz⟩
  refine ⟨H, hm, hi, fun A ha ↦ ?_, hg,
    fun A n t ht ↦ step A n t fun i ↦ hB A (ht i)⟩
  obtain ⟨D, hd, hr⟩ := replies (fun n t ↦ A ∪ E n t) fun n t ↦ ha.union (he n t)
  refine hd.mono fun x hx ↦ hx D (subset_union_left.trans (hr 0 Fin.elim0)) ?_
  exact fun n t ht ↦ subset_union_right.trans (hr n fun i ↦ ⟨t i, ht i⟩)

end TopologyByExample.WSpace
