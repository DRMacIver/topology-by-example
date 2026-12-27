/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding
public import TopologyByExample.Spaces.EscapingTraceApart
public import Mathlib.Topology.Separation.Basic

/-!
# Clopen tails and closed singletons

At old points omit an escaping ultrafilter. At other limit points
trim their own tails to avoid a chosen one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem singleton_closed (n : ℕ) : IsClosed ({added n} : Set M.Space) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro x _
    obtain ⟨V, hv, hx, _⟩ := M.core.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    refine ⟨⟨V, hv⟩, n + 1, hx, fun p hp hn ↦ ?_⟩
    obtain rfl := mem_singleton_iff.mp hn
    exact Nat.not_succ_le_self n hp.2
  intro a _
  refine ⟨n + 1, fun p hp hn ↦ ?_⟩
  obtain rfl := mem_singleton_iff.mp hn
  exact Nat.not_succ_le_self n hp.2

theorem tail_closed (a : Subtype M.Escapes) (k : ℕ) : IsClosed (M.tail a k) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  constructor
  · intro x _
    obtain ⟨i, hx, hi⟩ := misses a x
    obtain ⟨l, hl, _⟩ := tail_patch_apart (i := i) (a := a) hi
    exact ⟨i, l, hx, fun _ hp hq ↦ disjoint_left.mp hl hp (tail_mono (Nat.zero_le k) hq)⟩
  intro b hb
  obtain ⟨l, hl⟩ := tail_apart (M := M) (a := b) (b := a) (fun he ↦ hb (limit_tail.mpr he))
  exact ⟨l, fun _ hp hq ↦ disjoint_left.mp hl hp (tail_mono (Nat.zero_le k) hq)⟩

theorem tail_clopen (a : Subtype M.Escapes) (k : ℕ) : IsClopen (M.tail a k) :=
  ⟨M.tail_closed a k, M.tail_open a k⟩

instance [T1Space X] : T1Space M.Space where
  t1 p := by
    cases p with
    | old x =>
      rw [← image_singleton]
      exact M.old_closed _ isClosed_singleton
    | added n => exact M.singleton_closed n
    | limit a =>
      rw [← isOpen_compl_iff, isOpen_iff]
      constructor
      · intro x _
        obtain ⟨i, hx, hi⟩ := misses a x
        refine ⟨i, 0, hx, fun p hp hq ↦ ?_⟩
        obtain rfl := mem_singleton_iff.mp hq
        exact hi (limit_patch.mp hp)
      intro b hb
      refine ⟨0, fun p hp hq ↦ ?_⟩
      obtain rfl := mem_singleton_iff.mp hq
      exact hb (congrArg limit (limit_tail.mp hp).symm)

end TopologyByExample.EscapingTraces.Data
