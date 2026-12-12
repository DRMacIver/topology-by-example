/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Spaces.LongCircle
public import Mathlib.Order.Sum.Order

/-!
# Cutting the long circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint Sum.Lex

private theorem compact_order {X Y : Type} [t : TopologicalSpace X] [CompactSpace X]
    [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y] (f : X → Y)
    (hf : Continuous f) (hi : Function.Injective f) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let g : ULift.{0} X → Y := f ∘ ULift.down
  let := LinearOrder.lift' g (hi.comp ULift.down_injective)
  let : TopologicalSpace (ULift.{0} X) := Preorder.topology _
  have : OrderTopology (ULift.{0} X) := ⟨rfl⟩
  let e : X ≃ ULift.{0} X := Equiv.ulift.symm
  have hc : Continuous e := OrderTopology.continuous_iff.mpr fun a ↦
    (OrderTopology.continuous_iff.mp hf) (g a)
  let h := e.toHomeomorphOfContinuousOpen hc
    (hc.isClosedEmbedding e.injective |>.isEmbedding.isOpenMap_of_surjective e.surjective)
  exact (Homeomorph.linearlyOrderable_iff h).mpr ⟨inferInstance, inferInstance⟩

private abbrev L := OpenLongRay
private abbrev Y := WithTop L ⊕ₗ L

private def cut (a : L) : OnePoint L → Y :=
  OnePoint.rec (toLex (.inl ⊤)) fun x ↦
    if x < a then toLex (.inr x) else toLex (.inl ↑x)

private theorem inj (a : L) : Function.Injective (cut a) := by
  intro x y
  cases x <;> cases y <;> simp only [cut, OnePoint.rec]
  all_goals try split_ifs
  all_goals simp

private instance : TopologicalSpace Y := Preorder.topology Y
private instance : OrderTopology Y := ⟨rfl⟩

private theorem ordinary (a x : L) (h : x ≠ a) : ContinuousAt (cut a) ↑x := by
  rw [OnePoint.continuousAt_coe]
  rcases h.lt_or_gt with h | h
  · have hc : Continuous (fun y : L ↦ (toLex (.inr y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · simp [preimage]
      · simpa [preimage, Iio, Ioi] using
          And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
    apply hc.continuousAt.congr
    filter_upwards [Iio_mem_nhds h] with y hy
    exact (ite_eq_left (show y < a from hy)).symm
  · have hc : Continuous (fun y : L ↦ (toLex (.inl ↑y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · induction b using WithTop.recTopCoe with
        | top => simp [preimage]
        | coe b =>
          simpa [preimage, Iio, Ioi] using
            And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
      · simp [preimage]
    apply hc.continuousAt.congr
    filter_upwards [Ioi_mem_nhds h] with y hy
    exact (ite_eq_right (show a < y from hy).not_gt).symm

private theorem endpoint (a : L) : ContinuousAt (cut a) ∞ := by
  change Tendsto (cut a) (𝓝 ∞) (𝓝 (toLex (.inl ⊤) : Y))
  rw [tendsto_order]
  constructor
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    swap
    · exact (not_inr_lt_inl hz).elim
    obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp (inl_lt_inl_iff.mp hz).ne
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (a, b)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · simp [cut, OnePoint.rec, h]
      · have h' : b < x := lt_of_not_ge fun he ↦ hx ⟨not_lt.mp h, he⟩
        simp [cut, OnePoint.rec, h, h']
    · exact hz
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    · exact (not_top_lt (inl_lt_inl_iff.mp hz)).elim
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, a)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · have h' : x < b := lt_of_not_ge fun he ↦ hx ⟨he, h.le⟩
        simp [cut, OnePoint.rec, h, h']
      · simp [cut, OnePoint.rec, h]
    · exact hz

/-- Remove an open interval from the long circle and put the upper tail
before the lower one, with infinity between them. -/
theorem circle : LocallyOrderableSpace (OnePoint OpenLongRay) := by
  constructor
  intro x
  cases x with
  | coe x =>
    have : LocallyOrderableSpace L := LocallyOrderableSpace.of_orderable
      ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image OnePoint.isOpenEmbedding_coe x
  | infty =>
    let a := OpenLongRay.r 0
    obtain ⟨b, hb⟩ := exists_lt a
    obtain ⟨c, hc⟩ := exists_gt a
    let S := (OnePoint.some '' Ioo b c)ᶜ
    have : CompactSpace S := isCompact_iff_compactSpace.mp
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo).isClosed_compl.isCompact
    refine ⟨S, mem_of_superset
      (LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, c)) trivial) ?_,
      compact_order (cut a ∘ Subtype.val) ?_ ((inj _).comp Subtype.val_injective)⟩
    · rintro _ (⟨y, hy, rfl⟩ | rfl) ⟨z, hz, he⟩
      · obtain rfl := OnePoint.coe_injective he
        exact hy ⟨hz.1.le, hz.2.le⟩
      · cases he
    · apply continuous_iff_continuousAt.mpr
      rintro ⟨x, hx⟩
      refine ContinuousAt.comp ?_ continuous_subtypeVal.continuousAt
      cases x with
      | infty => exact endpoint a
      | coe x => exact ordinary a x (fun h ↦ hx ⟨a, ⟨hb, hc⟩, by rw [h]⟩)

end TopologyByExample.LocalMore
