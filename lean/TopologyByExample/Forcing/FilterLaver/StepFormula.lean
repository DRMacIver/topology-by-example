/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepPoset
public import TopologyByExample.Forcing.CreatureTower.Formula
import all TopologyByExample.Forcing.CreatureTower.Formula
import all TopologyByExample.Forcing.FilterLaver.Internal

/-!
# One formula for the steps which fill families and prolong a tower

At a stage of the iteration a bookkeeping function gives a name for a family of sets of natural
numbers. If the family is sequential and the coideal of the tower is selective, the forcing at the
stage fills the family and prolongs the tower. Otherwise the forcing is Mathias forcing relative to
the coideal of the tower. The order is given by one formula in all models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias ProperIteration CoidealTree CreatureTower

/-- The family of sets of natural numbers with the name `c`. -/
def famOf (o c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ g, ZFSet.pair p z ∈ c) (ZFSet.prod o ZFSet.omega)

/-- The set of the finite sequences of even length. -/
def evenSeqs : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ dom t ∈ evens ZFSet.omega) (finSeqs ZFSet.omega)

/-- The formula for positive sets of a family. -/
def FamPosOn (ρ : ℕ → ZFSet.{u}) (v Y : ZFSet.{u}) : Prop :=
  ∀ a ∈ ρ 5, ∀ k ∈ ρ 7, ∃ n ∈ ρ 7, k ∈ n ∧ n ∈ Y ∧ ZFSet.pair a n ∈ v

/-- The formula for the sets of permitted terms. -/
def BodyOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (v H F : ZFSet.{u}) : Prop :=
  F ⊆ ρ 12 ∧ ∀ t ∈ ρ 2, ∃ Y ∈ W, Y ⊆ ρ 7 ∧ (∀ k ∈ ρ 7, k ∈ Y → ZFSet.pair t k ∈ F) ∧
    (∀ k ∈ ρ 7, ZFSet.pair t k ∈ F → k ∈ Y) ∧ (t ∈ ρ 8 → FamPosOn ρ v Y) ∧ (¬ t ∈ ρ 8 → Y ∈ H)

/-- The formula for codes. -/
def CodeOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (s F x : ZFSet.{u}) : Prop :=
  (s = ∅ ∧ F = ρ 12 ∧ x = ρ 11) ∨ (¬ (s = ∅ ∧ F = ρ 12) ∧ x ⊆ ρ 2 ∧
    (∀ t ∈ ρ 2, t ∈ x → ∃ z ∈ F, ∃ w ∈ W, w = ZFSet.pair s z ∧ ZFSet.pair w t ∈ ρ 6) ∧
    ∀ t ∈ ρ 2, (∃ z ∈ F, ∃ w ∈ W, w = ZFSet.pair s z ∧ ZFSet.pair w t ∈ ρ 6) → t ∈ x)

/-- The formula for the order on pairs. -/
def StrongerOn (ρ : ℕ → ZFSet.{u}) (t G s F : ZFSet.{u}) : Prop :=
  (s ⊆ t ∧ ∀ u ∈ ρ 2, ∀ k ∈ ρ 7, s ⊆ u → (∃ y ∈ ρ 2, y = snoc u k ∧ y ⊆ t) →
    ZFSet.pair u k ∈ F) ∧
  ∀ u ∈ ρ 2, t ⊆ u → ∀ k ∈ ρ 7, ZFSet.pair u k ∈ G → ZFSet.pair u k ∈ F

/-- The formula for the order on codes. -/
def CodeLeOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (v H : ZFSet.{u}) : Prop :=
  ∃ t ∈ ρ 2, ∃ G ∈ W, ∃ s ∈ ρ 2, ∃ F ∈ W, BodyOn W ρ v H G ∧ BodyOn W ρ v H F ∧
    CodeOn W ρ t G (ρ 0) ∧ CodeOn W ρ s F (ρ 1) ∧ StrongerOn ρ t G s F

/-- The formula for sequential families. -/
@[no_expose] def SeqOn (W : Set ZFSet.{u}) (w o v : ZFSet.{u}) : Prop := SeqAt W w o v

/-- Sequential families are given by a formula. -/
theorem pure_seqOn (w o v : ℕ) :
    PureFormula (fun (W : Set ZFSet.{u}) ρ ↦ SeqOn W (ρ w) (ρ o) (ρ v)) := seqAt_def w o v

/-- The formula expresses that the family is sequential in the model. -/
theorem seqOn_iff {N : Set ZFSet.{u}} {o v : ZFSet.{u}} :
    SeqOn N ZFSet.omega o v ↔ IsSequentialIn N o v := seqAt_iff

/-- The formula for the order of the forcing of a stage. -/
def FillOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ H ∈ W, ((∀ A ∈ H, PosOn W ρ A) ∧ ∀ A ∈ W, PosOn W ρ A → A ∈ H) ∧
    ∃ v ∈ W, (v ⊆ ρ 13 ∧ (∀ z ∈ ρ 13, z ∈ v → ∃ p ∈ ρ 10, ZFSet.pair p z ∈ ρ 9) ∧
      ∀ z ∈ ρ 13, (∃ p ∈ ρ 10, ZFSet.pair p z ∈ ρ 9) → z ∈ v) ∧
        ((SelOn W (ρ 7) H ∧ SeqOn W (ρ 7) (ρ 5) v) → CodeLeOn W ρ v H) ∧
          (¬ (SelOn W (ρ 7) H ∧ SeqOn W (ρ 7) (ρ 5) v) → StageOn W ρ)

open CanjarIteration in
/-- Show that a predicate is given by a formula. -/
local macro "pure_steps" : tactic => `(tactic| repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isSnoc _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact pure_seqOn _ _ _
    | with_reducible exact (delta0_hCodeOn _ _ _ _).toPureFormula
    | with_reducible exact (delta0_orderOn _ _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

/-- The order is given by a formula. -/
theorem pure_fillOn : PureFormula (FillOn.{u}) := by
  unfold FillOn CodeLeOn StrongerOn CodeOn BodyOn FamPosOn StageOn SelOn PosOn TowerOn ValueOn
  pure_steps

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J E o c g v H F s t x T : ZFSet.{u}}
  {ρ : ℕ → ZFSet.{u}}

/-- The family with a name belongs to the model. -/
theorem famOf_mem (ho : o ∈ N) (hc : c ∈ N) (hg : g ∈ N) : famOf o c g ∈ N :=
  sep_mem_of_definable (by zfdef) (prod_mem ho omega_mem)

/-- The set of the sequences of even length belongs to the model. -/
theorem evenSeqs_mem : evenSeqs.{u} ∈ N := by
  have h : evens ZFSet.omega.{u} ∈ N := evens_mem omega_mem
  exact sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem omega_mem)

private theorem bodyOn_iff (h2 : ρ 2 = finSeqs ZFSet.omega) (h5 : ρ 5 = o)
    (h7 : ρ 7 = ZFSet.omega) (h8 : ρ 8 = evenSeqs) (h12 : ρ 12 = full)
    (h1 : Coideal N (positives N o v)) (hH : Coideal N H) (hF : F ∈ N) :
    BodyOn N ρ v H F ↔ Body N (mixed N (positives N o v) H) F := by
  unfold BodyOn FamPosOn
  rw [h2, h5, h7, h8, h12]
  have hsub (hF' : F ⊆ full) (t : ZFSet.{u}) : sec F t ⊆ ZFSet.omega := fun k hk ↦
    (ZFSet.pair_mem_prod.mp (hF' (mem_sec.mp hk))).2
  have hev {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) :
      t ∈ evenSeqs ↔ dom t ∈ evens ZFSet.omega := ZFSet.mem_sep.trans (and_iff_right ht)
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨hF, h, fun t ht ↦ (mem_sec_mixed h1 hH ht).mpr ?_⟩
    obtain ⟨Y, hY, hYo, h3, h4, h5, h6⟩ := h' t ht
    obtain rfl : Y = sec F t := ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_sec.mpr (h3 k (hYo hk) hk),
      fun hk ↦ h4 k (hsub h t hk) (mem_sec.mp hk)⟩
    exact ⟨fun he ↦ mem_positives.mpr ⟨hY, hYo, h5 ((hev ht).mpr he)⟩, fun he ↦
      h6 fun h ↦ he ((hev ht).mp h)⟩
  · intro h
    refine ⟨h.sub, fun t ht ↦ ⟨sec F t, sec_mem hF (seq_mem ht), hsub h.sub t,
      fun k _ hk ↦ mem_sec.mp hk, fun k _ hk ↦ mem_sec.mpr hk, fun he ↦ ?_, fun he ↦ ?_⟩⟩
    · exact (mem_positives.mp (((mem_sec_mixed h1 hH ht).mp (h.part t ht)).1
        ((hev ht).mp he))).2.2
    · exact ((mem_sec_mixed h1 hH ht).mp (h.part t ht)).2 fun h ↦ he ((hev ht).mpr h)

private theorem codeOn_iff (h2 : ρ 2 = finSeqs ZFSet.omega) (h6 : ρ 6 = J)
    (h11 : ρ 11 = code ∅ ZFSet.omega) (h12 : ρ 12 = full) (hs : s ∈ N) (hF : F ∈ N) :
    CodeOn N ρ s F x ↔ IsCode J s F x := by
  unfold CodeOn IsCode
  rw [h2, h6, h11, h12]
  have key (t : ZFSet.{u}) : (∃ z ∈ F, ∃ w ∈ N, w = ZFSet.pair s z ∧ ZFSet.pair w t ∈ J) ↔
      ∃ z ∈ F, ZFSet.pair (ZFSet.pair s z) t ∈ J := by
    refine exists_congr fun z ↦ and_congr_right fun hz ↦ ⟨?_, fun h ↦
      ⟨_, pair_mem hs (trans hF hz), rfl, h⟩⟩
    rintro ⟨w, -, rfl, h⟩
    exact h
  simp only [key]
  refine or_congr Iff.rfl (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
  · rintro ⟨h1, h3, h4⟩
    exact ZFSet.ext fun t ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨h1 h, h3 t (h1 h) h⟩, fun h ↦
      h4 t (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩
  · rintro rfl
    exact ⟨ZFSet.sep_subset, fun t _ h ↦ (ZFSet.mem_sep.mp h).2, fun t ht h ↦
      ZFSet.mem_sep.mpr ⟨ht, h⟩⟩

private theorem strongerOn_iff (h2 : ρ 2 = finSeqs ZFSet.omega) (h7 : ρ 7 = ZFSet.omega)
    {G : ZFSet.{u}} (hG : G ⊆ full) : StrongerOn ρ t G s F ↔ Reach s F t ∧ Thin t G F := by
  unfold StrongerOn Reach Thin
  rw [h2, h7]
  refine and_congr (and_congr_right fun _ ↦ forall₂_congr fun u hu ↦ forall₂_congr fun k hk ↦
    imp_congr_right fun _ ↦ imp_congr ⟨?_, fun h ↦ ⟨_, snoc_mem_finSeqs hu hk, rfl, h⟩⟩
      mem_sec.symm) (forall₂_congr fun u _ ↦ imp_congr_right fun _ ↦ ⟨fun h k hk ↦ ?_,
        fun h k _ hk ↦ mem_sec.mp (h (mem_sec.mpr hk))⟩)
  · rintro ⟨y, -, rfl, h⟩
    exact h
  · have hk := mem_sec.mp hk
    exact mem_sec.mpr (h k (ZFSet.pair_mem_prod.mp (hG hk)).2 hk)

open Classical in
/-- The forcing at a stage: if the family `v` is sequential and the coideal of the tower `T` is
selective, it fills the family and prolongs the tower, and otherwise it is the forcing for the
tower. -/
def fillStep (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) (hJ : J ∈ N)
    (hJc : IsCoding J) (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N) : ForcingPoset N :=
  if h : Coideal N (positive N T) ∧ IsSequentialIn N o v then
    fillPoset N hJ hJc h.2 ho hv hne h.1 else stepPoset N T

section Step

variable (hJ : J ∈ N) (hJc : IsCoding J) (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N)

/-- The forcing for a sequential family. -/
theorem fillStep_pos (hT : Coideal N (positive N T)) (hs : IsSequentialIn N o v) :
    fillStep N T hJ hJc ho hne hv = fillPoset N hJ hJc hs ho hv hne hT := dite_eq_left ⟨hT, hs⟩

/-- The forcing if the family is not sequential. -/
theorem fillStep_neg (h : ¬ (Coideal N (positive N T) ∧ IsSequentialIn N o v)) :
    fillStep N T hJ hJc ho hne hv = stepPoset N T := dite_eq_right h

/-- A property of the forcings of all kinds. -/
theorem fillStep_cases {Φ : ForcingPoset N → Prop}
    (h1 : ∀ H (h : Coideal N H), Φ (towerPoset h)) (h2 : Φ (mathiasPoset N))
    (h3 : ∀ C (hC : Family N C), Φ (codedPoset hC hJ hJc)) :
    Φ (fillStep N T hJ hJc ho hne hv) := by
  by_cases h : Coideal N (positive N T) ∧ IsSequentialIn N o v
  · exact fillStep_pos hJ hJc ho hne hv h.1 h.2 ▸ h3 _ _
  · exact fillStep_neg hJ hJc ho hne hv h ▸ stepPoset_cases h1 h2

end Step

/-- The set of the positive sets belongs to the model. -/
theorem positive_mem (hT : T ∈ N) : positive N T ∈ N := by
  have h : positive N T = ZFSet.sep (fun A ↦ ∀ S ∈ T, ∀ n ∈ ZFSet.omega, ∃ k ∈ A, k ∈ S ∧ n ∈ k)
      (powersetIn N ZFSet.omega) := by
    ext A
    rw [mem_positive, ZFSet.mem_sep, mem_powersetIn omega_mem, and_assoc]
    refine and_congr_right fun _ ↦ and_congr_right fun hA ↦ forall₂_congr fun S _ ↦ ?_
    refine ⟨fun h n hn ↦ ?_, fun h ↦ ⟨fun k hk ↦ hA (ZFSet.mem_inter.mp hk).1, fun n hn ↦ ?_⟩⟩
    · obtain ⟨k, hk, hnk⟩ := h.2 n hn
      exact ⟨k, (ZFSet.mem_inter.mp hk).1, (ZFSet.mem_inter.mp hk).2, hnk⟩
    · obtain ⟨k, hk, hkS, hnk⟩ := h n hn
      exact ⟨k, ZFSet.mem_inter.mpr ⟨hk, hkS⟩, hnk⟩
  rw [h]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem omega_mem)

private theorem fillOn_iff (hρ : ∀ i, ρ i ∈ N) (hJ : J ∈ N) (hJc : IsCoding J) (ho : o ∈ N)
    (hne : o.Nonempty) (hc : c ∈ N) (hg : g ∈ N) (h2 : ρ 2 = finSeqs ZFSet.omega) (h3 : ρ 3 = E)
    (h4 : ρ 4 = checkGraph) (h5 : ρ 5 = o) (h6 : ρ 6 = J) (h7 : ρ 7 = ZFSet.omega)
    (h8 : ρ 8 = evenSeqs) (h9 : ρ 9 = c) (h10 : ρ 10 = g) (h11 : ρ 11 = code ∅ ZFSet.omega)
    (h12 : ρ 12 = full) (h13 : ρ 13 = ZFSet.prod o ZFSet.omega) :
    FillOn N ρ ↔
      (fillStep N (CreatureTower.tower N E g) hJ hJc ho hne (famOf_mem ho hc hg)).Le
        (ρ 0) (ρ 1) := by
  have hv := famOf_mem ho hc hg
  have hpos : positive N (CreatureTower.tower N E g) ∈ N := positive_mem (tower_mem (h3 ▸ hρ 3) hg)
  have hst : FillOn N ρ ↔
      ((Coideal N (positive N (CreatureTower.tower N E g)) ∧ IsSequentialIn N o (famOf o c g)) →
        CodeLeOn N ρ (famOf o c g) (positive N (CreatureTower.tower N E g))) ∧
      (¬ (Coideal N (positive N (CreatureTower.tower N E g)) ∧ IsSequentialIn N o (famOf o c g)) →
        (stepPoset N (CreatureTower.tower N E g)).Le (ρ 0) (ρ 1)) := by
    rw [← stageOn_iff hρ hg h2 h3 h4 h7 h10]
    unfold FillOn
    constructor
    · rintro ⟨H, hH, ⟨h, h'⟩, v, -, ⟨hv1, hv2, hv3⟩, h''⟩
      obtain rfl : H = positive N (CreatureTower.tower N E g) := ZFSet.ext fun A ↦
        ⟨fun hA ↦ (posOn_iff hg h2 h3 h4 h7 h10 (trans hH hA)).mp (h A hA), fun hA ↦
          h' A (mem_positive.mp hA).1
            ((posOn_iff hg h2 h3 h4 h7 h10 (mem_positive.mp hA).1).mpr hA)⟩
      obtain rfl : v = famOf o c g := by
        rw [h9, h10, h13] at hv2 hv3
        rw [h13] at hv1
        exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hv1 hz, hv2 z (hv1 hz) hz⟩, fun hz ↦
          hv3 z (ZFSet.mem_sep.mp hz).1 (ZFSet.mem_sep.mp hz).2⟩
      rwa [show SelOn N (ρ 7) _ ↔ _ from h7 ▸ selOn_iff hH,
        h7, h5, seqOn_iff] at h''
    · intro h
      refine ⟨_, hpos, ⟨fun A hA ↦ (posOn_iff hg h2 h3 h4 h7 h10 (mem_positive.mp hA).1).mpr hA,
        fun A hA h ↦ (posOn_iff hg h2 h3 h4 h7 h10 hA).mp h⟩, _, hv, ?_, ?_⟩
      · rw [h9, h10, h13]
        exact ⟨ZFSet.sep_subset, fun z _ h ↦ (ZFSet.mem_sep.mp h).2, fun z hz h ↦
          ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
      rwa [show SelOn N (ρ 7) _ ↔ _ from h7 ▸ selOn_iff hpos,
        h7, h5, seqOn_iff]
  rw [hst]
  by_cases h : Coideal N (positive N (CreatureTower.tower N E g)) ∧ IsSequentialIn N o (famOf o c g)
  · rw [fillStep_pos hJ hJc ho hne hv h.1 h.2, fillPoset, codedPoset_le]
    simp only [h, true_imp_iff, not_true, false_imp_iff, and_true, and_self]
    have hP := coideal_positives h.2 ho hv hne
    have hb {F} (hF : F ∈ N) := bodyOn_iff h2 h5 h7 h8 h12 hP h.1 hF
    have hcd {s F x} (hs : s ∈ N) (hF : F ∈ N) := codeOn_iff (x := x) h2 h6 h11 h12 hs hF
    have hle {s t F G C} {hC : Family N C} (hs : s ∈ finSeqs ZFSet.omega) (hF : Body N C F)
        (ht : t ∈ finSeqs ZFSet.omega) (hG : Body N C G) :
        (poset hC).Le (ZFSet.pair t G) (ZFSet.pair s F) ↔ Reach s F t ∧ Thin t G F := by
      refine ⟨fun h ↦ ?_, fun h ↦ hF.le hC hs hG ht h.1 h.2⟩
      obtain ⟨_, -, _, -, he, h⟩ := of_le hC h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    unfold CodeLeOn
    rw [h2]
    constructor
    · rintro ⟨t, ht, G, hG, s, hs, F, hF, h1, h3, h4, h5, h6⟩
      have h1 := (hb hG).mp h1
      have h3 := (hb hF).mp h3
      exact ⟨_, _, ⟨t, ht, G, h1, rfl, (hcd (seq_mem ht) hG).mp h4⟩,
        ⟨s, hs, F, h3, rfl, (hcd (seq_mem hs) hF).mp h5⟩, (hle hs h3 ht h1).mpr
          ((strongerOn_iff h2 h7 h1.sub).mp h6)⟩
    · rintro ⟨_, _, ⟨t, ht, G, h1, rfl, h4⟩, ⟨s, hs, F, h3, rfl, h5⟩, h6⟩
      exact ⟨t, ht, G, h1.mem, s, hs, F, h3.mem, (hb h1.mem).mpr h1, (hb h3.mem).mpr h3,
        (hcd (seq_mem ht) h1.mem).mpr h4, (hcd (seq_mem hs) h3.mem).mpr h5,
          (strongerOn_iff h2 h7 h1.sub).mpr ((hle hs h3 ht h1).mp h6)⟩
  · rw [fillStep_neg hJ hJc ho hne hv h]
    simp only [h, false_imp_iff, true_and, not_false_eq_true, true_imp_iff]

/-- The constants of the formula. -/
def fillConsts (E o J : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => finSeqs ZFSet.omega
  | 3 => E
  | 4 => checkGraph
  | 6 => J
  | 7 => ZFSet.omega
  | 8 => evenSeqs
  | 11 => code ∅ ZFSet.omega
  | 12 => full
  | 13 => ZFSet.prod o ZFSet.omega
  | _ => o

/-- The constants belong to the model. -/
theorem fillConsts_mem (hE : E ∈ N) (ho : o ∈ N) (hJ : J ∈ N) (i : ℕ) :
    fillConsts E o J i ∈ N := by
  unfold fillConsts
  split
  exacts [finSeqs_mem_of_mem omega_mem, hE, checkGraph_mem, hJ, omega_mem, evenSeqs_mem,
    code_mem (empty_mem _) omega_mem, prod_mem (finSeqs_mem_of_mem omega_mem) omega_mem,
    prod_mem ho omega_mem, ho]

/-- The forcings of the stages, as posets given by a formula. -/
def fillData (M : Set ZFSet.{u}) [TransitiveModel M] (hE : E ∈ M) (ho : o ∈ M)
    (hne : o.Nonempty) (hJ : J ∈ M) (hJc : IsCoding J) : BoundedQSet.Described M where
  form := FillOn
  par := fillConsts E o J
  X := finSeqs ZFSet.omega
  one := code ∅ ZFSet.omega
  pure := pure_fillOn
  par_mem := fillConsts_mem hE ho hJ
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := code_mem (empty_mem _) omega_mem
  one_subset := ZFSet.sep_subset
  poset := fun N _ hN _ g hc hg ↦
    fillStep N (CreatureTower.tower N E g) (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)
  poset_one := fun N _ hN _ _ _ _ ↦
    fillStep_cases (Φ := fun Q ↦ Q.one = code ∅ ZFSet.omega) (hN hJ) hJc (hN ho) hne _
      (fun _ _ ↦ rfl) rfl fun _ _ ↦ rfl
  poset_subset := fun N _ hN _ _ _ _ ↦
    fillStep_cases (Φ := fun Q ↦ ∀ p ∈ Q.P, p ⊆ finSeqs ZFSet.omega) (hN hJ) hJc (hN ho) hne _
      (fun H h p hp ↦ by
        obtain ⟨s, A, -, rfl⟩ := (mem_towerP h).mp hp
        exact ZFSet.sep_subset) (fun p hp ↦ by
        obtain ⟨s, A, -, rfl⟩ := mem_mathiasP.mp hp
        exact ZFSet.sep_subset) fun _ hC ↦ codedPoset_subset hC (hN hJ) hJc
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    refine fillOn_iff (ρ := BoundedQSet.assign (fillConsts E o J) c g σ τ) (fun i ↦ ?_) (hN hJ)
      hJc (hN ho) hne hc hg rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
    have h (i) : fillConsts E o J i ∈ N := fillConsts_mem (hN hE) (hN ho) (hN hJ) i
    unfold BoundedQSet.assign
    split
    exacts [hσ, hτ, h _, h _, h _, h _, h _, h _, hc, hg, h _, h _, h _, h _]

end TopologyByExample.Forcing.FilterLaver.Iteration
