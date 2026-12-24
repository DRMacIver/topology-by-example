/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStagePushAuto
public import TopologyByExample.Forcing.CaptureWideModels.WideStageStepDecide
public import TopologyByExample.Forcing.CaptureWideModels.PairMixGuide
public import TopologyByExample.Forcing.CaptureWideModels.WideStepFan

/-!
# Laver-fan (`L`) successor step on `PairStageData`

Mirroring `WideStageTree.lean` for Laver-fan (`L`) coordinates (with **no**
`GuideFixed` assumption!):

1. `PairStageData.push_fan_step`: pushes a coherent family of
   `CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true`
   rows onto `PairStageData s c δ`, yielding `PairStageData s c (insert δ δ)`
   with `PairMixes.of_fan`, `incompat_push`, `reduction_push_of_mono`, and
   inherited `answers` / `books_earlier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureWide

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairStageData

set_option linter.longDeclaration false in
/-- Complete Laver-fan (`L`) successor transition on `PairStageData`, building
`PairStageData s c (insert δ δ)` from a coherent family of
`CaptureIteration.Table`s `L n` (zero `GuideFixed`!). -/
theorem push_fan_step (S : PairStageData s c δ) (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (m : ZFSet.{u}) (U X : ℕ → ZFSet.{u})
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hanswers_top : ∀ n, ∀ r, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) r,
      r ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + k)).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) →
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) v) →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₁) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (X (n + k)) true →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₂) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (X (n + k)) true →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₁) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₂) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true)
    (hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters (n + k)).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
          (normPoset (S.iters (n + k)).poset).le (X (n + k)) true)
    (hcccs' : ∀ n, ∀ y,
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true) →
      ∀ (I' : PairIter s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) (insert δ δ)),
      HasCCC s.middle.carrier I'.poset) :
    ∃ (S' : PairStageData s c (insert δ δ)),
      ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ := by
  classical
  have hmk_row : ∀ n, ∃ y ∈ s.middle.carrier,
      PairIter s.base (extraZeroLift s c n) (insert (ZFSet.pair δ y) (restrict (S.books n) δ))
        (insert δ δ) ∧
      (∀ {a u e e'},
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' →
        u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
          e' ∈ entries s.middle.carrier true) ∧
      ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true := by
    intro n
    let I := S.iters n
    let R := row s.middle.carrier (normPoset I.poset).P (normPoset I.poset).le (X n) true
    have _ : R ∈ s.middle.carrier :=
      row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem (L n).mem true
    let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries s.middle.carrier true,
      ∃ e' ∈ entries s.middle.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
        ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
      (ZFSet.prod I.poset.P
        (ZFSet.prod (entries s.middle.carrier true) (entries s.middle.carrier true)))
    have hy_mem : y ∈ s.middle.carrier := by
      have _ := I.poset.P_mem; have _ := entries_mem (V := s.middle.carrier) true
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      have _ := I.poset.one_mem
      have hsing : Definable2 s.middle.carrier fun x p ↦
          ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p := by zfdef
      have hne : Definable2 s.middle.carrier fun x p ↦ x = normElem I.poset.one p :=
        (by zfdef [hsing] : Definable2 s.middle.carrier fun x p ↦
          (p = I.poset.one ∧ x = ∅) ∨
            (p ≠ I.poset.one ∧ ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p)).of_iff fun ρ hρ ↦ by
          have hs_iff : (∀ z ∈ s.middle.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
            constructor
            · intro h; refine ZFSet.ext fun z ↦ ?_
              by_cases hz : z ∈ s.middle.carrier
              · rw [ZFSet.mem_singleton]; exact h z hz
              · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                  fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
            · intro he z _; rw [he, ZFSet.mem_singleton]
          change (_ ∨ _) ↔ ρ 0 = normElem I.poset.one (ρ 1)
          unfold normElem
          by_cases h1 : ρ 1 = I.poset.one
          · simp [h1]
          · simp [h1, hs_iff]
      have hd : Definable1 s.middle.carrier fun z ↦
          ∃ p ∈ I.poset.P, ∃ e ∈ entries s.middle.carrier true,
          ∃ e' ∈ entries s.middle.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
            ∃ x ∈ (normPoset I.poset).P, x = normElem I.poset.one p ∧
              ZFSet.pair x (ZFSet.pair e e') ∈ R := by
        have _ := (normPoset I.poset).P_mem
        zfdef [hne]
      exact sep_mem_of_definable
        (hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun hp ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
             fun hr ↦ ⟨_, mem_normDom.mpr ⟨_, hp, rfl⟩, rfl, hr⟩⟩)
        (prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true)))
    have hmem_y : ∀ {a u e e'}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
        e ∈ entries s.middle.carrier true → e' ∈ entries s.middle.carrier true →
        (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔
          ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈ R) := by
      intro a u e e' ha hu he he'
      simp only [y, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, _, e₁, _, e₁', _, hp, hr⟩
        obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        exact hr
      · intro hr
        exact ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
          ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl, hr⟩
    have hlaw : PairLaw s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ := by
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro a u e ha hu he
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
        have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
          mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
        exact ((L n).row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
      · intro a u e e' e'' ha hu he he' he'' h1 h2
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
        have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
          mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
        refine ((L n).row_iff hp he he'').mpr fun G hG hGmem x hx ↦ ?_
        exact ((L n).row_iff hp he' he'').mp h2 G hG hGmem
          (((L n).row_iff hp he he').mp h1 G hG hGmem hx)
      · intro a b u v e e' hab hu hv huv he he' h1
        rw [PairTest, apply_insert_restrict_self_pp I,
          hmem_y hab.mem_left (mem_pool.mpr hu) he he']
        rw [PairTest, apply_insert_restrict_self_pp I,
          hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
        have hlt : ∀ l ∈ δ, apply (S.books n) l =
            apply (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) l :=
          fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
        have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
          I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
            (pairExtends_congr_lt hlt hv).mpr huv⟩
        have hp₁ : ZFSet.pair a u ∈ I.poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩
        have hp₂ : ZFSet.pair b v ∈ I.poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨hab.mem_right, mem_pool.mpr hv⟩
        have hnp₁ := mem_normDom.mpr ⟨ZFSet.pair a u, hp₁, rfl⟩
        have hnp₂ := mem_normDom.mpr ⟨ZFSet.pair b v, hp₂, rfl⟩
        refine ((L n).row_iff hnp₁ he he').mpr fun G hG hGmem ↦ ?_
        exact ((L n).row_iff hnp₂ he he').mp h1 G hG
          (hG.upward hGmem hnp₂ ((normPoset_le hp₁ hp₂).mpr hle))
      · intro r ξ η hr hξ hη
        obtain ⟨ζ, hζ, hm⟩ := (L n).meet hr hξ hη
        refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
        have hidx : r ∈ letters s.middle.carrier true := hr
        have hξe : ZFSet.pair r ξ ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
        have hηe : ZFSet.pair r η ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
        have hζe : ZFSet.pair r ζ ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
        have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
          mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
        rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
          hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
        exact ⟨((L n).row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
            (ZFSet.mem_inter.mp (hm G hG ▸ hx)).1,
          ((L n).row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
            (ZFSet.mem_inter.mp (hm G hG ▸ hx)).2⟩
    refine ⟨y, hy_mem, I.pushLaw hδ hy_mem hlaw, fun hpt ↦ ?_, fun a ha u hu e he e' he' ↦ ?_⟩
    · rw [PairTest, apply_insert_restrict_self_pp I] at hpt
      have hpr := ZFSet.sep_subset hpt
      have h1 := ZFSet.pair_mem_prod.mp hpr
      exact ⟨(ZFSet.pair_mem_prod.mp h1.1).2, (ZFSet.pair_mem_prod.mp h1.2).1,
        (ZFSet.pair_mem_prod.mp h1.2).2⟩
    · rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']
  let y : ℕ → ZFSet.{u} := fun n ↦ (hmk_row n).choose
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hmk_row n).choose_spec.2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hmk_row n).choose_spec.2.2.1
  have htest_iff := fun n ↦ (hmk_row n).choose_spec.2.2.2
  have hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ := fun n ↦ by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hz1 with h | h
      · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
      · exact h
    · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
      exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l, hl, v, heq⟩
  have hbooks_earlier' : ∀ n, ∀ j, ∀ _hj : j ∈ insert δ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (books' n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ (iters' n).sub ((iters' n).ord.isTransitive j ‹j ∈ insert δ δ› h))
          |>.earlier s.generic).carrier := by
    intro n j hj hj₀
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · rw [hres n]; exact hbook_δ n
    · have hreq : restrict (books' n) j = restrict (S.books n) j := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
          have h1 : z ∈ restrict (books' n) δ :=
            mem_restrict.mpr ⟨hz1, l, (S.iters n).ord.isTransitive j hjδ hl, v, heq⟩
          rw [hres n] at h1
          exact mem_restrict.mpr ⟨(mem_restrict.mp h1).1, l, hl, v, heq⟩
        · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
          have h1 : z ∈ restrict (S.books n) δ :=
            mem_restrict.mpr ⟨hz1, l, (S.iters n).ord.isTransitive j hjδ hl, v, heq⟩
          rw [← hres n] at h1
          exact mem_restrict.mpr ⟨(mem_restrict.mp h1).1, l, hl, v, heq⟩
      rw [hreq]; exact S.books_earlier n j hjδ hj₀
  have hpos_eq : ∀ n, ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
    intro n
    have hlt_eq : ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun l hl ↦ by
      have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
      have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
        rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
      exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
    have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
        (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_
      change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
      unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
      refine exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          pairExtends_congr_lt hlt_eq (mem_pool.mp hv)
    have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
    have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one := rfl
    cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset
    cases b : (S.iters n).poset
    rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
  have hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)) := fun n ↦ by
    intro idx hidx A hA hnum huniq
    let R (x e : ZFSet.{u}) : Prop :=
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
        x = normElem (S.iters n).poset.one (ZFSet.pair a u) ∧ A a u e
    have hR : Definable2 s.middle.carrier R := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      have _ := (S.iters n).poset.one_mem
      have hsing : Definable2 s.middle.carrier fun x p ↦
          ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p := by zfdef
      have hne : Definable2 s.middle.carrier fun x p ↦ x = normElem (S.iters n).poset.one p :=
        (by zfdef [hsing] : Definable2 s.middle.carrier fun x p ↦
          (p = (S.iters n).poset.one ∧ x = ∅) ∨
            (p ≠ (S.iters n).poset.one ∧ ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p)).of_iff
          fun ρ hρ ↦ by
          have hs_iff : (∀ z ∈ s.middle.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
            constructor
            · intro h; refine ZFSet.ext fun z ↦ ?_
              by_cases hz : z ∈ s.middle.carrier
              · rw [ZFSet.mem_singleton]; exact h z hz
              · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                  fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
            · intro he z _; rw [he, ZFSet.mem_singleton]
          change (_ ∨ _) ↔ ρ 0 = normElem (S.iters n).poset.one (ρ 1)
          unfold normElem
          by_cases h1 : ρ 1 = (S.iters n).poset.one
          · simp [h1]
          · simp [h1, hs_iff]
      unfold R; zfdef [hne, hA]
    obtain ⟨ξ, hξ, hmix⟩ := (L n).mix hidx hR
      (by rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h)
      (by rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
            ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
          obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
          have hp₁ : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
          have hp₂ : ZFSet.pair b v ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
          have hcomp : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.Compat
              (ZFSet.pair a u) (ZFSet.pair b v) := by
            rw [hpos_eq n]
            exact ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
          exact huniq a ha u hu b hb v hv hcomp e he e' he' h1 h2)
    have hξe : ZFSet.pair idx ξ ∈ entries s.middle.carrier true :=
      ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
    have hx : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
        (normPoset (S.iters n).poset).P :=
      mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
    have hRx : R (normElem (S.iters n).poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
    rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
        htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
    exact ⟨((L n).row_iff hx hξe he).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm],
      ((L n).row_iff hx he hξe).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm]⟩
  have hcompat_p : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + k)).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) →
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) v) →
        PairTest (books' (n + k)) δ c₁ w₁ e_w e₁ →
        PairTest (books' (n + k)) δ c₁ w₁ e_w e₂ →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂ := by
    intro n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2 ht1 ht2
    have hew_mem : e_w ∈ entries s.middle.carrier true := (htest_sub (n + k) ht1).2.1
    obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb, hr1, hr2⟩ :=
      hcompat_new n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2
        ((htest_iff (n + k) c₁ hc₁ w₁ hw₁ e_w hew_mem e₁ he₁).mp ht1)
        ((htest_iff (n + k) c₁ hc₁ w₁ hw₁ e_w hew_mem e₂ he₂).mp ht2)
    exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₁ he₁).mpr hr1,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₂ he₂).mpr hr2⟩
  have hmono_p : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + k)) δ (apply (padRightEmbedLift s c n k).fn a) u e e' := by
    intro n k a ha u e e' hpt
    obtain ⟨hu, he₁, he₂⟩ := htest_sub n hpt
    have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
    exact (htest_iff (n + k) _ hpa u hu e he₁ e' he₂).mpr
      (hmono_new n k a ha u hu e he₁ e' he₂ ((htest_iff n a ha u hu e he₁ e' he₂).mp hpt))
  have hanswers_top : ∀ n, ∀ r, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) r,
      r ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n r J hrδ
    have hlt_eq : ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun l hl ↦ by
      have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
      have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
        rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
      exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) r :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l hl ↦ (S.iters n).domain (hrδ hl), fun l hl ↦ (S.iters n).laws l (hrδ hl)⟩
    have hpos_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
      have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
          (S.iters n).poset.le := by
        refine ZFSet.ext fun z ↦ ?_
        change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
        unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
        refine exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            pairExtends_congr_lt hlt_eq (mem_pool.mp hv)
      have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
      have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one :=
        rfl
      cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset
      cases b : (S.iters n).poset
      rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
    have hJ_eq : J.poset = J₀.poset := by
      have hres_m : ∀ l ∈ r, apply (books' n) l = apply (S.books n) l :=
        fun l hl ↦ hlt_eq l (hrδ hl)
      have hle_eq : J.poset.le = J₀.poset.le := by
        refine ZFSet.ext fun z ↦ ?_
        change z ∈ J.rel ↔ z ∈ J₀.rel
        unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
        refine exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            pairExtends_congr_lt hres_m (mem_pool.mp hv)
      have hP : J.poset.P = J₀.poset.P := rfl
      have h1 : J.poset.one = J₀.poset.one := rfl
      cases a : J.poset; cases b : J₀.poset
      rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
    have haug_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).augmented =
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq]
    intro s' hs' G hG T E t hT ht hE
    have h := hanswers_top n r J₀ hrδ hs' (hJ_eq ▸ hG) hT ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) r G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) r G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  exact ⟨S.push_row_auto hδ books' iters' hres hbooks_earlier'
    (fun n ↦ hcccs' n (y n) (htest_iff n) (iters' n))
    hmix_new hcompat_p hmono_p hanswers_top, hres⟩

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
