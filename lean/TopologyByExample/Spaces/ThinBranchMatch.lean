/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPool

/-!
# Approximating all group elements by eligible targets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} {S : ℕ → Set I}

theorem finite_stage {K : Set I} (hs : Monotone S) (hk : K.Finite)
    (h : K ⊆ ⋃ n, S n) : ∃ n, K ⊆ S n := by
  choose g hg using fun i : K ↦ mem_iUnion.mp (h i.property)
  have := hk.to_subtype
  obtain ⟨n, hn⟩ := (finite_range g).bddAbove
  exact ⟨n, fun i hi ↦ hs (hn (mem_range_self _)) (hg ⟨i, hi⟩)⟩

theorem over_stage {t : Node I} (hs : Monotone S) (h : t ∈ over (⋃ n, S n)) :
    ∃ n, t ∈ over (S n) := by
  have hu : range t.2 ⊆ ⋃ n, S n := by
    rintro _ ⟨i, rfl⟩
    exact h i
  obtain ⟨n, hn⟩ := finite_stage hs (finite_range _) hu
  exact ⟨n, fun i ↦ hn (mem_range_self i)⟩

variable [Nonempty I] {B : Set (ℕ → I)} {L : Node I → Set (ℕ → I)}

theorem named_match (hl : ∀ x ∈ B, ∃ m, x ∈ L (seg x m)) (hs : Monotone S)
    (u : Row (chains B)) :
    ∃ n, ∃ v : Row (chains B), v.val ∈ named L (S n) ∧
      Agree v.val u.val (over (⋃ n, S n)) := by
  rcases restrict_chains u.mem (⋃ n, S n) with ⟨t, ht, h⟩ | ⟨x, hx, hr, he⟩
  · obtain ⟨n, hn⟩ := over_stage hs ht
    exact ⟨n, node B t, Or.inl (mem_image_of_mem _ hn), h.symm⟩
  obtain ⟨m, hm⟩ := hl x hx
  obtain ⟨n, hn⟩ := over_stage hs (path_over hr (mem_range_self m))
  refine ⟨n, u, ?_, Agree.refl⟩
  rw [he]
  exact Or.inr (mem_image_of_mem _ (mem_biUnion hn hm))

theorem pool_match (hl : ∀ x ∈ B, ∃ m, x ∈ L (seg x m)) (hs : Monotone S)
    (x : Space B) :
    ∃ y ∈ ⋃ n, pool B L (S n), Agree y.val x.val (over (⋃ n, S n)) := by
  obtain ⟨xs, rfl⟩ := sumPoint_surjective x
  induction xs with
  | nil => exact ⟨_, mem_iUnion.mpr ⟨0, pool_empty⟩, Agree.refl⟩
  | cons u xs ih =>
    obtain ⟨y, hy, ha⟩ := ih
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    obtain ⟨m, v, hv, hb⟩ := named_match hl hs u
    exact ⟨step (v, y), mem_iUnion.mpr ⟨max m n, pool_step
      (named_mono (hs (le_max_left _ _)) hv) (pool_mono (hs (le_max_right _ _)) hn)⟩,
      agree_step (y := sumPoint xs) hb ha⟩

end TopologyByExample.ThinBranch
