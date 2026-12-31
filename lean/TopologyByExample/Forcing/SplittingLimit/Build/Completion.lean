/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Paths

/-!
# Completion of the level table

Append the level of all branches to a coherent history of limit length.
The empty history gives the initial one-point level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k L : ZFSet.{u}}

theorem Chain.complete (h : Chain V k L) (hk : k ∈ aleph1In V)
    (hs : ∀ a ∈ k, insert a a ∈ k) :
    ∃ H, Frame V k H ∧ (∀ a ∈ k, apply H a = apply (diagonal V k L) a) ∧
      apply H k = topPaths V k (diagonal V k L) := by
  have hc := h.closed_topPaths
  have hp := topPaths_mem h.km h.dm
  obtain ⟨H, hm, hg, he, he'⟩ := append_value h.km levels_mem h.dm (fun _ ha ↦ h.level ha)
    (level_of_subset hk hp hc.1)
  refine ⟨H, ⟨hk, hm, hg, ?_, ?_, ?_, ?_, ?_⟩, he, he'⟩
  · rcases ZFSet.mem_insert_iff.mp (zero_up_to h.ord) with heq | hz
    · subst k
      rw [he']
      exact mem_topPaths.mpr ⟨(mem_powersetIn (empty_mem V)).mpr
        ⟨empty_mem V, ZFSet.empty_subset _⟩, fun _ ha ↦ (ZFSet.notMem_empty _ ha).elim⟩
    rw [he _ hz]
    exact h.root hz
  · intro b hb
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
    · rwa [he']
    rw [he _ hb]
    exact h.closed b hb
  · intro b hb c hc' hl
    rcases ZFSet.mem_insert_iff.mp hc' with rfl | hc'
    · rw [he']
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · rw [he']
        exact fun x hx ↦ by rwa [cut_self (topPaths_sub h.km hx)]
      rw [he _ hb]
      exact fun x hx ↦ (mem_topPaths.mp hx).2 b hb
    have hb' := below_of_le h.ord ((isOrdinal_insert_self h.ord).mem hb) hc' hl
    rw [he _ hb', he _ hc']
    exact h.down _ hb' _ hc' hl
  · intro b hb c hc' hl
    rcases ZFSet.mem_insert_iff.mp hc' with rfl | hc'
    · rw [he']
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · rw [he']
        exact fun x hx ↦ ⟨x, hx, cut_self (topPaths_sub h.km hx)⟩
      rw [he _ hb]
      exact fun _ hx ↦ h.extend_path hb hx
    have hb' := below_of_le h.ord ((isOrdinal_insert_self h.ord).mem hb) hc' hl
    rw [he _ hb', he _ hc']
    exact h.onto _ hb' _ hc' hl
  intro b hb
  unfold forked
  rw [he']
  rcases ZFSet.mem_insert_iff.mp hb with heq | hb
  · subst b
    rw [he']
    have heq : ZFSet.sep (Fork (topPaths V k (diagonal V k L)) k)
        (topPaths V k (diagonal V k L)) = ∅ := by
      ext x
      exact iff_of_false (fun hx ↦ fork_self (fun _ ht ↦ topPaths_sub h.km ht)
        (ZFSet.mem_sep.mp hx).2) (ZFSet.notMem_empty _)
    rw [heq]
    exact isCountableIn_empty
  rw [he _ hb]
  exact h.forks_count hs (isCountableIn_of_mem_aleph1In hk) hb

end TopologyByExample.Forcing.SplittingLimit.Build
