/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval.LowerStrips
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.SharedInterval.LowerCovers
import TopologyByExample.Spaces.SharedInterval.StripUnion
import TopologyByExample.Theorems.TwoLayerGroup

/-!
# The compact-open group on intervals over a descending chain

The original points admit strict generalizations, and each interval is an open
Hausdorff subspace. Every homeomorphism thus preserves the original chain.
Its order fixes the points individually, leaving the group operations on the
intervals to determine continuity in the compact-open topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter WithLowerSet

namespace TopologyByExample.SharedInterval.Lower

open Space

local notation "Ω" => (univ : Set (WithLowerSet ℕ))
local notation "ι" => old (D := Ω)

private theorem maps_old (e : Lower ≃ₜ Lower) (n : WithLowerSet ℕ) :
    e (ι n) ∈ range ι := by
  cases he : e (ι n) with
  | old x => exact mem_range_self x
  | strip i t =>
    have hs := (common Ω 0 n).map e.continuous
    rw [he] at hs
    obtain ⟨s, hs'⟩ := hs.mem_open (stripEmbedding i).isOpen_range (mem_range_self t)
    rw [← hs'] at hs
    obtain rfl : s = t := ((stripEmbedding i).isInducing.specializes_iff.mp hs).eq
    have := e.injective (hs'.symm.trans he.symm)
    cases this

private theorem moves_up (e : Lower ≃ₜ Lower) (x : WithLowerSet ℕ) : ι x ⤳ e (ι x) := by
  have h (n : ℕ) : ∃ m : ℕ, ι (toLowerSet m) = e (ι (toLowerSet n)) := by
    obtain ⟨y, hy⟩ := maps_old e (toLowerSet n)
    exact ⟨ofLowerSet y, hy⟩
  choose f hf using h
  have hm : StrictMono f := by
    intro a b hab
    apply lt_of_le_of_ne
    · rw [← toLowerSet_specializes_toLowerSet, ← (oldEmbedding Ω).isInducing.specializes_iff,
        hf, hf]
      exact ((toLowerSet_specializes_toLowerSet.mpr hab.le).map
        (oldEmbedding Ω).continuous).map e.continuous
    · intro hh
      have he := (hf a).symm.trans ((congrArg (fun n ↦ ι (toLowerSet n)) hh).trans (hf b))
      exact hab.ne (toLowerSet.injective (old.inj (e.injective he)))
  rw [← toLowerSet_ofLowerSet x, ← hf, (oldEmbedding Ω).isInducing.specializes_iff,
    toLowerSet_specializes_toLowerSet]
  exact hm.id_le _

private theorem fixed (e : Lower ≃ₜ Lower) (x : WithLowerSet ℕ) : e (ι x) = ι x := by
  obtain ⟨y, hy⟩ := maps_old e x
  have h := moves_up e x
  have g := moves_up e.symm y
  rw [hy, e.symm_apply_apply, ← hy] at g
  rw [← hy] at h
  have he : ofLowerSet y = ofLowerSet x :=
    le_antisymm (ofLowerSet_le_ofLowerSet.mpr ((oldEmbedding Ω).isInducing.specializes_iff.mp g))
      (ofLowerSet_le_ofLowerSet.mpr ((oldEmbedding Ω).isInducing.specializes_iff.mp h))
  exact hy.symm.trans (congrArg ι (ofLowerSet.injective he))

private theorem open_generalizations (K : Set Lower) :
    IsOpen {z | ∃ s ∈ K ∩ range ι, z ⤳ s} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro z ⟨s, ⟨hs, x, rfl⟩, hz⟩
  refine ⟨initial x, ?_, initial_open x, hz.mem_open (initial_open x) (show x ≤ x from le_rfl)⟩
  intro w hw
  exact ⟨ι x, ⟨hs, mem_range_self x⟩, specializes_iff_forall_open.mpr fun _ hu hx ↦
    initial_min x hu hx hw⟩

/-- The original points are fixed, and their generalizations form open sets,
so the compact-open group operations lift from the union of intervals. -/
theorem compactOpen : CompactOpenHomeoGroup Lower := by
  refine compactOpen_of_two_layers (range ι) (oldEmbedding Ω).isClosed_range.isOpen_compl
    ?_ ?_ finite_old (fun K hk ↦ hk.diff (open_generalizations K)) (strip_group Ω)
  · intro e y
    constructor
    · rintro ⟨x, hx⟩
      exact ⟨x, e.injective ((fixed e x).trans hx)⟩
    · rintro ⟨x, rfl⟩
      exact maps_old e x
  · rintro e _ ⟨x, rfl⟩
    exact Eventually.of_forall fun g ↦ (fixed g x).trans (fixed e x).symm

end TopologyByExample.SharedInterval.Lower
