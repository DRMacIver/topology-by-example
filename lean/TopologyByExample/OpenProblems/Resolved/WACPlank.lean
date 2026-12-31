/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.Theorems.SparseTwin012

/-!
# A countably compact WAC-space failing AC

In the product of the closed ordinal intervals up to ω₁ and ω₂, delete the
right edge except for the corner. Points away from the corner have compact
neighbourhoods. When the corner is the only missing closure point, the
different cofinalities force approximation along the compact top edge.
But removing that edge leaves a set whose relatively compact subsets
cannot approach the corner.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.WACPlank

open DowkerAlephTwo (Omega2)
open Opit2Ch57To70

local instance : TopologicalSpace Omega2 := Preorder.topology Omega2
local instance : OrderTopology Omega2 := ⟨rfl⟩

private abbrev L := WithTop OmegaOne
private abbrev H := WithTop Omega2
private instance : CompactSpace L := compactSpace_withTop_of_wellFoundedLT
private instance : CompactSpace H := compactSpace_withTop_of_wellFoundedLT

private abbrev X := {p : L × H // p.1 = ⊤ → p.2 = ⊤}
private def corner : X := ⟨(⊤, ⊤), fun _ ↦ rfl⟩
private def pt (a : OmegaOne) (b : H) : X := ⟨(a, b), fun h ↦ (WithTop.coe_ne_top (a := a) h).elim⟩

private lemma eq_corner {x : X} (h : x.val.1 = ⊤) : x = corner :=
  Subtype.ext (Prod.ext h (x.property h))

private lemma bound (f : OmegaOne → Omega2) : ∃ b, ∀ a, f a < b := by
  by_contra! hn
  have h : IsCofinal (range f) := fun b ↦ by
    obtain ⟨a, ha⟩ := hn b
    exact ⟨_, mem_range_self a, ha⟩
  have hh := (Order.cof_le h).trans mk_range_le
  have hc : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [DowkerAlephTwo.cof_omega2, hc] at hh
  exact (Order.lt_succ _).not_ge hh

private def strip (a : OmegaOne) := {x : X | x.val.1 ≤ (a : L)}
private def edge := {x : X | x.val.2 = ⊤}

private lemma emb : IsInducing (Subtype.val : X → L × H) := ⟨rfl⟩

private lemma compact_strip (a : OmegaOne) : IsCompact (strip a) := by
  let S := {x : L × H | x.1 ≤ (a : L)}
  have hs : IsCompact S := (isClosed_Iic.preimage continuous_fst).isCompact
  refine emb.isCompact_preimage' hs (fun x hx ↦ ?_)
  exact ⟨⟨x, fun h ↦ ((show x.1 ≤ (a : L) from hx).not_gt
    (h.symm ▸ WithTop.coe_lt_top a)).elim⟩, rfl⟩

private lemma compact_edge : IsCompact edge := by
  let S := {x : L × H | x.2 = ⊤}
  have hs : IsCompact S := (isClosed_singleton.preimage continuous_snd).isCompact
  exact emb.isCompact_preimage' hs fun x hx ↦ ⟨⟨x, fun _ ↦ hx⟩, rfl⟩

private lemma cc : CountablyCompactSpace X := by
  refine countablyCompactSpace_of_omegaBounded fun S hs ↦ ?_
  have hc : {a : OmegaOne | (a : L) ∈ (fun x : X ↦ x.val.1) '' S}.Countable :=
    (hs.image _).preimage WithTop.coe_injective
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
  refine ((compact_strip a).union compact_edge).closure_of_subset fun x hx ↦ ?_
  by_cases h : x.val.1 = ⊤
  · exact .inr (x.property h)
  obtain ⟨a', ha'⟩ := WithTop.ne_top_iff_exists.mp h
  exact .inl (ha'.ge.trans (WithTop.coe_le_coe.mpr (ha ⟨x, hx, ha'.symm⟩)))

private lemma tendsto_coe {W : Type} [LinearOrder W] [NoMaxOrder W] [TopologicalSpace W]
    [OrderTopology W] : Tendsto ((↑) : W → WithTop W) atTop (𝓝 ⊤) := by
  refine tendsto_order.mpr ⟨fun x hx ↦ ?_, fun _ h ↦ (not_top_lt h).elim⟩
  obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.ne
  filter_upwards [eventually_gt_atTop a] with y hy using WithTop.coe_lt_coe.mpr hy

private lemma along_edge : Tendsto (fun a ↦ pt a ⊤) atTop (𝓝 corner) :=
  tendsto_subtype_rng.mpr (tendsto_coe.prodMk_nhds tendsto_const_nhds)

private lemma along_row (a : OmegaOne) :
    Tendsto (fun b : Omega2 ↦ pt a b) atTop (𝓝 (pt a ⊤)) :=
  tendsto_subtype_rng.mpr (tendsto_const_nhds.prodMk_nhds tendsto_coe)

private lemma far {B : Set X} (hb : corner ∈ closure B) (a : OmegaOne) (b : Omega2) :
    ∃ x ∈ B, (a : L) < x.val.1 ∧ (b : H) < x.val.2 := by
  have hu : IsOpen {x : X | (a : L) < x.val.1} :=
    isOpen_lt continuous_const continuous_subtypeVal.fst
  have hv : IsOpen {x : X | (b : H) < x.val.2} :=
    isOpen_lt continuous_const continuous_subtypeVal.snd
  obtain ⟨x, hx, hxB⟩ := mem_closure_iff.mp hb _ (hu.inter hv)
    ⟨WithTop.coe_lt_top a, WithTop.coe_lt_top b⟩
  exact ⟨x, hxB, hx⟩

private lemma edge_trace {B : Set X} (hb : corner ∈ closure B) (hn : corner ∉ B)
    (h : ∀ x ∈ closure B, x ≠ corner → x ∈ B) : corner ∈ closure (B ∩ edge) := by
  by_contra he
  obtain ⟨a, ha⟩ := eventually_atTop.1
    (along_edge.eventually (isClosed_closure.isOpen_compl.mem_nhds he))
  have hh (i : OmegaOne) : ∃ b : Omega2, a ≤ i → ∀ j ≥ b, pt i j ∉ B := by
    by_cases hi : a ≤ i
    · have h' : pt i ⊤ ∉ closure B := fun hk ↦ ha i hi (subset_closure
        ⟨h _ hk (fun e ↦ WithTop.coe_ne_top (a := i) (congrArg (fun p : X ↦ p.val.1) e)), rfl⟩)
      obtain ⟨b, hb⟩ := eventually_atTop.1 ((along_row i).eventually
        (isClosed_closure.isOpen_compl.mem_nhds h'))
      exact ⟨b, fun _ j hj hj' ↦ hb j hj (subset_closure hj')⟩
    · exact ⟨Classical.arbitrary _, fun h ↦ (hi h).elim⟩
  choose f hf using hh
  obtain ⟨b, hfb⟩ := bound f
  obtain ⟨x, hx, hx1, hx2⟩ := far hb a b
  have hx' : x.val.1 ≠ ⊤ := fun h ↦ hn (eq_corner h ▸ hx)
  obtain ⟨i, hi⟩ := WithTop.ne_top_iff_exists.mp hx'
  have hai : a ≤ i := (WithTop.coe_lt_coe.mp (hx1.trans_eq hi.symm)).le
  by_cases htop : x.val.2 = ⊤
  · have hpt : x = pt i ⊤ := Subtype.ext (Prod.ext hi.symm htop)
    exact ha i hai (subset_closure ⟨hpt ▸ hx, rfl⟩)
  obtain ⟨j, hj⟩ := WithTop.ne_top_iff_exists.mp htop
  have hp : x = pt i j := Subtype.ext (Prod.ext hi.symm hj.symm)
  exact hf i hai j ((hfb i).trans (WithTop.coe_lt_coe.mp (hx2.trans_eq hj.symm))).le (hp ▸ hx)

private theorem weak : IsWAPFor (fun C : Set X ↦ IsCompact (closure C)) := by
  intro B hn
  obtain ⟨x, hx, hxB⟩ := not_subset.mp (fun h ↦ hn (closure_subset_iff_isClosed.mp h))
  by_cases h : ∀ x ∈ closure B, x ≠ corner → x ∈ B
  · have he : x = corner := by_contra fun h' ↦ hxB (h _ hx h')
    subst x
    exact ⟨corner, ⟨hx, hxB⟩, B ∩ edge, inter_subset_left,
      compact_edge.closure_of_subset inter_subset_right, edge_trace hx hxB h⟩
  push Not at h
  obtain ⟨y, hy, hne, hyB⟩ := h
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp (mt eq_corner hne)
  obtain ⟨b, hab⟩ := exists_gt a
  have hu : IsOpen {p : X | p.val.1 < (b : L)} :=
    isOpen_lt continuous_subtypeVal.fst continuous_const
  refine ⟨y, ⟨hy, hyB⟩, B ∩ strip b, inter_subset_left,
    (compact_strip b).closure_of_subset inter_subset_right, mem_closure_iff.mpr ?_⟩
  intro U ho hU
  obtain ⟨z, ⟨hz, hz'⟩, hzB⟩ := mem_closure_iff.mp hy _ (ho.inter hu)
    ⟨hU, ha.symm.trans_lt (WithTop.coe_lt_coe.mpr hab)⟩
  exact ⟨z, hz, hzB, (show z.val.1 < (b : L) from hz').le⟩

private theorem not_strong : ¬ IsAPFor (fun C : Set X ↦ IsCompact (closure C)) := by
  intro h
  have he : corner ∈ closure (edgeᶜ : Set X) := by
    rw [← closure_closure]
    exact mem_closure_of_tendsto along_edge (.of_forall fun a ↦
      mem_closure_of_tendsto (along_row a) (.of_forall fun b ↦
        show (b : H) ≠ ⊤ from WithTop.coe_ne_top))
  obtain ⟨C, hc, hk, hcorner⟩ := h _ _ ⟨he, fun hn ↦ hn rfl⟩
  have hsel (a : OmegaOne) : ∃ b : Omega2, ∃ p ∈ C, (a : L) < p.val.1 ∧ p.val.2 = b := by
    obtain ⟨p, hp, hpa, -⟩ := far hcorner a (Classical.arbitrary _)
    obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp (show p.val.2 ≠ ⊤ from hc hp)
    exact ⟨b, p, hp, hpa, hb.symm⟩
  choose f g hg ha hf using hsel
  obtain ⟨b, hb⟩ := bound f
  let K := closure C ∩ {p : X | p.val.2 ≤ (b : H)}
  have hgK (a : OmegaOne) : g a ∈ K :=
    ⟨subset_closure (hg a), (hf a).le.trans (WithTop.coe_le_coe.mpr (hb a).le)⟩
  have hk' : IsCompact K := hk.inter_right (isClosed_Iic.preimage continuous_subtypeVal.snd)
  obtain ⟨p, hp, hmax⟩ := hk'.exists_isMaxOn ⟨_, hgK ⊥⟩ continuous_subtypeVal.fst.continuousOn
  have hn : p.val.1 ≠ ⊤ := fun ht ↦ (WithTop.coe_lt_top b).not_ge
    ((p.property ht).ge.trans hp.2)
  obtain ⟨a, hpa⟩ := WithTop.ne_top_iff_exists.mp hn
  exact (ha a).not_ge ((hmax (hgK a)).trans_eq hpa.symm)

/-- TBE-OP-4115. The ordinal plank is countably compact Hausdorff and WAC but fails AC. -/
public theorem op4115 : LvivCountablyCompactWacNotAc :=
  ⟨X, inferInstance, cc, inferInstance, weak, not_strong⟩

end TopologyByExample.OpenProblems.Resolved.WACPlank
