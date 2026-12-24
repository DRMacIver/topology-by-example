/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStagePushAuto
public import TopologyByExample.Forcing.CaptureWideModels.WideStageStepDecide
public import TopologyByExample.Forcing.CaptureWideModels.PairPush
public import TopologyByExample.Forcing.CaptureWideModels.PairMixGuide

/-!
# Case 2 Borel-cone (`C_l ↾ B`) successor step on `PairStageData`

Mirroring `WideStageTree.lean` and `WideStageFan.lean` for Case 2 `C_l ↾ B`
coordinates (with **no** `GuideFixed` assumption!):

1. `PairStageData.push_borel_step`: pushes a coherent family of
   `pairBorelTest (S.iters n) (μ n)` rows closed under forced binary meets
   and guide-indexed mixing (supplied by
   `CaptureBorelStep.exists_borel_table_principal_with_mix`) onto
   `PairStageData s c δ`, yielding `PairStageData s c (insert δ δ)` with
   `incompat_push`, `reduction_push_of_mono`, and inherited `answers` /
   `books_earlier`.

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
/-- Complete Case 2 Borel-cone (`C_l ↾ B`) successor transition on
`PairStageData`, building `PairStageData s c (insert δ δ)` from a coherent
family of `pairBorelTest` names `μ n` with forced binary meets, mixing,
`hcompat_new`, `hmono_new`, and `hcccs'` (zero `GuideFixed`!). -/
theorem push_borel_step (S : PairStageData s c δ) (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (μ : ℕ → ZFSet.{u})
    (hμ : ∀ n, Name (S.iters n).poset (μ n))
    (hmeet : ∀ n, ∀ r ∈ s.base.indices, ∀ ξ ∈ aleph1In s.middle.carrier,
      ∀ η ∈ aleph1In s.middle.carrier,
      ∃ ζ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        pairBorelTest (S.iters n) (μ n) a u (ZFSet.pair r ζ) (ZFSet.pair r ξ) ∧
        pairBorelTest (S.iters n) (μ n) a u (ZFSet.pair r ζ) (ZFSet.pair r η))
    (hmix : ∀ n, ∀ r ∈ s.base.indices,
      ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      Definable3 s.middle.carrier A →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
          ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair r ξ) →
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
        (S.iters n).poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        A a u e → A b v e' → e = e') →
      ∃ ξ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, A a u e →
          pairBorelTest (S.iters n) (μ n) a u (ZFSet.pair r ξ) e ∧
          pairBorelTest (S.iters n) (μ n) a u e (ZFSet.pair r ξ))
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
        pairBorelTest (S.iters (n + k)) (μ (n + k)) c₁ w₁ e_w e₁ →
        pairBorelTest (S.iters (n + k)) (μ (n + k)) c₁ w₁ e_w e₂ →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          pairBorelTest (S.iters n) (μ n) c₀ w₀ e₃ e₁ ∧
          pairBorelTest (S.iters n) (μ n) c₀ w₀ e₃ e₂)
    (hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      pairBorelTest (S.iters n) (μ n) a u e e' →
      pairBorelTest (S.iters (n + k)) (μ (n + k))
        (apply (padRightEmbedLift s c n k).fn a) u e e')
    (hcccs' : ∀ n, ∀ y,
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          pairBorelTest (S.iters n) (μ n) a u e e') →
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
          pairBorelTest (S.iters n) (μ n) a u e e' := by
    intro n
    let I := S.iters n
    have hd := pairBorelTest_def I (hμ n)
    have hP := I.poset.P_mem
    have hE := entries_mem (V := s.middle.carrier) true
    let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries s.middle.carrier true,
      ∃ e' ∈ entries s.middle.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧
        pairBorelTest I (μ n) a u e e')
      (ZFSet.prod I.poset.P (ZFSet.prod (entries s.middle.carrier true)
        (entries s.middle.carrier true)))
    have hy_mem : y ∈ s.middle.carrier :=
      sep_mem_of_definable (by zfdef [hd]) (prod_mem hP (prod_mem hE hE))
    have hmem_y : ∀ {a u e e'}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
        e ∈ entries s.middle.carrier true → e' ∈ entries s.middle.carrier true →
        (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔
          pairBorelTest I (μ n) a u e e') := by
      intro a u e e' ha hu he he'
      simp only [y, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, _, e₁, _, e₁', _, hp, a₁, _, u₁, _, hpu, ht⟩
        obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpu
        exact ht
      · intro ht
        exact ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
          ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl,
          a, ha, u, hu, rfl, ht⟩
    have hlaw : PairLaw s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ := by
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro a u e ha hu he
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, fun _ _ _ _ hx ↦ hx⟩
      · intro a u e e' e'' ha hu he he' he'' h1 h2
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
        rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
        exact ⟨h1.1, fun G hG hGmem x hx ↦ h2.2 G hG hGmem (h1.2 G hG hGmem hx)⟩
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
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩,
          fun G hG hGmem ↦ h1.2 G hG (hG.upward hGmem h1.1 hle)⟩
      · intro r ξ η hr hξ hη
        obtain ⟨ζ, hζ, h⟩ := hmeet n r hr ξ hξ η hη
        refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
        have hidx : r ∈ letters s.middle.carrier true := hr
        have hξe : ZFSet.pair r ξ ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
        have hηe : ZFSet.pair r η ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
        have hζe : ZFSet.pair r ζ ∈ entries s.middle.carrier true :=
          ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
        rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
          hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
        exact h a ha u hu
    refine ⟨y, hy_mem, I.pushLaw hδ hy_mem hlaw, fun hpt ↦ ?_, fun a ha u hu e he e' he' ↦ ?_⟩
    · rw [PairTest, apply_insert_restrict_self_pp I] at hpt
      have h1 := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpt)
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
    obtain ⟨ξ, hξ, h⟩ := hmix n idx hidx A hA hnum fun a ha u hu b hb v hv hcomp ↦
      huniq a ha u hu b hb v hv (by rwa [hpos_eq n])
    have hξe : ZFSet.pair idx ξ ∈ entries s.middle.carrier true :=
      ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
    rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
        htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
    exact h a ha u hu e he hAU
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
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq n]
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
