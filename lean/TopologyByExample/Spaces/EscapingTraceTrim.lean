/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceClosure

/-!
# Trimming lifted closures

When one old closure lies in a later basic neighbourhood, only
finitely many isolated integers can violate the lifted inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Filter

variable {X : Type} [TopologicalSpace X] {M : Data X}

/-- The first n isolated integers. -/
def initial (M : Data X) (n : ℕ) : Set M.Space := added '' Iio n

theorem initial_closed (M : Data X) (n : ℕ) : IsClosed (M.initial n) := by
  rw [initial, image_eq_iUnion]
  exact (finite_Iio n).isClosed_biUnion fun m _ ↦ M.singleton_closed m

theorem trim_closure {i j : M.core.base} (h : closure i.val ⊆ j.val) (k : ℕ) :
    ∃ l, closure (M.patch i l) ⊆ M.patch j k := by
  obtain ⟨l, hl⟩ := patch_inside (M := M) (i := i) (j := j) (subset_closure.trans h) k
  refine ⟨l, ?_⟩
  rw [M.patch_closure]
  refine union_subset hl ?_
  rintro _ ⟨x, hx, rfl⟩
  exact old_patch.mpr (h hx)

theorem exceptions {i j : M.core.base} (h : closure i.val ⊆ j.val) (k n : ℕ) :
    ∃ l, closure (M.patch i 0) ∪ M.initial n ⊆ M.patch j k ∪ M.initial l := by
  obtain ⟨m, hm⟩ := trim_closure (M := M) (i := i) (j := j) h k
  refine ⟨max m n, union_subset ?_ ?_⟩
  · rw [M.patch_closure]
    rintro _ (hp | ⟨x, hx, rfl⟩)
    · rename_i p
      cases p with
      | old x => exact Or.inl (old_patch.mpr (h (subset_closure (old_patch.mp hp))))
      | added l =>
        rcases le_or_gt m l with hml | hml
        · exact Or.inl (hm (subset_closure (added_patch.mpr ⟨hp.1, hml⟩)))
        exact Or.inr ⟨l, hml.trans_le (le_max_left _ _), rfl⟩
      | limit a => exact Or.inl (hm (subset_closure (limit_patch.mpr (limit_patch.mp hp))))
    exact Or.inl (old_patch.mpr (h hx))
  rintro _ ⟨l, hl, rfl⟩
  exact Or.inr ⟨l, (show l < n from hl).trans_le (le_max_right _ _), rfl⟩

theorem repair_open {C : Set M.Space} (k : ℕ) : IsOpen (C ∩ M.initial k) := by
  apply isOpen_iff.mpr
  constructor <;> rintro _ ⟨_, n, _, h⟩ <;> cases h

end TopologyByExample.EscapingTraces.Data
