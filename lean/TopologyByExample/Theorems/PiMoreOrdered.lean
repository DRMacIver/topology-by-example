/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiOrdered
import all TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.CompleteProperties
import all TopologyByExample.Theorems.PolishSpacesOrderDim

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
