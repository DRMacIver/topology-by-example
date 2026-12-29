/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Resolved.DiamondRefinements
import TopologyByExample.Theorems.Sapirovskii.Mapping
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import all TopologyByExample.OpenProblems.Resolved.RemoteCH
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Avoiding countable nowhere dense sets at infinity

Use open sets on which a given unbounded function is large. If their compact closures map
onto large cubes, separate coordinates asymptotically. Otherwise Šapirovskiĭ's theorem gives
small local π-bases. Close these under countably many choices to obtain families of open sets
that can always be refined away from a countable nowhere dense set. Diamond supplies
simultaneous refinements along the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.OmegaFar

open Sapirovskii CardinalFunctions.SuccessorStages OrdinalCombinatorics

private abbrev J := Stage (𝔠 : Cardinal.{0})

section Refinements

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]

private theorem shrink {W : Set K} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set K, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  exact ⟨interior V, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hv⟩,
    (closure_minimal interior_subset hc).trans hs⟩

private def Big (O : Set K) : Prop :=
  ∃ U : Set K, IsOpen U ∧ closure U ⊆ O ∧
    ∃ f : closure U → J → I, Continuous f ∧ Surjective f

private structure Patch (O : Set K) where
  carrier : Set K
  op : IsOpen carrier
  ne : carrier.Nonempty
  sub : closure carrier ⊆ O

variable {O : Set K}

private theorem small (hb : ¬Big O) (W : Set K) :
    ∃ A : Set (Patch O), #A ≤ 𝔠 ∧ (IsOpen W → W.Nonempty → W ⊆ O →
      ∃ x ∈ W, ∀ Z : Set K, IsOpen Z → x ∈ Z →
        ∃ a ∈ A, closure a.carrier ⊆ W ∩ Z) := by
  by_cases h : IsOpen W ∧ W.Nonempty ∧ W ⊆ O
  swap
  · exact ⟨∅, by simp, fun ho hn hs ↦ (h ⟨ho, hn, hs⟩).elim⟩
  obtain ⟨U, ho, hn, hu⟩ := shrink h.1 h.2.1
  let C := closure U
  have : CompactSpace C := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : Nonempty C := hn.closure.to_subtype
  have hx : ∃ x : C, topPiCharacterAt C x < #J := by
    by_contra! h'
    exact hb ⟨U, ho, hu.trans h.2.2, exists_continuous_surjective_cube_of_le_topPiCharacterAt
      (isRegularIndex_stage aleph0_le_continuum) h'⟩
  obtain ⟨x, hx⟩ := hx
  obtain ⟨B, hb, hc⟩ := exists_isLocalPiBase_mk_eq x
  have hB : #B ≤ 𝔠 := by
    rw [hc]
    rwa [J, cardinal_stage, Order.lt_succ_iff] at hx
  have aux (b : B) : ∃ a : Patch O, closure a.carrier ⊆ Subtype.val '' b.val := by
    obtain ⟨hop, y, hy⟩ := hb.1 _ b.property
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hop
    have hyV : y.val ∈ V := by rwa [← he] at hy
    obtain ⟨A, ha, hne, hsub⟩ := shrink (hv.inter ho)
      (mem_closure_iff.mp y.property V hv hyV)
    refine ⟨⟨A, ha, hne, hsub.trans (inter_subset_right.trans
      (subset_closure.trans (hu.trans h.2.2)))⟩, ?_⟩
    intro z hz
    exact ⟨⟨z, subset_closure (hsub hz).2⟩, he ▸ (hsub hz).1, rfl⟩
  choose a ha using aux
  refine ⟨range a, mk_range_le.trans hB, fun _ _ _ ↦ ⟨x.val, hu x.property, ?_⟩⟩
  intro Z hz hxz
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hz.preimage continuous_subtypeVal) hxz
  refine ⟨_, mem_range_self (f := a) ⟨V, hv⟩, (ha _).trans ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨hu y.property, hs hy⟩

private theorem refinements (ho : IsOpen O) (hne : O.Nonempty) (hb : ¬Big O) :
    ∃ F : Set (Patch O), F.Nonempty ∧ #F ≤ 𝔠 ∧
      ∀ D : Set K, D.Countable → IsNowhereDense D → ∀ v ∈ F,
        ∃ w ∈ F, w.carrier ⊆ v.carrier ∧ Disjoint (closure w.carrier) (closure D) := by
  classical
  obtain ⟨V, hv, hn, hs⟩ := shrink ho hne
  let v₀ : Patch O := ⟨V, hv, hn, hs⟩
  choose S hS hs' using small hb
  let T (s : ℕ → Patch O) := S (s 0).carrier ∪
    S ((s 0).carrier \ closure (⋃ n, (s (n + 1)).carrier))
  have ht (s : ℕ → Patch O) : #(T s) ≤ 𝔠 :=
    (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum (hS _) (hS _))
  obtain ⟨F, hf₀, hf, hcl⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 T ht v₀
  refine ⟨F, ⟨v₀, hf₀⟩, hf, ?_⟩
  intro D hd hnd v hv
  have hD : Dense (closure D)ᶜ := interior_eq_empty_iff_dense_compl.mp hnd
  obtain ⟨U, hu, hnu, hsub⟩ := shrink (v.op.inter isClosed_closure.isOpen_compl)
    (hD.inter_open_nonempty _ v.op v.ne)
  by_contra! hno
  let P (M : Set (Patch O)) := (∀ w ∈ M, w ∈ F ∧ closure w.carrier ⊆ v.carrier \ U) ∧
    M.PairwiseDisjoint (fun w ↦ closure w.carrier)
  obtain ⟨M, ⟨hM, hpair⟩, hmax⟩ := zorn_subset {M | P M} fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro w ⟨A, ha, hw⟩
      exact (hc ha).1 w hw
    rintro w ⟨A, ha, hw⟩ z ⟨B, hb, hz⟩ hne
    obtain ⟨C, hc', h₁, h₂⟩ := hchain.directedOn _ ha _ hb
    exact (hc hc').2 (h₁ hw) (h₂ hz) hne
  have hsingle (w : Patch O) (hw : w ∈ F) : S w.carrier ⊆ F :=
    fun _ h ↦ hcl (fun _ ↦ w) (fun _ ↦ hw) (Or.inl h)
  have hcount : M.Countable := by
    have hhit (w : M) : ∃ x ∈ D, x ∈ closure w.val.carrier := by
      obtain ⟨hw, hw'⟩ := hM w.val w.property
      obtain ⟨x, hx, hx'⟩ := hs' _ w.val.op w.val.ne (subset_closure.trans w.val.sub)
      obtain ⟨z, hz, hz'⟩ := hx' _ w.val.op hx
      have hf := hsingle _ hw hz
      have hn := hno z hf (subset_closure.trans (hz'.trans
        (inter_subset_left.trans (subset_closure.trans (hw'.trans sdiff_subset)))))
      obtain ⟨y, hy, hyD⟩ := not_disjoint_iff_nonempty_inter.mp hn
      obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hyD _ w.val.op (hz' hy).1
      exact ⟨a, ha', subset_closure ha⟩
    choose d hD hd' using hhit
    have hinj : Injective (fun w ↦ (⟨d w, hD w⟩ : D)) := by
      intro i j h
      by_contra hn
      exact disjoint_left.mp (hpair i.property j.property (fun he ↦ hn (Subtype.ext he)))
        (hd' i) ((show d i = d j from congrArg Subtype.val h).symm ▸ hd' j)
    have := hd.to_subtype
    exact countable_coe_iff.mp hinj.countable
  let L := ⋃ w ∈ M, w.carrier
  let W := v.carrier \ closure L
  have hW : S W ⊆ F := by
    rcases M.eq_empty_or_nonempty with h | h
    · simpa [W, L, h] using hsingle v hv
    obtain ⟨s, he⟩ := hcount.exists_eq_range h
    let t : ℕ → Patch O := fun n ↦ Nat.casesOn n v s
    have hT : ∀ n, t n ∈ F := by
      rintro (_ | n)
      · exact hv
      · exact (hM (s n) (he.symm ▸ mem_range_self n)).1
    have hL : L = ⋃ n, (t (n + 1)).carrier := by
      simp only [L, he, biUnion_range, t]
    rw [show W = v.carrier \ closure L from rfl, hL]
    exact fun _ h ↦ hcl t hT (Or.inr h)
  have hneW : W.Nonempty := by
    obtain ⟨x, hx⟩ := hnu
    refine ⟨x, (hsub (subset_closure hx)).1, fun hc ↦ ?_⟩
    obtain ⟨y, hy, hyL⟩ := mem_closure_iff.mp hc _ hu hx
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hyL
    exact ((hM _ hz).2 (subset_closure hyz)).2 hy
  have hop : IsOpen W := v.op.sdiff isClosed_closure
  obtain ⟨x, hx, h⟩ := hs' W hop hneW
    (sdiff_subset.trans (subset_closure.trans v.sub))
  have hux : x ∉ closure U := by
    intro hu'
    obtain ⟨a, ha, hsuba⟩ := h _ isClosed_closure.isOpen_compl (hsub hu').2
    exact hno _ (hW ha) (subset_closure.trans (hsuba.trans
      (inter_subset_left.trans sdiff_subset))) (disjoint_left.mpr fun _ hy ↦ (hsuba hy).2)
  obtain ⟨w, hw, hw'⟩ := h _ isClosed_closure.isOpen_compl hux
  have hdis (a : Patch O) (ha : a ∈ M) : Disjoint (closure w.carrier) (closure a.carrier) :=
    disjoint_left.mpr fun _ hy hz ↦ (hw' hy).1.2
      (closure_mono (subset_iUnion₂_of_subset a ha Subset.rfl) hz)
  have hins : P (insert w M) := by
    constructor
    · rintro a (rfl | ha)
      · exact ⟨hW hw, fun _ hy ↦ ⟨(hw' hy).1.1, fun h ↦ (hw' hy).2 (subset_closure h)⟩⟩
      exact hM _ ha
    rintro a (rfl | ha) b (rfl | hb) hne
    · exact (hne rfl).elim
    · exact hdis _ hb
    · exact (hdis _ ha).symm
    · exact hpair ha hb hne
  have hmem : w ∈ M := hmax hins (subset_insert _ _) (mem_insert _ _)
  obtain ⟨x, hx⟩ := w.ne
  exact disjoint_left.mp (hdis _ hmem) (subset_closure hx) (subset_closure hx)

end Refinements

variable {X : Type} [TopologicalSpace X] [T35Space X]

private abbrev Demand (X : Type) [TopologicalSpace X] :=
  {D : Set X // D.Countable ∧ IsNowhereDense D}

private def Far (X : Type) [TopologicalSpace X] : Prop :=
  ∃ p : StoneCech X, p ∉ range stoneCechUnit ∧
    ∀ D : Demand X, p ∉ closure (stoneCechUnit '' D.val)

private theorem achieve (g : C(X, ℝ)) (W : ℕ → Set (StoneCech X)) (ho : ∀ n, IsOpen (W n))
    (hg : ∀ n x, stoneCechUnit x ∈ W n ↔ (n : ℝ) < g x)
    (T : Demand X → ℕ → Set (StoneCech X)) (hop : ∀ D n, IsOpen (T D n))
    (hsub : ∀ D n, closure (T D n) ⊆ W n \ closure (stoneCechUnit '' D.val))
    (hhit : ∀ S : Finset (Demand X), ∀ᶠ n in atTop, ∃ p ∈ W n, ∀ D ∈ S, p ∈ T D n) :
    Far X := by
  classical
  have aux (D : Demand X) (n : ℕ) : ∃ f : X → I, Continuous f ∧
      (∀ x, stoneCechUnit x ∈ T D n → f x = 0) ∧
      ∀ x, stoneCechUnit x ∉ W n ∨ x ∈ D.val → f x = 1 := by
    have hd : Disjoint (closure (T D n)) ((W n)ᶜ ∪ closure (stoneCechUnit '' D.val)) :=
      disjoint_left.mpr fun _ h ↦ Or.rec (fun e ↦ e (hsub D n h).1) (hsub D n h).2
    obtain ⟨f, h0, h1, hr⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      ((ho n).isClosed_compl.union isClosed_closure) hd
    exact ⟨fun x ↦ ⟨f (stoneCechUnit x), hr _⟩,
      (f.continuous.comp continuous_stoneCechUnit).subtype_mk _,
      fun x hx ↦ Subtype.ext (h0 (subset_closure hx)),
      fun x hx ↦
        Subtype.ext (h1 (hx.imp_right fun e ↦ subset_closure (mem_image_of_mem _ e)))⟩
  choose f hf h0 h1 using aux
  have hl (D : Demand X) : LocallyFinite fun n ↦ mulSupport (f D n) := by
    intro y
    obtain ⟨k, hk⟩ := exists_nat_gt (g y)
    refine ⟨{z | g z < (k : ℝ)}, (isOpen_lt g.continuous continuous_const).mem_nhds hk,
      (finite_Iio k).subset ?_⟩
    rintro n ⟨x, hx, hx'⟩
    have hn : stoneCechUnit x ∈ W n := by_contra fun h ↦ hx (h1 _ _ _ (Or.inl h))
    exact Nat.cast_lt.mp (((hg n x).mp hn).trans hx')
  let F (D) : C(X, I) := ⟨fun x ↦ ∏ᶠ n, f D n x, continuous_finprod (hf D) (hl D)⟩
  have hgood (S : Finset (Demand X)) : RemoteCH.large g (⋂ i ∈ S, RemoteCH.low (F i)) := by
    intro k
    obtain ⟨n, ⟨p, hp, ht⟩, hnk⟩ := ((hhit S).and (eventually_ge_atTop k)).exists
    obtain ⟨_, ⟨hx, hx'⟩, x, rfl⟩ := denseRange_stoneCechUnit.inter_open_nonempty _
      ((ho n).inter (isOpen_biInter_finset fun i (_ : i ∈ S) ↦ hop i n))
      ⟨p, hp, mem_iInter₂.mpr ht⟩
    refine ⟨x, mem_iInter₂.mpr ?_, (Nat.cast_le.mpr hnk).trans_lt ((hg n x).mp hx)⟩
    intro i hi
    have he : F i x = 0 := finprod_eq_zero _ n (h0 i n x (mem_iInter₂.mp hx' i hi))
      ((hl i).point_finite _)
    change (F i x : ℝ) < 1 / 2
    rw [he]
    change (0 : ℝ) < 1 / 2
    norm_num
  obtain ⟨p, hp, hle⟩ := RemoteCH.limit_point g F hgood
  refine ⟨p, hp, fun D h ↦ ?_⟩
  have he : stoneCechExtend (F D).continuous p = 1 := by
    refine closure_minimal ?_ (isClosed_eq (continuous_stoneCechExtend (F D).continuous)
      continuous_const) h
    rintro _ ⟨x, hx, rfl⟩
    exact (stoneCechExtend_stoneCechUnit _ _).trans
      (finprod_eq_one_of_forall_eq_one fun n ↦ h1 D n x (Or.inr hx))
  specialize hle D
  rw [he] at hle
  exact (by norm_num : ¬(1 : ℝ) ≤ 1 / 2) hle

private theorem big_case (g : C(X, ℝ)) (W : ℕ → Set (StoneCech X)) (ho : ∀ n, IsOpen (W n))
    (hg : ∀ n x, stoneCechUnit x ∈ W n ↔ (n : ℝ) < g x) (hb : ∀ n, Big (W n)) :
    Far X := by
  classical
  have maps (n : ℕ) : ∃ U : Set (StoneCech X), IsOpen U ∧ closure U ⊆ W n ∧
      ∃ φ : C(StoneCech X, J → I), ∀ z, ∃ p ∈ closure U, φ p = z := by
    obtain ⟨U, hu, hs, f, hf, hsur⟩ := hb n
    obtain ⟨φ, hφ⟩ := ContinuousMap.exists_extension (isClosed_closure (s := U)
      |>.isClosedEmbedding_subtypeVal) ⟨f, hf⟩
    refine ⟨U, hu, hs, φ, fun z ↦ ?_⟩
    obtain ⟨u, rfl⟩ := hsur z
    exact ⟨u.val, u.property, congrArg (fun k : C(closure U, J → I) ↦ k u) hφ⟩
  choose U hu hs φ hφ using maps
  have pairs (D : Demand X) : ∃ i j : J, i ≠ j ∧
      ∀ n x, x ∈ D.val → φ n (stoneCechUnit x) i = φ n (stoneCechUnit x) j := by
    let F (i : J) (a : ℕ × D.val) := φ a.1 (stoneCechUnit a.2.val) i
    have h : ¬ Injective F := by
      intro h
      have hc := mk_le_of_injective h
      simp only [J, cardinal_stage, mk_arrow, lift_id, mk_prod, mk_nat, mk_unitInterval] at hc
      have hd := le_aleph0_iff_set_countable.mpr D.property.1
      exact (Order.lt_succ (𝔠 : Cardinal.{0})).not_ge (hc.trans
        ((power_le_power_left continuum_ne_zero
          ((mul_le_mul' le_rfl hd).trans_eq (mul_eq_self le_rfl))).trans_eq
            continuum_power_aleph0))
    obtain ⟨i, j, he, hne⟩ := not_injective_iff.mp h
    exact ⟨i, j, hne, fun n x hx ↦ congrFun he (n, ⟨x, hx⟩)⟩
  choose i j hne he using pairs
  let d (D : Demand X) (n : ℕ) (p : StoneCech X) := dist (φ n p (i D)) (φ n p (j D))
  have hd (D n) : Continuous (d D n) :=
    ((continuous_apply _).comp (φ n).continuous).dist ((continuous_apply _).comp (φ n).continuous)
  let A (D : Demand X) (n : ℕ) := {p | 1 / ((n : ℝ) + 1) < d D n p}
  have ha (D n) : IsOpen (A D n) := isOpen_lt continuous_const (hd D n)
  refine achieve g W ho hg (fun D n ↦ U n ∩ A D n)
    (fun D n ↦ (hu n).inter (ha D n)) ?_ ?_
  · intro D n p hp
    have h : 1 / ((n : ℝ) + 1) ≤ d D n p := closure_minimal
      (fun _ (h : _ ∈ U n ∩ A D n) ↦ h.2.le) (isClosed_le continuous_const (hd D n)) hp
    refine ⟨hs n (closure_mono inter_subset_left hp), fun hc ↦ ?_⟩
    have hz : d D n p = 0 := by
      refine closure_minimal ?_ (isClosed_eq (hd D n) continuous_const) hc
      rintro _ ⟨x, hx, rfl⟩
      change dist (φ n (stoneCechUnit x) (i D)) (φ n (stoneCechUnit x) (j D)) = 0
      rw [he D n x hx, dist_self]
    rw [hz] at h
    exact (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1)).not_ge h
  intro S
  let E := S.image i ∪ S.image j
  obtain ⟨e, he⟩ := Countable.exists_injective_nat E
  let f := Infinite.natEmbedding I
  let z (a : J) : I := if h : a ∈ E then f (e ⟨a, h⟩) else 0
  have hdist (D : Demand X) (hD : D ∈ S) : 0 < dist (z (i D)) (z (j D)) := by
    have hi : i D ∈ E := Finset.mem_union_left _ (Finset.mem_image_of_mem _ hD)
    have hj : j D ∈ E := Finset.mem_union_right _ (Finset.mem_image_of_mem _ hD)
    rw [dist_pos, show z (i D) = _ from dite_eq_left hi, show z (j D) = _ from dite_eq_left hj]
    exact fun h ↦ hne D (congrArg Subtype.val (he (f.injective h)))
  have hev : ∀ᶠ n : ℕ in atTop, ∀ D ∈ S, 1 / ((n : ℝ) + 1) < dist (z (i D)) (z (j D)) :=
    (eventually_all_finset S).mpr fun D hD ↦
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (hdist D hD))
  filter_upwards [hev] with n hn
  obtain ⟨p, hp, hzp⟩ := hφ n z
  have hA : p ∈ ⋂ D ∈ S, A D n := by
    refine mem_iInter₂.mpr fun D hD ↦ ?_
    simpa only [A, mem_ofPred_eq, d, hzp] using hn D hD
  obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp hp _
    (isOpen_biInter_finset fun D _ ↦ ha D n) hA
  exact ⟨q, hs n (subset_closure hq'), fun D hD ↦ ⟨hq', mem_iInter₂.mp hq D hD⟩⟩

private theorem small_case (h : DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    (g : C(X, ℝ)) (W : ℕ → Set (StoneCech X)) (ho : ∀ n, IsOpen (W n))
    (hg : ∀ n x, stoneCechUnit x ∈ W n ↔ (n : ℝ) < g x)
    (O : ℕ → Set (StoneCech X)) (hopen : ∀ n, IsOpen (O n)) (hne : ∀ n, (O n).Nonempty)
    (hsub : ∀ n, O n ⊆ W n) (hb : ∀ n, ¬Big (O n)) :
    Far X := by
  classical
  choose F hn hc href using fun n ↦ refinements (hopen n) (hne n) (hb n)
  let B := ∀ n, F n
  have : Nonempty B := ⟨fun n ↦ Classical.choice (hn n).to_subtype⟩
  have hB : #B ≤ 𝔠 := by
    let e (n) : F n ↪ (𝔠 : Cardinal.{0}).out :=
      Classical.choice ((hc n).trans_eq (mk_out _).symm)
    have hi : Injective (fun b : B ↦ fun n ↦ e n (b n)) :=
      fun _ _ he ↦ funext fun n ↦ (e n).injective (congrFun he n)
    apply (mk_le_of_injective hi).trans
    simp only [mk_arrow, lift_id, mk_nat, mk_out, continuum_power_aleph0, le_rfl]
  have hc' : #(ℕ → B) ≤ ℵ₁ := by
    have ch : (𝔠 : Cardinal.{0}) = ℵ₁ := by
      rw [← two_power_aleph0, h.2 _ le_rfl, succ_aleph0]
    simp only [mk_arrow, mk_nat, lift_id, ← ch]
    exact (power_le_power_right hB).trans_eq continuum_power_aleph0
  let H (b : B) := {z : ℕ × StoneCech X | z.2 ∈ (b z.1).val.carrier}
  obtain ⟨p, hp, hd⟩ := DiamondRefinements.build H h.1 hc'
  let E (D : Demand X) := {b : B | ∀ k, Disjoint (closure (b k).val.carrier)
      (closure (stoneCechUnit '' D.val))}
  have aux (D : Demand X) : ∃ a, ∀ n, p a n ∈ E D := by
    refine hd (fun _ ↦ E D) ?_
    intro n b
    choose w hw hs he using fun k ↦ href k (stoneCechUnit '' D.val) (D.property.1.image _)
      (isEmbedding_stoneCechUnit.isInducing.isNowhereDense_image D.property.2)
      (b k).val (b k).property
    exact ⟨fun k ↦ ⟨w k, hw k⟩, he, fun z hz ↦ hs z.1 hz⟩
  choose a ha using aux
  refine achieve g W ho hg (fun D n ↦ (p (a D) n n).val.carrier)
    (fun D n ↦ (p (a D) n n).val.op) ?_ ?_
  · intro D n x hx
    exact ⟨hsub n ((p (a D) n n).val.sub hx), disjoint_left.mp (ha D n n) hx⟩
  intro S
  obtain ⟨z, hz⟩ := CountableStages.bounded (S.countable_toSet.image a)
  have hev : ∀ᶠ n in atTop, ∀ D ∈ S, H (p z n) ⊆ H (p (a D) n) :=
    (eventually_all_finset S).mpr fun D hD ↦ hp _ _ (hz (mem_image_of_mem _ hD))
  filter_upwards [hev] with n hn'
  obtain ⟨x, hx⟩ := (p z n n).val.ne
  exact ⟨x, hsub n ((p z n n).val.sub (subset_closure hx)),
    fun D hD ↦ hn' D hD (show (n, x) ∈ H (p z n) from hx)⟩

/-- Under diamond and GCH, every nonpseudocompact Tychonoff space admits an ω-far point. -/
public theorem op1734 (h : DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    BetaNatAndUltrafilters.NonPseudocompactHasOmegaFarPoint := by
  intro X _ _ hn
  obtain ⟨g, hg⟩ := RemoteCH.unbounded hn
  choose W ho hw using fun n : ℕ ↦ isEmbedding_stoneCechUnit.isInducing.isOpen_iff.mp
    (isOpen_lt (continuous_const (y := (n : ℝ))) g.continuous)
  have hW (n x) : stoneCechUnit x ∈ W n ↔ (n : ℝ) < g x := by
    change x ∈ stoneCechUnit ⁻¹' W n ↔ _
    rw [hw n]
    rfl
  have far : Far X := by
    by_cases hbig : ∀ n, Big (W n)
    · exact big_case g W ho hW hbig
    obtain ⟨k, hk⟩ := not_forall.mp hbig
    refine small_case h g W ho hW (fun n ↦ W n ∩ W k) (fun n ↦ (ho n).inter (ho k))
      ?_ (fun _ ↦ inter_subset_left) ?_
    · intro n
      obtain ⟨x, -, hx⟩ := hg (max n k)
      rw [Nat.cast_max, max_lt_iff] at hx
      exact ⟨stoneCechUnit x, (hW n x).mpr hx.1, (hW k x).mpr hx.2⟩
    rintro n ⟨U, hu, hs, hf⟩
    exact hk ⟨U, hu, hs.trans inter_subset_right, hf⟩
  obtain ⟨p, hp, ha⟩ := far
  exact ⟨p, hp, fun D hc _ hd ↦ ha ⟨D, hc, hd⟩⟩

end TopologyByExample.OpenProblems.Resolved.OmegaFar
