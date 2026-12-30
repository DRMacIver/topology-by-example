/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Separation
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.LuzinSets

/-!
# Discrete sets given by the split pairs in the square

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ}

/-- The ordered pair of the lower and upper points over a label. -/
def pair (s : S) : Twin S × Twin S := (⟨s, false⟩, ⟨s, true⟩)

theorem discrete_pairs (S : Set ℝ) : IsDiscrete (range (pair (S := S))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨s, rfl⟩
  let U := lower (S := S) s.val
  have hu : IsClopen U := cut _
  refine ⟨U ×ˢ Uᶜ, hu.isOpen.prod hu.isClosed.isOpen_compl, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨.inr ⟨rfl, rfl⟩, ?_⟩, mem_range_self _⟩)⟩
  · rintro _ ⟨⟨hl, hr⟩, t, rfl⟩
    have he : t = s := Subtype.ext (hl.resolve_left (fun h ↦ hr (.inl h))).1
    rw [he]
    exact mem_singleton _
  simp [U, lower, pair]

theorem not_countable_spread (h : IsLuzinSet S) :
    ¬ CountableSpread (Twin S × Twin S) := by
  intro hc
  apply h.not_countable_type
  have h' := (hc.out _ (discrete_pairs S)).image (fun z ↦ z.1.label)
  refine countable_univ_iff.mp (h'.mono ?_)
  intro s _
  exact ⟨pair s, mem_range_self _, rfl⟩

end TopologyByExample.SplitLuzin
