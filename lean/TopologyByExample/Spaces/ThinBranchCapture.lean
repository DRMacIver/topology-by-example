/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite
public import TopologyByExample.Spaces.ThinBranchLists

/-!
# A finite test missing a compact set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)} {K : Set (Space B)}

theorem compact_finite (h : IsCompact K) : K.Finite := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp h
  exact Set.finite_coe_iff.mp PSpace.finite_of_countablyCompactSpace

/-- A basic test asking for the presence of a node and all of its predecessors. -/
def patch (B : Set (ℕ → I)) (t : Node I) := {x : Space B | initial t ⊆ x.val}

theorem closed_patch (B : Set (ℕ → I)) (t : Node I) : IsClosed (patch B t) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  obtain ⟨u, hu, h⟩ := Set.not_subset.mp hx
  exact ⟨{u}, countable_singleton _, fun y hy hm ↦ h ((hy u rfl).mp (hm hu))⟩

theorem path_patch (x : B) (n : ℕ) : branch x ∈ patch B (seg x n) := by
  rw [show patch B (seg x n) = {y : Space B | cut x n ⊆ y.val} by
    rw [patch, initial_seg]]
  exact image_subset_range _ _

/-- All the branches entirely represented in a support of the compact set. -/
def caught (K : Set (Space B)) := {x ∈ B | ∃ y ∈ K, path x ⊆ y.val}

theorem caught_countable (h : Thin B) (hk : IsCompact K) : (caught K).Countable := by
  have hc := group_kurepa_iff.mpr h
  have small (y : Space B) : {x ∈ B | path x ⊆ y.val}.Countable := by
    apply countable_of_injective_of_countable_image path_inj.injOn
    apply (hc _ (countable_support y)).mono
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, path_mem hx.1, inter_eq_self_of_subset_left hx.2⟩
  apply ((compact_finite hk).countable.biUnion fun y _ ↦ small y).mono
  rintro x ⟨hx, y, hy, hs⟩
  exact mem_iUnion₂.mpr ⟨y, hy, hx, hs⟩

theorem longer (x : ℕ → I) {m n : ℕ} (hm : m ≤ n) : seg x m ∈ initial (seg x n) := by
  rw [initial_seg]
  exact ⟨_, hm, rfl⟩

theorem missing_patch (hk : IsCompact K) (x : B) (hx : x.val ∉ caught K) (m : ℕ) :
    ∃ n ≥ m, Disjoint (patch B (seg x n)) K := by
  have h (y : K) : ∃ j, seg x j ∉ y.val.val := by
    by_contra! hn
    apply hx
    refine ⟨x.property, y, y.property, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact hn j
  choose g hg using h
  have := (compact_finite hk).to_subtype
  obtain ⟨n, hn⟩ := (finite_range g).bddAbove
  refine ⟨max m n, le_max_left _ _, disjoint_left.mpr ?_⟩
  intro y hy hyK
  exact hg ⟨y, hyK⟩ (hy (longer _ ((hn (mem_range_self _)).trans (le_max_right _ _))))

end TopologyByExample.ThinBranch
