/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Irreducible
import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.TietzeExtension
import all TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import all TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle07
import all TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle08
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle08
public import TopologyByExample.Theorems.Connectedness.Bundle09
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FullNormality
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.MetricAndDimension.Bundle07
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle08
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.PiBase.Bundle04
import all TopologyByExample.Theorems.PiBase.Bundle04
import all TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle18
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
import all TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.PiBase.Bundle05`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PiMoreOrdered
section _Consolidated_001

/-!
# Coverings, embeddings and separation in generalized ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.GeneralizedOrderedSpace

universe u

variable {X : Type u} [t : TopologicalSpace X]

open scoped Interval

private abbrev CCC (X : Type*) [TopologicalSpace X] :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem cofinal [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    (A : Set X) : ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, x ≤ s := by
  by_cases hm : ∃ x ∈ A, ∀ y ∈ A, y ≤ x
  · obtain ⟨x, hx, ht⟩ := hm
    exact ⟨{x}, singleton_subset_iff.mpr hx, countable_singleton _,
      fun y hy ↦ ⟨x, rfl, ht y hy⟩⟩
  push Not at hm
  let F := {U : Set X | ∃ a b : X, b ∈ A ∧ U = Ioo a b ∧ U.Nonempty}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hc := ccc M (by
    intro U hu
    obtain ⟨a, b, -, rfl, hn⟩ := hM hu
    exact ⟨(SatV1.isOpen_Ioi_of_convex_nhds h a).inter
      (SatV1.isOpen_Iio_of_convex_nhds h b), hn⟩) hd
  have := hc.to_subtype
  choose l r hr he hn using fun U : M ↦ hM U.property
  refine ⟨range r, range_subset_iff.mpr hr, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hxa⟩ := hm x hx
  obtain ⟨b, hb, hab⟩ := hm a ha
  obtain ⟨c, hc, hbc⟩ := hm b hb
  by_contra! hno
  have hdisj (U : Set X) (hu : U ∈ M) : Disjoint (Ioo a c) U := by
    apply disjoint_left.mpr
    intro y hy hyu
    let V : M := ⟨U, hu⟩
    have hy' : y ∈ Ioo (l V) (r V) := he V ▸ (show y ∈ V.val from hyu)
    exact (hno _ (mem_range_self V)).not_ge (hxa.trans (hy.1.trans hy'.2)).le
  have hu := hmax (Ioo a c) ⟨a, c, hc, rfl, b, hab, hbc⟩ hdisj
  exact disjoint_left.mp (hdisj _ hu) (show b ∈ Ioo a c from ⟨hab, hbc⟩) ⟨hab, hbc⟩

private theorem coinitial [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    (A : Set X) : ∃ S ⊆ A, S.Countable ∧ ∀ x ∈ A, ∃ s ∈ S, s ≤ x := by
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  exact cofinal (dual h) ccc A

/-- On either side of each point of a countable dense set take a countable approximation
to the subspace in the order. -/
theorem hereditarilySeparable [h : GeneralizedOrderedSpace X] [SeparableSpace X] :
    HereditarilySeparableSpace X := by
  obtain ⟨o, ho⟩ := h.out
  have hc := countableChainCondition_of_separableSpace (X := X)
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have := hd.to_subtype
  constructor
  intro A
  choose L hl hlc hle using fun d : D ↦ cofinal ho hc (A ∩ Iic d.val)
  choose R hr hrc hre using fun d : D ↦ coinitial ho hc (A ∩ Ici d.val)
  let S := ⋃ d : D, L d ∪ R d
  have hs : S.Countable := countable_iUnion fun d ↦ (hlc d).union (hrc d)
  refine ⟨Subtype.val ⁻¹' S, hs.preimage Subtype.val_injective, fun x ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, hv', hsub⟩ := ho x.val U hu
  obtain ⟨d, hdv, hdd⟩ := mem_closure_iff_nhds.mp (hD x.val) V hv
  let p : D := ⟨d, hdd⟩
  rcases le_total x.val d with hxd | hdx
  · obtain ⟨s, hs, hxs⟩ := hle p x.val ⟨x.property, hxd⟩
    exact ⟨s, hsub (hv'.out (mem_of_mem_nhds hv) hdv ⟨hxs, (hl p hs).2⟩),
      ⟨s, (hl p hs).1⟩, mem_iUnion.mpr ⟨p, Or.inl hs⟩, rfl⟩
  · obtain ⟨s, hs, hsx⟩ := hre p x.val ⟨x.property, hdx⟩
    exact ⟨s, hsub (hv'.out hdv (mem_of_mem_nhds hv) ⟨(hr p hs).2, hsx⟩),
      ⟨s, (hr p hs).1⟩, mem_iUnion.mpr ⟨p, Or.inr hs⟩, rfl⟩

private theorem pairs [LinearOrder X] [T1Space X] (h : ConvexBasis X) (ccc : CCC X)
    {ι : Type*} (U : ι → Set X) (p : X) :
    ∃ J : Set ι, J.Countable ∧ ∀ x : X, (∃ i j, [[p, x]] ⊆ U i ∪ U j) →
      ∃ i ∈ J, x ∈ U i := by
  let A := {x : X | ∃ i j, [[p, x]] ⊆ U i ∪ U j}
  obtain ⟨L, hl, hlc, hle⟩ := cofinal h ccc A
  obtain ⟨R, hr, hrc, hre⟩ := coinitial h ccc A
  have := (hlc.union hrc).to_subtype
  choose i j hij using fun s : ↥(L ∪ R) ↦ union_subset hl hr s.property
  refine ⟨range i ∪ range j, (countable_range i).union (countable_range j), fun x hx ↦ ?_⟩
  have he : ∃ s : ↥(L ∪ R), x ∈ [[p, s.val]] := by
    rcases le_total p x with hpx | hxp
    · obtain ⟨s, hs, hxs⟩ := hle x hx
      exact ⟨⟨s, Or.inl hs⟩, mem_uIcc.mpr (Or.inl ⟨hpx, hxs⟩)⟩
    · obtain ⟨s, hs, hsx⟩ := hre x hx
      exact ⟨⟨s, Or.inr hs⟩, mem_uIcc.mpr (Or.inr ⟨hsx, hxp⟩)⟩
  obtain ⟨s, hs⟩ := he
  exact (hij s hs).elim (fun hx ↦ ⟨i s, Or.inl (mem_range_self _), hx⟩)
    fun hx ↦ ⟨j s, Or.inr (mem_range_self _), hx⟩

/-- A maximal disjoint family of interiors of convex refinements is countable.
Pairs of cover members reach every point from one of those interiors. -/
theorem hereditarilyLindelof [h : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : HereditarilyLindelofSpace X := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨fun A _ ↦ isLindelof_of_countable_subcover fun {ι} U hu hU ↦ ?_⟩
  let F := {W : Set X | W.Nonempty ∧ ∃ V : Set X, W = interior V ∧ OrdConnected V ∧
    ∃ i, V ⊆ U i}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hc := ccc M (by
    intro W hw
    obtain ⟨hne, V, rfl, -⟩ := hM hw
    exact ⟨isOpen_interior, hne⟩) hd
  have := hc.to_subtype
  choose p hp using fun W : M ↦ (hM W.property).1
  choose J hj hj' using fun W : M ↦ pairs ho ccc U (p W)
  refine ⟨⋃ W, J W, countable_iUnion hj, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hU hx)
  obtain ⟨V, hv, hov, hs⟩ := ho x _ ((hu i).mem_nhds hi)
  have hf : interior V ∈ F :=
    ⟨⟨x, mem_interior_iff_mem_nhds.mpr hv⟩, V, rfl, hov, i, hs⟩
  have he : ∃ W ∈ M, ¬ Disjoint (interior V) W := by
    by_contra! hn
    exact (not_disjoint_iff_nonempty_inter.mpr
      ⟨x, mem_interior_iff_mem_nhds.mpr hv, mem_interior_iff_mem_nhds.mpr hv⟩)
      (hn _ (hmax _ hf hn))
  obtain ⟨W, hw, hdw⟩ := he
  obtain ⟨y, hy, hyw⟩ := not_disjoint_iff_nonempty_inter.mp hdw
  let w : M := ⟨W, hw⟩
  obtain ⟨-, B, heq, hb, j, hbj⟩ := hM hw
  have hwb : W ⊆ B := heq ▸ interior_subset
  have hxy : [[p w, x]] ⊆ U j ∪ U i :=
    (uIcc_subset_uIcc_union_uIcc (b := y)).trans
      (union_subset_union ((hb.uIcc_subset (hwb (hp w)) (hwb hyw)).trans hbj)
        ((hov.uIcc_subset (interior_subset hy) (mem_of_mem_nhds hv)).trans hs))
  obtain ⟨k, hk, hxk⟩ := hj' w x ⟨j, i, hxy⟩
  exact mem_iUnion₂.mpr ⟨k, mem_iUnion.mpr ⟨w, hk⟩, hxk⟩

private theorem oneSide [LinearOrder X] [T1Space X] (h : ConvexBasis X) {x : X}
    {V : Set X} (hv : V ∈ 𝓝 x) (ho : OrdConnected V) :
    ∃ f : X → ℝ, Continuous f ∧ Monotone f ∧ (∀ y, f y ∈ Icc 0 1) ∧
      f x = 1 ∧ ∀ y ≤ x, y ∉ V → f y = 0 := by
  by_cases ha : ∃ a ∈ V, a < x
  · obtain ⟨a, hav, hax⟩ := ha
    have ht : @OrderTopology X (Preorder.topology X) _ :=
      @OrderTopology.mk X (Preorder.topology X) _ rfl
    obtain ⟨g, hg, hm, hb, hga, hgx⟩ :=
      @PolishSpaces.exists_continuous_monotone_zero_one X (Preorder.topology X) _ ht a x hax
    have hi : @Continuous X X t (Preorder.topology X) id :=
      continuous_id_iff_le.mpr (finer h)
    refine ⟨g, @Continuous.comp _ _ _ t (Preorder.topology X) _ _ _ hg hi,
      hm, hb, hgx, fun y hy hn ↦ ?_⟩
    have hya : y ≤ a := le_of_not_ge fun hay ↦ hn (ho.out hav (mem_of_mem_nhds hv) ⟨hay, hy⟩)
    exact le_antisymm ((hm hya).trans hga.le) (hb y).1
  push Not at ha
  have hc : IsClopen (Ici x) := by
    refine ⟨isOpen_compl_iff.mp ?_, isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_⟩
    · rw [compl_Ici]
      exact SatV1.isOpen_Iio_of_convex_nhds h x
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hxy
    · exact mem_of_superset hv ha
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h x).mem_nhds hxy) Ioi_subset_Ici_self
  refine ⟨(Ici x).indicator (fun _ ↦ (1 : ℝ)), hc.continuous_indicator continuous_const,
    fun a b hab ↦ ?_, fun y ↦ ?_, indicator_of_mem le_rfl _, fun y hy hn ↦ ?_⟩
  · simp only [indicator, mem_Ici]
    split_ifs with hxa hxb
    · exact le_rfl
    · exact (hxb (hxa.trans hab)).elim
    · exact zero_le_one
    · exact le_rfl
  · simp only [indicator, mem_Icc]
    split <;> simp
  exact indicator_of_notMem (show y ∉ Ici x from fun hxy ↦
    hn ((le_antisymm hy hxy).symm ▸ mem_of_mem_nhds hv)) _

private theorem bump [LinearOrder X] [T1Space X] (h : ConvexBasis X) {x : X}
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ f : X → ℝ, Continuous f ∧ Monotone f ∧ (∀ y, |f y| ≤ 1) ∧
      |f x| < 1 ∧ ∀ y, |f y| < 1 → y ∈ U := by
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  obtain ⟨f, hf, hm, hb, hx, hl⟩ := oneSide h hv ho
  obtain ⟨g, hg, hn, hc, hy, hr⟩ := oneSide (dual h) hv ho.dual
  refine ⟨fun y ↦ f y - g y, hf.sub hg, fun a b hab ↦ sub_le_sub (hm hab) (hn hab),
    fun y ↦ abs_le.mpr ?_, by simp [hx, hy], fun y hfy ↦ ?_⟩
  · exact ⟨by linarith [(hb y).1, (hc y).2], by linarith [(hb y).2, (hc y).1]⟩
  apply hs
  by_contra hny
  rcases le_total y x with hle | hle
  · have he : g y = 1 := le_antisymm (hc y).2 (hy.ge.trans (hn hle))
    simp [hl y hle hny, he] at hfy
  · have he : f y = 1 := le_antisymm (hb y).2 (hx.ge.trans (hm hle))
    simp [hr y hle hny, he] at hfy

private theorem countableBumps [LinearOrder X] [T1Space X] [SecondCountableTopology X]
    [Nonempty X] (h : ConvexBasis X) :
    ∃ f : ℕ → X → ℝ, (∀ n, Continuous (f n) ∧ Monotone (f n) ∧ ∀ y, |f n y| ≤ 1) ∧
      ∀ x : X, ∀ U ∈ 𝓝 x, ∃ n, |f n x| < 1 ∧ ∀ y, |f n y| < 1 → y ∈ U := by
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis X
  have := hb.to_subtype
  choose g hg hm hc hx hs using fun (V : B) (x : V.val) ↦
    bump h ((hB.isOpen V.property).mem_nhds x.property)
  let W (V : B) (x : V.val) := {y | |g V x y| < 1}
  choose D hd hd' using fun V : B ↦ (HereditarilyLindelofSpace.isLindelof V.val
    ).elim_countable_subcover (W V)
      (fun x ↦ isOpen_lt (hg V x).abs continuous_const)
      (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hx V ⟨y, hy⟩⟩)
  have (V : B) : Countable (D V) := (hd V).to_subtype
  let I := Σ V : B, ↥(D V)
  have aux (x : X) (U : Set X) (hu : U ∈ 𝓝 x) : ∃ i : I, x ∈ W i.1 i.2 ∧ i.1.val ⊆ U := by
    obtain ⟨V, hv, hxv, hsub⟩ := hB.mem_nhds_iff.mp hu
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hd' ⟨V, hv⟩ hxv)
    exact ⟨⟨⟨V, hv⟩, ⟨y, hy⟩⟩, hyx, hsub⟩
  have : Nonempty I := (aux (Classical.arbitrary X) univ univ_mem).nonempty
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ g (e n).1 (e n).2, fun n ↦ ⟨hg _ _, hm _ _, hc _ _⟩, fun x U hu ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := aux x U hu
  obtain ⟨n, hn⟩ := he i
  refine ⟨n, ?_⟩
  dsimp only
  rw [hn]
  exact ⟨hi, fun y hy ↦ hi' (hs _ _ y hy)⟩

/-- A positive weighted sum of countably many monotone functions retains their topology. -/
theorem embedsReal [h : GeneralizedOrderedSpace X] [SecondCountableTopology X] :
    EmbeddableInRealLine X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact PolishSpaces.embeddableInRealLine_of_isEmpty
  | inr hne =>
    obtain ⟨o, ho⟩ := h.out
    obtain ⟨f, hf, hm⟩ := countableBumps ho
    let w (n : ℕ) := (1 / 2 : ℝ) ^ n
    let g (n : ℕ) (x : X) := w n * f n x
    let F (x : X) := ∑' n, g n x
    have hw (n : ℕ) : 0 < w n := by unfold w; positivity
    have hb (n : ℕ) (x : X) : ‖g n x‖ ≤ w n := by
      rw [Real.norm_eq_abs, show g n x = _ from rfl, abs_mul, abs_of_pos (hw n)]
      exact mul_le_of_le_one_right (hw n).le ((hf n).2.2 x)
    have hs (x : X) : Summable (fun n ↦ g n x) :=
      Summable.of_norm_bounded summable_geometric_two (fun n ↦ hb n x)
    have hF : Continuous F :=
      continuous_tsum (fun n ↦ continuous_const.mul (hf n).1) summable_geometric_two hb
    have diff (n : ℕ) {x y : X} (hxy : x ≤ y) :
        w n * (f n y - f n x) ≤ F y - F x := by
      rw [mul_sub, show F y - F x = _ from ((hs y).tsum_sub (hs x)).symm]
      exact ((hs y).sub (hs x)).le_tsum n fun k _ ↦
        sub_nonneg.mpr (mul_le_mul_of_nonneg_left ((hf k).2.1 hxy) (hw k).le)
    refine ⟨F, IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
      le_antisymm (hF.tendsto x).le_comap fun U hu ↦ ?_)⟩
    obtain ⟨n, hn, hnu⟩ := hm x U hu
    let ε := w n * (1 - |f n x|)
    have he : 0 < ε := mul_pos (hw n) (sub_pos.mpr hn)
    refine mem_comap.mpr ⟨Ioo (F x - ε) (F x + ε),
      Ioo_mem_nhds (sub_lt_self _ he) (lt_add_of_pos_right _ he), fun y hy ↦ hnu y ?_⟩
    change F x - ε < F y ∧ F y < F x + ε at hy
    have ha : w n * |f n y - f n x| < ε := by
      rcases le_total x y with hxy | hxy
      · rw [abs_of_nonneg (sub_nonneg.mpr ((hf n).2.1 hxy))]
        exact (diff n hxy).trans_lt (sub_lt_iff_lt_add'.mpr hy.2)
      · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr ((hf n).2.1 hxy))]
        exact (diff n hxy).trans_lt (sub_lt_comm.mp hy.1)
    have hh := (mul_lt_mul_iff_right₀ (hw n)).mp ha
    exact (sub_lt_sub_iff_right _).mp ((abs_sub_abs_le_abs_sub (f n y) (f n x)).trans_lt hh)

private theorem cut [LinearOrder X] [T1Space X] [TotallyDisconnectedSpace X] (h : ConvexBasis X)
    {a b : X} (hab : a < b) : ∃ W : Set X, IsClopen W ∧ Ici b ⊆ W ∧ W ⊆ Ioi a := by
  have hn : ¬ IsPreconnected (Icc a b) := fun hc ↦
    hab.ne (hc.subsingleton (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le))
  unfold IsPreconnected at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, hnu, hnv, hd⟩ := hn
  have aux : ∃ P Q : Set X, IsOpen P ∧ IsOpen Q ∧ Icc a b ⊆ P ∪ Q ∧
      a ∈ P ∧ (Icc a b ∩ Q).Nonempty ∧ ∀ x ∈ Icc a b, x ∈ P → x ∉ Q := by
    rcases hs (left_mem_Icc.mpr hab.le) with ha | ha
    · exact ⟨U, V, hu, hv, hs, ha, hnv, fun x hx hxu hxv ↦
        not_nonempty_iff_eq_empty.mpr hd ⟨x, hx, hxu, hxv⟩⟩
    · exact ⟨V, U, hv, hu, union_comm U V ▸ hs, ha, hnu,
        fun x hx hxv hxu ↦ not_nonempty_iff_eq_empty.mpr hd ⟨x, hx, hxu, hxv⟩⟩
  obtain ⟨P, Q, hp, hq, hsub, ha, ⟨z, hz, hzq⟩, hd⟩ := aux
  have haz : a < z := hz.1.lt_of_ne fun e ↦ hd z hz (e ▸ ha) hzq
  let W := (Ioi a ∩ Q) ∪ Ioi z
  have hzW : Ici z ⊆ W := by
    intro x hx
    rcases (show z ≤ x from hx).eq_or_lt with rfl | hzx
    · exact Or.inl ⟨haz, hzq⟩
    exact Or.inr hzx
  refine ⟨W, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    ((SatV1.isOpen_Ioi_of_convex_nhds h a).inter hq).union
      (SatV1.isOpen_Ioi_of_convex_nhds h z)⟩,
    (Ici_subset_Ici.mpr hz.2).trans hzW, union_subset inter_subset_left (Ioi_subset_Ioi haz.le)⟩
  intro x hx
  have hxz : x < z := lt_of_not_ge fun hxz ↦ hx (hzW hxz)
  rcases lt_or_ge x a with hxa | hax
  · exact mem_of_superset ((SatV1.isOpen_Iio_of_convex_nhds h a).mem_nhds hxa)
      fun y hy hyw ↦ hyw.elim (fun h ↦ hy.not_ge h.1.le) fun h ↦ hy.not_ge (haz.trans h).le
  have hxp : x ∈ P := by
    rcases hax.eq_or_lt with rfl | hax
    · exact ha
    exact (hsub ⟨hax.le, hxz.le.trans hz.2⟩).resolve_right fun hxq ↦ hx (Or.inl ⟨hax, hxq⟩)
  refine mem_of_superset ((hp.inter (SatV1.isOpen_Iio_of_convex_nhds h z)).mem_nhds
    ⟨hxp, hxz⟩) fun y hy hyw ↦ ?_
  exact hyw.elim (fun hy' ↦ hd y ⟨hy'.1.le, hy.2.le.trans hz.2⟩ hy.1 hy'.2)
    fun h ↦ hy.2.not_ge h.le

private theorem upperCut [LinearOrder X] [T1Space X] [TotallyDisconnectedSpace X]
    (h : ConvexBasis X) {A C : Set X} (ha : IsClosed (A ∩ C)) (hc : IsOpen C) :
    ∃ W : Set X, IsClopen W ∧ A ∩ C ⊆ W ∧ ∀ x ∈ W, ∃ y ∈ C, y ≤ x := by
  by_cases hlow : ∃ s ∈ C, ∀ y ∈ A ∩ C, s < y
  · obtain ⟨s, hsc, hs⟩ := hlow
    have hsa : s ∉ A ∩ C := fun hsa ↦ (hs s hsa).false
    obtain ⟨V, hv, hov, hsub⟩ := h s _ ((hc.inter ha.isOpen_compl).mem_nhds ⟨hsc, hsa⟩)
    by_cases ht : ∃ t ∈ V, s < t
    · obtain ⟨t, htv, hst⟩ := ht
      obtain ⟨W, hw, htw, hws⟩ := cut h hst
      refine ⟨W, hw, fun y hy ↦ htw (le_of_not_ge fun hyt ↦ ?_),
        fun x hx ↦ ⟨s, hsc, (hws hx).le⟩⟩
      exact (hsub (hov.out (mem_of_mem_nhds hv) htv ⟨(hs _ hy).le, hyt⟩)).2 hy
    push Not at ht
    refine ⟨Ioi s, ⟨isOpen_compl_iff.mp ?_, SatV1.isOpen_Ioi_of_convex_nhds h s⟩,
      fun y hy ↦ hs y hy, fun x hx ↦ ⟨s, hsc, hx.le⟩⟩
    rw [compl_Ioi]
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    rcases (show x ≤ s from hx).eq_or_lt with rfl | hxs
    · exact mem_of_superset hv ht
    exact mem_of_superset ((SatV1.isOpen_Iio_of_convex_nhds h s).mem_nhds hxs) Iio_subset_Iic_self
  push Not at hlow
  let W := {x : X | ∃ y ∈ C, y ≤ x}
  refine ⟨W, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_iff_mem_nhds.mpr ?_⟩, fun x hx ↦ ⟨x, hx.2, le_rfl⟩, fun _ hx ↦ hx⟩
  · intro x hx
    have hxa : x ∉ A ∩ C := fun ha ↦ hx ⟨x, ha.2, le_rfl⟩
    obtain ⟨V, hv, hov, hsub⟩ := h x _ (ha.isOpen_compl.mem_nhds hxa)
    refine mem_of_superset hv fun y hy ⟨z, hz, hzy⟩ ↦ ?_
    obtain ⟨w, hw, hwz⟩ := hlow z hz
    have hxw : x ≤ w := le_of_not_ge fun hwx ↦ hx ⟨w, hw.2, hwx⟩
    exact hsub (hov.out (mem_of_mem_nhds hv) hy ⟨hxw, hwz.trans hzy⟩) hw
  · rintro x ⟨y, hy, hyx⟩
    rcases hyx.eq_or_lt with rfl | hyx
    · exact mem_of_superset (hc.mem_nhds hy) fun z hz ↦ ⟨z, hz, le_rfl⟩
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h y).mem_nhds hyx)
      fun _ hz ↦ ⟨y, hy, hz.le⟩

omit t in
private theorem oneComponent [LinearOrder X] {A V : Set X}
    (hv : OrdConnected V) (hs : V ⊆ Aᶜ) (x : X) (hx : x ∈ V)
    {C D : Set X} (hc : OrdConnected C) (hd : OrdConnected D)
    (hcv : (V ∩ C).Nonempty) (hdv : (V ∩ D).Nonempty)
    (hca : ∃ a ∈ A ∩ C, x ≤ a) (hda : ∃ a ∈ A ∩ D, x ≤ a) : (C ∩ D).Nonempty := by
  obtain ⟨y, hy, hyc⟩ := hcv
  obtain ⟨z, hz, hzd⟩ := hdv
  obtain ⟨a, ha, hxa⟩ := hca
  obtain ⟨b, hb, hxb⟩ := hda
  rcases le_total y z with hyz | hzy
  · have hza : z ≤ a := le_of_not_ge fun haz ↦ hs (hv.out hx hz ⟨hxa, haz⟩) ha.1
    exact ⟨z, hc.out hyc ha.2 ⟨hyz, hza⟩, hzd⟩
  have hyb : y ≤ b := le_of_not_ge fun hby ↦ hs (hv.out hx hy ⟨hxb, hby⟩) hb.1
  exact ⟨y, hyc, hd.out hzd hb.2 ⟨hzy, hyb⟩⟩

omit t in
private theorem meets [LinearOrder X] {U C D : Set X} {a b : X}
    (ha : C = ordConnectedComponent U a) (hb : D = ordConnectedComponent U b)
    (hne : (C ∩ D).Nonempty) : C = D := by
  subst C D
  obtain ⟨y, hy, hy'⟩ := hne
  exact (ordConnectedComponent_eq hy).trans (ordConnectedComponent_eq hy').symm

/-- Clip both ends of each convex component meeting the first closed set.
Only two such components can meet a convex neighbourhood avoiding that set. -/
theorem ultranormal [h : GeneralizedOrderedSpace X] [TotallyDisconnectedSpace X] :
    UltranormalSpace X := by
  obtain ⟨o, ho⟩ := h.out
  constructor
  intro A B ha hb hd
  let M := ordConnectedComponent Bᶜ '' A
  have aux (C : M) : IsOpen C.val ∧ OrdConnected C.val ∧ IsClosed (A ∩ C.val) ∧
      C.val ⊆ Bᶜ ∧ (A ∩ C.val).Nonempty := by
    obtain ⟨C, a, hac, rfl⟩ := C
    have hmem (x : X) (hx : x ∉ B) : ordConnectedComponent Bᶜ x ∈ 𝓝 x := by
      obtain ⟨V, hv, hv', hsub⟩ := ho x _ (hb.isOpen_compl.mem_nhds hx)
      exact mem_of_superset hv (subset_ordConnectedComponent (mem_of_mem_nhds hv) hsub)
    refine ⟨isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_, inferInstance,
      isClosed_of_closure_subset fun x hx ↦ ?_, ordConnectedComponent_subset,
      a, hac, self_mem_ordConnectedComponent.mpr (disjoint_left.mp hd hac)⟩
    · change ordConnectedComponent Bᶜ a ∈ 𝓝 x
      rw [ordConnectedComponent_eq hx]
      exact hmem x (ordConnectedComponent_subset hx)
    have hxa := ha.closure_subset_iff.mpr inter_subset_left hx
    obtain ⟨y, hy, -, hy'⟩ :=
      mem_closure_iff_nhds.mp hx _ (hmem x (disjoint_left.mp hd hxa))
    exact ⟨hxa, mem_ordConnectedComponent_trans hy' (mem_ordConnectedComponent_comm.mp hy)⟩
  have clip (C : M) : ∃ W : Set X, IsClopen W ∧ A ∩ C.val ⊆ W ∧ W ⊆ C.val := by
    obtain ⟨hc, hv, hc', -⟩ := aux C
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    have : TotallyDisconnectedSpace Xᵒᵈ := inferInstanceAs (TotallyDisconnectedSpace X)
    obtain ⟨W, hw, hs, hl⟩ := upperCut ho hc' hc
    obtain ⟨Z, hz, ht, hr⟩ := upperCut (dual ho) hc' hc
    refine ⟨W ∩ Z, hw.inter hz, subset_inter hs ht, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hyx⟩ := hl x hx.1
    obtain ⟨z, hz, hxz⟩ := hr x hx.2
    exact hv.out hy hz ⟨hyx, hxz⟩
  choose W hw hs ht using clip
  have hsub : A ⊆ ⋃ C, W C := fun a hac ↦ mem_iUnion.mpr
    ⟨⟨_, a, hac, rfl⟩, hs _ ⟨hac, self_mem_ordConnectedComponent.mpr (disjoint_left.mp hd hac)⟩⟩
  refine ⟨⋃ C, W C, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    isOpen_iUnion fun C ↦ (hw C).2⟩, hsub, fun b hb hbw ↦ ?_⟩
  · intro x hx
    obtain ⟨V, hv, hv', hvs⟩ := ho x _ (ha.isOpen_compl.mem_nhds (mt (@hsub x) hx))
    let L := {C : M | (V ∩ C.val).Nonempty ∧ ∃ a ∈ A ∩ C.val, a ≤ x}
    let R := {C : M | (V ∩ C.val).Nonempty ∧ ∃ a ∈ A ∩ C.val, x ≤ a}
    have he (C D : M) (hn : (C.val ∩ D.val).Nonempty) : C = D := by
      obtain ⟨a, -, hca⟩ := C.property
      obtain ⟨b, -, hdb⟩ := D.property
      exact Subtype.ext (meets hca.symm hdb.symm hn)
    have hl : L.Subsingleton := fun C hc D hd ↦ he C D
      (oneComponent (X := Xᵒᵈ) hv'.dual hvs x (mem_of_mem_nhds hv)
        (aux C).2.1.dual (aux D).2.1.dual hc.1 hd.1 hc.2 hd.2)
    have hr : R.Subsingleton := fun C hc D hd ↦ he C D
      (oneComponent hv' hvs x (mem_of_mem_nhds hv) (aux C).2.1 (aux D).2.1 hc.1 hd.1 hc.2 hd.2)
    have hf := (hl.finite.union hr.finite).isClosed_biUnion (fun C _ ↦ (hw C).1)
    have hx' : x ∉ ⋃ C ∈ L ∪ R, W C := fun hm ↦ hx (iUnion₂_subset_iUnion _ _ hm)
    refine mem_of_superset (inter_mem hv (hf.isOpen_compl.mem_nhds hx')) fun y hy hyw ↦ ?_
    obtain ⟨C, hc⟩ := mem_iUnion.mp hyw
    obtain ⟨a, hac⟩ := (aux C).2.2.2.2
    have hvc : (V ∩ C.val).Nonempty := ⟨y, hy.1, ht C hc⟩
    refine hy.2 (mem_iUnion₂.mpr ⟨C, ?_, hc⟩)
    exact (le_total a x).imp (fun h ↦ ⟨hvc, a, hac, h⟩) (fun h ↦ ⟨hvc, a, hac, h⟩)
  obtain ⟨C, hc⟩ := mem_iUnion.mp hbw
  exact (aux C).2.2.2.1 (ht C hc) hb

end TopologyByExample.GeneralizedOrderedSpace

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiOrder4
section _Consolidated_002

/-!
# Separation in locally orderable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.LocallyOrderableSpace


universe u

variable {X : Type u} [TopologicalSpace X]

private theorem closedChart [LocallyOrderableSpace X] [RegularSpace X] (x : X)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ F ∈ 𝓝 x, IsClosed F ∧ F ⊆ U ∧ CompletelyNormalSpace F ∧ GeneralizedOrderedSpace F := by
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  have he := IsEmbedding.inclusion (hs.trans inter_subset_right : F ⊆ V)
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  exact ⟨F, hf, hc, hs.trans inter_subset_left, he.isInducing.completelyNormalSpace,
    generalizedOrdered_of_embedding he⟩

/-- Paste a separating function on a closed chart to the constant one outside it. -/
theorem tychonoff [LocallyOrderableSpace X] [RegularSpace X] :
    CompletelyRegularSpace X ∧ T2Space X := by
  classical
  have := locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  refine ⟨⟨fun x K hk hx ↦ ?_⟩, inferInstance⟩
  obtain ⟨F, hf, hc, hs, hn, ht⟩ := closedChart x (hk.isOpen_compl.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨g, hg, hgp, hg1⟩ := CompletelyRegularSpace.completely_regular p
    (Subtype.val ⁻¹' (interior F)ᶜ) (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  let f (y : X) := if hy : y ∈ F then g ⟨y, hy⟩ else 1
  have he : EqOn f 1 (interior F)ᶜ := by
    intro y hy
    dsimp [f]
    split
    · exact hg1 hy
    rfl
  refine ⟨f, ?_, (dite_eq_left p.property).trans hgp, fun y hy ↦
    he (fun h ↦ hs (interior_subset h) hy)⟩
  have hu : F ∪ (interior F)ᶜ = univ := eq_univ_of_forall fun y ↦
    or_iff_not_imp_right.mpr fun h ↦ interior_subset (of_not_not h)
  rw [← continuousOn_univ, ← hu,
    continuousOn_union_iff_of_isClosed hc isOpen_interior.isClosed_compl]
  refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_,
    (continuousOn_congr he).mpr continuousOn_const⟩
  exact hg.congr fun y ↦ by simp [domRestrict, f]

/-- A clopen subset of a closed neighbourhood lying in its interior is clopen globally. -/
theorem zeroDimensional [LocallyOrderableSpace X] [TotallyDisconnectedSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx hu ↦ ?_
  obtain ⟨F, hf, hc, hs, -, ht⟩ := closedChart x (hu.mem_nhds hx)
  let p : F := ⟨x, mem_of_mem_nhds hf⟩
  obtain ⟨W, hw, hp, hi⟩ := (GeneralizedOrderedSpace.ultranormal (X := F)).out
    {p} (Subtype.val ⁻¹' (interior F)ᶜ) isClosed_singleton
    (isOpen_interior.isClosed_compl.preimage continuous_subtypeVal)
    (disjoint_singleton_left.mpr fun h ↦ h (mem_interior_iff_mem_nhds.mpr hf))
  refine ⟨Subtype.val '' W, ⟨hc.isClosedMap_subtypeVal _ hw.1, ?_⟩, ⟨p, hp rfl, rfl⟩,
    image_subset_iff.mpr fun y _ ↦ hs y.property⟩
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hw.2
  have eq : Subtype.val '' W = V ∩ interior F := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz, by_contra fun h ↦ hi h hz⟩
    · rintro ⟨hy, hy'⟩
      exact ⟨⟨y, interior_subset hy'⟩, he ▸ (show (⟨y, interior_subset hy'⟩ : F) ∈
        Subtype.val ⁻¹' V from hy), rfl⟩
  rw [eq]
  exact hv.inter isOpen_interior

/-- A locally finite closed cover by hereditarily normal spaces restricts to each subspace. -/
theorem completelyNormal [LocallyOrderableSpace X] [T2Space X] [ParacompactSpace X] :
    CompletelyNormalSpace X ∧ T2Space X := by
  choose F hf hc _ hn _ using fun x : X ↦ closedChart x (U := univ) univ_mem
  obtain ⟨V, -, hv, hl, hs⟩ := precise_refinement (fun x ↦ interior (F x))
    (fun _ ↦ isOpen_interior) (eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hf x)⟩)
  refine ⟨completelyNormalSpace_iff_forall_normalSpace.mpr fun S ↦ ?_, inferInstance⟩
  let G (x : X) := (Subtype.val : S → X) ⁻¹' closure (V x)
  have (x : X) : NormalSpace (G x) := by
    let f (z : G x) : F x := ⟨z.val.val,
      closure_minimal ((hs x).trans interior_subset) (hc x) z.property⟩
    have he' : IsEmbedding ((Subtype.val : F x → X) ∘ f) :=
      by
        change IsEmbedding ((Subtype.val : S → X) ∘ (Subtype.val : G x → S))
        exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    have he : IsEmbedding f := IsEmbedding.of_comp
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _) continuous_subtypeVal he'
    have := he.isInducing.completelyNormalSpace
    infer_instance
  apply normalSpace_of_locallyFinite_closed_cover G
    (fun _ ↦ isClosed_closure.preimage continuous_subtypeVal)
    (hl.closure.preimage_continuous continuous_subtypeVal)
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y.val : y.val ∈ ⋃ x, V x)
  exact mem_iUnion.mpr ⟨x, subset_closure hx⟩

private theorem splitClosed {I : Set X} (hi : IsClosed I) (hn : ¬ IsPreconnected I)
    {x : X} (hx : x ∈ I) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ I = A ∪ B ∧ Disjoint A B ∧ x ∈ A ∧ B.Nonempty := by
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed hi] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, hd, hn, hn'⟩ := hn
  obtain ⟨a, ha, hau⟩ := not_subset.mp hn
  obtain ⟨b, hb, hbv⟩ := not_subset.mp hn'
  have he : I = I ∩ U ∪ I ∩ V := by rw [← inter_union_distrib_left, inter_eq_left.mpr hs]
  have hd' : Disjoint (I ∩ U) (I ∩ V) := hd.mono inter_subset_right inter_subset_right
  rcases hs hx with h | h
  · exact ⟨_, _, hi.inter hu, hi.inter hv, he, hd', ⟨hx, h⟩, a, ha, (hs ha).resolve_left hau⟩
  · exact ⟨_, _, hi.inter hv, hi.inter hu, he.trans (union_comm _ _), hd'.symm,
      ⟨hx, h⟩, b, hb, (hs hb).resolve_right hbv⟩

private theorem endpoint [PreconnectedSpace X] {a b : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y)
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (he : I = A ∪ B)
    (hd : Disjoint A B) (hne : A.Nonempty) (hne' : B.Nonempty) : a ∈ A ∨ b ∈ A := by
  by_contra! hn
  have ho : IsOpen A := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have hx' : x ∈ I := he.symm ▸ Or.inl hx
    refine mem_of_superset (inter_mem (hi x hx' (ne_of_mem_of_not_mem hx hn.1)
      (ne_of_mem_of_not_mem hx hn.2)) (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hx))) ?_
    rintro y ⟨hy, hy'⟩
    rw [he] at hy
    exact hy.resolve_right hy'
  obtain ⟨y, hy⟩ := hne'
  exact disjoint_left.mp hd ((IsClopen.eq_univ ⟨ha, ho⟩ hne).symm ▸ mem_univ y) hy

private theorem twoEnds [PreconnectedSpace X] {a b x : X} {I : Set X}
    (hi : ∀ y ∈ I, y ≠ a → y ≠ b → I ∈ 𝓝 y) (hc : IsClosed I) (hx : I ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ I := by
  by_cases h : IsPreconnected I
  · exact ⟨I, hx, h, subset_rfl⟩
  obtain ⟨A, B, ha, hb, he, hd, hxa, hnb⟩ := splitClosed hc h (mem_of_mem_nhds hx)
  have hn := endpoint hi hb ha (he.trans (union_comm _ _)) hd.symm hnb ⟨x, hxa⟩
  refine ⟨A, ?_, ?_, he.symm ▸ subset_union_left⟩
  · rw [he] at hx
    exact mem_of_superset (inter_mem hx (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd hxa)))
      fun _ hy ↦ hy.1.resolve_right hy.2
  by_contra hn'
  obtain ⟨C, D, hC, hD, he', hd', hxc, hnd⟩ := splitClosed ha hn' hxa
  rw [he'] at he hd
  have hc' := endpoint hi hC (hD.union hb) (he.trans (union_assoc _ _ _))
    (disjoint_union_right.mpr ⟨hd', hd.mono_left subset_union_left⟩)
    ⟨x, hxc⟩ (hnd.mono subset_union_left)
  have hd'' := endpoint hi hD (hC.union hb)
    (he.trans ((congrArg (· ∪ B) (union_comm C D)).trans (union_assoc _ _ _)))
    (disjoint_union_right.mpr ⟨hd'.symm, hd.mono_left subset_union_right⟩)
    hnd ⟨x, Or.inl hxc⟩
  have hdis := disjoint_left.mp hd
  have hdis' := disjoint_left.mp hd'
  grind

private theorem ambientNhds {U : Set X} {p : U} {S : Set U}
    (hu : U ∈ 𝓝 p.val) (hs : S ∈ 𝓝 p) : Subtype.val '' S ∈ 𝓝 p.val := by
  rw [← nhdsWithin_eq_nhds.mpr hu, ← map_nhds_subtypeVal p]
  exact image_mem_map hs

/-- A closed interval neighbourhood has at most two boundary points and so splits into
at most two connected pieces. -/
theorem connectedLocal [LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X] :
    LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hv)
  let p : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, -, hi, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto p) (interior_mem_nhds.mpr hf))
  let I := Subtype.val '' Icc a b
  have hIF : I ⊆ interior F := image_subset_iff.mpr hsub
  have hcl : IsClosed I := by
    obtain ⟨K, hk, he⟩ := isClosed_induced_iff.mp (isClosed_Icc (a := a) (b := b))
    have he' : I = K ∩ F := by
      have h : I = K ∩ V := by
        unfold I
        rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      exact Subset.antisymm (subset_inter (h.subset.trans inter_subset_left)
        (hIF.trans interior_subset)) ((inter_subset_inter_right _
          (hs.trans inter_subset_right)).trans
          h.symm.subset)
    exact he'.symm ▸ hk.inter hc
  have hbd (y : X) (hy : y ∈ I) (hya : y ≠ a.val) (hyb : y ≠ b.val) : I ∈ 𝓝 y := by
    have hv' : V ∈ 𝓝 y :=
      mem_of_superset (mem_interior_iff_mem_nhds.mp (hIF hy)) (hs.trans inter_subset_right)
    obtain ⟨z, hz, rfl⟩ := hy
    exact ambientNhds (p := z) hv' (Icc_mem_nhds (hz.1.lt_of_ne (fun e ↦ hya
      (congrArg Subtype.val e.symm))) (hz.2.lt_of_ne (fun e ↦ hyb (congrArg Subtype.val e))))
  obtain ⟨W, hw, hw', hw''⟩ := twoEnds hbd hcl (ambientNhds (p := p) hv hi)
  exact ⟨W, hw, hw', hw''.trans (hIF.trans (interior_subset.trans (hs.trans inter_subset_left)))⟩

private theorem intervalChart (x : X) {K : Set X} (hk : K ∈ 𝓝 x)
    [PreconnectedSpace K] [CompactSpace K] [SeparableSpace K] [GeneralizedOrderedSpace K]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.At x (Ici (0 : ℝ)) := by
  have hxi := mem_interior_iff_mem_nhds.mpr hk
  have : Nontrivial K := by
    by_contra! hs
    have he : interior K = {x} := Subset.antisymm (fun y hy ↦
      congrArg Subtype.val (Subsingleton.elim (⟨y, interior_subset hy⟩ : K)
        ⟨x, mem_of_mem_nhds hk⟩)) (singleton_subset_iff.mpr hxi)
    exact hne ⟨x, he ▸ isOpen_interior⟩
  have : EmbeddableInRealLine K :=
    PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine
      GeneralizedOrderedSpace.orderable_of_connected
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_unitInterval_of_connected_compact_nontrivial (X := K)
  have h := (LocalModels.charts_iff e).mpr LocalModels.interval
  let p : interior K := ⟨x, hxi⟩
  have hi := IsOpenEmbedding.inclusion (interior_subset : interior K ⊆ K)
    (isOpen_interior.preimage continuous_subtypeVal)
  exact (LocalModels.At.pull (x := p) hi (h.out _)).push isOpen_interior.isOpenEmbedding_subtypeVal

/-- A path joining endpoints of a small interval sweeps out a compact interval chart. -/
theorem pathHalfLine [LocallyOrderableSpace X] [LocallyPathConnectedSpace X]
    (hne : ¬ HasIsolatedPoint X) : LocalModels.Charts X (Ici (0 : ℝ)) := by
  constructor
  intro x
  obtain ⟨V, hv, o, ht⟩ := out x
  obtain ⟨U, ⟨hu, hp⟩, hs⟩ := (path_connected_basis x).mem_iff.mp hv
  let q : V := ⟨x, mem_of_mem_nhds hv⟩
  obtain ⟨a, b, hx, hi, hu'⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((continuous_subtypeVal.tendsto q) hu)
  have hab := hx.1.trans hx.2
  obtain ⟨p, hpu⟩ := hp.joinedIn a.val (hu' (left_mem_Icc.mpr hab))
    b.val (hu' (right_mem_Icc.mpr hab))
  let f (t : unitInterval) : V := ⟨p t, hs (hpu t)⟩
  have hf : Continuous f := p.continuous.subtype_mk _
  have hsub : Icc a b ⊆ range f :=
    (isPreconnected_range hf).ordConnected.out ⟨0, Subtype.ext p.source⟩ ⟨1, Subtype.ext p.target⟩
  have hk : range p ∈ 𝓝 x := by
    refine mem_of_superset (ambientNhds (p := q) hv hi) ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨t, rfl⟩ := hsub hy
    exact mem_range_self t
  have : GeneralizedOrderedSpace V := generalizedOrdered_of_orderable ⟨o, ht⟩
  have : GeneralizedOrderedSpace (range p) := generalizedOrdered_of_embedding
    (IsEmbedding.inclusion (show range p ⊆ V from range_subset_iff.mpr fun t ↦ hs (hpu t)))
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  exact intervalChart x hk hne

private theorem devDiagonal [LinearOrder X] [OrderTopology X] (hd : IsGδ (diagonal X)) :
    Develop.Developable X := by
  obtain ⟨D, ho, he⟩ := hd.eq_iInter_nat
  have aux (n : ℕ) (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ OrdConnected V ∧
      V ×ˢ V ⊆ D n := by
    have hx : (x, x) ∈ D n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨U, W, hu, hw, hxu, hxw, hs⟩ := isOpen_prod_iff.mp (ho n) x x hx
    obtain ⟨V, ⟨⟨hv, hvc⟩, hxv⟩, hsub⟩ :=
      (nhds_basis_isOpen_ordConnected x).mem_iff.mp ((hu.inter hw).mem_nhds ⟨hxu, hxw⟩)
    exact ⟨V, hv, hxv, hvc, fun p hp ↦ hs ⟨(hsub hp.1).1, (hsub hp.2).2⟩⟩
  choose V hv hx hc hs using aux
  have miss (x b : X) (hne : x ≠ b) : ∃ n, ∀ y, x ∈ V n y → b ∉ V n y := by
    have h : (x, b) ∉ ⋂ n, D n := he ▸ (show (x, b) ∉ diagonal X from hne)
    rw [mem_iInter] at h
    obtain ⟨n, hn⟩ := not_forall.mp h
    exact ⟨n, fun y hy hb ↦ hn (hs n y ⟨hy, hb⟩)⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun n y ↦ V (e n).1 y ∩ V (e n).2 y, fun n y ↦
    ⟨(hv _ _).inter (hv _ _), hx _ _, hx _ _⟩, fun x U hu ↦ ?_⟩
  have left : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, z ≤ x → z ∈ U := by
    by_cases h : ∃ a, a < x
    · obtain ⟨a, ha, has⟩ := exists_Ioc_subset_of_mem_nhds hu h
      obtain ⟨n, hn⟩ := miss x a ha.ne'
      exact ⟨n, fun y hy z hz hzx ↦ has ⟨lt_of_not_ge fun hza ↦
        hn y hy ((hc n y).out hz hy ⟨hza, ha.le⟩), hzx⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩).symm ▸
      mem_of_mem_nhds hu⟩
  have right : ∃ n, ∀ y, x ∈ V n y → ∀ z ∈ V n y, x ≤ z → z ∈ U := by
    by_cases h : ∃ b, x < b
    · obtain ⟨b, hb, hbs⟩ := (nhdsGE_basis_of_exists_gt h).mem_iff.mp (nhdsWithin_le_nhds hu)
      obtain ⟨n, hn⟩ := miss x b hb.ne
      exact ⟨n, fun y hy z hz hxz ↦ hbs ⟨hxz, lt_of_not_ge fun hbz ↦
        hn y hy ((hc n y).out hy hz ⟨hb.le, hbz⟩)⟩⟩
    exact ⟨0, fun _ _ z _ hz ↦ (hz.eq_or_lt.resolve_right fun h' ↦ h ⟨z, h'⟩) ▸
      mem_of_mem_nhds hu⟩
  obtain ⟨l, hl⟩ := left
  obtain ⟨r, hr⟩ := right
  obtain ⟨n, hn⟩ := he' (l, r)
  refine ⟨n, fun y ↦ ?_⟩
  dsimp only
  rw [hn]
  exact fun hy z hz ↦ (le_total z x).elim (hl y hy.1 z hz.1) (hr y hy.2 z hz.2)

/-- A diagonal given by countably many open sets supplies a development for the order topology. -/
theorem metricDiagonal (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hd : IsGδ (diagonal X)) : MetrizableSpace X := by
  have := generalizedOrdered_of_orderable h
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ht⟩ := h
  have := devDiagonal hd
  have := SatK.sigmaLocallyFiniteBase_of_developable (X := X)
  exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Restrict a countable diagonal description to each orderable neighbourhood. -/
theorem localMetricDiagonal [LocallyOrderableSpace X] (hd : IsGδ (diagonal X)) :
    LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, ho⟩ := out x
  exact ⟨U, hu, metricDiagonal ho
    (gdeltaDiagonal_of_injective continuous_subtypeVal Subtype.val_injective hd)⟩

private theorem rootOfCover [NormalSpace X] {ι : Type*} {R : X → X → Prop}
    (U : ι → Set X) (hu : ∀ i, IsOpen (U i)) (hl : LocallyFinite U)
    (hc : ⋃ i, U i = univ) (hr : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  classical
  obtain ⟨V, hv, -, hs⟩ := exists_iUnion_eq_closure_subset hu hl.point_finite hc
  let P (x y : X) := ∀ i, y ∈ closure (V i) → x ∈ U i
  refine ⟨fun x y ↦ P x y ∧ P y x, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · obtain ⟨W, hw, hf⟩ := hl x
    let J := {i | (U i ∩ W).Nonempty}
    let B (i : ι) := if x ∈ U i then U i else (closure (V i))ᶜ
    have hb (i : ι) : B i ∈ 𝓝 x := by
      unfold B
      split
      · exact (hu _).mem_nhds ‹_›
      · exact isClosed_closure.isOpen_compl.mem_nhds (mt (@hs i x) ‹_›)
    obtain ⟨A, ha, ho, hx⟩ := mem_nhds_iff.mp
      (inter_mem hw ((biInter_mem (s := B) hf).mpr fun i _ ↦ hb i))
    have aux (y : X) (hy : y ∈ A) (z : X) (hz : z ∈ A) : P y z := by
      intro i hi
      have hj : i ∈ J := ⟨z, hs i hi, (ha hz).1⟩
      have hy' : y ∈ B i := mem_iInter₂.mp (ha hy).2 i hj
      have hz' : z ∈ B i := mem_iInter₂.mp (ha hz).2 i hj
      by_cases h : x ∈ U i
      · simpa [B, h] using hy'
      · exact False.elim ((show z ∉ closure (V i) by simpa [B, h] using hz') hi)
    exact ⟨A, ho, hx, fun y hy z hz ↦ ⟨aux y hy z hz, aux z hz y hy⟩⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ y : y ∈ ⋃ i, V i)
  exact hr i x (hxy.1 i (subset_closure hi)) z (hyz.2 i (subset_closure hi))

omit [TopologicalSpace X] in
private theorem anchors (U : X → Set X) (hu : ∀ x, x ∈ U x) :
    ∃ D : Set X, (∀ i, (D ∩ U i).Subsingleton) ∧
      ∀ x : X, ∃ d ∈ D, ∃ i, d ∈ U i ∧ x ∈ U i := by
  let F := {D : Set X | ∀ i, (D ∩ U i).Subsingleton}
  obtain ⟨D, hd, hm⟩ := zorn_subset F (by
    intro C hc hC
    refine ⟨⋃₀ C, fun i x hx y hy ↦ ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp hx.1
    obtain ⟨B, hb, hyb⟩ := mem_sUnion.mp hy.1
    rcases hC.total ha hb with h | h
    · exact hc hb i ⟨h hxa, hx.2⟩ ⟨hyb, hy.2⟩
    exact hc ha i ⟨hxa, hx.2⟩ ⟨h hyb, hy.2⟩)
  refine ⟨D, hd, fun x ↦ ?_⟩
  by_contra! hn
  have hi : insert x D ∈ F := by
    rintro i a ⟨rfl | ha, ha'⟩ b ⟨rfl | hb, hb'⟩
    · rfl
    · exact (hn b hb i hb' ha').elim
    · exact (hn a ha i ha' hb').elim
    exact hd i ⟨ha, ha'⟩ ⟨hb, hb'⟩
  exact hn x (hm hi (subset_insert x D) (mem_insert _ _)) x (hu x) (hu x)

omit [TopologicalSpace X] in
private theorem nearLeft [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {D : Set X} (hd : ∀ i, (D ∩ U i).Subsingleton) (W : Set X) :
    {d : D | (∀ y ∈ W, d.val < y) ∧ ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty}.Subsingleton := by
  have aux (d e : D) (h : ∃ i, d.val ∈ U i ∧ (U i ∩ W).Nonempty)
      (he : ∀ y ∈ W, e.val < y) (hle : d.val ≤ e.val) : d = e := by
    obtain ⟨i, hi, y, hy, hyw⟩ := h
    exact Subtype.ext (hd i ⟨d.property, hi⟩
      ⟨e.property, (hc i).out hi hy ⟨hle, (he _ hyw).le⟩⟩)
  intro d hd e he
  exact (le_total d.val e.val).elim (aux d e hd.2 he.1) fun h ↦ (aux e d he.2 hd.1 h).symm

omit [TopologicalSpace X] in
private theorem sameSide [LinearOrder X] {U : X → Set X} (hc : ∀ i, OrdConnected (U i))
    {d x y : X} (hx : ∃ i, d ∈ U i ∧ x ∈ U i) (hy : ∃ i, d ∈ U i ∧ y ∈ U i)
    (hxd : x < d) (hyd : y < d) : ∃ i, x ∈ U i ∧ y ∈ U i := by
  obtain ⟨i, hid, hi⟩ := hx
  obtain ⟨j, hjd, hj⟩ := hy
  rcases le_total x y with h | h
  · exact ⟨i, hi, (hc i).out hi hid ⟨h, hyd.le⟩⟩
  exact ⟨j, (hc j).out hj hjd ⟨h, hxd.le⟩, hj⟩

/-- Split the stars of a maximal separated family into one-sided pieces and central
neighbourhoods. Each convex cover member meets at most three stars. -/
theorem strongCollectionwise [h : GeneralizedOrderedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := SatV2.monotonicallyNormal_of_generalizedOrdered (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  obtain ⟨o, ho⟩ := h.out
  constructor
  intro R hr
  have aux (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ OrdConnected U ∧
      ∀ y ∈ U, ∀ z ∈ U, R y z := by
    obtain ⟨W, hw, hx, hrw⟩ := hr x
    refine ⟨ordConnectedComponent W x, isOpen_iff_mem_nhds.mpr ?_,
      self_mem_ordConnectedComponent.mpr hx, inferInstance,
      fun y hy z hz ↦ hrw y (ordConnectedComponent_subset hy) z (ordConnectedComponent_subset hz)⟩
    intro y hy
    obtain ⟨V, hv, hv', hs⟩ := ho y _ (hw.mem_nhds (ordConnectedComponent_subset hy))
    rw [ordConnectedComponent_eq hy]
    exact mem_of_superset hv (subset_ordConnectedComponent (mem_of_mem_nhds hv) hs)
  choose U hu hx hc hR using aux
  obtain ⟨D, hd, hD⟩ := anchors U hx
  let S (d : D) := {x : X | ∃ i, d.val ∈ U i ∧ x ∈ U i}
  have hs (d : D) : IsOpen (S d) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hxi⟩
    exact mem_of_superset ((hu i).mem_nhds hxi) fun y hy ↦ ⟨i, hi, hy⟩
  let V : D × Option Bool → Set X
    | (d, none) => U d
    | (d, some false) => S d ∩ Iio d.val
    | (d, some true) => S d ∩ Ioi d.val
  have hdual (i : Xᵒᵈ) : OrdConnected (α := Xᵒᵈ) (U i) := (hc i).dual
  apply rootOfCover V
  · rintro ⟨d, _ | (_ | _)⟩
    · exact hu _
    · exact (hs d).inter (SatV1.isOpen_Iio_of_convex_nhds ho _)
    · exact (hs d).inter (SatV1.isOpen_Ioi_of_convex_nhds ho _)
  · intro x
    have hl := (nearLeft hc hd (U x)).finite
    have hr := (nearLeft (X := Xᵒᵈ) (U := U) hdual hd (U x)).finite
    have hm : {d : D | d.val ∈ U x}.Subsingleton :=
      fun d hd' e he ↦ Subtype.ext (hd x ⟨d.property, hd'⟩ ⟨e.property, he⟩)
    refine ⟨U x, (hu x).mem_nhds (hx x), (((hl.union hr).union hm.finite).prod
      (finite_univ (α := Option Bool))).subset ?_⟩
    rintro ⟨d, t⟩ ⟨y, hy, hyx⟩
    have hsy : y ∈ S d := by
      match t with
      | none => exact ⟨d, hx _, hy⟩
      | some false => exact hy.1
      | some true => exact hy.1
    obtain ⟨i, hi, hiy⟩ := hsy
    refine ⟨?_, trivial⟩
    by_cases hdx : d.val ∈ U x
    · exact Or.inr hdx
    left
    rcases lt_or_ge d.val y with hdy | hyd
    · exact Or.inl ⟨fun z hz ↦ lt_of_not_ge fun hzd ↦
        hdx ((hc x).out hz hyx ⟨hzd, hdy.le⟩), i, hi, y, hiy, hyx⟩
    exact Or.inr ⟨fun z hz ↦ lt_of_not_ge fun hdz ↦
      hdx ((hc x).out hyx hz ⟨hyd, hdz⟩), i, hi, y, hiy, hyx⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨d, hd', i, hi, hxi⟩ := hD x
    let p : D := ⟨d, hd'⟩
    apply mem_iUnion.mpr
    rcases lt_trichotomy x d with h | h | h
    · exact ⟨(p, some false), ⟨i, hi, hxi⟩, h⟩
    · exact ⟨(p, none), h.symm ▸ hx d⟩
    exact ⟨(p, some true), ⟨i, hi, hxi⟩, h⟩
  · rintro ⟨d, _ | (_ | _)⟩ x hx y hy
    · exact hR _ x hx y hy
    · obtain ⟨i, hi, hj⟩ := sameSide hc hx.1 hy.1 hx.2 hy.2
      exact hR i x hi y hj
    obtain ⟨i, hi, hj⟩ := sameSide (X := Xᵒᵈ) (U := U) hdual hx.1 hy.1 hx.2 hy.2
    exact hR i x hi y hj

end TopologyByExample.LocallyOrderableSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiPaths
section _Consolidated_003

/-!
# Paths and sequences under local separation conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X}

private theorem erase (p : Path x y) (hxy : x ≠ y)
    (hR : IsClosed {t : unitInterval × unitInterval | p t.1 = p t.2}) :
    ∃ r : Path x y, Function.Injective r := by
  let s := Setoid.ker (p : unitInterval → X)
  let Q := Quotient s
  let π : unitInterval → Q := Quotient.mk s
  let f : Q → X := Quotient.lift (p : unitInterval → X) fun _ _ h ↦ h
  have hf : Continuous f := Continuous.quotient_lift p.continuous _
  have hi : Function.Injective f := by
    intro a b hab
    refine Quotient.inductionOn₂ a b (fun _ _ h ↦ ?_) hab
    exact Quotient.sound h
  have : T2Space Q := SatH.t2Space_of_isClosed_coincidence hR
  let q : Path (π 0) (π 1) := ⟨⟨π, continuous_quotient_mk'⟩, rfl, rfl⟩
  have hne : π 0 ≠ π 1 := fun e ↦ hxy
    (p.source.symm.trans ((show p 0 = p 1 from Quotient.exact e).trans p.target))
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective q hne
  exact ⟨(r.map hf).cast p.source.symm p.target.symm, hi.comp hr⟩

/-- Unique limits suffice to erase loops in paths. -/
theorem arc_of_us [PathPreconnectedSpace X] [UniqueSequentialLimitsSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact erase p hxy (SatH.isClosed_coincidence_of_uniqueSequentialLimits p.continuous)

private theorem erase_weak [WeakHausdorffSpace X] (p : Path x y) (hxy : x ≠ y) :
    ∃ r : Path x y, Function.Injective r := by
  have : T2Space (range p) := CompactTests.t2_range_of_weakHausdorff p.continuous
  have hc := p.continuous.rangeFactorization
  apply erase p hxy
  simpa only [Function.comp_apply, Set.rangeFactorization, Subtype.mk.injEq] using
    isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)

/-- In a weak Hausdorff space an injective path embeds its domain. -/
theorem embedded_of_weak [PathPreconnectedSpace X] [WeakHausdorffSpace X] :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact ⟨r, (IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨r.continuous, hr, WeakHausdorffSpace.isClosedMap r.continuous⟩).isEmbedding⟩

/-- A weak Hausdorff Rothberger space has only constant paths. -/
theorem no_paths_rothberger (h : CoverGames.Wins .point .one .sequence X)
    [WeakHausdorffSpace X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact SatI.no_injective_path r hr h

/-- Take path components inside Hausdorff neighbourhoods. -/
theorem local_embedded [LocallyPathConnectedSpace X] [LocallyHausdorffSpace X] :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  let V := pathComponentIn (U ∩ W) x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn ⟨hx, hxw⟩
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  have hvs : V ⊆ s := pathComponentIn_subset.trans (inter_subset_right.trans hw)
  have : T2Space V := (IsEmbedding.inclusion hvs).t2Space
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨V, (hU.inter hwo).pathComponentIn x, mem_pathComponentIn_self ⟨hx, hxw⟩,
    pathComponentIn_subset.trans inter_subset_left, EmbeddedArcs.of_arc⟩

/-- Local Hausdorffness suffices to rule out nontrivial convergent sequences. -/
theorem seq_of_local_ed [ExtremallyDisconnected X] [LocallyHausdorffSpace X] :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  have : T2Space W := (IsEmbedding.inclusion hw).t2Space
  have : ExtremallyDisconnected W :=
    ExtremallyDisconnected.of_isOpenEmbedding hwo.isOpenEmbedding_subtypeVal
  have : SequentiallyDiscreteSpace W := SequentiallyDiscreteSpace.of_extremallyDisconnected
  by_contra hne
  rw [not_eventually] at hne
  obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop
    (hne.and_eventually (hu.eventually (hwo.mem_nhds hxw)))
  let v : ℕ → W := fun n ↦ ⟨u (φ n), (ha n).2⟩
  have hv : Tendsto v atTop (𝓝 (⟨x, hxw⟩ : W)) :=
    tendsto_subtype_rng.mpr (hu.comp hφ.tendsto_atTop)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v _ hv).exists
  exact (ha n).1 (congrArg Subtype.val hn)

/-- A compact path image is countable in a locally countable space. -/
theorem no_paths_locally_countable [LocallyCountableSpace X] [T1Space X] :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  choose N hN hc using (LocallyCountableSpace.out (X := X))
  obtain ⟨t, -, ht⟩ := (isCompact_range p.continuous).elim_nhds_subcover N fun x _ ↦ hN x
  have hcnt : (range p).Countable := (t.countable_toSet.biUnion fun x _ ↦ hc x).mono ht
  have := hcnt.to_subtype
  let f := Set.rangeFactorization p
  have hj : Joined (f 0) (f 1) := ⟨⟨⟨f, p.continuous.rangeFactorization⟩, rfl, rfl⟩⟩
  exact p.source.symm.trans ((congrArg Subtype.val (Joined.eq_of_countable hj)).trans p.target)

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiLocalCharts
section _Consolidated_004

/-!
# Separation and closed partitions from local hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.LocalCharts

variable {X : Type*} [TopologicalSpace X]

/-- A point outside every chart boundary separates from all other points. -/
theorem hausdorff [HomogeneousSpace X] [LindelofSpace X] [LocallyHausdorffSpace X]
    [BaireSpace X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let : Nonempty X := ⟨x⟩
  have charts (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ T2Space U := by
    obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out z
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hs
    exact ⟨U, ho, hz, (IsEmbedding.inclusion hu).t2Space⟩
  choose U ho hm ht using charts
  obtain ⟨r, hr, hc⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  let := hr.to_subtype
  have hd (i : r) : Dense (U i ∪ (closure (U i))ᶜ) := by
    intro z
    by_cases hz : z ∈ closure (U i)
    · exact closure_mono subset_union_left hz
    · exact subset_closure (Or.inr hz)
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen
    (fun i : r ↦ (ho i).union isClosed_closure.isOpen_compl) hd).nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x p
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hc (mem_univ (e y)))
  have hx : e x ∈ U i ∪ (closure (U i))ᶜ := he.symm ▸ mem_iInter.mp hp ⟨i, hi⟩
  rcases hx with hx | hx
  · obtain ⟨a, b, ha, hb, hxa, hyb, hab⟩ := t2_separation
      (show (⟨e x, hx⟩ : U i) ≠ ⟨e y, hy⟩ from
        fun h ↦ hxy (e.injective (congrArg Subtype.val h)))
    exact ⟨_, _, ((ho i).isOpenMap_subtypeVal _ ha).preimage e.continuous,
      ((ho i).isOpenMap_subtypeVal _ hb).preimage e.continuous,
      ⟨_, hxa, rfl⟩, ⟨_, hyb, rfl⟩,
      (disjoint_image_of_injective Subtype.val_injective hab).preimage e⟩
  · exact ⟨_, _, isClosed_closure.isOpen_compl.preimage e.continuous,
      (ho i).preimage e.continuous, hx, hy,
      Set.disjoint_left.mpr fun _ h k ↦ h (subset_closure k)⟩

/-- Closed countable partitions are locally constant on compact connected neighbourhoods. -/
theorem sigma [WeaklyLocallyCompactSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X]
    [T2Space X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have ho : IsOpen {z | f z = f x} := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨K, hk, hzk⟩ := exists_compact_mem_nhds z
    let U := connectedComponentIn (interior K) z
    have hzu : z ∈ U := mem_connectedComponentIn (mem_interior_iff_mem_nhds.mpr hzk)
    refine ⟨U, ?_, isOpen_interior.connectedComponentIn, hzu⟩
    have hc : IsCompact (closure U) :=
      hk.closure_of_subset ((connectedComponentIn_subset _ _).trans interior_subset)
    have hd : Pairwise (Function.onFun Disjoint (fun n ↦ {w | f w = n})) :=
      fun _ _ h ↦ Set.disjoint_left.mpr fun _ ha hb ↦ h (ha.symm.trans hb)
    have hs := IsPreconnected.subsingleton_setOf_inter_nonempty hf hd
      isPreconnected_connectedComponentIn.closure hc (fun w _ ↦ mem_iUnion.mpr ⟨f w, rfl⟩)
    exact fun w hw ↦ hs ⟨w, subset_closure hw, rfl⟩ ⟨z, subset_closure hzu, hz⟩
  have h : IsClopen {z | f z = f x} := ⟨hf _, ho⟩
  exact Eq.symm (show y ∈ {z | f z = f x} by rw [h.eq_univ ⟨x, rfl⟩]; trivial)

end TopologyByExample.LocalCharts

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiProx
section _Consolidated_005

/-!
# Collectionwise normality of proximal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Uniformity

namespace TopologyByExample.ProximalSpace

variable {X : Type*} [u : UniformSpace X]

private theorem smaller {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ v : UniformSpace X, (𝓤[v]).IsCountablyGenerated ∧ D ∈ 𝓤[v] ∧ 𝓤[u] ≤ 𝓤[v] := by
  choose g hg hs ht using fun t : ↥(𝓤 X).sets ↦ comp_symm_mem_uniformity_sets t.property
  let V : ℕ → ↥(𝓤 X).sets := Nat.rec ⟨D, hd⟩ fun _ t ↦ ⟨g t, hg t⟩
  let B (n) := (V n).val
  have ha : Antitone B := antitone_nat_of_succ_le fun n _ h ↦
    ht (V n) ⟨_, h, refl_mem_uniformity (hg _)⟩
  let F := ⨅ i, 𝓟 (B i)
  have hb : F.HasAntitoneBasis B := HasAntitoneBasis.iInf_principal ha
  have hle : 𝓤 X ≤ F := le_iInf fun i ↦ le_principal_iff.mpr (V i).property
  have symm (R : SetRel X X) (hr : R ∈ F) : Prod.swap ⁻¹' R ∈ F := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    have := hs (V i)
    exact mem_of_superset (hb.mem (i+1)) fun _ h ↦ hi (ha (Nat.le_succ i) (SetRel.symm _ h))
  have comp (R : SetRel X X) (hr : R ∈ F) : ∃ t ∈ F, SetRel.comp t t ⊆ R := by
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hr
    exact ⟨_, hb.mem (i+1), (ht (V i)).trans hi⟩
  let v := UniformSpace.Core.mk' F (fun _ h _ ↦ refl_mem_uniformity (hle h)) symm comp
  exact ⟨.ofCore v, hb.toHasBasis.isCountablyGenerated, hb.mem 0, hle⟩

private theorem cells_aux [(𝓤 X).IsCountablyGenerated] {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  classical
  have : PseudoMetrizableSpace X := UniformSpace.pseudoMetrizableSpace
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨E, he, ho, hs, ht⟩ := comp_open_symm_mem_uniformity_sets hd
  let U (x : X) := {y | (x,y) ∈ E}
  obtain ⟨ι, V, hv, hc, hl, hsub⟩ := ParacompactSpace.locallyFinite_refinement X U
    (fun _ ↦ ho.preimage (continuous_const.prodMk continuous_id))
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, refl_mem_uniformity he⟩)
  obtain ⟨K, hk, hcl, hkv⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hc
  choose i hi using fun z ↦ mem_iUnion.mp (hk.symm ▸ mem_univ z : z ∈ ⋃ i, K i)
  refine ⟨K ∘ i, fun z a ha b hb ↦ ?_, fun x l hx ↦ ?_⟩
  · obtain ⟨y, hy⟩ := hsub (i z)
    exact ht ⟨y, SetRel.symm _ (hy (hkv _ ha)), hy (hkv _ hb)⟩
  obtain ⟨W, hw, hf⟩ := hl x
  have hi' : ∀ᶠ z in (l : Filter X), ∃ j ∈ {j | (V j ∩ W).Nonempty}, i z = j :=
    (show ∀ᶠ z in (l : Filter X), z ∈ W from hx hw).mono fun z hz ↦
      ⟨i z, ⟨z, hkv _ (hi z), hz⟩, rfl⟩
  obtain ⟨j, -, hj⟩ := hf.frequently_exists.mp hi'.frequently
  have hj' := Ultrafilter.frequently_iff_eventually.mp hj
  refine ⟨K j, (hcl j).mem_of_tendsto (tendsto_id.mono_right hx) ?_, ?_⟩
  · exact hj'.mono fun z hz ↦ hz ▸ hi z
  exact hj'.mono fun z hz ↦ congrArg K hz

private theorem cells {D : SetRel X X} (hd : D ∈ 𝓤 X) :
    ∃ c : X → Set X, (∀ z, ∀ a ∈ c z, ∀ b ∈ c z, (a,b) ∈ D) ∧
      ∀ (x : X) (l : Ultrafilter X), (l : Filter X) ≤ 𝓝 x →
        ∃ C : Set X, x ∈ C ∧ ∀ᶠ z in (l : Filter X), c z = C := by
  obtain ⟨v, hv, hd', hle⟩ := smaller hd
  obtain ⟨c, hc, hl⟩ := @cells_aux X v hv D hd'
  refine ⟨c, hc, fun x l hx ↦ hl x l (hx.trans ?_)⟩
  rw [@nhds_eq_comap_uniformity X u x, @nhds_eq_comap_uniformity X v x]
  exact comap_mono hle

section

variable {ι : Type*} {A : Type*}

private def legal (F : ι → Set A) (n : ℕ) (h : Fin n → ι × A)
    (C : Set A) (a : ι × A) : Prop :=
  a.2 ∈ C ∧ a.2 ∈ F a.1 ∧ ∀ j : Fin n, j.val + 1 = n → (h j).1 ≠ a.1

private def run (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) : ℕ → ι × A :=
  Nat.lt_wfRel.wf.fix (fun n (h : ∀ i < n, ι × A) ↦ f n (fun i ↦ h i i.isLt) z)

private theorem run_eq (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (z : A) (n : ℕ) :
    run f z n = f n (past (run f z) n) z := WellFounded.fix_eq _ _ _

private theorem past_eq {s : A → ℕ → ι × A} {r : ℕ → ι × A} {l : Filter A}
    {n : ℕ} (h : ∀ i < n, ∀ᶠ z in l, s z i = r i) :
    ∀ᶠ z in l, past (s z) n = past r n := by
  have he := eventually_all.mpr (fun i : Fin n ↦ h i i.isLt)
  exact he.mono fun _ hz ↦ funext hz

private theorem stable (f : (n : ℕ) → (Fin n → ι × A) → A → ι × A) (l : Filter A)
    (hf : ∀ n h, ∃ a, ∀ᶠ z in l, f n h z = a) :
    ∃ r : ℕ → ι × A, ∀ n, ∀ᶠ z in l, run f z n = r n := by
  choose g hg using hf
  let r := run (fun n h _ ↦ g n h)
  by_cases h : Nonempty A
  · let x := Classical.arbitrary A
    refine ⟨r x, fun n ↦ ?_⟩
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      filter_upwards [past_eq ih, hg n (past (r x) n)] with z hz he
      rw [run_eq f, hz, he]
      exact (run_eq (fun n h _ ↦ g n h) x n).symm
  let a := g 0 Fin.elim0
  exact (h ⟨a.2⟩).elim

private def terminal (s : A → ℕ → ι × A) (good : A → ℕ → Prop) (i : ι) : Set A :=
  {z | ∃ m, (∀ j < m + 1, good z j) ∧ ¬ good z (m+1) ∧ (s z m).1 = i}

private theorem unique (s : A → ℕ → ι × A) (good : A → ℕ → Prop) :
    Pairwise fun i j ↦ Disjoint (terminal s good i) (terminal s good j) := by
  intro i j h
  refine disjoint_left.mpr ?_
  rintro z ⟨m, hm, hm', rfl⟩ ⟨n, hn, hn', rfl⟩
  rcases lt_trichotomy m n with hlt | he | hgt
  · exact hm' (hn _ (Nat.succ_lt_succ hlt))
  · exact h (he ▸ rfl)
  exact hn' (hm _ (Nat.succ_lt_succ hgt))

end

section

variable {ι : Type*} {A : Type*} [TopologicalSpace A]

private theorem expand [Nonempty ι] [Nonempty A] (F : ι → Set A)
    (c : (n : ℕ) → (Fin n → ι × A) → A → Set A)
    (hc : ∀ n h x (l : Ultrafilter A), (l : Filter A) ≤ 𝓝 x →
      ∃ C, x ∈ C ∧ ∀ᶠ z in (l : Filter A), c n h z = C)
    (stop : ∀ (x : A) (s : ℕ → ι × A) (C : ℕ → Set A),
      (∀ n, x ∈ C n) → (∀ n, ∃ z, c n (past s n) z = C n) →
      ¬∀ n, legal F n (past s n) (C n) (s n)) :
    ∃ U : ι → Set A, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  classical
  choose! g hg using fun n h C (h' : ∃ a, legal F n h C a) ↦ h'
  let f (n : ℕ) (h : Fin n → ι × A) (z : A) := g n h (c n h z)
  let s := run f
  let good (z : A) (n : ℕ) := legal F n (past (s z) n) (c n (past (s z) n) z) (s z n)
  refine ⟨fun i ↦ interior (terminal s good i), fun _ ↦ isOpen_interior, ?_,
    fun _ _ h ↦ (unique s good h).mono interior_subset interior_subset⟩
  intro i x hx
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_iff_ultrafilter.mpr
  intro l hl
  choose B hb he using fun n h ↦ hc n h x l hl
  obtain ⟨r, hr⟩ := stable f (l : Filter A) fun n h ↦
    ⟨g n h (B n h), (he n h).mono fun z hz ↦ congrArg (g n h) hz⟩
  let C (n) := B n (past r n)
  let P (n) := legal F n (past r n) (C n) (r n)
  have hr' (n) : ∀ᶠ z in (l : Filter A), past (s z) n = past r n ∧
      c n (past (s z) n) z = C n ∧ s z n = r n := by
    have hh : ∀ᶠ z in (l : Filter A), past (s z) n = past r n :=
      past_eq fun i _ ↦ hr i
    filter_upwards [hh, he n (past r n), hr n] with z hz hz' hz''
    exact ⟨hz, by rw [hz]; exact hz', hz''⟩
  have hP (n) : ∀ᶠ z in (l : Filter A), good z n ↔ P n := by
    filter_upwards [hr' n] with z hz
    unfold good P
    rw [hz.2.1, hz.1, hz.2.2]
  have hfail : ∃ n, ¬P n := not_forall.mp (stop x r C (fun _ ↦ hb _ _)
    (fun _ ↦ (he _ _).exists))
  have hfirst := Nat.find_spec hfail
  have hprev : ∃ j : Fin (Nat.find hfail), j.val + 1 = Nat.find hfail ∧
      (past r (Nat.find hfail) j).1 = i := by
    by_contra! hn
    let n := Nat.find hfail
    have hlegal : legal F n (past r n) (C n) (i,x) := ⟨hb _ _, hx, hn⟩
    obtain ⟨z, hz, hz', hz''⟩ := (hr' n).exists
    have hgr : r n = g n (past r n) (C n) := by
      rw [← hz'']
      change run f z n = _
      rw [run_eq]
      change g n (past (s z) n) (c n (past (s z) n) z) = _
      rw [hz', hz]
    apply hfirst
    change legal F n (past r n) (C n) (r n)
    rw [hgr]
    exact hg _ _ _ ⟨_, hlegal⟩
  obtain ⟨j, hj, hj'⟩ := hprev
  have hgood : ∀ᶠ z in (l : Filter A), ∀ m ∈ Iio (Nat.find hfail), good z m :=
    (eventually_all_finite (finite_Iio _)).mpr fun m hm ↦
      (hP m).mono fun _ he ↦ he.mpr (not_not.mp (Nat.find_min hfail hm))
  change ∀ᶠ z in (l : Filter A), z ∈ terminal s good i
  filter_upwards [hgood, hP (Nat.find hfail), hr j.val] with z hz hn hz'
  refine ⟨j.val, ?_, ?_, ?_⟩
  · rw [hj]
    exact hz
  · rw [hj]
    exact mt hn.mp hfirst
  change (run f z j.val).1 = i
  rw [hz']
  exact hj'

end

section

variable {A : Type*} [TopologicalSpace A]

/-- The proximal strategy prevents an infinite play alternating between
different members of a discrete family. -/
theorem collectionwise [h : ProximalSpace A] : CollectionwiseNormalSpace A := by
  classical
  obtain ⟨v, he, D, hd, hw⟩ := h.out
  subst_vars
  constructor
  intro S _ hS
  rcases isEmpty_or_nonempty A with ha | ha
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ x ↦ isEmptyElim x, fun _ _ _ ↦ disjoint_empty _⟩
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun s ↦ isEmptyElim s, fun _ _ _ ↦ disjoint_empty _⟩
  choose E hE hsym ht using fun n t ↦ comp_symm_mem_uniformity_sets (hd n t)
  let prev (n : ℕ) (t : Fin n → A) :=
    match n with
    | 0 => E 0 Fin.elim0
    | n + 1 => E n (t ∘ Fin.castSucc)
  have hprev (n : ℕ) (t : Fin n → A) : prev n t ∈ 𝓤 A := by
    cases n <;> exact hE _ _
  choose c hc hl using fun n t ↦ cells (inter_mem (hE n t) (hprev n t))
  refine expand (fun s : S ↦ s.val) (fun n t ↦ c n (Prod.snd ∘ t)) (fun _ _ ↦ hl _ _) ?_
  intro x s C hx hh hgood
  let y := Prod.snd ∘ s
  have hy (n) : (y n, x) ∈ E n (past y n) ∩ prev n (past y n) := by
    obtain ⟨z, hz⟩ := hh n
    exact hc _ _ z _ (hz.symm ▸ (hgood n).1) _ (hz.symm ▸ hx n)
  have step (n) : (y n, y (n+1)) ∈ D n (past y n) := by
    have := hsym n (past y n)
    exact ht n _ ⟨x, (hy n).1, SetRel.symm _ (hy (n+1)).2⟩
  obtain ⟨a, hy'⟩ := hw y step x fun n ↦ ht n _ ⟨x, (hy n).1, refl_mem_uniformity (hE _ _)⟩
  obtain ⟨U, hu, ha, hdis⟩ := hS a
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hy' (hu.mem_nhds ha))
  exact (hgood (n+1)).2.2 (Fin.last n) rfl (hdis (s n).1 (s (n+1)).1
    ⟨y n, hn n le_rfl, (hgood n).2.1⟩ ⟨y (n+1), hn _ (Nat.le_succ n), (hgood (n+1)).2.1⟩)

/-- Apply the normality criterion to the product with the unit interval. -/
theorem countablyParacompact [h : ProximalSpace A] : CountablyParacompactSpace A := by
  have : ProximalSpace (A × unitInterval) := h.prod of_pseudometrizable
  have : CollectionwiseNormalSpace (A × unitInterval) := collectionwise
  exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end

end TopologyByExample.ProximalSpace

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiReal4
section _Consolidated_006

/-!
# Realcompactness below measurable cardinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Filter Set Cardinal

namespace TopologyByExample.PiReal4

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A countably complete ultrafilter on a realcompact metrizable space converges
and contains the zero fibre of the distance to its limit. -/
theorem metric_small [MetrizableSpace X] [RealcompactSpace X] : BelowMeasurable X := by
  let := metrizableSpaceMetric X
  constructor
  intro F hF
  have hr : BelowMeasurable ℝ :=
    BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le)
  have h : RealConvergent (F : Filter X) := by
    intro f
    obtain ⟨r, h⟩ := BelowMeasurable.fiber F hF hr f
    exact ⟨r, tendsto_nhds_of_eventually_eq h⟩
  obtain ⟨x, hx⟩ := h.exists_tendsto_of_realcompactSpace continuous_id
  obtain ⟨r, he⟩ := BelowMeasurable.fiber F hF hr (fun y ↦ dist y x)
  have ht : Tendsto (fun y ↦ dist y x) (F : Filter X) (𝓝 r) := tendsto_nhds_of_eventually_eq he
  have hz : r = dist x x := tendsto_nhds_unique ht (hx.dist tendsto_const_nhds)
  rw [dist_self] at hz
  exact ⟨x, mem_of_superset he (fun y hy ↦ dist_eq_zero.mp ((show dist y x = r from hy).trans hz))⟩

/-- A coarser metrizable topology on each subspace gives hereditary realcompactness. -/
theorem submetric_real [SubmetrizableSpace X] [hX : BelowMeasurable X]
    (h : CompletelyRegularSpace X ∧ T2Space X) : HereditarilyRealcompactSpace X := by
  have := h.1
  refine ⟨fun D ↦ ?_⟩
  obtain ⟨t, hle, ht⟩ := (SatV3.submetrizableSpace_subtype D).exists_metrizable_le
  have hm : ∃ m : MetricSpace D, m.toUniformSpace.toTopologicalSpace = t :=
    ⟨@metrizableSpaceMetric D t ht, rfl⟩
  obtain ⟨m, rfl⟩ := hm
  have hr := @realcompactSpace_of_metrizable_of_belowMeasurable D
    m.toUniformSpace.toTopologicalSpace
    ht (BelowMeasurable.of_injective Subtype.val_injective hX)
  exact @realcompactSpace_of_continuous_injective_metric D _ D m hr _ id
    (@continuous_id_of_le D _ m.toUniformSpace.toTopologicalSpace hle) Function.injective_id

/-- Apply the paracompact realcompactness theorem to each subspace. -/
theorem para_real [HereditarilyParacompactSpace X] [T2Space X] [h : BelowMeasurable X] :
    HereditarilyRealcompactSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := HereditarilyParacompactSpace.out D
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.of_injective Subtype.val_injective h)

private theorem graph [T35Space X] {M : Type u} [TopologicalSpace M] [MetrizableSpace M]
    {f : X → M} (hf : Continuous f) (hi : Function.Injective f) :
    IsClosedEmbedding (fun x ↦ (f x, realEvaluation x)) := by
  let e (x : X) := (f x, realEvaluation x)
  refine ⟨IsEmbedding.of_comp (hf.prodMk continuous_realEvaluation) continuous_snd
    isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩
  rintro ⟨y, z⟩ hz
  have : NeBot (comap e (𝓝 (y, z))) := by
    apply comap_neBot
    intro U hU
    obtain ⟨_, hy, x, rfl⟩ := mem_closure_iff_nhds.mp hz U hU
    exact ⟨x, hy⟩
  let F := Ultrafilter.of (comap e (𝓝 (y, z)))
  have ht : Tendsto e (F : Filter X) (𝓝 (y, z)) := tendsto_iff_comap.mpr (Ultrafilter.of_le _)
  have he : Tendsto realEvaluation (F : Filter X) (𝓝 z) := ht.snd_nhds
  have hr : RealConvergent (F : Filter X) := fun g ↦ ⟨z g, tendsto_pi_nhds.mp he g⟩
  have htf : Tendsto f (F : Filter X) (𝓝 y) := ht.fst_nhds
  obtain ⟨x, rfl⟩ := hr.mem_range_of_tendsto hf htf
  refine ⟨x, Prod.ext rfl (funext fun g ↦ ?_)⟩
  have hg : Tendsto g (F : Filter X) (𝓝 (z g)) := tendsto_pi_nhds.mp he g
  obtain ⟨w, hw⟩ := hr.mem_range_of_tendsto (hf.prodMk g.continuous) (htf.prodMk_nhds hg)
  obtain rfl := hi (congrArg Prod.fst hw)
  exact congrArg Prod.snd hw

private theorem complete_graph [T35Space X] {M : Type u} [TopologicalSpace M] [MetrizableSpace M]
    {f : X → M} (hf : Continuous f) (hi : Function.Injective f) : DieudonneCompleteSpace X := by
  have : ParacompactSpace M := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨u, he, hu⟩ := (SatC.dieudonneComplete_of_paracompact_t2 (X := M)).out
  cases he
  let := u
  have h := graph hf hi
  let e (x : X) := (f x, realEvaluation x)
  let v := UniformSpace.comap e inferInstance
  refine ⟨v, h.isEmbedding.eq_induced.symm, ?_⟩
  let := v
  have hv : IsUniformInducing e := ⟨rfl⟩
  exact hv.completeSpace h.isClosed_range.isComplete

/-- Adjoining an injective metric coordinate to real evaluation gives a closed embedding
into a product admitting a complete uniformity. -/
theorem submetric_dieudonne [hs : SubmetrizableSpace X] (h : CompletelyRegularSpace X ∧ T2Space X) :
    DieudonneCompleteSpace X := by
  obtain ⟨hr, ht⟩ := h
  have : T35Space X := ⟨⟩
  obtain ⟨t, hle, hm⟩ := hs.exists_metrizable_le
  exact @complete_graph X τ _ X t hm id (@continuous_id_of_le X τ t hle) Function.injective_id

omit τ in
private theorem indexed_small [h : BelowMeasurable X] (A : Set (Set X))
    (hn : ∀ a ∈ A, a.Nonempty) (hd : A.PairwiseDisjoint id) : BelowMeasurable A := by
  choose p hp using fun a : A ↦ hn _ a.property
  apply BelowMeasurable.of_injective (f := p) _ h
  intro a b he
  by_contra hne
  exact disjoint_left.mp (hd a.property b.property (fun e ↦ hne (Subtype.ext e)))
    (hp a) (he.symm ▸ hp b)

private theorem family_at [T2Space X] {x : X} (hx : ¬ IsOpen ({x} : Set X)) :
    ∃ A : Set (Set X), A.PairwiseDisjoint id ∧
      (∀ a ∈ A, IsOpen a ∧ a.Nonempty ∧ x ∉ closure a) ∧ x ∈ closure (⋃₀ A) := by
  obtain ⟨A, ha, hd, hm⟩ := Cardinals.exists_maximal_pairwiseDisjoint_subset
    {a : Set X | IsOpen a ∧ a.Nonempty ∧ x ∉ closure a}
  refine ⟨A, hd, fun _ h ↦ ha h, ?_⟩
  by_contra hn
  obtain ⟨y, hy, hyx⟩ := not_subset.mp (show ¬ (closure (⋃₀ A))ᶜ ⊆ {x} from
    fun hs ↦ hx ((subset_antisymm hs (singleton_subset_iff.mpr hn)) ▸
      isClosed_closure.isOpen_compl))
  obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ := t2_separation (show y ≠ x from hyx)
  let w := u ∩ (closure (⋃₀ A))ᶜ
  have hc : x ∉ closure w := fun he ↦ closure_minimal
    (show w ⊆ vᶜ from fun _ h ↦ disjoint_left.mp huv h.1)
    hv.isClosed_compl he hxv
  have hw : w ∈ A := hm _ ⟨hu.inter isClosed_closure.isOpen_compl, ⟨y, hyu, hy⟩, hc⟩
    fun a h ↦ disjoint_left.mpr fun _ hz hz' ↦ hz.2 (subset_closure ⟨a, h, hz'⟩)
  exact hy (subset_closure ⟨w, hw, hyu, hy⟩)

/-- A disjoint family accumulating at a nonisolated point would carry a free
countably complete ultrafilter. -/
theorem extremal_discrete [T2Space X] [ExtremallyDisconnected X] [PSpace X]
    [BelowMeasurable X] : DiscreteTopology X := by
  classical
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  obtain ⟨A, hd, ha, hc⟩ := family_at hx
  obtain ⟨F, hF, hl⟩ := mem_closure_iff_ultrafilter.mp hc
  obtain ⟨y, a, hy, -⟩ := Filter.nonempty_of_mem (show ⋃₀ A ∈ (F : Filter X) from hF)
  have : Nonempty A := ⟨⟨a, hy⟩⟩
  have hm (y : X) (hy : y ∈ ⋃₀ A) : ∃ a : A, y ∈ a.val := by
    obtain ⟨a, ha, hya⟩ := hy
    exact ⟨⟨a, ha⟩, hya⟩
  choose! p hp using hm
  let G := F.map p
  let V (s : Set A) := ⋃ i ∈ s, i.val
  have ho (s : Set A) : IsOpen (closure (V s)) :=
    ExtremallyDisconnected.open_closure _ (isOpen_biUnion fun i _ ↦ (ha _ i.property).1)
  have hg (s : Set A) (hs : s ∈ G) : x ∈ closure (V s) := by
    apply mem_closure_iff_ultrafilter.mpr
    refine ⟨F, ?_, hl⟩
    exact mem_of_superset (inter_mem hF (Ultrafilter.mem_map.mp hs)) fun z hz ↦
      mem_iUnion₂.mpr ⟨p z, hz.2, hp _ hz.1⟩
  have meet (S : Set (Set A)) (hs : S.Countable) (hm : ∀ s ∈ S, s ∈ G) :
      (⋂₀ S).Nonempty := by
    have := hs.to_subtype
    have hW : IsOpen (⋂ s : S, closure (V s)) :=
      PSpace.isOpen_of_isGδ _ (IsGδ.iInter fun s ↦ (ho s).isGδ)
    obtain ⟨z, hz, b, hb, hzb⟩ := mem_closure_iff_nhds.mp hc _
      (hW.mem_nhds (mem_iInter.mpr fun s ↦ hg _ (hm _ s.property)))
    refine ⟨⟨b, hb⟩, mem_sInter.mpr fun s hs ↦ ?_⟩
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff_nhds.mp (mem_iInter.mp hz ⟨s, hs⟩) _
      ((ha b hb).1.mem_nhds hzb)
    obtain ⟨c, hcs, hwc⟩ := mem_iUnion₂.mp hw'
    have he : c = ⟨b, hb⟩ := Subtype.ext (by
      by_contra hn
      exact disjoint_left.mp (hd c.property hb hn) hwc hw)
    exact he ▸ hcs
  have ci : CountableInterFilter (G : Filter A) := by
    constructor
    intro S hs hm
    by_contra hn
    obtain ⟨b, hb⟩ := meet (insert (⋂₀ S)ᶜ S) (hs.insert _) (by
      rintro _ (rfl | h)
      · exact Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hm _ h)
    rw [sInter_insert] at hb
    exact hb.1 hb.2
  obtain ⟨b, hb⟩ := (indexed_small A (fun _ h ↦ (ha _ h).2.1) hd).out G ci
  exact (ha _ b.property).2.2 (by simpa only [V, biUnion_singleton] using hg _ hb)


private theorem small_uniformity {Y : Type*} [u : UniformSpace Y] {V : Set (Y × Y)}
    (hv : V ∈ uniformity Y) :
    ∃ v : UniformSpace Y, u.uniformity ≤ v.uniformity ∧ V ∈ v.uniformity ∧
      v.uniformity.IsCountablyGenerated := by
  let I := {s : Set (Y × Y) // s ∈ uniformity Y}
  have step (s : I) : ∃ t : I, t.val ⊆ s.val ∧ t.val ⊆ Prod.swap ⁻¹' s.val ∧
      SetRel.comp t.val t.val ⊆ s.val := by
    obtain ⟨t, ht, hs, hc⟩ := comp_symm_of_uniformity s.property
    have hsub : t ⊆ s.val := fun ⟨a,b⟩ h ↦ hc ⟨b, h, refl_mem_uniformity ht⟩
    exact ⟨⟨t, ht⟩, hsub, fun ⟨a,b⟩ h ↦ hsub (hs h), hc⟩
  choose next hle hsym hcomp using step
  let U : ℕ → I := Nat.rec ⟨V, hv⟩ (fun _ ↦ next)
  let B (n : ℕ) := (U n).val
  have ha : Antitone B := antitone_nat_of_succ_le fun n ↦ hle (U n)
  let b : FilterBasis (Y × Y) := ⟨range B, range_nonempty _, by
    rintro _ _ ⟨i,rfl⟩ ⟨j,rfl⟩
    exact ⟨_, mem_range_self (max i j), subset_inter (ha (le_max_left _ _))
      (ha (le_max_right _ _))⟩⟩
  let c := UniformSpace.Core.mkOfBasis b
    (by rintro _ ⟨i,rfl⟩ y; exact refl_mem_uniformity (U i).property)
    (by rintro _ ⟨i,rfl⟩; exact ⟨_, mem_range_self (i+1), hsym (U i)⟩)
    (by rintro _ ⟨i,rfl⟩; exact ⟨_, mem_range_self (i+1), hcomp (U i)⟩)
  have hb : b.filter.HasBasis (fun _ ↦ True) B := by
    apply hasBasis_iff.mpr
    intro W
    rw [b.hasBasis.mem_iff]
    exact ⟨by rintro ⟨_, ⟨i,rfl⟩, hi⟩; exact ⟨i, trivial, hi⟩,
      by rintro ⟨i, -, hi⟩; exact ⟨_, mem_range_self i, hi⟩⟩
  exact ⟨UniformSpace.ofCore c, hb.ge_iff.mpr (fun i _ ↦ (U i).property),
    hb.mem_iff.mpr ⟨0, trivial, Subset.rfl⟩, hb.isCountablyGenerated⟩

private theorem countable_cauchy {Y : Type*} [UniformSpace Y]
    [(uniformity Y).IsCountablyGenerated] [h : BelowMeasurable Y] {F : Filter Y}
    [F.NeBot] (hf : RealConvergent F) : Cauchy F := by
  have : (uniformity (SeparationQuotient Y)).IsCountablyGenerated := by
    rw [SeparationQuotient.uniformity_eq]
    infer_instance
  have : MetrizableSpace (SeparationQuotient Y) := UniformSpace.metrizableSpace
  have : RealcompactSpace (SeparationQuotient Y) :=
    realcompactSpace_of_metrizable_of_belowMeasurable
      (BelowMeasurable.of_injective (Function.injective_surjInv SeparationQuotient.surjective_mk) h)
  obtain ⟨_, ht⟩ := hf.exists_tendsto_of_realcompactSpace SeparationQuotient.continuous_mk
  have hu : IsUniformInducing (SeparationQuotient.mk : Y → _) :=
    ⟨SeparationQuotient.comap_mk_uniformity⟩
  exact hu.cauchy_map_iff.mp ht.cauchy_map

private theorem map_real {Y Z : Type*} [UniformSpace Y] [UniformSpace Z] {F : Filter Y}
    (h : RealConvergent F) {f : Y → Z} (hf : UniformContinuous f) :
    RealConvergent (F.map f) := fun g ↦ h ⟨g ∘ f, g.continuous.comp hf.continuous⟩

private theorem uniform_real {Y : Type*} [u : UniformSpace Y] [CompleteSpace Y] [T0Space Y]
    [h : BelowMeasurable Y] : RealcompactSpace Y := by
  have : T35Space Y := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hf ↦ ?_
  apply cauchy_iff_exists_le_nhds.mp
  refine cauchy_iff.mpr ⟨inferInstance, fun V hv ↦ ?_⟩
  obtain ⟨v, hle, hm, hg⟩ := small_uniformity hv
  have hu : @UniformContinuous Y Y u v id := by
    change Tendsto id u.uniformity v.uniformity
    exact tendsto_id.mono_right hle
  have hr : @RealConvergent Y v.toTopologicalSpace (F : Filter Y) :=
    @map_real Y Y u v _ hf id hu
  exact (@cauchy_iff Y v (F : Filter Y) |>.mp
    (@countable_cauchy Y v hg h _ _ hr)).2 _ hm

/-- A complete uniformity detects realcompactness below every measurable cardinal. -/
theorem real_of_complete [T0Space X] [BelowMeasurable X] [h : DieudonneCompleteSpace X] :
    RealcompactSpace X := by
  obtain ⟨u, he, hu⟩ := h.out
  cases he
  let := u
  exact uniform_real

private theorem near_countable {ι : Type*} [Countable ι] {p : C(X, ℝ) → ℝ}
    (hp : p ∈ closure (range realEvaluation)) (A : ι → Set X) (ha : ∀ x, ∃ i, x ∈ A i) :
    ∃ i, p ∈ closure (realEvaluation '' A i) := by
  by_contra! hn
  choose g hg hz ho using fun i ↦ CompletelyRegularSpace.completely_regular_isOpen p
    _ isClosed_closure.isOpen_compl (hn i)
  obtain ⟨F, hf⟩ := exists_real_ultrafilter_of_mem_evaluation_closure hp
  have hr : RealConvergent (F : Filter X) := fun f ↦ ⟨p f, tendsto_pi_nhds.mp hf f⟩
  let f (x : X) (i : ι) := (g i (realEvaluation x) : ℝ)
  have hfc : Continuous f := continuous_pi fun i ↦
    continuous_subtypeVal.comp ((hg i).comp continuous_realEvaluation)
  have ht : Tendsto f (F : Filter X) (𝓝 (fun i ↦ (g i p : ℝ))) :=
    tendsto_pi_nhds.mpr fun i ↦ ((continuous_subtypeVal.comp (hg i)).tendsto p).comp hf
  obtain ⟨x, hx⟩ := hr.mem_range_of_tendsto hfc ht
  obtain ⟨i, hi⟩ := ha x
  have h1 := ho i (show realEvaluation x ∈ ((closure (realEvaluation '' A i))ᶜ)ᶜ from
    not_not.mpr (subset_closure (mem_image_of_mem _ hi)))
  have he : g i (realEvaluation x) = g i p := Subtype.ext (congrFun hx i)
  exact one_ne_zero (h1.symm.trans (he.trans (hz i)))

private def low (V : Set (Set X)) (k : ℕ) : Set X :=
  {x | ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x ∈ v) → s.card ≤ k}

private theorem low_closed {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (k : ℕ) :
    IsClosed (low V k) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x ∈ v) → s.card ≤ k at hx
  push Not at hx
  obtain ⟨s, hs, hgt⟩ := hx
  have hm : (⋂ v ∈ s, v) ∈ 𝓝 x := (isOpen_biInter_finset fun v hv ↦
    ho _ (hs v hv).1).mem_nhds (mem_iInter₂.mpr fun v hv ↦ (hs v hv).2)
  exact mem_of_superset hm fun y hy h ↦ hgt.not_ge
    (h s fun v hv ↦ ⟨(hs v hv).1, mem_iInter₂.mp hy v hv⟩)

private theorem exact_level {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    {k : ℕ} {H : Set X} (h : H ⊆ low V (k + 1)) (hn : ∀ x ∈ H, x ∉ low V k) :
    IsLocallyConstant (fun x : H ↦ {v ∈ V | x.val ∈ v}) := by
  classical
  rw [IsLocallyConstant.iff_isOpen_fiber]
  intro W
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have he := hn x x.property
  change ¬ ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x.val ∈ v) → s.card ≤ k at he
  push Not at he
  obtain ⟨s, hs, hgt⟩ := he
  have hs' (y : H) (hy : ∀ v ∈ s, y.val ∈ v) : {v ∈ V | y.val ∈ v} = ↑s := by
    ext v
    refine ⟨fun hv ↦ ?_, fun hv ↦ ⟨(hs v hv).1, hy v hv⟩⟩
    by_contra hne
    have hle := h y.property (insert v s) (by
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | h'
      · exact hv
      exact ⟨(hs _ h').1, hy _ h'⟩)
    rw [Finset.card_insert_of_notMem hne] at hle
    omega
  have hm : (⋂ v ∈ s, v) ∈ 𝓝 x.val := (isOpen_biInter_finset fun v hv ↦
    ho _ (hs v hv).1).mem_nhds (mem_iInter₂.mpr fun v hv ↦ (hs v hv).2)
  refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hm) fun y hy ↦ ?_
  exact (hs' y (mem_iInter₂.mp hy)).trans ((hs' x (fun _ h ↦ (hs _ h).2)).symm.trans hx)

private theorem large_fiber {Y : Type*} (hy : BelowMeasurable Y) {f : X → Y}
    (hc : IsLocallyConstant f) {F : Filter X} [F.NeBot] (hf : RealConvergent F) :
    ∃ y, {x | f x = y} ∈ F := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : RealcompactSpace Y := realcompactSpace_iff_belowMeasurable_of_discrete.mpr hy
  obtain ⟨y, ht⟩ := hf.exists_tendsto_of_realcompactSpace hc.continuous
  exact ⟨y, ht (isOpen_discrete _ |>.mem_nhds (mem_singleton y))⟩

private theorem near_member [NormalSpace X] [hb : BelowMeasurable X]
    {p : C(X, ℝ) → ℝ} {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    (hv : ⋃₀ V = Set.univ) (hn : ∃ k, p ∈ closure (realEvaluation '' low V k)) :
    ∃ v ∈ V, p ∈ closure (realEvaluation '' v) := by
  classical
  have hz : low V 0 = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨v, h, h'⟩ := mem_sUnion.mp (hv.symm ▸ mem_univ x)
    have he := hx {v} (by simpa using And.intro h h')
    simp at he
  have hp := Nat.find_spec hn
  have hm := fun k (h : k < Nat.find hn) ↦ Nat.find_min hn h
  generalize Nat.find hn = n at hm hp
  cases n with
  | zero => simp [hz] at hp
  | succ k =>
    obtain ⟨K, hk, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds (hm k (Nat.lt_succ_self k)))
    let H := low V (k + 1) ∩ realEvaluation ⁻¹' K
    have hh : IsClosed H := (low_closed ho _).inter (hcl.preimage continuous_realEvaluation)
    have hne : ∀ x ∈ H, x ∉ low V k := fun x hx he ↦
      hsub hx.2 (subset_closure (mem_image_of_mem _ he))
    let e (x : H) := realEvaluation x.val
    have : NeBot (comap e (𝓝 p)) := by
      apply comap_neBot
      intro W hw
      obtain ⟨_, ⟨hw', hk'⟩, x, hx, rfl⟩ := mem_closure_iff_nhds.mp hp _ (inter_mem hw hk)
      exact ⟨⟨x, hx, hk'⟩, hw'⟩
    let F := comap e (𝓝 p)
    have ht : Tendsto e F (𝓝 p) := tendsto_comap
    have hr : RealConvergent F := by
      intro f
      obtain ⟨g, rfl⟩ := ContinuousMap.exists_restrict_eq hh f
      exact ⟨p g, tendsto_pi_nhds.mp ht g⟩
    obtain ⟨S, hs⟩ := large_fiber hb.powerset.powerset (exact_level ho inter_subset_left hne) hr
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    obtain ⟨v, h, h'⟩ := mem_sUnion.mp (hv.symm ▸ mem_univ x.val)
    have hm : v ∈ S := (show {w ∈ V | x.val ∈ w} = S from hx) ▸ And.intro h h'
    refine ⟨v, h, mem_closure_iff_nhds.mpr fun W hw ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hs (ht hw))
    have he : {w ∈ V | y.val ∈ w} = S := hy
    exact ⟨_, hy', y.val, (show v ∈ {w ∈ V | y.val ∈ w} by rwa [he]).2, rfl⟩

/-- Finite multiplicity in one refinement gives a locally constant membership
pattern on a closed set approaching the prescribed evaluation limit. -/
theorem real_of_submeta (h : NormalSpace X ∧ T2Space X) [hs : SubmetacompactSpace X]
    [BelowMeasurable X] : RealcompactSpace X := by
  classical
  obtain ⟨hn, ht⟩ := h
  have : T4Space X := ⟨⟩
  refine ⟨⟨isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩⟩
  intro p hp
  by_contra he
  let U := {u : Set X | IsOpen u ∧ p ∉ closure (realEvaluation '' u)}
  have hc : ⋃₀ U = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := t2_separation
      (show realEvaluation x ≠ p from fun e ↦ he ⟨x, e⟩)
    refine ⟨_, ⟨hu.preimage continuous_realEvaluation, fun hh ↦ ?_⟩, hx⟩
    exact closure_minimal ((image_preimage_subset _ _).trans
      (show u ⊆ vᶜ from fun _ h ↦ disjoint_left.mp hd h)) hv.isClosed_compl hh hy
  obtain ⟨V, hv, hfin⟩ := hs.refineCover U (fun _ h ↦ h.1) hc
  obtain ⟨⟨n,k⟩, hnk⟩ := near_countable hp (fun i : ℕ × ℕ ↦ low (V i.1) i.2) (by
    intro x
    obtain ⟨n, h⟩ := hfin x
    exact ⟨(n, h.toFinset.card), fun s hs ↦ Finset.card_le_card
      (fun v hv ↦ h.mem_toFinset.mpr (hs v hv))⟩)
  obtain ⟨v, hv', hp'⟩ := near_member (hv n).isOpen (hv n).cover ⟨k, hnk⟩
  obtain ⟨u, hu, hs⟩ := (hv n).refines v hv'
  exact hu.2 (closure_mono (image_mono hs) hp')

end TopologyByExample.PiReal4

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiRefinements
section _Consolidated_007

/-!
# Countability and pointwise properties of refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.Refinements

variable {X : Type*} [TopologicalSpace X]

/-- Keep the stars of each closed set at the first finitely many levels. -/
theorem countablyMetacompact_of_submeta [h : SubmetacompactSpace X] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hc ha he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨V, hv, hf⟩ := h.refineCover _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  let G (n : ℕ) := ⋂ k ∈ Finset.Iic n, ⋃₀ {v ∈ V k | (v ∩ F n).Nonempty}
  refine ⟨G, fun n ↦ isOpen_biInter_finset fun k _ ↦ isOpen_sUnion fun _ hu ↦
    (hv k).isOpen _ hu.1, ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · intro n x hx
    refine mem_iInter₂.mpr fun k _ ↦ ?_
    obtain ⟨v, hm, hxm⟩ := member (hv k).cover x
    exact mem_sUnion.mpr ⟨v, ⟨hm, x, hxm, hx⟩, hxm⟩
  obtain ⟨k, hk⟩ := hf x
  have ev : ∀ᶠ n in atTop, ∀ v ∈ {v ∈ V k | x ∈ v}, ¬(v ∩ F n).Nonempty := by
    refine (eventually_all_finite hk).mpr fun v hm ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := (hv k).refines v hm.1
    filter_upwards [eventually_ge_atTop i] with n hn
    exact fun ⟨_, hy, hz⟩ ↦ hs hy (ha hn hz)
  obtain ⟨n, hn, hkn⟩ := (ev.and (eventually_ge_atTop k)).exists
  obtain ⟨v, ⟨hm, hne⟩, hy⟩ := mem_sUnion.mp
    (mem_iInter₂.mp (mem_iInter.mp hx n) k (Finset.mem_Iic.mpr hkn))
  exact hn v ⟨hm, hy⟩ hne

private theorem lindelof_of_refinements
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V, OpenRefinement U V ∧ {v ∈ V | v.Nonempty}.Countable) : LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hn⟩ := h (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  let W := {v ∈ V | v.Nonempty}
  have := hn.to_subtype
  have hs (v : W) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hv.refines v.val v.property.1
    exact ⟨i, hi⟩
  choose f hf using hs
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hm, hx⟩ := member hv.cover x
  let w : W := ⟨v, hm, x, hx⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self w, hf w hx⟩

/-- Each member of a point-countable open refinement meets the dense set if nonempty. -/
theorem lindelof_of_meta_separable [h : MetaLindelofSpace X] [SeparableSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hp x).mono fun v hm ↦ ?_⟩
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  exact mem_iUnion₂.mpr ⟨x, hxD, hm.1, hx⟩

/-- Cover by witnesses to local countability and select a countable family with dense union. -/
theorem lindelof_of_para_weak [h : ParaLindelofSpace X] [WeaklyLindelofSpace X] :
    LindelofSpace X := by
  apply lindelof_of_refinements
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  choose W hw hcount using hp
  obtain ⟨D, hd, hD⟩ := WeaklyLindelofSpace.elim (fun x ↦ interior (W x))
    (fun _ ↦ isOpen_interior) (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hw x)⟩)
  refine ⟨V 0, hv 0, (hd.biUnion fun x _ ↦ hcount x).mono fun v hm ↦ ?_⟩
  obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty v ((hv 0).isOpen v hm.1) hm.2
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp hyD
  exact mem_iUnion₂.mpr ⟨x, hx, hm.1, y, hy, interior_subset hyx⟩

/-- Give each point a stage and remove its closure from all but one member. -/
theorem subpara_of_countable_r0 [Countable X] [R0Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with he | hn
  · exact ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun v hv ↦ ⟨v, hv, subset_rfl⟩⟩,
      fun x ↦ isEmptyElim x⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  choose u hu hx using member hc
  let V (x : X) := insert (u x) ((fun v ↦ v \ closure {x}) '' U)
  refine ⟨fun n ↦ V (f n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu _)
    · exact (ho _ hv).sdiff isClosed_closure
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ closure {f n}
    · exact ⟨_, Or.inl rfl, (specializes_iff_mem_closure.mpr hy).symm.mem_open
        (ho _ (hu _)) (hx _)⟩
    · exact ⟨_, Or.inr ⟨_, hu y, rfl⟩, hx y, hy⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu _, subset_rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩
  · intro x
    obtain ⟨n, rfl⟩ := hf x
    have eq {v : Set X} (hm : v ∈ V (f n)) (hy : f n ∈ v) : v = u (f n) := by
      rcases hm with e | ⟨w, -, rfl⟩
      · exact e
      · exact (hy.2 (subset_closure rfl)).elim
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

/-- The stage of order one at a point covers its entire closure with a single member. -/
private theorem closure_in_member [h : SubparacompactSpace X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (x : X) :
    ∃ u ∈ U, ∀ y, x ⤳ y → y ∈ u := by
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  obtain ⟨n, hn⟩ := hp x
  obtain ⟨v, hm, hx⟩ := member (hv n).cover x
  obtain ⟨u, hu, hs⟩ := (hv n).refines v hm
  refine ⟨u, hu, fun y hy ↦ hs ?_⟩
  obtain ⟨w, hw, hyw⟩ := member (hv n).cover y
  have he : w = v := hn ⟨hw, hy.mem_open ((hv n).isOpen _ hw) hyw⟩ ⟨hm, hx⟩
  exact he ▸ hyw

/-- A generic point would force a cover member equal to the whole space. -/
theorem not_subpara_of_generic_no_focal [h : HasGenericPoint X] (hn : ¬HasFocalPoint X) :
    ¬SubparacompactSpace X := by
  intro hs
  obtain ⟨p, hp⟩ := h.out
  have hcov : ⋃₀ range (fun x : X ↦ (closure {x})ᶜ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    exact hn ⟨x, fun y ↦ specializes_iff_mem_closure.mpr (by_contra fun hy ↦
      hx (mem_sUnion.mpr ⟨_, mem_range_self y, hy⟩))⟩
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := closure_in_member
    (forall_mem_range.mpr fun _ ↦ isClosed_closure.isOpen_compl) hcov p
  exact hx x (hp x) (subset_closure rfl)

/-- Common specialization is transitive when each point closure has a focal point. -/
theorem ultraconnected_of_alexandrov_subpara [AlexandrovDiscrete X] [PreconnectedSpace X]
    [SubparacompactSpace X] : UltraconnectedSpace X := by
  have key (x : X) : ∃ z, ∀ y : X, x ⤳ y → y ⤳ z := by
    have cov : ⋃₀ range (fun a : X ↦ nhdsKer {a}) = univ :=
      eq_univ_of_forall fun a ↦ mem_sUnion.mpr ⟨_, mem_range_self a, subset_nhdsKer rfl⟩
    obtain ⟨_, ⟨z, rfl⟩, hz⟩ := closure_in_member
      (forall_mem_range.mpr fun _ ↦ isOpen_nhdsKer) cov x
    exact ⟨z, fun y hy ↦ mem_nhdsKer_singleton.mp (hz y hy)⟩
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun a b ↦ ?_
  let S := {x : X | ∃ p, a ⤳ p ∧ x ⤳ p}
  have ho : IsOpen S := by
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy ⟨p, hp, hy⟩
    exact ⟨p, hp, hxy.trans hy⟩
  have hc : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_specializes.mpr
    rintro x y hxy hy ⟨p, hp, hx⟩
    obtain ⟨z, hz⟩ := key x
    exact hy ⟨z, hp.trans (hz p hx), hz y hxy⟩
  have he := IsClopen.eq_univ ⟨hc, ho⟩ ⟨a, a, specializes_refl _, specializes_refl _⟩
  exact show b ∈ S from he.symm ▸ mem_univ b

/-- Countably many pairs of cofinite neighbourhoods have a common point on an
uncountable set, preventing a subparacompact refinement. -/
theorem countable_of_cofinite_subpara [HasCofiniteTopology X] [h : SubparacompactSpace X] :
    Countable X := by
  by_contra hn
  have : Uncountable X := not_countable_iff.mp hn
  have := HasCofiniteTopology.t1 (X := X)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  apply not_subpara_of_common_point hpq _ h
  intro A B ha hb
  have cofinite {x : X} {U : Set X} (hu : U ∈ 𝓝 x) : Uᶜ.Finite :=
    ((HasCofiniteTopology.out _).mp isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩).subset (compl_subset_compl.mpr interior_subset)
  have hc : (⋃ n, ((A n)ᶜ ∪ (B n)ᶜ)).Countable :=
    countable_iUnion fun n ↦ ((cofinite (ha n)).union (cofinite (hb n))).countable
  obtain ⟨x, -, hx⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  exact ⟨x, fun n ↦ ⟨by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inl h⟩),
    by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, Or.inr h⟩)⟩⟩

/-- Repeated point-star refinement gives symmetric stars whose two-step paths shrink. -/
private theorem shrinking_stars [FullyT4Space X] {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ B : ℕ → X → Set X, (∀ n x, IsOpen (B n x)) ∧ (∀ n x, x ∈ B n x) ∧
      (∀ n x y, x ∈ B n y → y ∈ B n x) ∧
      (∀ n x y, x ∈ B (n + 1) y → B (n + 1) y ⊆ B n x) ∧
      ∀ x, ∃ u ∈ U, B 1 x ⊆ u := by
  let C := {V : Set (Set X) // (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ}
  have step (V : C) : ∃ W : C, ∀ x : X, ∃ u ∈ V.val,
      ∀ w ∈ W.val, x ∈ w → w ⊆ u := by
    obtain ⟨W, hw, he, hs⟩ := FullyT4Space.pointStar_refinement V.val V.property.1 V.property.2
    exact ⟨⟨W, hw, he⟩, hs⟩
  choose f hf using step
  let V : ℕ → C := Nat.rec ⟨U, ho, hc⟩ (fun _ v ↦ f v)
  let B (n : ℕ) (x : X) := ⋃₀ {v ∈ (V n).val | x ∈ v}
  have hs (n : ℕ) (x : X) : ∃ u ∈ (V n).val, B (n + 1) x ⊆ u := by
    obtain ⟨u, hu, hsub⟩ := hf (V n) x
    exact ⟨u, hu, sUnion_subset fun w hw ↦ hsub w hw.1 hw.2⟩
  refine ⟨B, fun n x ↦ isOpen_sUnion fun v hv ↦ (V n).property.1 v hv.1, ?_, ?_, ?_, hs 0⟩
  · intro n x
    obtain ⟨u, hu, hx⟩ := member (V n).property.2 x
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hx⟩
  · rintro n x y ⟨u, ⟨hu, hy⟩, hx⟩
    exact mem_sUnion.mpr ⟨u, ⟨hu, hx⟩, hy⟩
  · intro n x y hx
    obtain ⟨u, hu, hy⟩ := hs n y
    exact hy.trans (subset_sUnion_of_mem ⟨hu, hy hx⟩)

/-- Group small stars according to the first cover member containing the preceding star. -/
theorem subpara_of_fully_t4 [FullyT4Space X] : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨B, hb, hr, hs, ht, hu⟩ := shrinking_stars ho hc
  obtain ⟨horder, hwf⟩ := exists_wellFoundedLT U
  let := horder
  let := horder.toPartialOrder
  let := horder.toPreorder
  let := horder.toLT
  let := horder.toLE
  let := hwf
  have hmono (n : ℕ) (x : X) : B (n + 1) x ⊆ B n x := ht n x x (hr _ _)
  have hsub (n : ℕ) (x : X) : B (n + 1) x ⊆ B 1 x := by
    induction n with
    | zero => exact subset_rfl
    | succ n ih => exact (hmono _ _).trans ih
  have labels (n : ℕ) (x : X) : ∃ i : U, B (n + 1) x ⊆ i.val ∧
      ∀ j : U, B (n + 1) x ⊆ j.val → ¬j < i := by
    obtain ⟨u, h, h'⟩ := hu x
    exact wellFounded_lt.has_min {i : U | B (n + 1) x ⊆ i.val}
      ⟨⟨u, h⟩, (hsub n x).trans h'⟩
  choose label hl hmin using labels
  let W (n : ℕ) (i : U) := ⋃ y ∈ {y | label n y = i}, B (n + 2) y
  refine ⟨fun n ↦ range (W n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact isOpen_biUnion fun y _ ↦ hb _ _
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self (label n x), mem_iUnion₂.mpr ⟨x, rfl, hr _ _⟩⟩
  · rintro _ ⟨i, rfl⟩
    refine ⟨_, i.property, iUnion₂_subset fun y hy ↦ ?_⟩
    change label n y = i at hy
    rw [← hy]
    exact (hmono _ _).trans (hl n y)
  · intro x
    obtain ⟨u, h, h'⟩ := hu x
    obtain ⟨i, ⟨n, hn⟩, hi⟩ := wellFounded_lt.has_min {i : U | ∃ n, B n x ⊆ i.val}
      ⟨⟨u, h⟩, 1, h'⟩
    have eq {v : Set X} (hv : v ∈ range (W n)) (hx : x ∈ v) : v = W n i := by
      obtain ⟨j, rfl⟩ := hv
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
      change label n y = j at hy
      have hleft := (ht (n + 1) y x (hs _ _ _ hxy)).trans (hl n y)
      have hright := (ht n x y (hmono _ _ hxy)).trans hn
      exact congrArg (W n) (hy.symm.trans (le_antisymm
        (le_of_not_gt (hmin n y i hright)) (le_of_not_gt (hi _ ⟨_, hleft⟩))))
    exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

end TopologyByExample.Refinements

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiSeparation
section _Consolidated_008

/-!
# Inseparability, connectedness and partition spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Any two distinguishable points would admit disjoint open neighbourhoods. -/
theorem indiscrete_of_r1_preirreducible [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X := by
  refine .of_forall_inseparable fun x y ↦ ?_
  by_contra h
  obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := r1_separation h
  exact (not_disjoint_iff_nonempty_inter.mpr
    (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)) hd

/-- In an R₀ space an isolated singleton is clopen. -/
theorem subsingleton_of_r0_isolated_preconnected [R0Space X] [HasIsolatedPoint X]
    [PreconnectedSpace X] : Subsingleton X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hc : IsClosed ({x} : Set X) := by
    refine isClosed_of_closure_subset fun y hy ↦ ?_
    exact (specializes_iff_mem_closure.mpr hy).symm.mem_open hx (mem_singleton x)
  have he := IsClopen.eq_univ ⟨hc, hx⟩ (singleton_nonempty x)
  have eq (y : X) : y = x := mem_singleton_iff.mp (he.symm ▸ mem_univ y)
  exact ⟨fun a b ↦ (eq a).trans (eq b).symm⟩

/-- The blocks refine every open cover of a partition space. -/
theorem PartitionTopologySpace.ultraparacompact [PartitionTopologySpace X] :
    UltraparacompactSpace X := by
  have := regular (X := X)
  have := alexandrov (X := X)
  refine ⟨fun U hU hcov ↦ ⟨fun _ ↦ range (fun x : X ↦ closure {x}), fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨?_, ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      change IsOpen (closure {x})
      rw [R0Space.closure_singleton, ← nhdsKer_singleton_eq_ker_nhds]
      exact isOpen_nhdsKer
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
        ⟨closure {x}, ⟨x, rfl⟩, subset_closure (mem_singleton x)⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact ⟨u, hu, closure_minimal (singleton_subset_iff.mpr hx) (closed _ (hU u hu))⟩
  · rintro x _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    exact inseparable_iff_closure_eq.mp
      ((specializes_iff_mem_closure.mpr ha).inseparable.trans
        (specializes_iff_mem_closure.mpr hb).inseparable.symm)

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiShrinking
section _Consolidated_009

/-!
# Shrinking covers by successive finite multiplicities

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PiShrink

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

private def through (V : Set (Set X)) (x : X) := {v ∈ V | x ∈ v}

private theorem layer {V : Set (Set X)} (hv : OpenRefinement U V)
    {O : Set X} (ho : IsOpen O) (k : ℕ)
    (hp : ∀ x, (through V x).Finite → (through V x).ncard ≤ k → x ∈ O) :
    ∃ C : U → Set X, (∀ u, IsClosed (C u) ∧ C u ⊆ u.val) ∧ IsClosed (⋃ u, C u) ∧
      ∀ x, (through V x).Finite → (through V x).ncard ≤ k + 1 → x ∈ O ∪ ⋃ u, C u := by
  classical
  let I := {s : Set (Set X) // s ⊆ V ∧ s.Finite ∧ s.ncard = k + 1}
  let F (s : I) := {x | x ∉ O ∧ through V x ⊆ s.val}
  have key (s : I) (x : X) (h : x ∈ F s) : through V x = s.val :=
    eq_of_subset_of_ncard_le h.2 (s.property.2.2.le.trans (Nat.succ_le_of_lt
      (lt_of_not_ge fun he ↦ h.1 (hp x (s.property.2.1.subset h.2) he)))) s.property.2.1
  have hc (s : I) : IsClosed (F s) := by
    have he : F s = Oᶜ ∩ ⋂ v ∈ V \ s.val, vᶜ := by
      ext x
      simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
      exact and_congr_right fun _ ↦ ⟨fun h v hv' hvx ↦ hv'.2 (h ⟨hv'.1, hvx⟩),
        fun h v hv' ↦ of_not_not fun hn ↦ h v ⟨hv'.1, hn⟩ hv'.2⟩
    rw [he]
    exact ho.isClosed_compl.inter (isClosed_biInter fun v h ↦ (hv.isOpen v h.1).isClosed_compl)
  have hd : IsDiscreteFamily F := by
    intro x
    by_cases hx : x ∈ O
    · exact ⟨_, ho, hx, fun _ _ ⟨_, hy, hf⟩ _ ↦ (hf.1 hy).elim⟩
    have h : ∃ t ⊆ through V x, t.Finite ∧ k + 1 ≤ t.ncard := by
      rcases (through V x).finite_or_infinite with hf | hi
      · exact ⟨_, subset_rfl, hf, Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h))⟩
      obtain ⟨t, ht, hf, he⟩ := hi.exists_subset_ncard_eq (k + 1)
      exact ⟨t, ht, hf, he.ge⟩
    obtain ⟨t, ht, hf, he⟩ := h
    refine ⟨⋂₀ t, (hf.isOpen_sInter fun v h ↦ hv.isOpen v (ht h).1),
      mem_sInter.mpr fun _ h ↦ (ht h).2, ?_⟩
    have aux (s : I) (h : ((⋂₀ t) ∩ F s).Nonempty) :
        t = s.val := by
      obtain ⟨y, hy, hys⟩ := h
      exact eq_of_subset_of_ncard_le
        (fun v h ↦ hys.2 ⟨(ht h).1, mem_sInter.mp hy v h⟩)
        (s.property.2.2.le.trans he) s.property.2.1
    exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
  have pick (s : I) : ∃ u : U, F s ⊆ u.val := by
    obtain ⟨v, hv'⟩ := (ncard_pos s.property.2.1).mp
      (s.property.2.2.symm ▸ Nat.succ_pos k)
    obtain ⟨u, hu, hvu⟩ := hv.refines v (s.property.1 hv')
    exact ⟨⟨u, hu⟩, fun x hx ↦ hvu (show v ∈ through V x from (key s x hx).symm ▸ hv').2⟩
  choose a ha using pick
  let C (u : U) := ⋃ s : {s // a s = u}, F s
  have he : ⋃ u, C u = ⋃ s, F s := by
    apply Subset.antisymm
    · exact iUnion_subset fun _ ↦ iUnion_subset fun s ↦ subset_iUnion F s.val
    exact iUnion_subset fun s ↦ (subset_iUnion (fun t : {t // a t = a s} ↦ F t) ⟨s, rfl⟩).trans
      (subset_iUnion C (a s))
  refine ⟨C, fun u ↦ ⟨(hd.locallyFinite.comp_injective
    (Subtype.val_injective (p := fun s ↦ a s = u))).isClosed_iUnion (fun s ↦ hc s),
    iUnion_subset fun s ↦ (ha s.val).trans (congrArg Subtype.val s.property).le⟩,
    he.symm ▸ hd.locallyFinite.isClosed_iUnion hc, ?_⟩
  intro x hf hn
  by_cases hx : x ∈ O
  · exact Or.inl hx
  rw [he]
  let s : I := ⟨through V x, fun _ h ↦ h.1, hf, le_antisymm hn
    (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h)))⟩
  exact Or.inr (mem_iUnion.mpr ⟨s, hx, subset_rfl⟩)

private def Done (V : ℕ → Set (Set X)) (k : ℕ) (O : Set X) :=
  IsOpen O ∧ ∀ n x, (through (V n) x).Finite → (through (V n) x).ncard + n ≤ k → x ∈ O

private theorem advance [NormalSpace X] (hu : ∀ u ∈ U, IsOpen u)
    {V : ℕ → Set (Set X)} (hv : ∀ n, OpenRefinement U (V n)) (k : ℕ)
    (O : {O // Done V k O}) :
    ∃ W : U → Set X, (∀ u, IsOpen (W u) ∧ closure (W u) ⊆ u.val) ∧
      Done V (k + 1) (O.val ∪ ⋃ u, W u) := by
  classical
  have hl (i : Fin (k + 1)) := layer (hv i) O.property.1 (k - i.val)
    (fun x hf h ↦ O.property.2 i x hf (by omega))
  choose C hc _ hcov using hl
  have expand (u : U) : ∃ W, IsOpen W ∧ (⋃ i, C i u) ⊆ W ∧ closure W ⊆ u.val :=
    normal_exists_closure_subset (isClosed_iUnion_of_finite fun i ↦ (hc i u).1)
      (hu _ u.property) (iUnion_subset fun i ↦ (hc i u).2)
  choose W hw hcw hwu using expand
  refine ⟨W, fun u ↦ ⟨hw u, hwu u⟩, O.property.1.union (isOpen_iUnion hw), ?_⟩
  intro n x hf h
  have hp : 0 < (through (V n) x).ncard := by
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    exact (ncard_pos hf).mpr ⟨v, h1, h2⟩
  let i : Fin (k + 1) := ⟨n, by omega⟩
  rcases hcov i x hf (by change (through (V n) x).ncard ≤ k - n + 1; omega) with hx | hx
  · exact Or.inl hx
  obtain ⟨u, hux⟩ := mem_iUnion.mp hx
  exact Or.inr (mem_iUnion.mpr ⟨u, hcw u (mem_iUnion.mpr ⟨i, hux⟩)⟩)

private theorem assemble (O : ℕ → Set X) (W : ℕ → U → Set X)
    (he : O 0 = ∅) (hs : ∀ n, O (n + 1) = O n ∪ ⋃ u, W n u)
    (ho : ∀ n, IsOpen (O n)) (hc : ∀ x, ∃ n, x ∈ O n)
    (hw : ∀ n u, closure (W n u) ⊆ u.val) :
    ∃ F : Set X → Set X, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧ ∀ x, ∃ u ∈ U, x ∈ F u := by
  classical
  let A (u : U) (n : ℕ) := closure (W n u) \ O n
  have hm : Monotone O := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]; exact subset_union_left
  have hl (u : U) : LocallyFinite (A u) := by
    intro x
    obtain ⟨n, hx⟩ := hc x
    refine ⟨_, (ho n).mem_nhds hx, (finite_Iio n).subset ?_⟩
    rintro m ⟨y, hy, hyn⟩
    exact lt_of_not_ge fun h ↦ hy.2 (hm h hyn)
  let F (u : Set X) := if h : u ∈ U then ⋃ n, A ⟨u, h⟩ n else ∅
  refine ⟨F, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [F, dite_eq_left hu]
    exact ⟨(hl _).isClosed_iUnion fun n ↦ isClosed_closure.sdiff (ho n),
      iUnion_subset fun n ↦ sdiff_subset.trans (hw n _)⟩
  obtain ⟨n, hx⟩ := hc x
  induction n with
  | zero => simp [he] at hx
  | succ n ih =>
    by_cases hn : x ∈ O n
    · exact ih hn
    rw [hs] at hx
    obtain ⟨u, hux⟩ := mem_iUnion.mp (hx.resolve_left hn)
    refine ⟨_, u.property, ?_⟩
    simp only [F, dite_eq_left u.property]
    exact mem_iUnion.mpr ⟨n, subset_closure hux, hn⟩

/-- Normal submetacompact spaces admit shrinkings of arbitrary open covers. -/
theorem shrinking [SubmetacompactSpace X] [NormalSpace X] : ShrinkingSpace X := by
  classical
  refine SatV2.shrinkingSpace_of_closed fun U hu he ↦ ?_
  obtain ⟨V, hv, hf⟩ := CoverRefinable.refineCover (P := fun V ↦
    ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite) U hu he
  have base : Done V 0 ∅ := by
    refine ⟨isOpen_empty, fun n x h hn ↦ ?_⟩
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    have := (ncard_pos h).mpr ⟨v, h1, h2⟩
    omega
  choose W hw hd using advance hu hv
  let O : (n : ℕ) → {s // Done V n s} := Nat.rec ⟨∅, base⟩ fun n s ↦
    ⟨s.val ∪ ⋃ u, W n s u, hd n s⟩
  refine assemble (fun n ↦ (O n).val) (fun n ↦ W n (O n)) rfl (fun _ ↦ rfl)
    (fun n ↦ (O n).property.1) ?_ (fun n u ↦ (hw n (O n) u).2)
  intro x
  obtain ⟨n, hn⟩ := hf x
  exact ⟨_, (O _).property.2 n x hn le_rfl⟩

end TopologyByExample.PiShrink

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiStar
section _Consolidated_010

/-!
# Star-countable refinements from compact neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking the complements gives open expansions with no common closure point. -/
theorem countably_paracompact_of_shrinking [h : ShrinkingSpace X] :
    CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨W, hw, hx⟩ := h.shrink _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  refine ⟨fun n ↦ (closure (W (F n)ᶜ))ᶜ, fun n ↦ isClosed_closure.isOpen_compl,
    fun n x hxn hn ↦ (hw _ (mem_range_self n)).2 hn hxn, ?_⟩
  apply eq_empty_of_forall_notMem
  intro x hm
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hx x
  exact (closure_minimal (compl_subset_compl.mpr subset_closure)
    (hw _ (mem_range_self n)).1.isClosed_compl (mem_iInter.mp hm n)) hn

namespace CompactHausdorff

variable [WeaklyLocallyCompactSpace X] [ParaLindelofSpace X]

private theorem star_cover :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) ∧
      ∀ i : V, {j : V | (i.val ∩ j.val).Nonempty}.Countable := by
  choose K hk hx using (exists_compact_mem_nhds (X := X))
  have cov : ⋃₀ range (fun x ↦ interior (K x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hx x)⟩
  obtain ⟨V, hv, hp⟩ := CoverRefinable.refineCover (self := ‹ParaLindelofSpace X›) _
    (forall_mem_range.mpr fun _ ↦ isOpen_interior) cov
  choose W hw hm using hp
  have step (v : Set X) (h : v ∈ V 0) : ∃ L, IsCompact L ∧ v ⊆ L := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv 0).refines v h
    exact ⟨K x, hk x, hs.trans interior_subset⟩
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, step, fun i ↦ ?_⟩
  obtain ⟨L, hl, hs⟩ := step i i.property
  obtain ⟨t, -, ht⟩ := hl.elim_nhds_subcover W fun x _ ↦ hw x
  have hc := t.countable_toSet.biUnion fun x _ ↦ hm x
  refine (Set.Countable.preimage hc (Subtype.val_injective (p := fun s ↦ s ∈ V 0))).mono ?_
  rintro j ⟨y, hy, hyj⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (ht (hs hy))
  exact mem_iUnion₂.mpr ⟨z, hz, j.property, y, hyj, hyz⟩

/-- The chain component of a cover member is clopen and covered by countably many compacts. -/
theorem lindelof_of_para_connected [PreconnectedSpace X] : LindelofSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
    let U (v : V) := v.val
    have mem (x : X) : ∃ i, x ∈ U i := by
      obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
      exact ⟨⟨v, hv⟩, hx⟩
    obtain ⟨x⟩ := h
    obtain ⟨i, hi⟩ := mem x
    let S := ⋃ n, {j | StarChain U n i j}
    have hs : S.Countable := countable_iUnion fun n ↦ countable_starChain hn n i
    let C := ⋃ j ∈ S, U j
    have hco : IsOpen C := isOpen_biUnion fun j _ ↦ ho _ j.property
    have hcl : IsClosed C := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      obtain ⟨j, hj⟩ := mem y
      refine mem_of_superset ((ho _ j.property).mem_nhds hj) ?_
      intro z hz hzc
      obtain ⟨k, hks, hkz⟩ := mem_iUnion₂.mp hzc
      obtain ⟨n, hn⟩ := mem_iUnion.mp hks
      exact hy (mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨n+1, k, hn, z, hkz, hz⟩, hj⟩)
    have he := (show IsClopen C from ⟨hcl, hco⟩).eq_univ
      ⟨x, mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨0, rfl⟩, hi⟩⟩
    choose K hK hsub using fun j : V ↦ hk _ j.property
    have := hs.to_subtype
    have eq : ⋃ j : S, K j.val = univ := eq_univ_of_forall fun y ↦ by
      obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ y : y ∈ C)
      exact mem_iUnion.mpr ⟨⟨j, hj⟩, hsub j hy⟩
    exact ⟨eq ▸ isLindelof_iUnion_isCompact (fun j : S ↦ hK j.val)⟩

/-- In a regular space each cover member above has compact closure. -/
theorem strong_of_para_regular [RegularSpace X] : StronglyParacompactSpace X := by
  obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
  have : ParacompactSpace X := paracompactSpace_of_starCountable_compactClosure
    (U := fun v : V ↦ v.val) (fun v ↦ ho _ v.property) (fun v ↦ by
      obtain ⟨_, hK, hs⟩ := hk _ v.property
      exact hK.closure_of_subset hs) (by simpa only [sUnion_eq_iUnion] using hc) hn
  exact strong_of_paracompact

end CompactHausdorff

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiUltra
section _Consolidated_011

/-!
# Local π-bases and disjoint open refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Apply the countable tightness bound on π-character to the Kolmogorov quotient. -/
theorem pi_of_compact_r1 [R1Space X] [CompactSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  have : CountablyTightSpace (SeparationQuotient X) := by
    constructor
    intro A q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨S, hs, hc, hx⟩ := CountablyTightSpace.out (mk ⁻¹' A) x
      (by rw [← preimage_mk_closure]; exact hq)
    exact ⟨mk '' S, image_subset_iff.mpr hs, hc.image _,
      image_closure_subset_closure_image continuous_mk (mem_image_of_mem _ hx)⟩
  constructor
  intro x
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ :=
    Sapirovskii.exists_countable_isLocalPiBase_of_countablyTightSpace (mk x)
  refine ⟨Set.preimage mk '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(ho V hv).1.preimage continuous_mk, (ho V hv).2.preimage surjective_mk⟩
  · intro U hu hx
    obtain ⟨V, hv, hs⟩ := hr _ (isOpenMap_mk _ hu) (mem_image_of_mem _ hx)
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hs).trans (preimage_image_mk_open hu).subset⟩

/-- In paracompact scattered Hausdorff spaces disjoint closed sets have a clopen separator. -/
theorem ultra_of_scattered [T2Space X] [ParacompactSpace X] [ScatteredSpace X] :
    UltranormalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨U, hu, hs, he⟩ :=
    exists_isClopen_separator_of_normalSpace_of_paracompactSpace_of_scatteredSpace ha hb hd
  exact ⟨U, hu, hs, disjoint_left.mp he.symm⟩

/-- A locally finite clopen cover partitions the space into open sets of equal membership. -/
theorem ultraparacompact_of_ultranormal [ParacompactSpace X] [UltranormalSpace X] :
    UltraparacompactSpace X := by
  have : NormalSpace X := normal_of_ultranormal
  constructor
  intro U ho hc
  obtain ⟨ι, V, hv, hcov, hl, hs⟩ := ParacompactSpace.locallyFinite_refinement U
    (fun u ↦ u.val) (fun u ↦ ho _ u.property) (by simpa only [sUnion_eq_iUnion] using hc)
  obtain ⟨C, he, hclosed, hsub⟩ := exists_iUnion_eq_closed_subset hv hl.point_finite hcov
  choose W hw ha hb using fun i ↦ UltranormalSpace.out _ _ (hclosed i)
    (hv i).isClosed_compl (disjoint_compl_right.mono_left (hsub i))
  have hwv (i : ι) : W i ⊆ V i := by simpa using compl_subset_compl.mp (hb i)
  have hlf := hl.subset hwv
  let A (x : X) := {i | x ∈ W i}
  let D (x : X) := {y | A y = A x}
  refine ⟨fun _ ↦ range D, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    let J := {i | x ∉ W i}
    have hcl : IsClosed (⋃ i : J, W i) :=
      (hlf.comp_injective (Subtype.val_injective (p := fun i ↦ x ∉ W i))).isClosed_iUnion
        fun i ↦ (hw i).1
    have eq : D x = (⋂ i ∈ A x, W i) \ ⋃ i : J, W i := by
      ext z
      constructor
      · intro h
        change A z = A x at h
        refine ⟨mem_iInter₂.mpr fun i hi ↦ (show i ∈ A z by rwa [h]), ?_⟩
        intro hz
        obtain ⟨i, hi⟩ := mem_iUnion.mp hz
        exact i.property (show i.val ∈ A x by rw [← h]; exact hi)
      · rintro ⟨hp, hn⟩
        apply Set.ext
        intro i
        exact ⟨fun hi ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨⟨i, h⟩, hi⟩),
          fun h ↦ mem_iInter₂.mp hp i h⟩
    rw [eq]
    exact ((hlf.point_finite x).isOpen_biInter fun i _ ↦ (hw i).2).sdiff hcl
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨D x, mem_range_self x, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, C i)
    obtain ⟨u, hu⟩ := hs i
    exact ⟨u, u.property, fun y (hy : A y = A x) ↦ hu (hwv i (show i ∈ A y by
      rw [hy]; exact ha i hi))⟩
  · rintro x _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨z, rfl⟩, hxz⟩
    exact Set.ext fun w ↦ (show A w = A y ↔ A w = A z by
      rw [← show A x = A y from hxy, ← show A x = A z from hxz])

private theorem ultra_metric {Y : Type*} [MetricSpace Y] [h : UltraparacompactSpace Y] :
    UltrametrizableSpace Y := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have step (n : ℕ) : ∃ B : Y → Set Y, (∀ x, IsOpen (B x)) ∧ (∀ x, x ∈ B x) ∧
      (∀ x y, y ∈ B x → B y = B x) ∧ ∀ x y, y ∈ B x → dist y x < r n := by
    let U := range fun x : Y ↦ Metric.ball x (r n / 2)
    have hr : 0 < r n / 2 := by unfold r; positivity
    have ho : ∀ s ∈ U, IsOpen s := by rintro _ ⟨x, rfl⟩; exact Metric.isOpen_ball
    have hc : ⋃₀ U = univ := eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, Metric.mem_ball_self hr⟩
    obtain ⟨V, hv, hd⟩ := h.refineCover U ho hc
    choose B hb hx using fun x : Y ↦ mem_sUnion.mp
      (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
    refine ⟨B, fun x ↦ (hv 0).isOpen _ (hb x), hx,
      fun x y hy ↦ hd y ⟨hb y, hx y⟩ ⟨hb x, hy⟩, ?_⟩
    intro x y hy
    obtain ⟨_, ⟨z, rfl⟩, hs⟩ := (hv 0).refines _ (hb x)
    have ht := dist_triangle_right y x z
    linarith [Metric.mem_ball.mp (hs hy), Metric.mem_ball.mp (hs (hx x))]
  choose B ho hx he hs using step
  let f (x : Y) (n : ℕ) := (WithTopology.equiv (Set Y) ⊥).symm (B n x)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_const_nhds.congr'
    filter_upwards [(ho n x).mem_nhds (hx n x)] with y hy
    exact congrArg _ (he n x y hy).symm
  have hi : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (tendsto_iff_comap.mp hf.continuousAt) ?_
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    have hop := (isOpen_discrete ({f x n} : Set _)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ WithTopology (Set Y) ⊥) n)
    refine mem_comap.mpr ⟨_, hop.mem_nhds (show f x n = f x n from rfl), ?_⟩
    intro y hy
    have eq := (WithTopology.equiv (Set Y) ⊥).symm.injective (show f y n = f x n from hy)
    exact hsub (Metric.mem_ball.mpr ((hs n x y (eq ▸ hx n y)).trans hn))
  have : UltrametrizableSpace (ℕ → WithTopology (Set Y) ⊥) := ultrametrizable_nat_power
  exact UltrametrizableSpace.of_embedding hi.isEmbedding

/-- Disjoint refinements of small balls encode points by sequences of partition cells. -/
theorem ultrametrizable_of_ultraparacompact [MetrizableSpace X] [UltraparacompactSpace X] :
    UltrametrizableSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact ultra_metric

end TopologyByExample

end

end _Consolidated_011
