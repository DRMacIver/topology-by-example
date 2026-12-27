/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalCompact
public import TopologyByExample.Spaces.UltrafilterIntervalSequences
import Mathlib.Analysis.Convex.PathConnected

/-!
# Regions of the line with ultrafilter endpoints

For an open subset of the real line, include the ultrafilter points at
each end approached through a whole interval. The resulting space is
open and inherits a compact open basis and unique sequential limits.
Each nonempty region still admits nonconstant paths on its ordinary line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space

/-- Include the fibre on a given side if the set contains an open interval
approaching its coordinate from that side. -/
def fill (U : Set ℝ) : Set Space := { y | match y with
  | line x => x ∈ U
  | tip x true _ => ∃ b > x, Ioo x b ⊆ U
  | tip x false _ => ∃ a < x, Ioo a x ⊆ U }

variable {U V : Set ℝ} {a b x : ℝ} {y : Space} {p : StoneCechRemainder}

@[simp] theorem line_mem_fill : line x ∈ fill U ↔ x ∈ U := Iff.rfl

/-- Enlarging the trace enlarges the region. -/
theorem fill_mono (h : U ⊆ V) : fill U ⊆ fill V := by
  rintro (x | ⟨x, _ | _, p⟩) hx
  · exact h hx
  · obtain ⟨a, ha, hs⟩ := hx
    exact ⟨a, ha, hs.trans h⟩
  obtain ⟨b, hb, hs⟩ := hx
  exact ⟨b, hb, hs.trans h⟩

/-- Filling an open interval gives exactly the compact segment at its two ends. -/
theorem fill_Ioo (hab : a < b) : fill (Ioo a b) = segment a b := by
  ext y
  cases y with
  | line x => exact line_mem_segment.symm
  | tip x s p =>
    rw [tip_mem_segment]
    cases s
    · constructor
      · rintro ⟨c, hc, hs⟩
        obtain ⟨ha, hb⟩ := (Ioo_subset_Ioo_iff hc).mp hs
        rcases hb.eq_or_lt with rfl | h
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        exact Or.inl ⟨ha.trans_lt hc, h⟩
      rintro (⟨ha, hb⟩ | ⟨_, h⟩ | ⟨rfl, _⟩)
      · exact ⟨a, ha, Ioo_subset_Ioo_right hb.le⟩
      · cases h
      exact ⟨a, hab, Subset.rfl⟩
    constructor
    · rintro ⟨c, hc, hs⟩
      obtain ⟨ha, hb⟩ := (Ioo_subset_Ioo_iff hc).mp hs
      rcases ha.eq_or_lt with rfl | h
      · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
      exact Or.inl ⟨h, hc.trans_le hb⟩
    rintro (⟨ha, hb⟩ | ⟨rfl, _⟩ | ⟨_, h⟩)
    · exact ⟨b, hb, Ioo_subset_Ioo_left ha.le⟩
    · exact ⟨b, hab, Subset.rfl⟩
    cases h

/-- Every point belongs to a segment with ordinary trace in the parameter. -/
theorem exists_segment (ho : IsOpen U) (hy : y ∈ fill U) :
    ∃ a b, a < b ∧ Ioo a b ⊆ U ∧ y ∈ segment a b := by
  cases y with
  | line x =>
    obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hy)
    exact ⟨a, b, h.1.trans h.2, hs, line_mem_segment.mpr h⟩
  | tip x s p =>
    cases s
    · obtain ⟨a, ha, hs⟩ := hy
      exact ⟨a, x, ha, hs, tip_mem_segment.mpr (.inr (.inr ⟨rfl, rfl⟩))⟩
    obtain ⟨b, hb, hs⟩ := hy
    exact ⟨x, b, hb, hs, tip_mem_segment.mpr (.inr (.inl ⟨rfl, rfl⟩))⟩

/-- All segments supported on the parameter are included in the region. -/
theorem segment_subset_fill (hab : a < b) (hs : Ioo a b ⊆ U) :
    segment a b ⊆ fill U := by rw [← fill_Ioo hab]; exact fill_mono hs

/-- An open trace gives an open region. -/
theorem isOpen_fill (ho : IsOpen U) : IsOpen (fill U) := by
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨a, b, h, hs, hm⟩ := exists_segment ho hy
  exact ⟨_, segment_subset_fill h hs, isOpen_segment h, hm⟩

/-- A nonempty open set of real coordinates. -/
structure Domain where
  /-- The ordinary trace. -/
  carrier : Set ℝ
  /-- The trace is open. -/
  isOpen : IsOpen carrier
  /-- The trace contains a point. -/
  nonempty : carrier.Nonempty

namespace Domain

variable (D : Domain)

/-- The subspace determined by the trace. -/
abbrev Region := ↥(fill D.carrier)

/-- Each region is prespectral. -/
theorem prespectralSpace : PrespectralSpace D.Region :=
  (isOpen_fill D.isOpen).isOpenEmbedding_subtypeVal.prespectralSpace

/-- Uniqueness of sequential limits is inherited by every region. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace D.Region where
  eq_of_tendsto ha hb := Subtype.ext (UniqueSequentialLimitsSpace.eq_of_tendsto
    ((continuous_subtypeVal.tendsto _).comp ha) ((continuous_subtypeVal.tendsto _).comp hb))

/-- A nonempty interval of the ordinary line lies in the region. -/
theorem contains_interval : ∃ a b, a < b ∧ Ioo a b ⊆ D.carrier := by
  obtain ⟨x, hx⟩ := D.nonempty
  obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (D.isOpen.mem_nhds hx)
  exact ⟨a, b, h.1.trans h.2, hs⟩

/-- Every region contains a nonconstant path. -/
theorem not_totallyPathDisconnectedSpace : ¬ TotallyPathDisconnectedSpace D.Region := by
  intro h
  obtain ⟨a, b, hab, hs⟩ := D.contains_interval
  obtain ⟨x, hax, hxb⟩ := exists_between hab
  obtain ⟨y, hxy, hyb⟩ := exists_between hxb
  have hp := (convex_Ioo a b).isPathConnected (nonempty_Ioo.mpr hab)
  have hj : JoinedIn (fill D.carrier) (line x) (line y) := by
    apply ((hp.joinedIn x ⟨hax, hxb⟩ y ⟨hax.trans hxy, hyb⟩).map
      embedding_line.continuous.continuousOn).mono
    rintro _ ⟨z, hz, rfl⟩
    exact hs hz
  exact hxy.ne (Space.line.inj (congrArg Subtype.val (h.eq_of_joined _ _ hj.joined_subtype)))

end Domain

end TopologyByExample.UltrafilterIntervals
