/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Saturation
import TopologyByExample.Forcing.Tracked.Cluster
import TopologyByExample.Forcing.Tracked.Cut
import TopologyByExample.Forcing.Tracked.FibreBase
import TopologyByExample.Forcing.Tracked.Scattered

/-!
# The compactification given by a saturated table

The terminal paths form a countably compact subspace of the compact
space of paths. A tracking sequence for each point of a closed subset
of the remainder supplies the final ingredient needed by the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H : ZFSet.{u}}

private theorem empty_branch : ∅ ∈ branches V := by
  have hr (i : ZFSet.{u}) : i ∉ ran (∅ : ZFSet.{u}) := by
    rintro h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    exact ZFSet.notMem_empty _ ha
  refine mem_branches.mpr ⟨⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    isFunction_empty, hr _, ?_⟩, ?_, hr _⟩
  · rw [dom_empty]
    exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  exact Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- A saturated table with nonempty fibres and tracking sequences
satisfies all the compactification properties required in the iteration. -/
theorem Splits.good (h : Splits V H (aleph1In V)) (hs : Saturated V H)
    (ht : ∀ G ∈ V, (space V H).Closed G → G ⊆ branches V → ∀ p ∈ G,
      ∃ t ∈ V, ZFSet.IsFunc (aleph1In V) (branches V) t ∧
        (∀ D ∈ V, D ⊆ ends V → IsCountableIn V D → (space V H).Adh D p →
          ∃ a ∈ aleph1In V, ∀ c ∈ aleph1In V, a ∈ c → (space V H).Adh D (apply t c)) ∧
        ∀ d ∈ aleph1In V, ∃ W ∈ V, (space V H).Clopen W ∧ (∀ x ∈ W, x ∉ G) ∧
          ∀ c ∈ d, apply t c ∈ W)
    (hn : ∀ p ∈ branches V, ∀ a ∈ aleph1In V, ∃ x ∈ ends V, restrict x a = restrict p a) :
    (space V H).Good V where
  k_mem := paths_mem
  x_mem := ends_mem
  r_mem := branches_mem
  b_mem := base_mem h.mem aleph1In_mem
  tails_mem := fibres_mem
  x_sub := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  rem := by
    change branches V = paths V \ ends V
    ext p
    rw [ZFSet.mem_sdiff, mem_branches, mem_paths, mem_ends]
    tauto
  nonempty := ⟨_, empty_branch⟩
  cover := fun _ hx ↦ ⟨_, base_top h.mem aleph1In_mem, hx⟩
  clopen := fun _ hb ↦ h.clopen hb
  refine := fun _ hb _ hc _ hx hy ↦ ⟨_, base_inter h.mem aleph1In_mem hb hc,
    ZFSet.mem_inter.mpr ⟨hx, hy⟩, subset_rfl⟩
  separate := fun _ hx _ hy ↦ h.separate_paths hx hy
  first := by
    intro x hx
    obtain ⟨a, ha, hd⟩ := (mem_ends.mp hx).1.bounded
    have haV := trans aleph1In_mem ha
    exact ⟨_, base_mem h.mem haV,
      base_mono h.mem haV aleph1In_mem (isOrdinal_aleph1In.subset_of_mem ha),
      countable_base h.mem ha, fun _ hb ↦ h.at_terminal hx ha hd hb⟩
  cluster := hs.cluster h h.compact hn
  compact := h.compact
  scattered := h.scattered
  at_sub := by
    intro p a x he
    obtain ⟨hp, ha, hx, -⟩ := at_iff.mp he
    exact ⟨hp, ha, hx⟩
  at_nonempty := by
    intro p hp a ha
    obtain ⟨x, hx, he⟩ := hn p hp a ha
    exact ⟨x, hx, at_iff.mpr ⟨hp, ha, hx, he⟩⟩
  at_mono := by
    intro p a b x hab he
    obtain ⟨hp, hb, hx, he⟩ := at_iff.mp he
    exact at_iff.mpr ⟨hp, mem_aleph1_trans hab hb, hx,
      restrict_congr he ((isOrdinal_aleph1In.mem hb).subset_of_mem hab)⟩
  at_closed := h.at_closed
  small := h.small
  thin := h.thin
  sat := hs.sat h
  zero := hs.zero h
  cut := h.cut
  track := ht

end TopologyByExample.Forcing.Tracked
