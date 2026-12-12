/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.DoubleArrow

/-!
# Reflections of clopen segments in the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace DoubleArrow

open Prod.Lex

private def side (x : DoubleArrow) : Bool := (ofLex x.val).2

private theorem le_coordinates (x y : DoubleArrow) :
    x ≤ y ↔ (proj x).val < (proj y).val ∨
      ((proj x).val = (proj y).val ∧ side x ≤ side y) := by
  change toLex (proj x, side x) ≤ toLex (proj y, side y) ↔ _
  rw [toLex_le_toLex]
  simp only [Subtype.val_inj]
  rfl

private theorem flip_exists {c : unitInterval} (hc : 0 < c)
    (x : Iic (lower c hc)) : ∃ y : Iic (lower c hc),
    (proj y.val).val = c.val - (proj x.val).val ∧ side y.val = !side x.val := by
  obtain ⟨p, hp⟩ := x
  change p ≤ lower c hc at hp
  have hle := (monotone_proj hp)
  change (proj p).val ≤ c.val at hle
  let d : unitInterval := ⟨c.val - (proj p).val, sub_nonneg.mpr hle,
    (sub_le_self _ (proj p).property.1).trans c.property.2⟩
  have hd : d ≤ c := sub_le_self _ (proj p).property.1
  cases p using DoubleArrow.induction with
  | lower t ht =>
    have hd' : d < c := sub_lt_self _ (show 0 < t.val from ht)
    exact ⟨⟨upper d (hd'.trans_le unitInterval.le_one'), upper_le_lower.mpr hd'⟩, rfl, rfl⟩
  | upper t ht =>
    have hd' : 0 < d := sub_pos.mpr (show t.val < c.val from upper_le_lower.mp hp)
    exact ⟨⟨lower d hd', lower_le_lower.mpr hd⟩, rfl, rfl⟩

private theorem reflect {c : unitInterval} (hc : 0 < c) :
    ∃ e : Iic (lower c hc) ≃ₜ Iic (lower c hc),
    (∀ x, side (e x).val = !side x.val) ∧
    (e ⟨lower c hc, self_mem_Iic⟩).val = upper 0 zero_lt_one := by
  choose f hcoord hside using flip_exists hc
  have hinv : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply le_antisymm <;> rw [le_coordinates] <;> right <;>
      simp only [hcoord, hside, Bool.not_not, le_refl, and_true] <;> ring
  let e : Iic (lower c hc) ≃o (Iic (lower c hc))ᵒᵈ :=
    { toEquiv := hinv.toPerm.trans OrderDual.toDual
      map_rel_iff' := by
        intro x y
        change (f y).val ≤ (f x).val ↔ x.val ≤ y.val
        rw [le_coordinates, le_coordinates, hcoord, hcoord, hside, hside,
          sub_lt_sub_iff_left, sub_right_inj, eq_comm (a := (proj y.val).val)]
        cases side x.val <;> cases side y.val <;> simp }
  refine ⟨⟨hinv.toPerm, e.continuous, e.continuous⟩, hside, ?_⟩
  let x : Iic (lower c hc) := ⟨lower c hc, self_mem_Iic⟩
  change (f x).val = _
  have hz : (proj (f x).val).val = 0 := (hcoord x).trans (sub_self _)
  have hm : (f x).val ∈ proj ⁻¹' {0} := Subtype.ext hz
  rw [proj_preimage_zero] at hm
  exact hm

private theorem extend {s : Set DoubleArrow} (hs : IsClopen s) (e : s ≃ₜ s) :
    ∃ g : DoubleArrow ≃ₜ DoubleArrow, ∀ x : s, g x.val = (e x).val := by
  classical
  let F (e : s ≃ₜ s) (x : DoubleArrow) := if h : x ∈ s then (e ⟨x, h⟩).val else x
  have hinv (e : s ≃ₜ s) (x) : F e.symm (F e x) = x := by
    by_cases h : x ∈ s
    · simp only [F, dite_eq_left h, Subtype.coe_prop, ↓reduceDIte, Subtype.coe_eta,
        Homeomorph.symm_apply_apply]
    simp [F, h]
  have hc (e : s ≃ₜ s) : Continuous (F e) := by
    constructor
    intro U hu
    have he : F e ⁻¹' U =
        Subtype.val '' (e ⁻¹' (Subtype.val ⁻¹' U)) ∪ (sᶜ ∩ U) := by
      ext x
      by_cases h : x ∈ s
      · simp [F, h]
      simp [F, h]
    rw [he]
    exact (hs.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _
      ((hu.preimage continuous_subtypeVal).preimage e.continuous)).union (hs.compl.isOpen.inter hu)
  exact ⟨⟨⟨F e, F e.symm, hinv e, hinv e.symm⟩, hc _, hc _⟩, fun x ↦
    show F e x.val = _ by simp [F]⟩

private theorem move_lower {c : unitInterval} (hc : 0 < c) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e (lower c hc) = upper 0 zero_lt_one := by
  have hopen : IsOpen (Iic (lower c hc)) := by
    rcases unitInterval.le_one' (t := c) |>.lt_or_eq with h | h
    · have he : Iic (lower c hc) = Iio (upper c h) := by
        ext z
        exact ⟨fun hz ↦ (show z ≤ _ from hz).trans_lt (lower_covBy_upper).1,
          fun hz ↦ le_of_not_gt fun h' ↦ (lower_covBy_upper (hx := hc) (hx' := h)).2 h' hz⟩
      rw [he]; exact isOpen_Iio
    have he : Iic (lower c hc) = univ := by
      subst c
      exact eq_univ_of_forall fun z ↦ z.property.2
    rw [he]; exact isOpen_univ
  obtain ⟨e, _, he⟩ := reflect hc
  obtain ⟨g, hg⟩ := extend ⟨isClosed_Iic, hopen⟩ e
  exact ⟨g, (hg ⟨lower c hc, self_mem_Iic⟩).trans he⟩

private theorem move (x : DoubleArrow) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e x = upper 0 zero_lt_one := by
  cases x using DoubleArrow.induction with
  | lower x hx => exact move_lower hx
  | upper x hx =>
    obtain ⟨e, he, _⟩ := reflect (c := 1) zero_lt_one
    obtain ⟨g, hg⟩ := extend (s := Iic (lower 1 zero_lt_one))
      ⟨isClosed_Iic, by
        rw [show Iic (lower 1 zero_lt_one) = univ from eq_univ_of_forall fun z ↦ z.property.2]
        exact isOpen_univ⟩ e
    let p : Iic (lower 1 zero_lt_one) := ⟨upper x hx, upper_le_lower.mpr hx⟩
    have hh : side (g (upper x hx)) = false := (congrArg side (hg p)).trans (he p)
    have hex : ∀ z, side z = false →
        ∃ h : DoubleArrow ≃ₜ DoubleArrow, h z = upper 0 zero_lt_one := by
      intro z
      cases z using DoubleArrow.induction with
      | lower t ht => exact fun _ ↦ move_lower ht
      | upper t ht => exact fun h ↦ (Bool.noConfusion h)
    obtain ⟨k, hk⟩ := hex _ hh
    exact ⟨g.trans k, hk⟩

/-- Clopen initial segments can be reflected independently. -/
theorem homogeneous : HomogeneousSpace DoubleArrow := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := move x
  obtain ⟨d, hd⟩ := move y
  exact ⟨e.trans d.symm, d.symm_apply_eq.mpr (he.trans hd.symm)⟩

end DoubleArrow

end TopologyByExample
