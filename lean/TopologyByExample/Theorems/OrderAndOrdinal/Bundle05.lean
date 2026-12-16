/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle05`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.MiscMoreOrder
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderMoreUpper
section _Consolidated_002

/-!
# Sobriety and finiteness conditions on right order spaces and real intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace RightOrderSourceRepresentatives

open Topology.WithUpper

private theorem upper_sober {J : Type} [LinearOrder J]
    (hsup : ∀ S : Set J, S.Nonempty → ∃ x, IsLUB S x) : SoberSpace (WithUpper J) where
  sober := by
    intro S hi hc
    obtain ⟨x,hx⟩ : ∃ x, IsLUB S x := hsup S hi.1
    have hm : x ∈ S := by
      by_contra hn
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hc.isOpen_compl.mem_nhds hn)
        with ⟨a,ha,h⟩ | h
      · exact ha.not_ge (hx.2 (show a ∈ upperBounds S from
          fun y hy ↦ le_of_not_gt fun he ↦ h he hy))
      · obtain ⟨y,hy⟩ := hi.1
        exact (show y ∈ Sᶜ by rw [h]; trivial) hy
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, IsUpper.closure_singleton]
    exact Subset.antisymm (fun _ h ↦ IsUpper.isLowerSet_of_isClosed hc h hm) hx.1

/-- Every nonempty closed set has a greatest element in the upper unit interval. -/
theorem interval_sober : SoberSpace (WithUpper (Icc (0 : ℝ) 1)) :=
  upper_sober fun S _ ↦ ⟨sSup S,isLUB_sSup S⟩

/-- The upper topology on ω+1 is sober. -/
theorem bounded_sober : SoberSpace (WithUpper (WithTop ℕ)) :=
  upper_sober fun S _ ↦ ⟨sSup S,isLUB_sSup S⟩

private def left (n : WithTop ℕ) : JoinedOrder := toLex (Sum.inl n)
private def right (n : ℕ) : JoinedOrder := toLex (Sum.inr (OrderDual.toDual n))

private theorem side (x : JoinedOrder) :
    (∃ n, left n = x) ∨ ∃ n, right n = x := by
  rcases h : ofLex x with n | n
  · exact .inl ⟨n, congrArg toLex h.symm⟩
  · exact .inr ⟨n, congrArg toLex h.symm⟩

/-- The joined order is complete and its upper topology is sober. -/
theorem joined_sober : SoberSpace (WithUpper JoinedOrder) := by
  apply upper_sober
  intro S _
  by_cases h : (right ⁻¹' S).Nonempty
  · let n := sInf (right ⁻¹' S)
    have hn := Nat.sInf_mem h
    refine ⟨right n, ⟨?_, fun _ hb ↦ hb hn⟩⟩
    intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inr _ _
    exact Sum.Lex.inr_le_inr_iff.mpr (Nat.sInf_le (show a ∈ right ⁻¹' S from hx))
  let T := left ⁻¹' S
  refine ⟨left (sSup T), ⟨?_, ?_⟩⟩
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (le_sSup (s := T) hx)
    exact (h ⟨a,hx⟩).elim
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (sSup_le fun i hi ↦
        Sum.Lex.inl_le_inl_iff.mp (hx (show left i ∈ S from hi)))
    exact Sum.Lex.inl_le_inr _ _

private theorem upper_noetherian {J : Type} [LinearOrder J] [WellFoundedLT J] :
    NoetherianSpace (WithUpper J) := by
  apply noetherianSpace_iff_isCompact.mpr
  intro S
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  have hw : WellFoundedLT (WithUpper J) := ‹WellFoundedLT J›
  obtain ⟨x,hx,hl⟩ := WellFounded.has_min hw S hn
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx)
  refine ⟨{i},fun y hy ↦ mem_iUnion₂.mpr ⟨i,by simp,?_⟩⟩
  exact IsUpper.isUpperSet_of_isOpen (ho i) (le_of_not_gt (hl y hy)) hi

/-- Every subspace of the upper topology on ω+1 is compact. -/
theorem bounded_noetherian : NoetherianSpace (WithUpper (WithTop ℕ)) :=
  upper_noetherian

/-- Every subspace of the upper topology on the naturals is compact. -/
theorem naturals_noetherian : NoetherianSpace (WithUpper ℕ) :=
  upper_noetherian

/-- Every subspace of the upper topology on the countable ordinals is compact. -/
theorem omega_noetherian : NoetherianSpace (WithUpper OmegaOne) :=
  upper_noetherian

/-- The reversed tail has no least point, and admits a cover by open final
segments with no finite subcover. -/
theorem joined_not_noetherian : ¬ NoetherianSpace (WithUpper JoinedOrder) := by
  intro h
  let f : ℕ → WithUpper JoinedOrder := fun n ↦ toUpper (right n)
  have hf : StrictAnti f := fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.mpr h
  have hc := NoetherianSpace.isCompact (range f)
  obtain ⟨s,hs⟩ := hc.elim_finite_subcover (fun n ↦ Ioi (f n)) (fun _ ↦ isOpen_Ioi) (by
    rintro _ ⟨n,rfl⟩
    exact mem_iUnion.mpr ⟨n+1,hf (Nat.lt_succ_self _)⟩)
  obtain ⟨b,hb⟩ := s.bddAbove
  obtain ⟨n,hn,hlt⟩ := mem_iUnion₂.mp (hs (mem_range_self b))
  exact (hf.antitone (hb hn)).not_gt hlt

/-- Every upper set of the naturals is open. -/
theorem naturals_alexandrov : AlexandrovDiscrete (WithUpper ℕ) := by
  constructor
  intro S hs
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hsub : Ici x ⊆ ⋂₀ S := fun y hy ↦ mem_sInter.mpr fun U hu ↦
    IsUpper.isUpperSet_of_isOpen (hs _ hu) hy (mem_sInter.mp hx _ hu)
  apply mem_of_superset _ hsub
  induction x with
  | toUpper n =>
    cases n with
    | zero =>
      exact mem_of_superset univ_mem fun y _ ↦ Nat.zero_le (ofUpper y)
    | succ n =>
      exact mem_of_superset (isOpen_Ioi.mem_nhds (show toUpper n < toUpper (n+1) from
        Nat.lt_succ_self _)) fun _ h ↦ Nat.succ_le_of_lt h

private theorem upper_not_alexandrov {J : Type} [LinearOrder J] {u : ℕ → J} {x : J}
    (hu : StrictMono u) (hx : IsLUB (range u) x) : ¬ AlexandrovDiscrete (WithUpper J) := by
  intro h
  let f n := toUpper (u n)
  have ho : IsOpen (⋂ n, Ioi (f n)) := isOpen_iInter fun _ ↦ isOpen_Ioi
  have hm : toUpper x ∈ ⋂ n, Ioi (f n) := mem_iInter.mpr fun n ↦
    (hu (Nat.lt_succ_self n)).trans_le (hx.1 (mem_range_self _))
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hm) with ⟨a,ha,hs⟩|he
  · apply ha.not_ge
    apply hx.2
    rintro _ ⟨n,rfl⟩
    exact le_of_not_gt fun hh ↦ (lt_irrefl (f n)) (mem_iInter.mp (hs (show f n ∈ Ioi a from hh)) n)
  · have h0 : f 0 ∈ ⋂ n, Ioi (f n) := by rw [he]; trivial
    exact lt_irrefl _ (mem_iInter.mp h0 0)

/-- The first limit point prevents Alexandrov discreteness in the joined order. -/
theorem joined_not_alexandrov : ¬ AlexandrovDiscrete (WithUpper JoinedOrder) := by
  let u (n : ℕ) := left n
  refine upper_not_alexandrov (u := u) (x := left ⊤)
    (fun _ _ h ↦ Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_coe.mpr h)) ⟨?_,?_⟩
  · rintro _ ⟨n,rfl⟩
    exact Sum.Lex.inl_le_inl_iff.mpr le_top
  · intro x hx
    rcases side x with ⟨a,rfl⟩ | ⟨a,rfl⟩
    · cases a with
      | top => exact le_rfl
      | coe n =>
        exact absurd (hx (mem_range_self (f := u) (n+1)))
          ((show left n < left (n+1 : ℕ) from
            Sum.Lex.inl_lt_inl_iff.mpr (WithTop.coe_lt_coe.mpr (Nat.lt_succ_self n))).not_ge)
    exact Sum.Lex.inl_le_inr _ _

/-- Countable increasing sequences have suprema in ω₁. -/
theorem omega_not_alexandrov : ¬ AlexandrovDiscrete (WithUpper OmegaOne) := by
  let f : ℕ → OmegaOne := CofiniteLeftRayOmegaOne.nat
  have h : StrictMono f := fun _ _ h ↦ CofiniteLeftRayOmegaOne.nat_strictMono h
  exact upper_not_alexandrov h (isLUB_csSup (range_nonempty _)
    (OmegaOne.bddAbove_of_countable (countable_range _)))

end RightOrderSourceRepresentatives

/-- Even with finite exceptions allowed, all subsets of the ordinal interval
are compact in the cofinite right ray topology. -/
theorem CofiniteRightRayOmegaOnePlusOne.noetherian :
    NoetherianSpace CofiniteRightRayOmegaOnePlusOne :=
  noetherianSpace_iff_isCompact.mpr isCompact_any

/-- An irreducible set meeting the open real subspace cannot meet it
twice, and that trace is dense in the set. -/
theorem RealsCocountablePoint.sober : SoberSpace RealsCocountablePoint where
  sober := by
    intro S hi hc
    by_cases h : (S ∩ range ofReal).Nonempty
    · have hd := subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 isOpen_range_ofReal h
      obtain ⟨_,hx, x,rfl⟩ := h
      have hs : S ∩ range ofReal ⊆ {ofReal x} := by
        rintro _ ⟨hy,y,rfl⟩
        by_cases he : x = y
        · exact congrArg ofReal he.symm
        obtain ⟨U,V,hu,hv,hx',hy',hd'⟩ := t2_separation he
        obtain ⟨_,_,⟨u,hu',rfl⟩,v,hv',heq⟩ := hi.2 _ _
          (isOpenEmbedding_ofReal.isOpenMap U hu) (isOpenEmbedding_ofReal.isOpenMap V hv)
          ⟨_,hx,x,hx',rfl⟩ ⟨_,hy,y,hy',rfl⟩
        exact (disjoint_left.mp hd' hu' (ofReal_injective heq ▸ hv')).elim
      exact ⟨ofReal x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc)
        (hd.trans (closure_mono hs))⟩
    have hs : S ⊆ {infty} := by
      intro z hz
      exact (eq_infty_or_exists z).resolve_right fun ⟨x,hx⟩ ↦ h ⟨z,hz,x,hx.symm⟩
    obtain ⟨z,hz⟩ := hi.1
    obtain rfl : z = infty := hs hz
    exact ⟨infty, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hz) hc)
      (hs.trans subset_closure)⟩

namespace OverlappingInterval

private theorem closest {S : Set OverlappingInterval} (hn : S.Nonempty) (hc : IsClosed S) :
    ∃ p ∈ S, ∀ q ∈ S, |toReal p| ≤ |toReal q| := by
  have hk := (hc.preimage continuous_ofIcc).isCompact
  have hne : (toIcc.symm ⁻¹' S).Nonempty := by
    obtain ⟨z,hz⟩ := hn
    exact ⟨toIcc z,by simpa⟩
  obtain ⟨x,hx,hh⟩ := hk.exists_isMinOn hne
    (show ContinuousOn (fun x ↦ |(x : Icc (-1 : ℝ) 1).val|) _ from
      continuous_subtypeVal.abs.continuousOn)
  refine ⟨toIcc.symm x,hx,fun q hq ↦ ?_⟩
  simpa [toReal] using hh (show toIcc q ∈ toIcc.symm ⁻¹' S by simpa)

/-- The member of an irreducible closed set nearest zero is generic. -/
theorem sober : SoberSpace OverlappingInterval where
  sober := by
    intro S hi hc
    obtain ⟨p,hp,hmin⟩ := closest hi.1 hc
    refine ⟨p,Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_⟩
    intro q hq
    refine mem_closure_iff.mpr fun U ho hu ↦ ⟨p,?_,rfl⟩
    by_cases hz : toReal p = 0
    · have he : p = zero := toReal_injective hz
      exact he.symm ▸ zero_mem_of_isOpen ho ⟨q,hu⟩
    have ha := abs_pos.mpr hz
    have hn : ¬ (∃ x ∈ S, toReal x < |toReal p|) ∨
        ¬ (∃ x ∈ S, -|toReal p| < toReal x) := by
      by_contra! h
      obtain ⟨x,hx,h₁,h₂⟩ := hi.2 _ _ (isOpen_lt ha) (isOpen_gt (neg_neg_of_pos ha)) h.1 h.2
      exact (hmin x hx).not_gt (abs_lt.mpr ⟨h₂,h₁⟩)
    have hne : toReal q ≠ 0 := abs_pos.mp (ha.trans_le (hmin q hq))
    have ht : toReal p / toReal q ∈ Icc (0 : ℝ) 1 := by
      rcases hn with h | h
      · have hl (x) (hx : x ∈ S) : |toReal p| ≤ toReal x :=
          le_of_not_gt fun he ↦ h ⟨x,hx,he⟩
        exact ⟨div_nonneg (ha.trans_le (hl _ hp)).le (ha.trans_le (hl _ hq)).le,
          (div_le_one (ha.trans_le (hl _ hq))).mpr ((le_abs_self _).trans (hl _ hq))⟩
      · have hl (x) (hx : x ∈ S) : toReal x ≤ -|toReal p| :=
          le_of_not_gt fun he ↦ h ⟨x,hx,he⟩
        have hq' := (hl _ hq).trans_lt (neg_neg_of_pos ha)
        have hp' := (hl _ hp).trans_lt (neg_neg_of_pos ha)
        exact ⟨div_nonneg_of_nonpos hp'.le hq'.le,
          (div_le_one_of_neg hq').mpr ((hl _ hq).trans (neg_abs_le _))⟩
    have he : scale ⟨_,ht⟩ q = p := by
      apply toReal_injective
      rw [toReal_scale]
      exact div_mul_cancel₀ _ hne
    exact he ▸ scale_mem ho hu ⟨_,ht⟩

end OverlappingInterval

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderNoMax
section _Consolidated_003

/-!
# Moving a gap to the end of an order

A noncompact linearly ordered space with both endpoints has a gap. Interchanging
the two sides of this gap gives a compatible order without a maximum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private theorem exists_gap [o : LinearOrder X] [OrderTopology X]
    (hn : ¬ CompactSpace X) (a b : X) (ha : ∀ x, a ≤ x) (hb : ∀ x, x ≤ b) :
    ∃ s : Set X, ¬ ∃ x, IsLUB s x := by
  by_contra! h
  let _ : SupSet X := ⟨fun s ↦ Classical.choose (h s)⟩
  let L : CompleteLattice X := completeLatticeOfSup X fun s ↦ Classical.choose_spec (h s)
  let _ : CompleteLattice X := L
  let _ : ConditionallyCompleteLinearOrder X :=
    { L.toConditionallyCompleteLattice with
      toOrd := o.toOrd
      le_total := o.le_total
      toDecidableLE := o.toDecidableLE
      toDecidableEq := o.toDecidableEq
      toDecidableLT := o.toDecidableLT
      csSup_of_not_bddAbove := fun _ hs ↦ absurd ⟨b, fun x _ ↦ hb x⟩ hs
      csInf_of_not_bddBelow := fun _ hs ↦ absurd ⟨a, fun x _ ↦ ha x⟩ hs
      compare_eq_compareOfLessAndEq := o.compare_eq_compareOfLessAndEq }
  have he : Icc a b = univ := eq_univ_of_forall fun x ↦ ⟨ha x, hb x⟩
  exact hn ⟨he ▸ (isCompact_Icc (a := a) (b := b))⟩

/-- Every noncompact linearly orderable space has a compatible order with no maximum. -/
theorem exists_order_noMax_of_noncompact (hn : ¬ CompactSpace X)
    (hX : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder ∧ (∀ x : X, ∃ y : X, o.lt x y) := by
  classical
  obtain ⟨o, ht⟩ := hX
  by_cases hmax : ∃ b : X, ∀ x, x ≤ b
  case neg =>
    push Not at hmax
    exact ⟨o, ht, hmax⟩
  by_cases hmin : ∃ a : X, ∀ x, a ≤ x
  case neg =>
    push Not at hmin
    exact ⟨inferInstanceAs (LinearOrder Xᵒᵈ), inferInstanceAs (OrderTopology Xᵒᵈ), hmin⟩
  obtain ⟨a, ha⟩ := hmin
  obtain ⟨b, hb⟩ := hmax
  obtain ⟨s, hs⟩ := exists_gap hn a b ha hb
  let U := upperBounds s
  have hlt : ∀ x ∈ U, ∃ y ∈ U, y < x := by
    intro x hx
    by_contra! h
    exact hs ⟨x, hx, fun y hy ↦ h y hy⟩
  have hgt : ∀ x ∈ Uᶜ, ∃ y ∈ Uᶜ, x < y := by
    intro x hx
    have h : ∃ y ∈ s, x < y := by
      by_contra! he
      exact hx fun y hy ↦ he y hy
    obtain ⟨y, hy, hxy⟩ := h
    exact ⟨y, fun hu ↦ hs ⟨y, hu, fun z hz ↦ hz hy⟩, hxy⟩
  have hu : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hlt x hx
    exact Filter.mem_of_superset (Ioi_mem_nhds h) fun z hz t ht' ↦ (hy ht').trans (le_of_lt hz)
  have hl : IsOpen Uᶜ := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨y, hy, h⟩ := hgt x hx
    exact Filter.mem_of_superset (Iio_mem_nhds h) fun z hz hz' ↦
      hy fun _ hw ↦ (hz' hw).trans (le_of_lt hz)
  have : OrdConnected U := ⟨fun _ hx _ _ _ hz _ hw ↦ (hx hw).trans hz.1⟩
  have : OrdConnected (Uᶜ : Set X) := ⟨fun _ _ _ hy _ hz hu' ↦
    hy fun _ hw ↦ (hu' hw).trans hz.2⟩
  have hb' : b ∈ U := fun x _ ↦ hb x
  have ha' : a ∈ Uᶜ := fun h ↦ hs ⟨a, h, fun x _ ↦ ha x⟩
  let e : U ⊕ (Uᶜ : Set X) ≃ X := Equiv.Set.sumCompl U
  let f := e.toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hu.isOpenMap_subtypeVal.sumElim hl.isOpenMap_subtypeVal)
  obtain ⟨ord, hord, hno⟩ := sum_linearlyOrderable_noMax
    (A := U) (B := (Uᶜ : Set X))
    (inferInstanceAs (LinearOrder U)) inferInstance (inferInstanceAs (LinearOrder (Uᶜ : Set X)))
    inferInstance ⟨⟨a, ha'⟩⟩ (fun x ↦ by
      obtain ⟨y, hy, h⟩ := hgt x x.property
      exact ⟨⟨y, hy⟩, h⟩)
    (.inl ⟨⟨⟨b, hb'⟩, fun x ↦ hb x⟩, ⟨⟨a, ha'⟩, fun x ↦ ha x⟩⟩)
  let _ := ord
  refine ⟨LinearOrder.lift' f.symm f.symm.injective, ?_, fun x ↦ ?_⟩
  · exact orderTopology_lift_of_homeomorph f.symm ord hord
  · obtain ⟨y, hy⟩ := hno (f.symm x)
    refine ⟨f y, ?_⟩
    change ord.lt (f.symm x) (f.symm (f y))
    rw [f.symm_apply_apply]
    exact hy

end TopologyByExample.PolishSpaces

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OrdinalCardinalities
section _Consolidated_004

/-!
# Cardinalities of ordinal representatives

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample.OrdinalCardinalities
universe u

/-- A set of cardinality aleph one has continuum cardinality under CH. -/
theorem continuum_of_ch {X : Type u} (hX : #X = aleph 1)
    (h : continuum.{0} = aleph 1) : CardinalityContinuum X := by
  have hc : continuum.{u} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u, 0} h
  exact hX.trans hc.symm

/-- A set of cardinality aleph one is smaller than continuum when CH fails. -/
theorem less_of_not_ch {X : Type u} (hX : #X = aleph 1)
    (h : continuum.{0} ≠ aleph 1) : CardinalityLessThanContinuum X := by
  have hc : aleph 1 < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum h.symm
  have hc' : lift.{u, 0} (aleph 1) < lift.{u, 0} continuum := lift_lt.mpr hc
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at hc'
  change #X < continuum
  rwa [hX]

/-- Under CH an aleph-one set is not smaller than continuum. -/
theorem not_less_of_ch {X : Type u} (hX : #X = aleph 1)
    (h : continuum.{0} = aleph 1) : ¬ CardinalityLessThanContinuum X :=
  cardinalityContinuum_not_less (continuum_of_ch hX h)

/-- Without CH an aleph-one set does not have continuum cardinality. -/
theorem not_continuum_of_not_ch {X : Type u} (hX : #X = aleph 1)
    (h : continuum.{0} ≠ aleph 1) : ¬ CardinalityContinuum X := (less_of_not_ch hX h).ne

/-- Every aleph-one set satisfies the upper chart bound. -/
theorem atMost {X : Type u} (hX : #X = aleph 1) : CardinalityAtMostTwoToContinuum X := by
  change #X ≤ 2 ^ continuum
  rw [hX]
  exact aleph_one_le_continuum.trans (cantor continuum).le

/-- The set of countable ordinals has cardinality aleph one. -/
theorem omegaOne : #OmegaOne = aleph 1 := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
  rw [mk_toType, Ordinal.card_omega]

/-- Retopologizing omega one with cofinite left rays preserves cardinality. -/
theorem cofiniteLeftRay : #CofiniteLeftRayOmegaOne = aleph 1 := omegaOne

/-- The left-ray topology on omega one has cardinality aleph one. -/
theorem leftRay : #LeftRay = aleph 1 := omegaOne

/-- The right open-ray topology on omega one has cardinality aleph one. -/
theorem rightOrder : #(WithUpper OmegaOne) = aleph 1 := omegaOne

/-- The right closed-ray topology on omega one has cardinality aleph one. -/
theorem closedRay : #(WithUpperSet OmegaOne) = aleph 1 := omegaOne

/-- The ordered space omega one plus one followed by reverse omega has size aleph one. -/
theorem reverseOmega : #OmegaOnePlusOnePlusReverseOmega = aleph 1 := by
  change #(Option OmegaOne ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_option, omegaOne, mk_nat,
    add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _)),
    add_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _)]

private theorem basePlank : #(Option OmegaOne × Option ℕ) = aleph 1 := by
  rw [mk_prod, lift_id, lift_id, mk_option, mk_option, omegaOne, mk_nat,
    add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _)),
    add_eq_left le_rfl one_le_aleph0]
  exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

/-- Deleting the Tychonoff plank's corner leaves cardinality aleph one. -/
theorem deletedTychonoff : #DeletedTychonoffPlank = aleph 1 := by
  apply le_antisymm
  · exact (mk_set_le _).trans_eq basePlank
  · rw [← omegaOne]
    apply mk_le_of_injective (f := fun x => DeletedTychonoffPlank.mkCoe x (0 : ℕ))
    intro x y h
    have hh := congrArg (fun z : DeletedTychonoffPlank => z.val.1) h
    exact OnePoint.coe_injective hh

/-- Deleting the ordinal Dieudonné plank's corner leaves cardinality aleph one. -/
theorem deletedDieudonne : #DeletedDieudonnePlank = aleph 1 := by
  apply le_antisymm
  · exact (mk_set_le _).trans_eq basePlank
  · rw [← omegaOne]
    apply mk_le_of_injective (f := fun x => DeletedDieudonnePlank.mkSome x (0 : ℕ))
    intro x y h
    have hh := congrArg (fun z : DeletedDieudonnePlank => z.val.1) h
    exact Option.some_injective _ hh

end TopologyByExample.OrdinalCardinalities

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OrdinalCardinalityRemainder
section _Consolidated_005

/-!
# Further spaces of cardinality aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample.OrdinalCardinalityRemainder

private theorem optionOmegaOne : #(Option OmegaOne) = aleph 1 := by
  rw [mk_option, OrdinalCardinalities.omegaOne]
  exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

/-- Adding the two special Fortissimo–Sierpinski points preserves aleph-one size. -/
theorem fortissimoSierpinski : #FortissimoSierpinski = aleph 1 := by
  let f : FortissimoSierpinski → Option (Option OmegaOne)
    | .pt a => some (some a)
    | .p => some none
    | .q => none
  have hf : Function.Injective f := by intro x y h; cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · calc
      #FortissimoSierpinski ≤ #(Option (Option OmegaOne)) := mk_le_of_injective hf
      _ = aleph 1 := by
        rw [mk_option, optionOmegaOne]
        exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective (f := FortissimoSierpinski.pt) (by intro a b h; cases h; rfl)

/-- Vaughan's space has countably many points per countable ordinal, hence size aleph one. -/
theorem vaughan : #VaughanSpace = aleph 1 := by
  let f : VaughanSpace → OmegaOne × (ℕ ⊕ Option Bool)
    | .pt a n => (a, Sum.inl n)
    | .tip a _ => (a, Sum.inr none)
    | .top a _ b => (a, Sum.inr (some b))
  have hf : Function.Injective f := by intro x y h; cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · calc
      #VaughanSpace ≤ #(OmegaOne × (ℕ ⊕ Option Bool)) := mk_le_of_injective hf
      _ ≤ aleph 1 * aleph0 := by
        rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
        exact mul_le_mul' le_rfl mk_le_aleph0
      _ = aleph 1 := mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective (f := fun a => VaughanSpace.pt a 0)
      (by intro a b h; cases h; rfl)

/-- Doubling the final point of omega one plus one leaves cardinality aleph one. -/
theorem doubledEndpoint : #OmegaOnePlusOneDoubledEndpoint = aleph 1 := by
  apply le_antisymm
  · have h := mk_le_of_surjective
      (Quotient.mk_surjective (s := WithOrigins.setoid (OnePoint OmegaOne) OnePoint.infty Bool))
    have he : #(Σ _ : Bool, OnePoint OmegaOne) = aleph 1 := by
      rw [mk_congr (Equiv.sigmaEquivProd Bool (OnePoint OmegaOne)), mk_prod, lift_id, lift_id]
      change #Bool * #(Option OmegaOne) = aleph 1
      rw [mk_bool, optionOmegaOne, mul_comm]
      exact mul_eq_left (aleph0_le_aleph _)
        ((natCast_le_aleph0 (n := 2)).trans (aleph0_le_aleph _)) (by norm_num)
    exact h.trans_eq he
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.injective

/-- The initial Franklin–Rajagopalan part has exactly aleph-one many points. -/
theorem franklinRajagopalanInitial : #FranklinRajagopalanInitial = aleph 1 := by
  let f : ℕ ⊕ OmegaOne → FranklinRajagopalanInitial :=
    Sum.elim FranklinRajagopalanInitial.natPoint FranklinRajagopalanInitial.indexPoint
  have hf : Function.Surjective f := by
    intro x
    rcases FranklinRajagopalanInitial.natPoint_or_indexPoint x with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact ⟨Sum.inl n, rfl⟩
    · exact ⟨Sum.inr a, rfl⟩
  apply le_antisymm
  · calc
      #FranklinRajagopalanInitial ≤ #(ℕ ⊕ OmegaOne) := mk_le_of_surjective hf
      _ = aleph 1 := by
        rw [mk_sum, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne, add_comm]
        exact add_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _)
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective FranklinRajagopalanInitial.isClosedEmbedding_indexPoint.injective

end TopologyByExample.OrdinalCardinalityRemainder

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.TwoOmegaSum
section _Consolidated_006

/-!
# The ordinal `ω · 2` as a convergent sequence plus a discrete sequence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Order
open scoped Ordinal
namespace TopologyByExample.TwoOmegaSum

/-- The compact initial segment. -/
abbrev Initial := ↥(Iio (ω + 1 : Ordinal.{0}))

/-- The full ordinal subspace. -/
abbrev Space := ↥(Iio (ω * 2 : Ordinal.{0}))

/-- The compact initial segment lies below the full ordinal. -/
theorem initial_le : (ω + 1 : Ordinal.{0}) ≤ ω * 2 := by
  rw [Ordinal.mul_two]
  exact ((add_lt_add_iff_left ω).mpr Ordinal.one_lt_omega0).le

/-- Inclusion of the compact initial segment. -/
def initial : Initial → Space := Set.inclusion (fun _ h ↦ h.trans_le initial_le)

/-- The isolated points beyond the unique limit point. -/
def tail (n : ℕ) : Space := ⟨ω + (n + 1 : ℕ), by
  change (ω : Ordinal.{0}) + (n + 1 : ℕ) < ω * 2
  rw [Ordinal.mul_two]
  exact (add_lt_add_iff_left ω).mpr (Ordinal.natCast_lt_omega0 _)⟩

/-- Combine the two disjoint pieces. -/
def combine : Initial ⊕ ℕ → Space := Sum.elim initial tail

/-- The combined map is injective. -/
theorem combine_injective : Function.Injective combine := by
  intro x y h
  have hv := congrArg Subtype.val h
  cases x with
  | inl x =>
    cases y with
    | inl y => exact congrArg Sum.inl (Subtype.ext hv)
    | inr n =>
      have hn : (ω + 1 : Ordinal.{0}) ≤ ω + (n + 1 : ℕ) :=
        (add_le_add_iff_left ω).mpr (by exact_mod_cast Nat.succ_le_succ (Nat.zero_le n))
      change (x : Ordinal) = ω + (n + 1 : ℕ) at hv
      have hx : (x : Ordinal) < ω + 1 := x.property
      exact (hx.not_ge (by rw [hv]; exact hn)).elim
  | inr n =>
    cases y with
    | inl y =>
      have hn : (ω + 1 : Ordinal.{0}) ≤ ω + (n + 1 : ℕ) :=
        (add_le_add_iff_left ω).mpr (by exact_mod_cast Nat.succ_le_succ (Nat.zero_le n))
      change (ω : Ordinal.{0}) + (n + 1 : ℕ) = (y : Ordinal) at hv
      have hy : (y : Ordinal) < ω + 1 := y.property
      exact (hy.not_ge (by rw [← hv]; exact hn)).elim
    | inr m =>
      have he : (n + 1 : ℕ) = m + 1 := by
        exact_mod_cast add_left_cancel hv
      exact congrArg Sum.inr (Nat.add_right_cancel he)

/-- Every ordinal below `ω · 2` belongs to one of these pieces. -/
theorem combine_surjective : Function.Surjective combine := by
  intro x
  by_cases hx : (x : Ordinal) < ω + 1
  · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
  · have hω : (ω : Ordinal.{0}) ≤ x :=
      le_trans (le_add_of_nonneg_right (zero_le)) (le_of_not_gt hx)
    have he := Ordinal.add_sub_cancel_of_le hω
    have hd : (x : Ordinal) - ω < ω := by
      apply (add_lt_add_iff_left ω).mp
      rw [he]
      have hxlt : (x : Ordinal) < ω * 2 := x.property
      simpa only [Ordinal.mul_two] using hxlt
    obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hd
    cases n with
    | zero =>
      have hzero : (x : Ordinal) = ω := by simpa [hn] using he.symm
      apply (hx ?_).elim
      rw [hzero]
      exact OrdinalSpace.omega0_lt_omega0_add_one
    | succ n =>
      refine ⟨Sum.inr n, Subtype.ext ?_⟩
      change ω + (n + 1 : ℕ) = (x : Ordinal)
      simpa only [hn] using he

/-- Inclusion of the initial segment is an open embedding. -/
theorem isOpenEmbedding_initial : IsOpenEmbedding initial := by
  unfold initial
  apply IsOpenEmbedding.inclusion
  exact isOpen_Iio.preimage
    (continuous_subtypeVal : Continuous (Subtype.val : Space → Ordinal))

/-- Each tail point is isolated in the ordinal subspace. -/
theorem isOpen_singleton_tail (n : ℕ) : IsOpen ({tail n} : Set Space) := by
  have ho : IsOpen ({(ω : Ordinal.{0}) + (n + 1 : ℕ)} : Set Ordinal) := by
    apply SuccOrder.isOpen_singleton_of_not_isSuccLimit
    rw [Nat.cast_add, Nat.cast_one, ← add_assoc, ← Order.succ_eq_add_one]
    exact not_isSuccLimit_succ _
  convert ho.preimage continuous_subtypeVal using 1
  ext x
  simp only [mem_singleton_iff, mem_preimage, Subtype.ext_iff, tail]

/-- The tail map is open. -/
theorem isOpenMap_tail : IsOpenMap tail := by
  intro s _
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨n, hn, rfl⟩
  exact Filter.mem_of_superset ((isOpen_singleton_tail n).mem_nhds (mem_singleton _))
    (singleton_subset_iff.mpr ⟨n, hn, rfl⟩)

/-- The ordinal subspace is the topological sum of its initial segment and tail. -/
def homeomorph : Initial ⊕ ℕ ≃ₜ Space :=
  (Equiv.ofBijective combine ⟨combine_injective, combine_surjective⟩).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨isOpenEmbedding_initial.continuous, continuous_of_discreteTopology⟩)
    (isOpenMap_sum.mpr ⟨isOpenEmbedding_initial.isOpenMap, isOpenMap_tail⟩)

/-- The alternating reciprocal subset is exactly the existing ordinal witness. -/
def alternatingHomeomorph : AlternatingReciprocals.subset ≃ₜ Space :=
  AlternatingReciprocals.homeomorph.trans
    ((Homeomorph.sumComm _ _).trans
      (((FortSpaces.exists_homeomorph_Iio_omega0_add_one (X := ℕ)).choose.sumCongr
        (Homeomorph.refl ℕ)).trans homeomorph))

end TopologyByExample.TwoOmegaSum

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.WellOrderUpperSets
section _Consolidated_007

/-!
# Topologies of upper sets on well-orders

A topology on a well-founded linear order all of whose open sets are upper sets is
Noetherian, and if it distinguishes the order (`x ≤ y` exactly when every open set
containing `x` contains `y`) it is rigid. The Alexandrov topology of upper sets on a
well-order has these properties, is a P-space, and has weight at least the cardinality
of the order.

The file also defines `TopologyByExample.ContinuumWellOrder`, a copy of `ℝ` carrying a
well-order, used as an index set of cardinality `𝔠`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

section General

variable {I : Type*} [LinearOrder I] [WellFoundedLT I] [TopologicalSpace I]

/-- A topology on a well-founded linear order whose open sets are all upper sets is
Noetherian: a nonempty subspace is covered by any open cover through a single member
containing its least element. -/
theorem noetherianSpace_of_isOpen_isUpperSet
    (upper : ∀ U : Set I, IsOpen U → IsUpperSet U) : NoetherianSpace I := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun V hV hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (wellFounded_lt.min_mem S hn))
  classical
  refine ⟨{i}, fun x hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  exact upper _ (hV i) (le_of_not_gt (wellFounded_lt.not_lt_min S hx)) hi

/-- A topology on a well-founded linear order for which `x ≤ y` exactly when every open set
containing `x` contains `y` is rigid: a homeomorphism preserves the order and a
order-automorphism of a well-order is the identity. -/
theorem rigidSpace_of_le_iff_forall_isOpen
    (le : ∀ x y : I, x ≤ y ↔ ∀ U : Set I, IsOpen U → x ∈ U → y ∈ U) : RigidSpace I := by
  have mono (f : I ≃ₜ I) {x y} (h : x ≤ y) : f x ≤ f y :=
    (le _ _).mpr fun U ho hx ↦ (le _ _).mp h _ (ho.preimage f.continuous) hx
  have inc (f : I ≃ₜ I) (x : I) : x ≤ f x := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra! h
      have := mono f.symm (ih (f x) h)
      simp only [Homeomorph.symm_apply_apply] at this
      exact h.not_ge this
  refine ⟨fun f ↦ Homeomorph.ext fun x ↦ le_antisymm ?_ (inc f x)⟩
  simpa using inc f.symm (f x)

end General

section Alexandrov

open Topology.IsUpperSet

variable (A : Type*) [LinearOrder A] [WellFoundedLT A]

/-- The linear order on `Topology.WithUpperSet A` transferred from `A`, used in the proofs
below. It is local because `Topology.WithUpperSet A` is only a type synonym for the
topologised order, which Mathlib equips with a preorder rather than a linear order. -/
local instance instLinearOrderWithUpperSet : LinearOrder (Topology.WithUpperSet A) :=
  inferInstanceAs (LinearOrder A)

/-- The Alexandrov topology of upper sets on a well-order is Noetherian. -/
instance noetherianSpace_withUpperSet : NoetherianSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  exact noetherianSpace_of_isOpen_isUpperSet fun _ ho ↦ isOpen_iff_isUpperSet.mp ho

/-- The Alexandrov topology of upper sets on a well-order is rigid. -/
instance rigidSpace_withUpperSet : RigidSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  apply rigidSpace_of_le_iff_forall_isOpen
  intro x y
  exact ⟨fun h _ ho ↦ isOpen_iff_isUpperSet.mp ho h, fun h ↦
    h _ (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)) self_mem_Ici⟩

/-- The Alexandrov topology of upper sets on a well-order is hereditarily Lindelöf. -/
instance hereditarilyLindelofSpace_withUpperSet :
    HereditarilyLindelofSpace (Topology.WithUpperSet A) :=
  SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- The Alexandrov topology of upper sets on any order is a P-space: a countable intersection
of upper sets is an upper set. -/
instance pSpace_withUpperSet : PSpace (Topology.WithUpperSet A) where
  isOpen_of_isGδ := by
    intro S hs
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ho n))

omit [WellFoundedLT A] in
/-- Every base of the upper-set topology on a linear order contains each principal upper set
`Set.Ici x`, so it has at least as many members as the order has elements. -/
theorem card_le_of_isTopologicalBasis_withUpperSet {B : Set (Set (Topology.WithUpperSet A))}
    (hb : IsTopologicalBasis B) : #A ≤ #B := by
  have mem (x : Topology.WithUpperSet A) : Ici x ∈ B := by
    obtain ⟨U, hU, hx, hu⟩ := hb.exists_subset_of_mem_open (self_mem_Ici (a := x))
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    rwa [show Ici x = U from Subset.antisymm
      (fun _ hy ↦ isOpen_iff_isUpperSet.mp (hb.isOpen hU) hy hx) hu]
  exact mk_le_of_injective (f := fun x : Topology.WithUpperSet A ↦ (⟨Ici x, mem x⟩ : B))
    fun _ _ he ↦ Ici_injective (congrArg Subtype.val he)

omit [WellFoundedLT A] in
/-- If a well-order has cardinality above `𝔠`, the upper-set topology on it has weight above
`𝔠`. -/
theorem not_weightAtMostContinuum_withUpperSet (h : 𝔠 < #A) :
    ¬WeightAtMostContinuum (Topology.WithUpperSet A) := by
  intro hw
  obtain ⟨B, hb, hc⟩ := hw.out
  exact ((h.trans_le (card_le_of_isTopologicalBasis_withUpperSet A hb)).trans_le hc).false

end Alexandrov

/-! ### A well-order of cardinality `𝔠` -/

/-- A copy of `ℝ` carrying a well-order, used as an index set of cardinality `𝔠`. -/
structure ContinuumWellOrder : Type where
  /-- The underlying real number. -/
  val : ℝ

namespace ContinuumWellOrder

open scoped Classical in
noncomputable instance instLinearOrder : LinearOrder ContinuumWellOrder :=
  linearOrderOfSTO WellOrderingRel

/-- The order on `ContinuumWellOrder` is a well-order. -/
instance instWellFoundedLT : WellFoundedLT ContinuumWellOrder :=
  ⟨(IsWellOrder.wf (α := ContinuumWellOrder) (r := WellOrderingRel)).apply⟩

/-- The bijection between `ContinuumWellOrder` and `ℝ`. -/
def equivReal : ContinuumWellOrder ≃ ℝ := ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The cardinality of `ContinuumWellOrder` is `𝔠`. -/
theorem card_eq : #ContinuumWellOrder = 𝔠 := (mk_congr equivReal).trans mk_real

/-- `ContinuumWellOrder` is uncountable. -/
instance instUncountable : Uncountable ContinuumWellOrder := by
  rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, card_eq]
  exact aleph0_lt_continuum.not_ge

end ContinuumWellOrder

end TopologyByExample

end

end _Consolidated_007
