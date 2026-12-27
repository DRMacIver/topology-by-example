/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import Mathlib.Topology.Separation.Basic

/-!
# Exact closures of lifted basic sets

Taking a closure adds precisely the closure points missing in
the original space. No integer has to be added.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem singleton_closed (n : ℕ) : IsClosed ({added n} : Set M.Space) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro x _
  obtain ⟨V, hv, hx, _⟩ := M.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  refine ⟨⟨V, hv⟩, n + 1, hx, fun p hp hn ↦ ?_⟩
  obtain rfl := mem_singleton_iff.mp hn
  exact Nat.not_succ_le_self n hp.2

instance [T1Space X] : T1Space M.Space where
  t1 p := by
    cases p with
    | old x =>
      rw [← image_singleton]
      exact M.old_closed _ isClosed_singleton
    | added n => exact M.singleton_closed n

theorem patch_closure (i : M.base) (k : ℕ) :
    closure (M.patch i k) = M.patch i k ∪ old '' closure i.val := by
  refine Subset.antisymm ?_ (union_subset subset_closure ?_)
  · rintro (x | n) hp
    · right
      refine ⟨x, ?_, rfl⟩
      by_contra h
      obtain ⟨V, hv, hx, hs⟩ := M.basis.exists_subset_of_mem_open
        (show x ∈ (closure i.val)ᶜ from h) isClosed_closure.isOpen_compl
      have hd : Disjoint V i.val :=
        disjoint_left.mpr fun _ hu hi ↦ hs hu (subset_closure hi)
      let j : M.base := ⟨V, hv⟩
      obtain ⟨l, hl⟩ := patch_apart (i := j) (j := i) hd
      obtain ⟨p, h₁, h₂⟩ := mem_closure_iff.mp hp _ (M.patch_open j l) (old_patch.mpr hx)
      exact disjoint_left.mp hl h₁ (patch_mono (Nat.zero_le k) h₂)
    obtain ⟨p, h₁, h₂⟩ := mem_closure_iff.mp hp _ (M.singleton_open n) rfl
    obtain rfl := mem_singleton_iff.mp h₁
    exact Or.inl h₂
  refine (image_closure_subset_closure_image M.old_continuous).trans (closure_mono ?_)
  rintro _ ⟨x, hx, rfl⟩
  exact old_patch.mpr hx

theorem patch_clopen {i : M.base} (h : IsClosed i.val) (k : ℕ) :
    IsClopen (M.patch i k) := by
  refine ⟨isClosed_of_closure_subset ?_, M.patch_open i k⟩
  rw [M.patch_closure, h.closure_eq]
  refine union_subset Subset.rfl ?_
  rintro _ ⟨x, hx, rfl⟩
  exact old_patch.mpr hx

end TopologyByExample.MooreTraces.Data
