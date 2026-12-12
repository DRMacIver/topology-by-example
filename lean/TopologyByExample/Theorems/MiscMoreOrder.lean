/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Theorems.CompactHausdorffExamples

/-!
# Orderings by blocks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal
namespace BlockOrders

/-- Place each rational copy in its own convex block. -/
theorem rationalSum : ∃ o : LinearOrder (ℚ × WithDiscreteTopology ℝ),
    @OrderTopology _ _ o.toPreorder := by
  let Y := ℝ ×ₗ ℚ
  let _ : TopologicalSpace Y := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  let f : (ℚ × WithDiscreteTopology ℝ) ≃ Y :=
    (Equiv.prodComm ..).trans (((WithTopology.equiv ℝ ⊥).prodCongr (Equiv.refl ℚ)).trans toLex)
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun ⟨q, r⟩ ↦ tendsto_order.mpr ⟨?_, ?_⟩
    · intro a ha
      have hr := (isOpen_discrete ({r} : Set (WithDiscreteTopology ℝ))).mem_nhds
        (mem_singleton r)
      rcases Prod.Lex.lt_iff.mp ha with h | ⟨h, hq⟩
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr)] with x hx
        apply Prod.Lex.lt_iff.mpr
        exact Or.inl (show (ofLex a).1 < WithTopology.ofTopology x.2 by
          rw [show x.2 = r from hx]; exact h)
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr),
          mem_map.mp (continuous_fst.continuousAt (lt_mem_nhds
            (show (ofLex a).2 < q from hq)))] with x hx hxq
        exact Prod.Lex.lt_iff.mpr (Or.inr ⟨h.trans
          (congrArg WithTopology.ofTopology (show x.2 = r from hx).symm), hxq⟩)
    · intro a ha
      have hr := (isOpen_discrete ({r} : Set (WithDiscreteTopology ℝ))).mem_nhds
        (mem_singleton r)
      rcases Prod.Lex.lt_iff.mp ha with h | ⟨h, hq⟩
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr)] with x hx
        apply Prod.Lex.lt_iff.mpr
        exact Or.inl (show WithTopology.ofTopology x.2 < (ofLex a).1 by
          rw [show x.2 = r from hx]; exact h)
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr),
          mem_map.mp (continuous_fst.continuousAt (gt_mem_nhds
            (show q < (ofLex a).2 from hq)))] with x hx hxq
        exact Prod.Lex.lt_iff.mpr (Or.inr ⟨(congrArg WithTopology.ofTopology
          (show x.2 = r from hx)).trans h, hxq⟩)
  have hi : Continuous f.symm := by
    refine continuous_iff_continuousAt.mpr fun x s hs ↦ ?_
    rw [nhds_prod_eq] at hs
    obtain ⟨u, hu, v, hv, huv⟩ := mem_prod_iff.mp hs
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := (nhds_basis_Ioo _).mem_iff.mp hu
    let l : Y := toLex ((ofLex x).1, a)
    let r : Y := toLex ((ofLex x).1, b)
    have hl : l < x := Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, ha⟩)
    have hr : x < r := Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, hb⟩)
    change f.symm ⁻¹' s ∈ 𝓝 x
    filter_upwards [Ioo_mem_nhds hl hr] with y hy
    have h₁ := Prod.Lex.lt_iff'.mp hy.1
    have h₂ := Prod.Lex.lt_iff'.mp hy.2
    have eq : (ofLex x).1 = (ofLex y).1 := le_antisymm h₁.1 h₂.1
    refine huv ⟨hab ⟨h₁.2 eq, h₂.2 eq.symm⟩, ?_⟩
    change WithTopology.toTopology ⊥ (ofLex y).1 ∈ v
    rw [← eq]
    exact mem_of_mem_nhds hv
  exact (Homeomorph.linearlyOrderable_iff (⟨f, hc, hi⟩ : _ ≃ₜ Y)).mpr
    ⟨inferInstance, inferInstance⟩

private abbrev Blocks := OmegaOne ×ₗ ℤ

private theorem countable_below (b : Blocks) : (Iic b).Countable := by
  have hc := (OmegaOne.countable_Iic (ofLex b).1).prod (countable_univ (α := ℤ))
  apply (hc.image toLex).mono
  intro c h
  exact ⟨ofLex c, ⟨(show c ≤ b from h).eq_or_lt.elim
    (fun e ↦ by rw [e]; exact self_mem_Iic) (fun h ↦ (Prod.Lex.lt_iff'.mp h).1),
    mem_univ _⟩, rfl⟩

/-- A final endpoint above countably infinite blocks has cocountable neighbourhoods. -/
theorem fortissimo : ∃ o : LinearOrder (Fortissimo OmegaOne),
    @OrderTopology _ _ o.toPreorder := by
  let Y := WithTop Blocks
  let _ : TopologicalSpace Y := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  have he : #(OmegaOne × ℤ) = #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_int]
    exact mul_eq_left (aleph0_le_mk _) (aleph0_le_mk _) aleph0_ne_zero
  let e : OmegaOne ≃ Blocks := (Classical.choice (Cardinal.eq.mp he)).symm.trans toLex
  let f : Fortissimo OmegaOne ≃ Y := e.optionCongr
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    cases x with
    | coe a =>
      rw [ContinuousAt, Fortissimo.nhds_some]
      exact tendsto_pure_nhds _ _
    | point =>
      change Tendsto f (𝓝 Fortissimo.point) (𝓝 (⊤ : Y))
      refine nhds_top_basis.tendsto_right_iff.mpr fun b hb ↦ ?_
      obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
      apply Fortissimo.mem_nhds_point_iff.mpr
      exact ⟨WithTop.coe_lt_top b, ((countable_below b).preimage e.injective).mono
        fun a h ↦ le_of_not_gt (fun hl ↦ h (WithTop.coe_lt_coe.mpr hl))⟩
  have hi : Continuous f.symm := by
    refine continuous_iff_continuousAt.mpr fun y ↦ ?_
    induction y using WithTop.recTopCoe with
    | top =>
      intro s hs
      obtain ⟨hp, hsc⟩ := Fortissimo.mem_nhds_point_iff.mp hs
      obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
        (hsc.image fun a ↦ (ofLex (e a)).1)
      obtain ⟨c, hbc⟩ := exists_gt b
      let d : Blocks := toLex (c, 0)
      change f.symm ⁻¹' s ∈ 𝓝 (⊤ : Y)
      filter_upwards [lt_mem_nhds (WithTop.coe_lt_top d)] with z hz
      induction z using WithTop.recTopCoe with
      | top => exact hp
      | coe a =>
        change Fortissimo.some (e.symm a) ∈ s
        by_contra hn
        have hle : (ofLex (e (e.symm a))).1 ≤ b := hb (mem_image_of_mem _ hn)
        rw [e.apply_symm_apply] at hle
        exact (hle.trans_lt hbc).not_ge (Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz)).1
    | coe a =>
      let l : Blocks := toLex ((ofLex a).1, (ofLex a).2 - 1)
      let r : Blocks := toLex ((ofLex a).1, (ofLex a).2 + 1)
      have hl : (l : Y) < a := WithTop.coe_lt_coe.mpr
        (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, sub_lt_self _ one_pos⟩))
      have hr : (a : Y) < r := WithTop.coe_lt_coe.mpr
        (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, lt_add_one _⟩))
      intro s hs
      change f.symm ⁻¹' s ∈ 𝓝 (a : Y)
      filter_upwards [Ioo_mem_nhds hl hr] with z hz
      obtain ⟨z, rfl⟩ := WithTop.ne_top_iff_exists.mp (hz.2.trans (WithTop.coe_lt_top r)).ne
      have h₁ := Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz.1)
      have h₂ := Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz.2)
      have eq : (ofLex a).1 = (ofLex z).1 := le_antisymm h₁.1 h₂.1
      have e₁ : (ofLex a).2 - 1 < (ofLex z).2 := h₁.2 eq
      have e₂ : (ofLex z).2 < (ofLex a).2 + 1 := h₂.2 eq.symm
      have ez : a = z := ofLex.injective (Prod.ext eq (by omega))
      subst z
      exact (show f.symm a ∈ s from mem_of_mem_nhds hs)
  exact (Homeomorph.linearlyOrderable_iff (⟨f, hc, hi⟩ : _ ≃ₜ Y)).mpr
    ⟨inferInstance, inferInstance⟩

end BlockOrders

end TopologyByExample
