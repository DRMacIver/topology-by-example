/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceTails

/-!
# Closures of lifted basic open sets

Only old points need to be added to a lifted basic open set to
obtain its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem patch_closure (i : M.core.base) (k : ℕ) :
    closure (M.patch i k) = M.patch i k ∪ old '' closure i.val := by
  refine Subset.antisymm ?_ (union_subset subset_closure ?_)
  · rintro (x | n | a) hp
    · right
      refine ⟨x, ?_, rfl⟩
      by_contra h
      obtain ⟨V, hv, hx, hs⟩ := M.core.basis.exists_subset_of_mem_open
        (show x ∈ (closure i.val)ᶜ from h) isClosed_closure.isOpen_compl
      have hd : Disjoint V i.val :=
        disjoint_left.mpr fun _ hu hi ↦ hs hu (subset_closure hi)
      let j : M.core.base := ⟨V, hv⟩
      obtain ⟨l, hl⟩ := patch_apart (M := M) (i := j) (j := i) hd
      obtain ⟨p, h₁, h₂⟩ := mem_closure_iff.mp hp _ (M.patch_open j l) (old_patch.mpr hx)
      exact disjoint_left.mp hl h₁ (patch_mono (Nat.zero_le k) h₂)
    · obtain ⟨p, h₁, h₂⟩ := mem_closure_iff.mp hp _ (M.singleton_open n) rfl
      obtain rfl := mem_singleton_iff.mp h₁
      exact Or.inl h₂
    left
    by_contra hn
    obtain ⟨l, _, hl⟩ := tail_patch_apart (M := M) (a := a) (i := i)
      (fun h ↦ hn (limit_patch.mpr h))
    obtain ⟨p, h₁, h₂⟩ := mem_closure_iff.mp hp _ (M.tail_open a l) (limit_tail.mpr rfl)
    exact disjoint_left.mp hl h₁ (patch_mono (Nat.zero_le k) h₂)
  refine (image_closure_subset_closure_image M.old_continuous).trans (closure_mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  exact old_patch.mpr hx

theorem patch_clopen {i : M.core.base} (h : IsClosed i.val) (k : ℕ) :
    IsClopen (M.patch i k) := by
  refine ⟨isClosed_of_closure_subset ?_, M.patch_open i k⟩
  rw [M.patch_closure, h.closure_eq]
  refine union_subset Subset.rfl ?_
  rintro _ ⟨x, hx, rfl⟩
  exact old_patch.mpr hx

end TopologyByExample.EscapingTraces.Data
