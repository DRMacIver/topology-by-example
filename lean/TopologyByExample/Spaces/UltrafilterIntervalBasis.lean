/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervals
import Mathlib.Tactic.Linarith

/-!
# Neighbourhoods in the line with ultrafilter endpoints

The prescribed sets are open. The ordinary line and each added fibre
are embedded subspaces, and the projection to the line is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterIntervals

open Space StoneCechRemainder

variable {x a b : ℝ} {s : Bool} {p : StoneCechRemainder} {A : Set ℕ}

private theorem eventually_bands (hab : a < b) (h : tip x s p ∈ segment a b) :
    ∀ᶠ n in atTop, band x s n ⊆ segment a b := by
  rw [tip_mem_segment] at h
  cases s
  · have ha : a < x := by
      rcases h with h | ⟨_, h⟩ | ⟨rfl, _⟩
      · exact h.1
      · cases h
      exact hab
    have hb : x ≤ b := by rcases h with h | ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> first | exact h.2.le | linarith
    filter_upwards [radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr ha))] with n hn
    change radius n < x - a at hn
    exact segment_mono (show a ≤ x - radius n by linarith)
      ((sub_le_self x (radius_pos (n + 2)).le).trans hb) (lo_lt_hi x false n)
  have ha : a ≤ x := by rcases h with h | ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> first | exact h.1.le | linarith
  have hb : x < b := by
    rcases h with h | ⟨rfl, _⟩ | ⟨_, h⟩
    · exact h.2
    · exact hab
    cases h
  filter_upwards [radius_tendsto.eventually (gt_mem_nhds (sub_pos.mpr hb))] with n hn
  change radius n < b - x at hn
  exact segment_mono (ha.trans (le_add_of_nonneg_right (radius_pos (n + 2)).le))
    (show x + radius n ≤ b by linarith) (lo_lt_hi x true n)

/-- Basic ordinary neighbourhoods lie in the corresponding interval. -/
theorem ordinary_subset_segment (ha : a < x) (hb : x < b) :
    ordinary x a b ⊆ segment a b := by
  rintro y (rfl | h)
  · exact line_mem_segment.mpr ⟨ha, hb⟩
  exact h.1

/-- An interval with its two inward endpoint fibres is open. -/
theorem isOpen_segment (hab : a < b) : IsOpen (segment a b) := by
  constructor
  · intro x h
    obtain ⟨ha, hb⟩ := line_mem_segment.mp h
    exact ⟨_, ha, _, hb, ordinary_subset_segment ha hb⟩
  intro x s p h
  obtain ⟨k, hk⟩ := eventually_atTop.mp (eventually_bands hab h)
  have hp : Ici k ∈ p.val := by
    rw [← compl_Iio]
    exact p.val.compl_mem_iff_notMem.mpr (notMem_of_finite p (finite_Iio _))
  refine ⟨Ici k, hp, union_subset ?_ (iUnion₂_subset fun n hn ↦ hk n hn)⟩
  rintro _ ⟨q, _, rfl⟩
  exact tip_mem_segment.mpr (tip_mem_segment.mp h)

/-- The projection is continuous. -/
theorem continuous_coord : Continuous coord := by
  apply continuous_iff_continuousAt.mpr
  intro y
  apply tendsto_nhds.mpr
  intro U ho hy
  obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hy)
  obtain ⟨c, hac, hc⟩ := exists_between ha
  obtain ⟨d, hd, hdb⟩ := exists_between hb
  have hy' : y ∈ segment c d := Or.inl ⟨hc, hd⟩
  filter_upwards [(isOpen_segment (hc.trans hd)).mem_nhds hy'] with z hz
  obtain ⟨hl, hr⟩ := coord_mem (hc.trans hd) hz
  exact hs ⟨hac.trans_le hl, hr.trans_lt hdb⟩

/-- A real point has an open neighbourhood excluding its two added fibres. -/
theorem isOpen_ordinary (ha : a < x) (hb : x < b) : IsOpen (ordinary x a b) := by
  let U := segment a b ∩ coord ⁻¹' ({x} : Set ℝ)ᶜ
  have ho : IsOpen U := (isOpen_segment (ha.trans hb)).inter
    (isClosed_singleton.isOpen_compl.preimage continuous_coord)
  have hs : U ⊆ ordinary x a b := fun _ h ↦ Or.inr h
  constructor
  · intro z hz
    rcases hz with h | h
    · cases h
      exact ⟨_, ha, _, hb, Subset.rfl⟩
    obtain ⟨c, hc, d, hd, he⟩ := ordinary_subset ho (show line z ∈ U from h)
    exact ⟨c, hc, d, hd, he.trans hs⟩
  intro z s p hz
  rcases hz with h | h
  · cases h
  obtain ⟨A, hA, he⟩ := patch_subset ho (show tip z s p ∈ U from h)
  exact ⟨A, hA, he.trans hs⟩

/-- The patches at ultrafilter points are open. -/
theorem isOpen_patch (x : ℝ) (s : Bool) (A : Set ℕ) : IsOpen (patch x s A) := by
  let U := ⋃ n ∈ A, band x s n
  have ho : IsOpen U := isOpen_biUnion fun n _ ↦ isOpen_segment (lo_lt_hi x s n)
  have hs : U ⊆ patch x s A := subset_union_right
  constructor
  · rintro z (⟨_, _, h⟩ | hz)
    · cases h
    obtain ⟨c, hc, d, hd, he⟩ := ordinary_subset ho hz
    exact ⟨c, hc, d, hd, he.trans hs⟩
  rintro z t q (⟨p, hp, h⟩ | hz)
  · cases h
    exact ⟨A, hp, Subset.rfl⟩
  obtain ⟨B, hB, he⟩ := patch_subset ho hz
  exact ⟨B, hB, he.trans hs⟩

/-- The ordinary line embeds with its usual topology. -/
theorem embedding_line : IsEmbedding line := by
  have hc : Continuous line := by
    apply continuous_def.mpr
    intro U ho
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨a, ha, b, hb, hs⟩ := ordinary_subset ho hx
    filter_upwards [Ioo_mem_nhds ha hb] with z hz
    apply hs
    by_cases h : z = x
    · exact Or.inl (congrArg line h)
    exact Or.inr ⟨line_mem_segment.mpr hz, h⟩
  exact IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_coord hc

/-- Each fibre carries the usual topology of the Stone–Čech remainder. -/
theorem embedding_tip (x : ℝ) (s : Bool) : IsEmbedding (tip x s) := by
  have hc : Continuous (tip x s) := by
    apply continuous_def.mpr
    intro U ho
    refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    obtain ⟨A, hA, hs⟩ := patch_subset ho hp
    filter_upwards [(isClopen_basicSet A).isOpen.mem_nhds (show p ∈ basicSet A from hA)] with q hq
    exact hs (tip_mem_patch.mpr hq)
  refine ⟨isInducing_iff_nhds.mpr fun p ↦ le_antisymm
    (tendsto_iff_comap.mp (hc.tendsto p)) ?_, fun _ _ h ↦ (Space.tip.inj h).2.2⟩
  intro U hu
  obtain ⟨_, ⟨A, rfl⟩, hp, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hu
  exact mem_comap.mpr ⟨_, (isOpen_patch x s A).mem_nhds (tip_mem_patch.mpr hp),
    fun _ h ↦ hs (tip_mem_patch.mp h)⟩

end TopologyByExample.UltrafilterIntervals
