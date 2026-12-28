/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Operators.WedgeCuts

/-!
# Two Khalimsky ordinal rays joined at zero

Joining the least points makes every point a cut point. The space is
ω-bounded, yet all its compact subsets are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Order

namespace TopologyByExample.KhalimskyLongLine

open KhalimskyOmegaOneOpen
open KhalimskyOmegaOne (isOdd oddAbove le_oddAbove isOdd_oddAbove evenAbove
  le_evenAbove not_isOdd_evenAbove isOdd_succ_iff)

/-- The initial vertex of the ray. -/
def origin : KhalimskyOmegaOneOpen := ofOrd ⊥

/-- Two copies of the ray with their initial vertices identified. -/
abbrev Space := WedgeAt KhalimskyOmegaOneOpen KhalimskyOmegaOneOpen origin origin

private theorem mem_seg {α β : OmegaOne} :
    ofOrd β ∈ segOpen α ↔ β ≤ α := by
  rw [segOpen_eq_image, ofOrd_injective.mem_set_image]
  rfl

private theorem origin_closed : IsClosed ({origin} : Set KhalimskyOmegaOneOpen) := by
  rw [show ({origin} : Set KhalimskyOmegaOneOpen) = segOpen ⊥ by
    rw [segOpen_eq_image, Iic_bot, image_singleton]; rfl]
  exact isClosed_segOpen KhalimskyOmegaOne.not_isOdd_bot

private theorem left {α β : OmegaOne} (h : β < α) :
    ofOrd β ∈ interior (segOpen α) := by
  have hle : oddAbove β ≤ α := by
    unfold KhalimskyOmegaOne.oddAbove
    split
    · exact h.le
    · exact succ_le_of_lt h
  apply interior_maximal _ (isOpen_segOpen (isOdd_oddAbove β)) (mem_seg.mpr (le_oddAbove β))
  rw [segOpen_eq_image, segOpen_eq_image]
  exact image_mono (Iic_subset_Iic.mpr hle)

private theorem right {α β : OmegaOne} (h : α < β) :
    ofOrd β ∈ interior (ofOrd '' Iio α)ᶜ := by
  obtain ⟨γ, he, hga, hag⟩ : ∃ γ : OmegaOne, ¬isOdd γ ∧ γ ≤ α ∧ α ≤ succ γ := by
    by_cases ha : isOdd α
    · rcases KhalimskyOmegaOne.ord_cases α with rfl | ⟨γ, rfl⟩ | hlim
      · exact (KhalimskyOmegaOne.not_isOdd_bot ha).elim
      · exact ⟨γ, (isOdd_succ_iff γ).mp ha, le_succ _, le_rfl⟩
      · exact (KhalimskyOmegaOne.not_isOdd_of_isSuccLimit hlim ha).elim
    exact ⟨α, ha, le_rfl, le_succ _⟩
  apply interior_maximal _ (isClosed_segOpen he).isOpen_compl
    (show ofOrd β ∉ segOpen γ from fun hm ↦ (hga.trans_lt h).not_ge (mem_seg.mp hm))
  rw [compl_subset_compl, segOpen_eq_image]
  exact image_mono fun _ hδ ↦ le_of_lt_succ ((mem_Iio.mp hδ).trans_le hag)

/-- Every noninitial point of the ordinal ray is a cut point. -/
theorem ray_cut (x : KhalimskyOmegaOneOpen) (hx : x ≠ origin) :
    ¬IsPreconnected ({x}ᶜ : Set KhalimskyOmegaOneOpen) := by
  obtain ⟨α, rfl⟩ := exists_eq_ofOrd x
  have h : ⊥ < α := bot_lt_iff_ne_bot.mpr fun e ↦ hx (congrArg ofOrd e)
  intro hp
  obtain ⟨z, hz, hl, hr⟩ := hp (interior (segOpen α)) (interior (ofOrd '' Iio α)ᶜ)
    isOpen_interior isOpen_interior (by
      intro y hy
      obtain ⟨β, rfl⟩ := exists_eq_ofOrd y
      exact (lt_or_gt_of_ne (show β ≠ α from fun e ↦ hy (congrArg ofOrd e))).imp left right)
    ⟨_, (show ofOrd ⊥ ≠ ofOrd α from Ne.symm hx), left h⟩
    ⟨_, ofOrd_injective.ne (lt_succ α).ne', right (lt_succ α)⟩
  obtain ⟨β, rfl⟩ := exists_eq_ofOrd z
  have hle := mem_seg.mp (interior_subset hl)
  exact interior_subset hr ⟨β, hle.lt_of_ne (fun e ↦ hz (congrArg ofOrd e)), rfl⟩

/-- The missing cut at zero is supplied by gluing two copies. -/
theorem cut : CutPointSpace Space := by
  have := KhalimskyOmegaOneOpen.preconnectedSpace
  exact WedgeAt.cutPointSpace origin_closed origin_closed ray_cut ray_cut

/-- A countable set lies inside a compact closed initial segment. -/
theorem ray_bounded (s : Set KhalimskyOmegaOneOpen) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hs.preimage ofOrd_injective)
  refine (isCompact_segOpen (evenAbove α)).of_isClosed_subset isClosed_closure
    (closure_minimal ?_ (isClosed_segOpen (not_isOdd_evenAbove α)))
  intro x hx
  obtain ⟨β, rfl⟩ := exists_eq_ofOrd x
  exact mem_seg.mpr ((hα (show β ∈ ofOrd ⁻¹' s from hx)).trans (le_evenAbove α))

/-- Open initial segments witness that all compact subsets of the ray are countable. -/
theorem ray_compact : CompactSetsCountable KhalimskyOmegaOneOpen := by
  intro K hk
  let U := fun α ↦ segOpen (oddAbove α)
  have hU : K ⊆ ⋃ α, U α := by
    intro x _
    obtain ⟨α, rfl⟩ := exists_eq_ofOrd x
    exact mem_iUnion.mpr ⟨α, mem_seg.mpr (le_oddAbove α)⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U (fun α ↦ isOpen_segOpen (isOdd_oddAbove α)) hU
  have hct (α : OmegaOne) : (U α).Countable := by
    rw [show U α = ofOrd '' Iic (oddAbove α) from segOpen_eq_image _]
    exact (OmegaOne.countable_Iic _).image ofOrd
  exact (s.finite_toSet.countable.biUnion fun α _ ↦ hct α).mono hs

private def cover : Factors.ClosedCover KhalimskyOmegaOneOpen KhalimskyOmegaOneOpen Space where
  f := WedgeAt.inl
  g := WedgeAt.inr
  left := WedgeAt.isClosedEmbedding_inl origin_closed
  right := WedgeAt.isClosedEmbedding_inr origin_closed
  cover := WedgeAt.range_inl_union_range_inr

/-- Countable sets have compact closure in the double ray. -/
theorem bounded : ∀ s : Set Space, s.Countable → IsCompact (closure s) :=
  cover.omega_iff.mpr ⟨ray_bounded, ray_bounded⟩

/-- Both compact traces on the two rays are countable. -/
theorem compact_countable : CompactSetsCountable Space :=
  cover.compactSetsCountable_iff.mpr ⟨ray_compact, ray_compact⟩

/-- The double ray is scattered. -/
theorem scattered : ScatteredSpace Space :=
  (WedgeAt.scatteredSpace_iff origin_closed origin_closed).mpr
    ⟨KhalimskyOmegaOneOpen.scatteredSpace, KhalimskyOmegaOneOpen.scatteredSpace⟩

/-- Every continuous real-valued function on the double ray is constant. -/
theorem stronglyConnected : StronglyConnectedSpace Space :=
  WedgeAt.stronglyConnectedSpace_iff.mpr
    ⟨KhalimskyOmegaOneOpen.stronglyConnectedSpace, KhalimskyOmegaOneOpen.stronglyConnectedSpace⟩

end TopologyByExample.KhalimskyLongLine
