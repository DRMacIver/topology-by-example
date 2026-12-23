/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle011
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Spaces.MisraPart03
import all TopologyByExample.Spaces.LeafBundle011

/-!
# Brian's stack: components, isolated points and regular open sets

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology MeasureTheory

namespace TopologyByExample.BrianStack

/-- The points of each level are uncountably many. -/
theorem not_countable_level (n : ℕ) : ¬ {x : ℝ | level x = n}.Countable := fun h ↦ by
  obtain ⟨U, hU, ho, hlt⟩ := {x : ℝ | level x = n}.exists_isOpen_lt_of_lt (μ := volume) 1
    (by rw [h.measure_zero]; exact zero_lt_one)
  refine absurd (meets ho.isClosed_compl (fun hc ↦ ?_) n) ?_
  · have h1 : volume (univ : Set ℝ) ≤ volume U + volume Uᶜ := by
      rw [← union_compl_self U]
      exact measure_union_le _ _
    rw [hc.measure_zero, add_zero, Real.volume_univ, top_le_iff] at h1
    exact (hlt.trans ENNReal.one_lt_top).ne h1
  · rintro ⟨x, hx, hn⟩
    exact hx (hU hn)

/-- Every open interval has points of every level. -/
theorem exists_level_mem_Ioo {a b : ℝ} (h : a < b) (n : ℕ) : ∃ c ∈ Ioo a b, level c = n := by
  obtain ⟨a', ha, hb⟩ := exists_between h
  obtain ⟨b', hab, hb'⟩ := exists_between hb
  obtain ⟨c, hc, hn⟩ := meets (isClosed_Icc (a := a') (b := b'))
    (Cardinal.Real.Icc_countable_iff.not.2 hab.not_ge) n
  exact ⟨c, ⟨ha.trans_le hc.1, hc.2.trans_lt hb'⟩, hn⟩

/-- The points of the lowest level are isolated. -/
theorem isOpen_singleton_of_level {x : Space} (hx : level x.val = 0) :
    IsOpen ({x} : Set Space) := by
  convert isOpen_basic x isOpen_univ (mem_univ _) using 1
  ext y
  simp [basic, hx]

/-- The stack does not satisfy the countable chain condition. -/
theorem not_countableChainCondition : ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  have : Uncountable {x : ℝ | level x = 0} := ⟨not_countable_level 0⟩
  exact not_countableChainCondition_of_uncountable_isolated
    (f := fun x : {x : ℝ | level x = 0} ↦ (⟨x.val⟩ : Space))
    (fun a b h ↦ Subtype.ext (congrArg Space.val h)) fun x ↦ isOpen_singleton_of_level x.property

/-- A cut at a point of the lowest level is open and closed. -/
theorem isClopen_lt {c : ℝ} (hc : level c = 0) : IsClopen {x : Space | x.val < c} := by
  refine ⟨isOpen_compl_iff.1 ?_, isOpen_Iio.preimage continuous_val⟩
  have h : {x : Space | x.val < c}ᶜ = {⟨c⟩} ∪ Space.val ⁻¹' Ioi c := by
    ext x
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt, singleton_union, mem_insert_iff, mem_preimage,
      mem_Ioi, le_iff_eq_or_lt]
    exact or_congr ⟨fun h ↦ val_injective h.symm, fun h ↦ (congrArg Space.val h).symm⟩ Iff.rfl
  rw [h]
  exact (isOpen_singleton_of_level hc).union (isOpen_Ioi.preimage continuous_val)

/-- The stack is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  rcases lt_or_gt_of_ne (val_injective.ne hxy) with h | h
  · obtain ⟨c, hc, hl⟩ := exists_level_mem_Ioo h 0
    exact ⟨_, isClopen_lt hl, hc.1, not_lt.2 hc.2.le⟩
  · obtain ⟨c, hc, hl⟩ := exists_level_mem_Ioo h 0
    exact ⟨_, (isClopen_lt hl).compl, not_lt.2 hc.2.le, fun h' ↦ h' hc.1⟩

/-- The stack is not semiregular. -/
theorem not_semiregularSpace : ¬ SemiregularSpace Space := fun h ↦ by
  obtain ⟨r, -, hr⟩ := exists_level_mem_Ioo (zero_lt_one' ℝ) 1
  let x : Space := ⟨r⟩
  obtain ⟨V, hV, hxV, hVs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ basic x univ from Or.inl rfl) (isOpen_basic x isOpen_univ (mem_univ _))
  have hVo : IsOpen V := by rw [← (hV : interior (closure V) = V)]; exact isOpen_interior
  obtain ⟨U, hU, hxU, hUV⟩ := hVo x hxV
  obtain ⟨b, hb, hbU⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hxU) (exists_gt _)
  obtain ⟨s, hs, hl⟩ := exists_level_mem_Ioo hb 1
  have hsU : s ∈ U := hbU ⟨hs.1.le, hs.2⟩
  have hsV : (⟨s⟩ : Space) ∈ V := by
    rw [← (hV : interior (closure V) = V)]
    refine mem_interior.2 ⟨basic ⟨s⟩ U, ?_, isOpen_basic _ hU hsU, Or.inl rfl⟩
    rintro z (rfl | ⟨hz, hlz⟩)
    · refine mem_closure_iff.2 fun O hO hsO ↦ ?_
      obtain ⟨W, hW, hsW, hWO⟩ := hO _ hsO
      obtain ⟨d, hd, hdW⟩ := exists_Ico_subset_of_mem_nhds ((hW.inter hU).mem_nhds ⟨hsW, hsU⟩)
        (exists_gt _)
      obtain ⟨t, ht, hlt⟩ := exists_level_mem_Ioo hd 0
      have htW := hdW ⟨ht.1.le, ht.2⟩
      refine ⟨⟨t⟩, hWO (.inr ⟨htW.1, ?_⟩), hUV (.inr ⟨htW.2, ?_⟩)⟩
      · exact (hlt.trans_lt zero_lt_one).trans_eq hl.symm
      · exact (hlt.trans_lt zero_lt_one).trans_eq hr.symm
    · exact subset_closure (hUV (.inr ⟨hz, (hlz.trans_eq hl).trans_eq hr.symm⟩))
  rcases hVs hsV with he | ⟨-, hlt⟩
  · exact hs.1.ne (congrArg Space.val he).symm
  · exact hlt.ne (hl.trans hr.symm)

end TopologyByExample.BrianStack
