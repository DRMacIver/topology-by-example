/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Joint

/-!
# Control, tables, and the guided hypothesis for the horizontal chain

Using `CaptureJoint.residual_iff`, `Plan.Iter.meet_generic`, and union
of agreeing discrete patterns, we show that ccc of the remaining
patterns at an earlier cut controls the product of the horizontal
quotient with the later patterns in every further universe. We also
prove that the two tables of orders belong to the model and package
everything into `CaptureMixed.Layout.Guided`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHorizontal

open TransitiveModel CapturePatterns CaptureIteration CaptureCuts CaptureJoint
open CaptureMixed CaptureMarks CaptureStages

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}}
variable {B E F T f i j k p q r s t u v x y z κ : ZFSet.{u}}
variable {G : Set ZFSet.{u}}

/-- `evenSet` is definable in any transitive model. -/
theorem definable_evenSet : Definable2 V (fun i E ↦ E = evenSet i) := by
  have h : Definable2 V (fun i E ↦ ∀ y ∈ V, y ∈ E ↔ ∃ α ∈ i, y = evenIdx α) := by
    zfdef [definable_evenIdx (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = evenSet (ρ 0)
  constructor
  · intro hiff; ext y
    by_cases hy : y ∈ V
    · rw [hiff y hy, mem_evenSet]
      exact exists_congr fun α ↦ and_congr_right fun _ ↦ eq_comm
    · exact ⟨fun h' ↦ (hy (TransitiveModel.trans (hρ 1) h')).elim,
        fun h' ↦ (hy (TransitiveModel.trans (evenSet_mem (hρ 0)) h')).elim⟩
  · intro he y _
    rw [he, mem_evenSet]
    exact exists_congr fun α ↦ and_congr_right fun _ ↦ eq_comm

/-- `oddSet` is definable in any transitive model. -/
theorem definable_oddSet : Definable2 V (fun i O ↦ O = oddSet i) := by
  have h : Definable2 V (fun i O ↦ ∀ y ∈ V, y ∈ O ↔ ∃ α ∈ i, y = oddIdx α) := by
    zfdef [definable_oddIdx (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = oddSet (ρ 0)
  constructor
  · intro hiff; ext y
    by_cases hy : y ∈ V
    · rw [hiff y hy, mem_oddSet]
      exact exists_congr fun α ↦ and_congr_right fun _ ↦ eq_comm
    · exact ⟨fun h' ↦ (hy (TransitiveModel.trans (hρ 1) h')).elim,
        fun h' ↦ (hy (TransitiveModel.trans (oddSet_mem (hρ 0)) h')).elim⟩
  · intro he y _
    rw [he, mem_oddSet]
    exact exists_congr fun α ↦ and_congr_right fun _ ↦ eq_comm

namespace ChainData

variable (d : ChainData M)

/-- Helper: `evenSet` commutes with `sdiff` on `i, j ∈ d.δ`. -/
theorem evenSet_sdiff_eq {i j : ZFSet.{u}} (hi : i ∈ d.δ) (hj : j ∈ d.δ) :
    evenSet (i \ j) = evenSet i \ evenSet j :=
  evenSet_sdiff (d.δ_ord.mem hi) (d.δ_ord.mem hj)

/-- Helper: `oddSet` commutes with `sdiff` on `i, j ∈ d.δ`. -/
theorem oddSet_sdiff_eq {i j : ZFSet.{u}} (hi : i ∈ d.δ) (hj : j ∈ d.δ) :
    oddSet (i \ j) = oddSet i \ oddSet j :=
  oddSet_sdiff (d.δ_ord.mem hi) (d.δ_ord.mem hj)

/-- Helper: `usedSet i \ usedSet j = evenSet (i \ j) ∪ oddSet (i \ j)`. -/
theorem usedSet_sdiff_eq {i j : ZFSet.{u}} (hi : i ∈ d.δ) (hj : j ∈ d.δ) :
    usedSet i \ usedSet j = evenSet (i \ j) ∪ oddSet (i \ j) := by
  rw [d.evenSet_sdiff_eq hi hj, d.oddSet_sdiff_eq hi hj]
  ext x
  simp only [usedSet, ZFSet.mem_sdiff, ZFSet.mem_union]
  constructor
  · rintro ⟨he | ho, hn⟩
    · exact .inl ⟨he, fun h ↦ hn (.inl h)⟩
    · exact .inr ⟨ho, fun h ↦ hn (.inr h)⟩
  · rintro (⟨he, hn⟩ | ⟨ho, hn⟩)
    · exact ⟨.inl he, fun h ↦ h.elim hn fun h' ↦
        evenSet_disjoint_oddSet d.κ_limit.1 x (evenSet_mono (d.sub_κ hi) he)
          (oddSet_mono (d.sub_κ hj) h')⟩
    · exact ⟨.inr ho, fun h ↦ h.elim (fun h' ↦
        evenSet_disjoint_oddSet d.κ_limit.1 x (evenSet_mono (d.sub_κ hj) h')
          (oddSet_mono (d.sub_κ hi) ho)) hn⟩

/-- Helper: `tailSet d.κ j = (usedSet i \ usedSet j) ∪ tailSet d.κ i` when `j ⊆ i`. -/
theorem tailSet_split {i j : ZFSet.{u}} (hi : i ∈ d.δ) (hs : j ⊆ i) :
    tailSet d.κ j = (usedSet i \ usedSet j) ∪ tailSet d.κ i := by
  ext x
  simp only [tailSet, ZFSet.mem_union, ZFSet.mem_sdiff]
  constructor
  · rintro ⟨hxκ, hnj⟩
    by_cases hxi : x ∈ usedSet i
    · exact .inl ⟨hxi, hnj⟩
    · exact .inr ⟨hxκ, hxi⟩
  · rintro (⟨hxi, hnj⟩ | ⟨hxκ, hni⟩)
    · exact ⟨usedSet_sub d.κ_limit (d.sub_κ hi) hxi, hnj⟩
    · exact ⟨hxκ, fun hxj ↦ hni (usedSet_mono hs hxj)⟩

/-- Helper: `usedSet i \ usedSet j` and `tailSet d.κ i` are disjoint. -/
theorem usedSet_sdiff_disjoint_tailSet {i j : ZFSet.{u}} :
    ∀ x ∈ usedSet i \ usedSet j, x ∉ tailSet d.κ i :=
  fun _ hx ht ↦ (ZFSet.mem_sdiff.mp ht).2 (ZFSet.mem_sdiff.mp hx).1

/-- Membership in the horizontal quotient splits into the two prefix generics. -/
theorem mem_quotient_iff {j i p q : ZFSet.{u}} (hj : j ∈ d.δ) (hi : i ∈ d.δ) (hs : j ⊆ i)
    (hg : IsGeneric (d.horPoset hj) G)
    {I J : Set ZFSet.{u}}
    (hsplit : ∀ a ∈ (d.realIter hj).poset.P, ∀ b ∈ (d.discPoset hj).P,
      CaptureJoint.pack a b ∈ G ↔ a ∈ I ∧ b ∈ J)
    (hp : p ∈ (d.realIter hi).poset.P) (hq : q ∈ (d.discPoset hi).P) :
    CaptureJoint.pack p q ∈ (quotient (d.hor_cut hj hi hs) hg).P ↔
      restrict p j ∈ I ∧ restrict q (oddSet j) ∈ J := by
  have hM := TransitiveModel.trans d.δ_mem hj
  have hpv := (d.realIter hi).mem_iff.mp hp
  have hqp := (System.mem_poset.mp hq).1
  have hrp : restrict p j ∈ (d.realIter hj).poset.P :=
    (d.realIter hj).mem_iff.mpr (hpv.cut hM)
  have hrq : restrict q (oddSet j) ∈ (d.discPoset hj).P :=
    System.restriction (oddSet_mem hM) hq
  have hle : (d.horPoset hi).Le (CaptureJoint.pack p q)
      (CaptureJoint.pack (restrict p j) (restrict q (oddSet j))) :=
    product_le.mpr ⟨(d.realIter hi).le_cut (d.realIter hj) hs hpv,
      discrete_le (oddSet_mem hM) (oddSet_mono hs) hq⟩
  have hred : Reduces (d.horPoset hj) (d.horPoset hi)
      (CaptureJoint.pack (restrict p j) (restrict q (oddSet j))) (CaptureJoint.pack p q) :=
    reductions
      (fun _ _ hl ↦ (d.realIter hi).restriction_compat (d.realIter hj) hs hpv hl)
      (fun _ hq' hl ↦ System.restriction_compat (oddSet_mono hs) hq hq' hl)
  exact (residual_iff (d.hor_cut hj hi hs) hg (mem_product.mpr ⟨hrp, hrq⟩) hle hred).trans
    (hsplit _ hrp _ hrq)

private theorem definable_restrict_eq_const {W : Set ZFSet.{u}} [TransitiveModel W]
    {A : ZFSet.{u}} (hA : A ∈ W) :
    Definable2 W (fun s t ↦ t = restrict s A) := by
  have hr : Definable2 W (fun s t ↦ ∀ z ∈ W, z ∈ t ↔ z ∈ s ∧
      ∃ x ∈ A, ∃ y ∈ W, z = ZFSet.pair x y) := by zfdef
  refine hr.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = restrict (ρ 0) A
  constructor
  · intro heq; ext z
    by_cases hz : z ∈ W
    · rw [heq z hz, mem_restrict]
      exact and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨And.right, fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩⟩
    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
        fun h ↦ (hz (TransitiveModel.trans (restrict_mem (hρ 0) hA) h)).elim⟩
  · intro heq z hz; rw [heq, mem_restrict]
    exact and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ ⟨fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩, And.right⟩

/-- Compatibility reflection from the horizontal quotient to `S` on `usedSet i \ usedSet j`,
valid in any further universe `W` containing `M[G]`. -/
theorem quotient_reflects_lift {j i : ZFSet.{u}} (hj : j ∈ d.δ) (hi : i ∈ d.δ) (hs : j ⊆ i)
    (hg : IsGeneric (d.horPoset hj) G)
    (hw : (M.extend _ hg).carrier ⊆ W) :
    ReflectsCompat (later (quotient (d.hor_cut hj hi hs) hg) hw)
      ((d.S.poset (sdiff_mem (usedSet_mem (TransitiveModel.trans d.δ_mem hi))
        (usedSet_mem (TransitiveModel.trans d.δ_mem hj)))).lift
        ((subset_genericExtension _ hg.one_mem).trans hw))
      (fun x y ↦ ∃ p ∈ (d.realIter hi).poset.P, ∃ q ∈ (d.discPoset hi).P,
        x = CaptureJoint.pack p q ∧
        y = Bij.relabel (evenBijGraph d.κ)
              (restrict (CaptureIteration.guide p d.C.indices) (i \ j)) ∪
            restrict q (oddSet (i \ j))) := by
  have hjM := TransitiveModel.trans d.δ_mem hj
  have hiM := TransitiveModel.trans d.δ_mem hi
  have hMW : M.carrier ⊆ W := (subset_genericExtension _ hg.one_mem).trans hw
  have hdiff_ev := sdiff_mem hiM hjM
  have hdiff_od := oddSet_mem hdiff_ev
  have he := evenBij d.κ_mem d.κ_limit.1
  have he_W : Bij W d.κ (evenSet d.κ) (evenBijGraph d.κ) :=
    ⟨hMW he.mem, he.inj, he.onto⟩
  obtain ⟨I, J, hI, hJ, -, -, hsplit⟩ := CaptureJoint.split_generic hg
  have hdisj : ∀ x ∈ evenSet (i \ j), x ∉ oddSet (i \ j) := fun x hx hy ↦ by
    obtain ⟨α, hα, rfl⟩ := mem_evenSet.mp hx
    obtain ⟨β, hβ, he'⟩ := mem_oddSet.mp hy
    exact evenIdx_ne_oddIdx ((d.δ_ord.mem hi).mem (ZFSet.mem_sdiff.mp hα).1)
      ((d.δ_ord.mem hi).mem (ZFSet.mem_sdiff.mp hβ).1) he'.symm
  refine ⟨?_, ?_, ?_⟩
  · have hP := hMW (d.realIter hi).poset.P_mem
    have hQ := hMW (d.discPoset hi).P_mem
    have hI' := hMW d.C.indices_mem
    have hd_ev := hMW hdiff_ev
    have hd_od := hMW hdiff_od
    have hdef_rel := he_W.definable_relabel
    have hdef_res_ev : Definable2 W (fun s t ↦ t = restrict s (i \ j)) :=
      definable_restrict_eq_const hd_ev
    have hdef_res_od : Definable2 W (fun s t ↦ t = restrict s (oddSet (i \ j))) :=
      definable_restrict_eq_const hd_od
    have hdef_R : Definable2 W (fun x y ↦ ∃ p ∈ (d.realIter hi).poset.P,
        ∃ q ∈ (d.discPoset hi).P, x = CaptureJoint.pack p q ∧
        ∃ g ∈ W, g = CaptureIteration.guide p d.C.indices ∧
        ∃ g' ∈ W, g' = restrict g (i \ j) ∧
        ∃ r₁ ∈ W, r₁ = Bij.relabel (evenBijGraph d.κ) g' ∧
        ∃ r₂ ∈ W, r₂ = restrict q (oddSet (i \ j)) ∧
        y = r₁ ∪ r₂) := by
      have hguide : Definable2 W (fun g p ↦ g = CaptureIteration.guide p d.C.indices) :=
        guideOn_def hI'
      zfdef [pack_def (V := W), pack_internal (V := W), hguide,
        hdef_res_ev, hdef_res_od, hdef_rel, union_def (V := W), union_internal (V := W)]
    refine hdef_R.of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨p, hp, q, hq, hx, _, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, hy⟩
      exact ⟨p, hp, q, hq, hx, hy⟩
    · rintro ⟨p, hp, q, hq, hx, hy⟩
      have hpm : p ∈ W := TransitiveModel.trans hP hp
      have hqm : q ∈ W := TransitiveModel.trans hQ hq
      have hg : CaptureIteration.guide p d.C.indices ∈ W := guideOn_mem hI' hpm
      have hg' : restrict (CaptureIteration.guide p d.C.indices) (i \ j) ∈ W :=
        restrict_mem hg hd_ev
      exact ⟨p, hp, q, hq, hx, _, hg, rfl, _, hg', rfl,
        _, he_W.relabel_mem hg', rfl, _, restrict_mem hqm hd_od, rfl, hy⟩
  · intro x hx
    have hxH : x ∈ (d.horPoset hi).P := ((mem_quotient _ hg).mp hx).1
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hxH
    have hpv := (d.realIter hi).mem_iff.mp hp
    have hge : Bij.relabel (evenBijGraph d.κ)
        (restrict (CaptureIteration.guide p d.C.indices) (i \ j)) ∈
        (d.S.poset (evenSet_mem hdiff_ev)).P := by
      have hgp := d.guide_mem_even hi hpv
      have hres := System.restriction (evenSet_mem hdiff_ev) hgp
      have heq : Bij.relabel (evenBijGraph d.κ)
          (restrict (CaptureIteration.guide p d.C.indices) (i \ j)) =
          restrict (Bij.relabel (evenBijGraph d.κ) (CaptureIteration.guide p d.C.indices))
            (evenSet (i \ j)) := by
        ext z
        rw [he.mem_relabel, mem_restrict]
        constructor
        · rintro ⟨α, y, v, hαy, hαv, rfl⟩
          obtain ⟨hαv', α', hα', v', he_p⟩ := mem_restrict.mp hαv
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he_p
          refine ⟨he.pair_mem_relabel.mpr ⟨α, hαy, hαv'⟩, y, ?_, v, rfl⟩
          exact mem_evenSet.mpr ⟨α, hα', (Filling.pair_mem_pairSep.mp hαy).2.2.symm⟩
        · rintro ⟨hz, y, hy, v, rfl⟩
          obtain ⟨α, hαy, hαv⟩ := he.pair_mem_relabel.mp hz
          obtain ⟨α', hα', he_ev⟩ := mem_evenSet.mp hy
          have hακ : α ∈ d.κ := (ZFSet.pair_mem_prod.mp (he.inj.1.1 hαy)).1
          have hα'κ : α' ∈ d.κ := d.sub_κ hi (ZFSet.mem_sdiff.mp hα').1
          have hαeq : α = α' := evenIdx_inj (d.κ_limit.1.mem hακ) (d.κ_limit.1.mem hα'κ)
            ((Filling.pair_mem_pairSep.mp hαy).2.2.symm.trans he_ev.symm)
          exact ⟨α, y, v, hαy, pair_mem_restrict.mpr ⟨hαv, hαeq ▸ hα'⟩, rfl⟩
      rw [heq]; exact hres
    have hqd : restrict q (oddSet (i \ j)) ∈ (d.S.poset hdiff_od).P :=
      System.restriction hdiff_od hq
    have hu := d.usedSet_sdiff_eq hi hj
    exact ⟨_, System.join (sdiff_mem (usedSet_mem hiM) (usedSet_mem hjM)) hu hdisj hge hqd,
      p, hp, q, hq, rfl, rfl⟩
  · rintro _ _ _ _ hx₁ hx₂ ⟨p₁, hp₁, q₁, hq₁, rfl, rfl⟩ ⟨p₂, hp₂, q₂, hq₂, rfl, rfl⟩ hc
    obtain ⟨hp₁G, hq₁G⟩ := (d.mem_quotient_iff hj hi hs hg hsplit hp₁ hq₁).mp hx₁
    obtain ⟨hp₂G, hq₂G⟩ := (d.mem_quotient_iff hj hi hs hg hsplit hp₂ hq₂).mp hx₂
    have hp₁v := (d.realIter hi).mem_iff.mp hp₁
    have hp₂v := (d.realIter hi).mem_iff.mp hp₂
    -- Extract agreement on `evenSet (i \ j)` and `oddSet (i \ j)` from `hc`.
    have hU := sdiff_mem (usedSet_mem hiM) (usedSet_mem hjM)
    obtain ⟨w, hwS, hw₁, hw₂⟩ := hc
    have hfn := d.S.function (System.mem_poset.mp (show w ∈ (d.S.poset hU).P from hwS)).1
    have hagree_ev : Agree (restrict (CaptureIteration.guide p₁ d.C.indices) (i \ j))
        (restrict (CaptureIteration.guide p₂ d.C.indices) (i \ j)) := by
      intro α v₁ v₂ h₁ h₂
      have hα := (ZFSet.mem_sdiff.mp (pair_mem_restrict.mp h₁).2).1
      have hακ := d.sub_κ hi hα
      have hpair : ZFSet.pair α (evenIdx α) ∈ evenBijGraph d.κ :=
        Filling.pair_mem_pairSep.mpr ⟨hακ, mem_evenSet.mpr ⟨α, hακ, rfl⟩, rfl⟩
      have hm₁ : ZFSet.pair (evenIdx α) v₁ ∈ w :=
        (System.le_iff.mp (show (d.S.poset hU).Le w _ from hw₁)).2.2
          (ZFSet.mem_union.mpr (.inl (he.pair_mem_relabel.mpr ⟨α, hpair, h₁⟩)))
      have hm₂ : ZFSet.pair (evenIdx α) v₂ ∈ w :=
        (System.le_iff.mp (show (d.S.poset hU).Le w _ from hw₂)).2.2
          (ZFSet.mem_union.mpr (.inl (he.pair_mem_relabel.mpr ⟨α, hpair, h₂⟩)))
      exact hfn.2 (evenIdx α) v₁ v₂ hm₁ hm₂
    have hagree_od : Agree (restrict q₁ (oddSet (i \ j))) (restrict q₂ (oddSet (i \ j))) := by
      intro y v₁ v₂ h₁ h₂
      exact hfn.2 y v₁ v₂
        ((System.le_iff.mp (show (d.S.poset hU).Le w _ from hw₁)).2.2
          (ZFSet.mem_union.mpr (.inr h₁)))
        ((System.le_iff.mp (show (d.S.poset hU).Le w _ from hw₂)).2.2
          (ZFSet.mem_union.mpr (.inr h₂)))
    -- Amalgamate the real components via `meet_generic`.
    obtain ⟨p₃, hp₃₁, hp₃₂, hp₃G, -⟩ :=
      (d.realIter hi).meet_generic (d.realIter hj) hs hI hp₁v hp₂v hp₁G hp₂G hagree_ev
    -- Amalgamate the discrete components using a common prefix in `J`.
    obtain ⟨r, hrJ, hrq₁, hrq₂⟩ := hJ.directed hq₁G hq₂G
    have hrP := hJ.subset hrJ
    have hq_tail : restrict q₁ (oddSet (i \ j)) ∪ restrict q₂ (oddSet (i \ j)) ∈
        (d.S.poset hdiff_od).P := by
      have ha₁ := System.restriction hdiff_od hq₁
      have ha₂ := System.restriction hdiff_od hq₂
      refine System.mem_poset.mpr ⟨d.S.union (System.mem_poset.mp ha₁).1
        (System.mem_poset.mp ha₂).1 hagree_od, ?_⟩
      intro y hy
      obtain ⟨v, hv⟩ := mem_dom.mp hy
      exact (ZFSet.mem_union.mp hv).elim
        (fun h ↦ (System.mem_poset.mp ha₁).2 (mem_dom.mpr ⟨v, h⟩))
        (fun h ↦ (System.mem_poset.mp ha₂).2 (mem_dom.mpr ⟨v, h⟩))
    have hdisj_od : ∀ y ∈ oddSet j, y ∉ oddSet (i \ j) := by
      rw [d.oddSet_sdiff_eq hi hj]
      exact fun _ hy h' ↦ (ZFSet.mem_sdiff.mp h').2 hy
    have hunion_od : oddSet i = oddSet j ∪ oddSet (i \ j) := by
      rw [d.oddSet_sdiff_eq hi hj]
      ext y
      rw [ZFSet.mem_union, ZFSet.mem_sdiff]
      exact ⟨fun hy ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hy, hn⟩,
        fun h ↦ h.elim (fun hy ↦ oddSet_mono hs hy) And.left⟩
    let q₃ := r ∪ (restrict q₁ (oddSet (i \ j)) ∪ restrict q₂ (oddSet (i \ j)))
    have hq₃P : q₃ ∈ (d.discPoset hi).P :=
      System.join (oddSet_mem hiM) hunion_od hdisj_od hrP hq_tail
    have hq₃_res : restrict q₃ (oddSet j) = r := by
      ext z
      rw [mem_restrict]
      constructor
      · rintro ⟨hz, y, hy, v, rfl⟩
        rcases ZFSet.mem_union.mp hz with hzr | hzt
        · exact hzr
        · have hy' : y ∈ oddSet (i \ j) := (ZFSet.mem_union.mp hzt).elim
            (fun h ↦ (pair_mem_restrict.mp h).2)
            (fun h ↦ (pair_mem_restrict.mp h).2)
          exact (hdisj_od y hy hy').elim
      · intro hzr
        obtain ⟨y, v, rfl⟩ := (d.S.function (System.mem_poset.mp hrP).1).1 z hzr
        exact ⟨ZFSet.mem_union.mpr (.inl hzr), y,
          (System.mem_poset.mp hrP).2 (mem_dom.mpr ⟨v, hzr⟩), v, rfl⟩
    have hq₃_ext (q : ZFSet.{u}) (hq : q ∈ (d.discPoset hi).P)
        (hrq : (d.discPoset hj).Le r (restrict q (oddSet j)))
        (hsub_t : restrict q (oddSet (i \ j)) ⊆
          restrict q₁ (oddSet (i \ j)) ∪ restrict q₂ (oddSet (i \ j))) :
        (d.discPoset hi).Le q₃ q := by
      refine System.le_iff.mpr ⟨hq₃P, hq, fun z hz ↦ ?_⟩
      obtain ⟨y, v, rfl⟩ := (d.S.function (System.mem_poset.mp hq).1).1 z hz
      have hy := (System.mem_poset.mp hq).2 (mem_dom.mpr ⟨v, hz⟩)
      rcases ZFSet.mem_union.mp (hunion_od ▸ hy) with hyj | hyd
      · exact ZFSet.mem_union.mpr
          (.inl ((System.le_iff.mp hrq).2.2 (pair_mem_restrict.mpr ⟨hz, hyj⟩)))
      · exact ZFSet.mem_union.mpr (.inr (hsub_t (pair_mem_restrict.mpr ⟨hz, hyd⟩)))
    have hq₃₁ := hq₃_ext q₁ hq₁ hrq₁ (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    have hq₃₂ := hq₃_ext q₂ hq₂ hrq₂ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    have hx₃ := (d.mem_quotient_iff hj hi hs hg hsplit hp₃₁.mem_left hq₃P).mpr ⟨hp₃G, hq₃_res ▸ hrJ⟩
    exact ⟨CaptureJoint.pack p₃ q₃, hx₃,
      (quotient_le (d.hor_cut hj hi hs) hg).mpr ⟨hx₃, hx₁, product_le.mpr ⟨hp₃₁, hq₃₁⟩⟩,
      (quotient_le (d.hor_cut hj hi hs) hg).mpr ⟨hx₃, hx₂, product_le.mpr ⟨hp₃₂, hq₃₂⟩⟩⟩

/-- Control property (`Layout.Guided.controls`) for the horizontal chain. -/
theorem controls {j i : ZFSet.{u}} (hj : j ∈ d.δ) (hi : i ∈ d.δ) (hs : j ⊆ i)
    (hg : IsGeneric (d.horPoset hj) G)
    (W : Set ZFSet.{u}) [TransitiveModel W] (hw : (M.extend _ hg).carrier ⊆ W)
    (hc : HasCCC W (later (d.patPoset hj) ((subset_genericExtension _ hg.one_mem).trans hw))) :
    HasCCC W (prodPoset (later (quotient (d.hor_cut hj hi hs) hg) hw)
      (later (d.patPoset hi) ((subset_genericExtension _ hg.one_mem).trans hw))) := by
  have hjM := TransitiveModel.trans d.δ_mem hj
  have hiM := TransitiveModel.trans d.δ_mem hi
  have hMW : M.carrier ⊆ W := (subset_genericExtension _ hg.one_mem).trans hw
  -- Pull `hc` back from `patPoset hj` to `d.S.poset (tailSet d.κ j)`.
  have hS_j : HasCCC W ((d.S.poset (tailSet_mem d.κ_mem hjM)).lift hMW) := by
    have e := d.pat_orderMatch hj
    have hbijW : Bij W d.κ d.tokSet d.tok := ⟨hMW d.tok_bij.mem, d.tok_bij.inj, d.tok_bij.onto⟩
    have hr : ReflectsCompat ((d.S.poset (tailSet_mem d.κ_mem hjM)).lift hMW)
        ((d.patPoset hj).lift hMW) (fun s t ↦ t = Bij.relabel d.tok s) := by
      refine ⟨hbijW.definable_relabel, fun s hs ↦ ?_,
        fun s₁ s₂ t₁ t₂ hs₁ hs₂ ht₁ ht₂ hcc ↦ ?_⟩
      · obtain ⟨t, ⟨ht, he⟩, -⟩ := e.forward s hs
        exact ⟨t, ht, he⟩
      · obtain ⟨r, hr, h₁, h₂⟩ := hcc
        obtain ⟨u, ⟨hu, huR⟩, -⟩ := e.backward r hr
        have ht₁' : t₁ ∈ (d.patPoset hj).P := by
          obtain ⟨t, ⟨ht, he⟩, -⟩ := e.forward s₁ hs₁; rwa [ht₁, ← he]
        have ht₂' : t₂ ∈ (d.patPoset hj).P := by
          obtain ⟨t, ⟨ht, he⟩, -⟩ := e.forward s₂ hs₂; rwa [ht₂, ← he]
        exact ⟨u, hu, (e.order u hu s₁ hs₁ r hr t₁ ht₁' huR ht₁).mpr h₁,
          (e.order u hu s₂ hs₂ r hr t₂ ht₂' huR ht₂).mpr h₂⟩
    exact hr.ccc hc
  -- Join `usedSet i \ usedSet j` and `tailSet d.κ i` into `tailSet d.κ j`.
  have hjoin := reflect_join d.S hMW
    (sdiff_mem (usedSet_mem hiM) (usedSet_mem hjM))
    (tailSet_mem d.κ_mem hiM)
    (tailSet_mem d.κ_mem hjM)
    (d.tailSet_split hi hs)
    d.usedSet_sdiff_disjoint_tailSet
  have hprod_ccc := reflect_prod_both (d.quotient_reflects_lift hj hi hs hg hw)
    (relabel_reflects_lift d.tok_bij d.S (tailSet_mem d.κ_mem hiM)
      (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) hMW)
    (hjoin.ccc hS_j)
  exact hprod_ccc

/-- `E_table` belongs to `M`. -/
theorem E_table_mem : d.E_table ∈ M.carrier := by
  have he_def : Definable2 M.carrier (fun i r ↦ ∃ hi : i ∈ d.δ, r = record (d.horPoset hi)) := by
    have hδ := d.δ_mem
    have hκ := d.κ_mem
    have hB := d.S.mem
    have hI := d.C.indices_mem
    have hf := d.I.book
    have hodd_def := definable_oddSet (V := M.carrier)
    have hdisc_def : Definable2 M.carrier (fun i Q ↦
        ∃ hi : i ∈ d.δ, Q = (d.discPoset hi).P) := by
      have hpat := patterns_mem (wide := false) d.κ_mem d.S.mem
      have h : Definable2 M.carrier (fun i Q ↦ i ∈ d.δ ∧ ∃ O ∈ M.carrier, O = oddSet i ∧
          ∀ s ∈ M.carrier, s ∈ Q ↔ s ∈ patterns M.carrier d.κ d.B false ∧ dom s ⊆ O) := by
        zfdef [hodd_def]
      refine h.of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨hi, O, -, rfl, hiff⟩
        refine ⟨hi, ZFSet.ext fun s ↦ ?_⟩
        by_cases hs : s ∈ M.carrier
        · rw [hiff s hs, discPoset, System.mem_poset, d.S.mem_patterns]
        · exact ⟨fun h' ↦ (hs (TransitiveModel.trans (hρ 1) h')).elim,
            fun h' ↦ (hs (TransitiveModel.trans (d.discPoset hi).P_mem h')).elim⟩
      · rintro ⟨hi, heq⟩
        rw [heq]
        refine ⟨hi, oddSet (ρ 0), oddSet_mem (hρ 0), rfl, fun s _ ↦ ?_⟩
        rw [discPoset, System.mem_poset, d.S.mem_patterns]
    have hdisc_le_def : Definable2 M.carrier (fun i L ↦
        ∃ hi : i ∈ d.δ, L = (d.discPoset hi).le) := by
      have h : Definable2 M.carrier (fun i L ↦ ∃ Q ∈ M.carrier,
          (∃ hi : i ∈ d.δ, Q = (d.discPoset hi).P) ∧
          ∀ z ∈ M.carrier, z ∈ L ↔ ∃ s ∈ Q, ∃ t ∈ Q, z = ZFSet.pair s t ∧ t ⊆ s) := by
        zfdef [hdisc_def]
      refine h.of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨Q, -, ⟨hi, rfl⟩, hiff⟩
        refine ⟨hi, ZFSet.ext fun z ↦ ?_⟩
        by_cases hz : z ∈ M.carrier
        · rw [hiff z hz]
          exact ⟨fun ⟨s, hs, t, ht, he, hsub⟩ ↦ he ▸ System.le_iff.mpr ⟨hs, ht, hsub⟩,
            fun hz' ↦ by
              obtain ⟨s, hs, t, ht, rfl, hsub⟩ := ZFSet.mem_pairSep.mp hz'
              exact ⟨s, hs, t, ht, rfl, hsub⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 1) h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (d.discPoset hi).le_mem h')).elim⟩
      · rintro ⟨hi, heq⟩
        rw [heq]
        refine ⟨(d.discPoset hi).P, (d.discPoset hi).P_mem, ⟨hi, rfl⟩, fun z _ ↦ ?_⟩
        exact ⟨fun hz' ↦ by
            obtain ⟨s, hs, t, ht, rfl, hsub⟩ := ZFSet.mem_pairSep.mp hz'
            exact ⟨s, hs, t, ht, rfl, hsub⟩,
          fun ⟨s, hs, t, ht, he, hsub⟩ ↦ he ▸ System.le_iff.mpr ⟨hs, ht, hsub⟩⟩
    have h : Definable2 M.carrier (fun i r ↦
        ∃ P₁ ∈ M.carrier, P₁ = d.C.pool i ∧
        ∃ L₁ ∈ M.carrier, L₁ = d.C.rel d.f i ∧
        ∃ P₂ ∈ M.carrier, (∃ hi : i ∈ d.δ, P₂ = (d.discPoset hi).P) ∧
        ∃ L₂ ∈ M.carrier, (∃ hi : i ∈ d.δ, L₂ = (d.discPoset hi).le) ∧
        ∃ P ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ P ↔ ∃ p ∈ P₁, ∃ q ∈ P₂, z = CaptureJoint.pack p q) ∧
        ∃ L ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ L ↔ ∃ p₁ ∈ P₁, ∃ q₁ ∈ P₂, ∃ p₂ ∈ P₁, ∃ q₂ ∈ P₂,
          z = ZFSet.pair (CaptureJoint.pack p₁ q₁) (CaptureJoint.pack p₂ q₂) ∧
          ZFSet.pair p₁ p₂ ∈ L₁ ∧ ZFSet.pair q₁ q₂ ∈ L₂) ∧
        r = ZFSet.pair P (ZFSet.pair L ∅)) := by
      have hrel := d.C.rel_def
      have hpool := d.C.pool_def
      zfdef [hpool, hrel, hdisc_def, hdisc_le_def,
        pack_def (V := M.carrier), pack_internal (V := M.carrier)]
    refine h.of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨P₁, -, rfl, L₁, -, rfl, P₂, -, ⟨hi, rfl⟩, L₂, -, ⟨_, rfl⟩,
        P, hPm, hPiff, L, hLm, hLiff, hreq⟩
      have hPeq : P = (d.horPoset hi).P := ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ M.carrier
        · rw [hPiff z hz]
          exact ⟨fun ⟨p, hp, q, hq, he⟩ ↦ he ▸ mem_product.mpr ⟨hp, hq⟩,
            fun hz' ↦ by
              obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hz'
              exact ⟨p, hp, q, hq, rfl⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hPm h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (d.horPoset hi).P_mem h')).elim⟩
      have hLeq : L = (d.horPoset hi).le := ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ M.carrier
        · rw [hLiff z hz]
          constructor
          · rintro ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, hl₁, hl₂⟩
            exact product_le.mpr ⟨hl₁, hl₂⟩
          · intro hz'
            obtain ⟨x, hx, y, hy, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz'
            obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := mem_points.mp hx
            obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := mem_points.mp hy
            exact ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, below_iff.mp hb⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hLm h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (d.horPoset hi).le_mem h')).elim⟩
      refine ⟨hi, ?_⟩
      rw [hreq]
      change ZFSet.pair P (ZFSet.pair L ∅) =
        ZFSet.pair (d.horPoset hi).P (ZFSet.pair (d.horPoset hi).le (d.horPoset hi).one)
      rw [hPeq, hLeq, d.hor_top hi]
    · rintro ⟨hi, hreq⟩
      rw [hreq]
      refine ⟨(d.realIter hi).poset.P, (d.realIter hi).poset.P_mem, rfl,
        (d.realIter hi).poset.le, (d.realIter hi).poset.le_mem, rfl,
        (d.discPoset hi).P, (d.discPoset hi).P_mem, ⟨hi, rfl⟩,
        (d.discPoset hi).le, (d.discPoset hi).le_mem, ⟨hi, rfl⟩,
        (d.horPoset hi).P, (d.horPoset hi).P_mem, fun z _ ↦ mem_points,
        (d.horPoset hi).le, (d.horPoset hi).le_mem, fun z _ ↦ ?_, by
          unfold record triple; rw [d.hor_top hi]⟩
      constructor
      · intro hz'
        obtain ⟨x, hx, y, hy, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz'
        obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := mem_points.mp hx
        obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := mem_points.mp hy
        exact ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, below_iff.mp hb⟩
      · rintro ⟨p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, hl₁, hl₂⟩
        exact product_le.mpr ⟨hl₁, hl₂⟩
  obtain ⟨R, hR, hRiff⟩ := replacement_of_definable he_def d.δ_mem fun i hi ↦
    ⟨record (d.horPoset hi), ⟨record_mem (d.horPoset hi), hi, rfl⟩, fun _ ⟨_, _, hr⟩ ↦ hr⟩
  have heq : d.E_table = ZFSet.pairSep (fun i r ↦ ∃ hi : i ∈ d.δ, r = record (d.horPoset hi))
      d.δ R := by
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi, r, hr, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hz
      exact Filling.pair_mem_pairSep.mpr ⟨hi, (hRiff _).mpr
        ⟨record_mem (d.horPoset hi), i, hi, hi, rfl⟩, hi, rfl⟩
    · intro hz
      obtain ⟨i, hi, r, -, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hz
      exact Filling.pair_mem_pairSep.mpr
        ⟨hi, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, hi, rfl⟩
  rw [heq]
  exact pairSep_mem he_def d.δ_mem hR

/-- `T_table` belongs to `M`. -/
theorem T_table_mem : d.T_table ∈ M.carrier := by
  have he_def : Definable2 M.carrier (fun i r ↦ ∃ hi : i ∈ d.δ, r = record (d.patPoset hi)) := by
    have hδ := d.δ_mem
    have hκ := d.κ_mem
    have htS := d.tokSys.coords
    have htB := d.tokSys.mem
    have hpat := patterns_mem (wide := false) d.tokSys.coords d.tokSys.mem
    have htok := d.tok_bij.mem
    have hev_def := definable_evenSet (V := M.carrier)
    have hod_def := definable_oddSet (V := M.carrier)
    have h : Definable2 M.carrier (fun i r ↦ i ∈ d.δ ∧
        ∃ E ∈ M.carrier, E = evenSet i ∧
        ∃ O ∈ M.carrier, O = oddSet i ∧
        ∃ P ∈ M.carrier, (∀ s ∈ M.carrier, s ∈ P ↔
          s ∈ patterns M.carrier d.tokSet (Bij.relabelSet d.tok d.B) false ∧
          ∀ y ∈ dom s, ∃ α ∈ d.κ, α ∉ E ∧ α ∉ O ∧ ZFSet.pair α y ∈ d.tok) ∧
        ∃ L ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ L ↔ ∃ s ∈ P, ∃ t ∈ P, z = ZFSet.pair s t ∧ t ⊆ s) ∧
        r = ZFSet.pair P (ZFSet.pair L ∅)) := by
      zfdef [hev_def, hod_def]
    refine h.of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨hi, E, -, rfl, O, -, rfl, P, hPm, hPiff, L, hLm, hLiff, hreq⟩
      have hPeq : P = (d.patPoset hi).P := ZFSet.ext fun s ↦ by
        by_cases hs : s ∈ M.carrier
        · rw [hPiff s hs, patPoset, System.mem_poset]
          refine and_congr_right fun _ ↦ forall_congr' fun y ↦ imp_congr_right fun _ ↦ ?_
          rw [d.tok_bij.mem_img]
          refine exists_congr fun α ↦ ?_
          simp only [tailSet, usedSet, ZFSet.mem_sdiff, ZFSet.mem_union, not_or]
          tauto
        · exact ⟨fun h' ↦ (hs (TransitiveModel.trans hPm h')).elim,
            fun h' ↦ (hs (TransitiveModel.trans (d.patPoset hi).P_mem h')).elim⟩
      have hLeq : L = (d.patPoset hi).le := ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ M.carrier
        · rw [hLiff z hz, hPeq]
          exact ⟨fun ⟨s, hs, t, ht, he, hsub⟩ ↦ he ▸ System.le_iff.mpr ⟨hs, ht, hsub⟩,
            fun hz' ↦ by
              obtain ⟨s, hs, t, ht, rfl, hsub⟩ := ZFSet.mem_pairSep.mp hz'
              exact ⟨s, hs, t, ht, rfl, hsub⟩⟩
        · exact ⟨fun h' ↦ (hz (TransitiveModel.trans hLm h')).elim,
            fun h' ↦ (hz (TransitiveModel.trans (d.patPoset hi).le_mem h')).elim⟩
      refine ⟨hi, ?_⟩
      rw [hreq]
      change ZFSet.pair P (ZFSet.pair L ∅) =
        ZFSet.pair (d.patPoset hi).P (ZFSet.pair (d.patPoset hi).le (d.patPoset hi).one)
      rw [hPeq, hLeq]
      rfl
    · rintro ⟨hi, hreq⟩
      rw [hreq]
      refine ⟨hi, evenSet (ρ 0), evenSet_mem (hρ 0), rfl, oddSet (ρ 0), oddSet_mem (hρ 0), rfl,
        (d.patPoset hi).P, (d.patPoset hi).P_mem, fun s _ ↦ ?_,
        (d.patPoset hi).le, (d.patPoset hi).le_mem, fun z _ ↦ ?_, rfl⟩
      · rw [patPoset, System.mem_poset]
        refine and_congr_right fun _ ↦ forall_congr' fun y ↦ imp_congr_right fun _ ↦ ?_
        rw [d.tok_bij.mem_img]
        refine exists_congr fun α ↦ ?_
        simp only [tailSet, usedSet, ZFSet.mem_sdiff, ZFSet.mem_union, not_or]
        tauto
      · exact ⟨fun hz' ↦ by
            obtain ⟨s, hs, t, ht, rfl, hsub⟩ := ZFSet.mem_pairSep.mp hz'
            exact ⟨s, hs, t, ht, rfl, hsub⟩,
          fun ⟨s, hs, t, ht, he, hsub⟩ ↦ he ▸ System.le_iff.mpr ⟨hs, ht, hsub⟩⟩
  obtain ⟨R, hR, hRiff⟩ := replacement_of_definable he_def d.δ_mem fun i hi ↦
    ⟨record (d.patPoset hi), ⟨record_mem (d.patPoset hi), hi, rfl⟩, fun _ ⟨_, _, hr⟩ ↦ hr⟩
  have heq : d.T_table = ZFSet.pairSep (fun i r ↦ ∃ hi : i ∈ d.δ, r = record (d.patPoset hi))
      d.δ R := by
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi, r, hr, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hz
      exact Filling.pair_mem_pairSep.mpr ⟨hi, (hRiff _).mpr
        ⟨record_mem (d.patPoset hi), i, hi, hi, rfl⟩, hi, rfl⟩
    · intro hz
      obtain ⟨i, hi, r, -, rfl, hi', rfl⟩ := ZFSet.mem_pairSep.mp hz
      exact Filling.pair_mem_pairSep.mpr
        ⟨hi, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, hi, rfl⟩
  rw [heq]
  exact pairSep_mem he_def d.δ_mem hR

/-- The layout constructed from `d`. -/
def toLayout : Layout M := d.layout d.E_table_mem d.T_table_mem

/-- The horizontal chain satisfies `Layout.Guided` for a countable parameter set `X`. -/
theorem guided : ∃ X, d.toLayout.Guided X := by
  obtain ⟨X, hX⟩ := d.toLayout.context fun hi ↦ d.hor_ccc hi
  refine ⟨X, hX, rfl, d.continuous, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun hi ↦ d.pat_ccc_before hi
  · exact fun hi _ hg ↦ ⟨subset_genericExtension _ hg.one_mem, d.pat_quiet_before hi _ hg⟩
  · exact fun hg ↦ d.pat_ccc_at _ hg
  · exact fun hg _ hJ ↦ ⟨subset_genericExtension _ hJ.one_mem, d.pat_quiet_at _ hg _ hJ⟩
  · exact fun hj hi hs _ hg W _ hw hc ↦ d.controls hj hi hs hg W hw hc

end ChainData

end TopologyByExample.Forcing.CaptureHorizontal
