/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightAttachment
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Instances.RatLemmas

/-!
# A dispersion point for the right attachment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RightAttachment

variable {X : Type*} [TopologicalSpace X]

private theorem all_of_clopen {S : Set (RightAttachment X)} (hs : IsClopen S)
    (ht : tip ∈ S) : S = univ := by
  have shadow_mem (q : ℚ) : shadow q ∈ S := by
    by_contra h
    exact (hs.1.isOpen_compl.2 q h).1 ht
  refine eq_univ_of_forall ?_
  rintro (_ | q | ⟨q, x⟩)
  · exact ht
  · exact shadow_mem q
  by_contra h
  obtain ⟨r, hr, _, hall⟩ := (hs.2.2 q (shadow_mem q)).2
  have hopen : IsOpen {s : ℚ | plain (s, x) ∈ Sᶜ} :=
    hs.1.isOpen_compl.1.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨l, b, ⟨hl, hb⟩, hsub⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp (hopen.mem_nhds (show q ∈ _ from h))
  obtain ⟨t, hqt, htb⟩ := exists_between (lt_min hr hb)
  exact hsub (show t ∈ Ioo l b from ⟨hl.trans hqt, (lt_min_iff.mp htb).2⟩)
    (hall (t, x) ⟨hqt, (lt_min_iff.mp htb).1⟩)

/-- Any clopen neighbourhood of the tip contains all shadows and hence all plain points. -/
theorem preconnected : PreconnectedSpace (RightAttachment X) := by
  refine preconnectedSpace_iff_clopen.mpr fun S hs ↦ ?_
  by_cases ht : tip ∈ S
  · exact .inr (all_of_clopen hs ht)
  have hc := all_of_clopen hs.compl ht
  exact .inl (eq_empty_of_forall_notMem fun z ↦ show z ∈ Sᶜ from hc.symm ▸ mem_univ z)

private def coord : RightAttachment X → ℚ
  | tip => 0
  | shadow q => q
  | plain z => z.1

private theorem coord_continuous :
    ContinuousOn (coord (X := X)) {tip}ᶜ := by
  refine continuousOn_iff'.mpr fun U hu ↦ ⟨insert tip (coord ⁻¹' U), ?_, ?_⟩
  · constructor
    · convert hu.preimage (continuous_fst (Y := X)) using 1
      ext z
      simp [coord]
    intro q hq
    have h : q ∈ U := by simpa [coord] using hq
    obtain ⟨l, b, ⟨hl, hb⟩, hsub⟩ :=
      mem_nhds_iff_exists_Ioo_subset.mp (hu.mem_nhds h)
    exact ⟨.inl rfl, b, hb, fun t ht ↦ .inr (hsub ⟨hl.trans_le ht.1, ht.2⟩),
      fun z hz ↦ .inr (hsub ⟨hl.trans hz.1, hz.2⟩)⟩
  ext z
  simp
  tauto

/-- A preconnected subset off the tip lies in one fibre, where the shadow is isolated. -/
theorem disconnected_compl [TotallyDisconnectedSpace X] :
    IsTotallyDisconnected ({tip}ᶜ : Set (RightAttachment X)) := by
  intro S hs hc
  have eq := (hc.image coord (coord_continuous.mono hs)).subsingleton
  by_cases h : S ⊆ range plain
  · exact (isOpenEmbedding_plain.isEmbedding.isTotallyDisconnected_range.mpr
      inferInstance) S h hc
  obtain ⟨z, hz, hout⟩ := not_subset.mp h
  cases z with
  | tip => exact (hs hz rfl).elim
  | plain p => exact (hout (mem_range_self p)).elim
  | shadow q =>
    have same {y} (hy : y ∈ S) : coord y = q :=
      eq (mem_image_of_mem coord hy) (mem_image_of_mem coord hz)
    obtain ⟨r, hr⟩ := exists_gt q
    have hq : shadow q ∈ wedge (X := X) q r := by simp [wedge, hr]
    have cover : S ⊆ wedge q r ∪ range plain := by
      rintro (_ | t | p) hy
      · exact (hs hy rfl).elim
      · have ht : t = q := same hy
        exact .inl (ht.symm ▸ hq)
      exact .inr (mem_range_self p)
    refine (subsingleton_singleton (a := shadow q)).anti ?_
    rintro (_ | t | p) hy
    · exact (hs hy rfl).elim
    · exact congrArg shadow (same hy)
    obtain ⟨_, hz', hw, z, rfl⟩ := hc _ _ (open_shadow q r hr)
      isOpenEmbedding_plain.isOpen_range cover ⟨_, hz, hq⟩ ⟨_, hy, mem_range_self p⟩
    have he : z.1 = q := same hz'
    simp [wedge, he] at hw

/-- The tip is a dispersion point whenever the original space is totally disconnected. -/
theorem dispersion [TotallyDisconnectedSpace X] : HasDispersionPoint (RightAttachment X) :=
  { toPreconnectedSpace := preconnected, exists_point := ⟨tip, disconnected_compl⟩ }

end TopologyByExample.RightAttachment
