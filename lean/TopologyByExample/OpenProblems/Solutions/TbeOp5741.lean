/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RudinPart01

/-!
# TBE-OP-5741: Rudin's Dowker space is not rigid

In coordinate `1` (which ranges over `[0, ω₂]`), the half-open intervals `(0, ω₁]` and
`(ω₁, ω₁ + ω₁]` are disjoint clopen order-isomorphic pieces via `α ↦ ω₁ + α`. Swapping these two
intervals in coordinate `1` while fixing all values `> ω₁ + ω₁` and all other coordinates `n ≠ 1`
preserves the cofinality of every positive ordinal (hence preserves membership in
`RudinDowker.Space`) and defines a continuous involution on the box topology. It moves
`RudinDowker.constantOmegaOne` (whose coordinate `1` is `ω₁`, sent to `ω₁ + ω₁`), so
`RudinDowker.Space` is not rigid. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5741

open TopologyByExample TopologyByExample.OpenProblems Set Topology
open scoped Cardinal Ordinal
open RudinDowker

private theorem omega1_add_omega1_lt_omega2 : ω₁ + ω₁ < Ordinal.omega ((1 : ℕ) + 1) := by
  have h2 : Ordinal.omega ((1 : ℕ) + 1) = (Cardinal.aleph ((1 : ℕ) + 1)).ord :=
    (Cardinal.ord_aleph ((1 : ℕ) + 1)).symm
  rw [h2, Cardinal.lt_ord]
  have h1 : (ω₁ + ω₁).card = ℵ₁ + ℵ₁ := by
    rw [Ordinal.card_add, Ordinal.card_omega]
  rw [h1, Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)]
  exact Cardinal.aleph.strictMono (by norm_num)

private theorem omega1_lt_omega2 : ω₁ < Ordinal.omega ((1 : ℕ) + 1) :=
  Ordinal.omega_lt_omega.2 (by norm_num)

private theorem omega1_pos : (0 : Ordinal.{0}) < ω₁ := Ordinal.omega_pos 1

private theorem lt_add_of_pos {a b : Ordinal.{0}} (hb : 0 < b) : a < a + b := by
  simpa using (add_lt_add_iff_left a).2 hb

private theorem sub_pos_of_lt {a b : Ordinal.{0}} (h : a < b) : 0 < b - a := by
  rw [pos_iff_ne_zero]
  intro heq
  exact h.not_ge (Ordinal.sub_eq_zero_iff_le.1 heq)

private noncomputable def swapOrd (α : Ordinal.{0}) : Ordinal.{0} :=
  if α = 0 then 0
  else if α ≤ ω₁ then ω₁ + α
  else if α ≤ ω₁ + ω₁ then α - ω₁
  else α

private theorem swapOrd_le_omega2 {α : Ordinal.{0}} (hα : α ≤ Ordinal.omega ((1 : ℕ) + 1)) :
    swapOrd α ≤ Ordinal.omega ((1 : ℕ) + 1) := by
  unfold swapOrd
  split_ifs with h0 h1 h2
  · exact bot_le
  · exact ((add_le_add_right h1 ω₁).trans omega1_add_omega1_lt_omega2.le)
  · exact (Ordinal.sub_le_self α ω₁).trans hα
  · exact hα

private theorem swapOrd_invol (α : Ordinal.{0}) : swapOrd (swapOrd α) = α := by
  by_cases h0 : α = 0
  · subst h0; simp [swapOrd]
  · by_cases h1 : α ≤ ω₁
    · have h1a : swapOrd α = ω₁ + α := by simp [swapOrd, h0, h1]
      rw [h1a]
      have hpos : 0 < α := pos_iff_ne_zero.2 h0
      have hne0 : ω₁ + α ≠ 0 := (omega1_pos.trans (lt_add_of_pos hpos)).ne'
      have hgt1 : ¬ ω₁ + α ≤ ω₁ := not_le.2 (lt_add_of_pos hpos)
      have hle2 : ω₁ + α ≤ ω₁ + ω₁ := add_le_add_right h1 ω₁
      simp [swapOrd, hne0, hgt1, hle2]
    · by_cases h2 : α ≤ ω₁ + ω₁
      · have h2a : swapOrd α = α - ω₁ := by simp [swapOrd, h0, h1, h2]
        rw [h2a]
        have hgt1 : ω₁ < α := lt_of_not_ge h1
        have hsub_pos : 0 < α - ω₁ := sub_pos_of_lt hgt1
        have hsub_le : α - ω₁ ≤ ω₁ := by
          have : ω₁ + (α - ω₁) ≤ ω₁ + ω₁ := by
            rwa [Ordinal.add_sub_cancel_of_le hgt1.le]
          exact (add_le_add_iff_left ω₁).1 this
        simp [swapOrd, hsub_pos.ne', hsub_le, Ordinal.add_sub_cancel_of_le hgt1.le]
      · have h3a : swapOrd α = α := by simp [swapOrd, h0, h1, h2]
        rw [h3a, h3a]

private theorem swapOrd_cof (α : Ordinal.{0}) : (swapOrd α).cof = α.cof := by
  by_cases h0 : α = 0
  · subst h0; simp [swapOrd]
  · by_cases h1 : α ≤ ω₁
    · have h1a : swapOrd α = ω₁ + α := by simp [swapOrd, h0, h1]
      rw [h1a]
      exact Ordinal.cof_add ω₁ h0
    · by_cases h2 : α ≤ ω₁ + ω₁
      · have h2a : swapOrd α = α - ω₁ := by simp [swapOrd, h0, h1, h2]
        rw [h2a]
        have hgt1 : ω₁ < α := lt_of_not_ge h1
        have hsub_ne : α - ω₁ ≠ 0 := (sub_pos_of_lt hgt1).ne'
        have hadd : (ω₁ + (α - ω₁)).cof = (α - ω₁).cof := Ordinal.cof_add ω₁ hsub_ne
        rw [Ordinal.add_sub_cancel_of_le hgt1.le] at hadd
        exact hadd.symm
      · simp [swapOrd, h0, h1, h2]

private noncomputable def swapCoord1 (a : Coordinate 1) : Coordinate 1 :=
  coordinate 1 (swapOrd (ordinal a)) (swapOrd_le_omega2 (ordinal_le a))

private theorem ordinal_swapCoord1 (a : Coordinate 1) :
    ordinal (swapCoord1 a) = swapOrd (ordinal a) :=
  ordinal_coordinate 1 _ _

private theorem swapCoord1_invol (a : Coordinate 1) : swapCoord1 (swapCoord1 a) = a := by
  apply ordinal_injective
  rw [ordinal_swapCoord1, ordinal_swapCoord1, swapOrd_invol]

private noncomputable def swapSpaceFun (x : RudinDowker.Space) : RudinDowker.Space where
  coord n := if h : n = 1 then h ▸ swapCoord1 (h ▸ x.coord n) else x.coord n
  cofinalities := by
    obtain ⟨i, hi⟩ := x.cofinalities
    refine ⟨i, fun n ↦ ?_⟩
    by_cases hn : n = 1
    · subst hn
      simpa only [↓reduceDIte, ordinal_swapCoord1, swapOrd_cof] using hi 1
    · simpa only [hn, ↓reduceDIte] using hi n

private theorem swapSpaceFun_coord_one (x : RudinDowker.Space) :
    (swapSpaceFun x).coord 1 = swapCoord1 (x.coord 1) := by
  simp [swapSpaceFun]

private theorem swapSpaceFun_coord_ne {x : RudinDowker.Space} {n : ℕ} (hn : n ≠ 1) :
    (swapSpaceFun x).coord n = x.coord n := by
  simp [swapSpaceFun, hn]

private theorem swapSpaceFun_invol (x : RudinDowker.Space) :
    swapSpaceFun (swapSpaceFun x) = x := by
  ext n
  by_cases hn : n = 1
  · subst hn
    rw [swapSpaceFun_coord_one, swapSpaceFun_coord_one, swapCoord1_invol]
  · rw [swapSpaceFun_coord_ne hn, swapSpaceFun_coord_ne hn]

private noncomputable def cTwoOmega1 : Coordinate 1 :=
  coordinate 1 (ω₁ + ω₁) omega1_add_omega1_lt_omega2.le

private theorem continuous_swapSpaceFun : Continuous swapSpaceFun := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt, tendsto_nhds]
  intro U hUo hfxU
  obtain ⟨lower, hfx_box, hbox_sub⟩ := exists_box_self_subset hUo hfxU
  have h1 : ∃ l1 : Coordinate 1, l1 < x.coord 1 ∧
      ∀ a : Coordinate 1, l1 < a → a ≤ x.coord 1 →
        lower 1 < swapCoord1 a ∧ swapCoord1 a ≤ swapCoord1 (x.coord 1) := by
    have hlo : lower 1 < swapCoord1 (x.coord 1) := by
      simpa [swapSpaceFun_coord_one] using (hfx_box 1).1
    have hxpos : (0 : Ordinal.{0}) < ordinal (x.coord 1) := by
      have := zero_lt_coord x 1
      rw [← ordinal_lt_ordinal, zero, ordinal_coordinate] at this
      exact this
    by_cases hle1 : ordinal (x.coord 1) ≤ ω₁
    · have hfx1 : ordinal (swapCoord1 (x.coord 1)) = ω₁ + ordinal (x.coord 1) := by
        rw [ordinal_swapCoord1]
        simp [swapOrd, hxpos.ne', hle1]
      have hl_lt : ordinal (lower 1) < ω₁ + ordinal (x.coord 1) :=
        hfx1 ▸ ordinal_lt_ordinal.2 hlo
      let l1_ord : Ordinal.{0} := if ordinal (lower 1) ≤ ω₁ then 0 else ordinal (lower 1) - ω₁
      have hl1_lt : l1_ord < ordinal (x.coord 1) := by
        dsimp only [l1_ord]
        split_ifs with h
        · exact hxpos
        · have hgt : ω₁ < ordinal (lower 1) := lt_of_not_ge h
          have : ω₁ + (ordinal (lower 1) - ω₁) < ω₁ + ordinal (x.coord 1) := by
            rwa [Ordinal.add_sub_cancel_of_le hgt.le]
          exact (add_lt_add_iff_left ω₁).1 this
      let l1 : Coordinate 1 := coordinate 1 l1_ord (hl1_lt.le.trans (ordinal_le _))
      refine ⟨l1, ordinal_lt_ordinal.1 (by simpa [l1] using hl1_lt), fun a hla hax ↦ ?_⟩
      have ha_pos : (0 : Ordinal.{0}) < ordinal a :=
        (zero_le (a := l1_ord)).trans_lt (by simpa [l1] using ordinal_lt_ordinal.2 hla)
      have ha_le1 : ordinal a ≤ ω₁ := (ordinal_le_ordinal.2 hax).trans hle1
      have hsw : ordinal (swapCoord1 a) = ω₁ + ordinal a := by
        rw [ordinal_swapCoord1]
        simp [swapOrd, ha_pos.ne', ha_le1]
      constructor
      · rw [← ordinal_lt_ordinal, hsw]
        by_cases h : ordinal (lower 1) ≤ ω₁
        · exact h.trans_lt (lt_add_of_pos ha_pos)
        · have hgt : ω₁ < ordinal (lower 1) := lt_of_not_ge h
          have h1' : ordinal (lower 1) - ω₁ < ordinal a := by
            simpa [l1, l1_ord, h] using ordinal_lt_ordinal.2 hla
          rw [← Ordinal.add_sub_cancel_of_le hgt.le]
          exact (add_lt_add_iff_left ω₁).2 h1'
      · rw [← ordinal_le_ordinal, hsw, hfx1]
        exact add_le_add_right (ordinal_le_ordinal.2 hax) ω₁
    · by_cases hle2 : ordinal (x.coord 1) ≤ ω₁ + ω₁
      · have hgt1 : ω₁ < ordinal (x.coord 1) := lt_of_not_ge hle1
        have hfx1 : ordinal (swapCoord1 (x.coord 1)) = ordinal (x.coord 1) - ω₁ := by
          rw [ordinal_swapCoord1]
          simp [swapOrd, hxpos.ne', hle1, hle2]
        have hl_lt : ordinal (lower 1) < ordinal (x.coord 1) - ω₁ :=
          hfx1 ▸ ordinal_lt_ordinal.2 hlo
        let l1_ord : Ordinal.{0} := ω₁ + ordinal (lower 1)
        have hl1_lt : l1_ord < ordinal (x.coord 1) := by
          calc ω₁ + ordinal (lower 1) < ω₁ + (ordinal (x.coord 1) - ω₁) :=
              (add_lt_add_iff_left ω₁).2 hl_lt
            _ = ordinal (x.coord 1) := Ordinal.add_sub_cancel_of_le hgt1.le
        let l1 : Coordinate 1 := coordinate 1 l1_ord (hl1_lt.le.trans (ordinal_le _))
        refine ⟨l1, ordinal_lt_ordinal.1 (by simpa [l1] using hl1_lt), fun a hla hax ↦ ?_⟩
        have ha_gt1 : ω₁ < ordinal a := by
          have hle_add : ω₁ ≤ ω₁ + ordinal (lower 1) := by
            simp
          exact hle_add.trans_lt (by simpa [l1, l1_ord] using ordinal_lt_ordinal.2 hla)
        have ha_ne0 : ordinal a ≠ 0 := (omega1_pos.trans ha_gt1).ne'
        have ha_le2 : ordinal a ≤ ω₁ + ω₁ := (ordinal_le_ordinal.2 hax).trans hle2
        have hsw : ordinal (swapCoord1 a) = ordinal a - ω₁ := by
          rw [ordinal_swapCoord1]
          simp [swapOrd, ha_ne0, not_le.2 ha_gt1, ha_le2]
        constructor
        · rw [← ordinal_lt_ordinal, hsw]
          have h1' : ω₁ + ordinal (lower 1) < ordinal a := by
            simpa [l1, l1_ord] using ordinal_lt_ordinal.2 hla
          rw [← Ordinal.add_sub_cancel_of_le ha_gt1.le] at h1'
          exact (add_lt_add_iff_left ω₁).1 h1'
        · rw [← ordinal_le_ordinal, hsw, hfx1]
          have hle_a : ω₁ + (ordinal a - ω₁) ≤ ω₁ + (ordinal (x.coord 1) - ω₁) := by
            rw [Ordinal.add_sub_cancel_of_le ha_gt1.le, Ordinal.add_sub_cancel_of_le hgt1.le]
            exact ordinal_le_ordinal.2 hax
          exact (add_le_add_iff_left ω₁).1 hle_a
      · have hgt2 : ω₁ + ω₁ < ordinal (x.coord 1) := lt_of_not_ge hle2
        have hfx1 : swapCoord1 (x.coord 1) = x.coord 1 := by
          apply ordinal_injective
          rw [ordinal_swapCoord1]
          simp [swapOrd, hxpos.ne', hle1, hle2]
        let l1 : Coordinate 1 := max (lower 1) cTwoOmega1
        have hl1_lt : l1 < x.coord 1 := by
          refine max_lt (hfx1 ▸ hlo) (ordinal_lt_ordinal.1 ?_)
          rw [cTwoOmega1, ordinal_coordinate]
          exact hgt2
        refine ⟨l1, hl1_lt, fun a hla hax ↦ ?_⟩
        have ha_gt2 : ω₁ + ω₁ < ordinal a := by
          have hlt := ordinal_lt_ordinal.2 ((le_max_right _ _).trans_lt hla)
          rw [cTwoOmega1, ordinal_coordinate] at hlt
          exact hlt
        have ha_gt1 : ω₁ < ordinal a := (lt_add_of_pos omega1_pos).trans ha_gt2
        have ha_ne0 : ordinal a ≠ 0 := (omega1_pos.trans ha_gt1).ne'
        have hsw : swapCoord1 a = a := by
          apply ordinal_injective
          rw [ordinal_swapCoord1]
          simp [swapOrd, ha_ne0, not_le.2 ha_gt1, not_le.2 ha_gt2]
        rw [hsw, hfx1]
        exact ⟨(le_max_left _ _).trans_lt hla, hax⟩
  obtain ⟨l1, hl1_lt, hl1_prop⟩ := h1
  let lower' : Ambient := Function.update lower 1 l1
  have hx_mem : x ∈ box lower' x.coord := fun n ↦ by
    by_cases hn : n = 1
    · subst hn
      exact ⟨by simpa [lower'] using hl1_lt, le_rfl⟩
    · have := (hfx_box n).1
      rw [swapSpaceFun_coord_ne hn] at this
      exact ⟨by simpa [lower', hn] using this, le_rfl⟩
  refine Filter.mem_of_superset ((isOpen_box lower' x.coord).mem_nhds hx_mem) fun y hy ↦ ?_
  apply hbox_sub
  intro n
  by_cases hn : n = 1
  · subst hn
    rw [swapSpaceFun_coord_one, swapSpaceFun_coord_one]
    have hy1 := hy 1
    simp only [lower', Function.update_self] at hy1
    exact hl1_prop (y.coord 1) hy1.1 hy1.2
  · rw [swapSpaceFun_coord_ne hn, swapSpaceFun_coord_ne hn]
    have hyn := hy n
    simp only [lower', Function.update_of_ne hn] at hyn
    exact hyn

private noncomputable def swapHomeo : RudinDowker.Space ≃ₜ RudinDowker.Space where
  toEquiv :=
    { toFun := swapSpaceFun
      invFun := swapSpaceFun
      left_inv := swapSpaceFun_invol
      right_inv := swapSpaceFun_invol }
  continuous_toFun := continuous_swapSpaceFun
  continuous_invFun := continuous_swapSpaceFun

/-- TBE-OP-5741: Rudin's Dowker space is not rigid. -/
theorem disproved : ¬ FrontierMined.PartialMatchRudinDowkerSpaceHasRigid := by
  intro hrig
  have heq := congrArg (fun h : RudinDowker.Space ≃ₜ RudinDowker.Space ↦
    ordinal ((h constantOmegaOne).coord 1)) (hrig.out swapHomeo)
  change ordinal ((swapSpaceFun constantOmegaOne).coord 1) =
    ordinal (constantOmegaOne.coord 1) at heq
  rw [swapSpaceFun_coord_one, ordinal_swapCoord1] at heq
  have hc : ordinal (constantOmegaOne.coord 1) = ω₁ := by
    simp [constantOmegaOne]
  rw [hc] at heq
  have hsw : swapOrd ω₁ = ω₁ + ω₁ := by simp [swapOrd, omega1_pos.ne']
  rw [hsw] at heq
  exact (lt_add_of_pos omega1_pos).ne' heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5741
