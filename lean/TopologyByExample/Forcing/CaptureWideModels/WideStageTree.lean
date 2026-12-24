/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStagePushAuto
public import TopologyByExample.Forcing.CaptureWideModels.WideStageStepDecide
public import TopologyByExample.Forcing.CaptureBranch.Mixing
public import TopologyByExample.Forcing.CaptureBranch.Meet
public import TopologyByExample.Forcing.CaptureBranch.Value
public import TopologyByExample.Forcing.CaptureBranch.Reflect

/-!
# Case 1 Souslin-tree (`S`) successor step on `PairStageData`

We push a genuine `CaptureBranch.Table (normPoset I.poset) U X` row onto
`PairIter` and `PairStageData` (with **no** `GuideFixed` assumption!):

1. `PairIter.pushBranch`: extends `I : PairIter C B f j` by the comparison row
   of a `CaptureBranch.Table (normPoset I.poset) U X`.
2. `PairMixes.of_branch`: proves `PairMixes` directly from
   `CaptureBranch.Table.mix`.
3. `PairStageData.branch_compat_meet`: proves inter-guide compatibility
   absoluteness for two tree regions via `CaptureBranch.inter_mem`,
   `Table.entry`, and `Table.row_truth`.
4. `PairStageData.branch_decide`: discharges `WideStageStepDecide`'s
   `hdecide` premise via `CaptureBranch.System.decides` and `Table.tag`.
5. `PairStageData.push_tree_step`: packages the complete Case 1 `S`
   successor transition `PairStageData s c δ → PairStageData s c (insert δ δ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {j f U X : ZFSet.{u}}

/-! ### 1. Pushing a `CaptureBranch.Table` row onto `PairIter` -/

/-- First-order definability of `x = normElem one p`. -/
private theorem def_normElem_eq_wst (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 M.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one
    · simp [h1]
    · simp [h1, hs_iff]

/-- Extend `I : PairIter C B f j` by a `CaptureBranch.Table (normPoset I.poset) U X`
coordinate row at `j ∈ C.κ`. -/
theorem PairIter.pushBranch (I : PairIter C B f j) (hj : j ∈ C.κ)
    (H : CaptureBranch.Table (normPoset I.poset) U X) :
    ∃ y ∈ M.carrier,
      PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      (∀ {a u e e'}, PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' →
        u ∈ C.pool j ∧ e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true) ∧
      ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
        ∀ e' ∈ entries M.carrier true,
        PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
          ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true := by
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true
  have _ : R ∈ M.carrier :=
    row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem H.mem true
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := entries_mem (V := M.carrier) true
    have hne := def_normElem_eq_wst I.poset.one I.poset.one_mem
    have hd : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair p (ZFSet.pair e e') ∧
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
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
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
  have hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (H.row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      refine (H.row_iff hp he he'').mpr fun G hG hGmem x hx ↦ ?_
      exact (H.row_iff hp he' he'').mp h2 G hG hGmem ((H.row_iff hp he he').mp h1 G hG hGmem hx)
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l ∈ j, apply f l = apply (insert (ZFSet.pair j y) (restrict f j)) l :=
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
      refine (H.row_iff hnp₁ he he').mpr fun G hG hGmem ↦ ?_
      exact (H.row_iff hnp₂ he he').mp h1 G hG
        (hG.upward hGmem hnp₂ ((normPoset_le hp₁ hp₂).mpr hle))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := H.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe : ZFSet.pair n η ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe : ZFSet.pair n ζ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨(H.row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).1,
        (H.row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).2⟩
  refine ⟨y, hy_mem, I.pushLaw hj hy_mem hlaw, fun hpt ↦ ?_, fun a ha u hu e he e' he' ↦ ?_⟩
  · rw [PairTest, apply_insert_restrict_self_pp I] at hpt
    have h1 := ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpt)
    exact ⟨(ZFSet.pair_mem_prod.mp h1.1).2, (ZFSet.pair_mem_prod.mp h1.2).1,
      (ZFSet.pair_mem_prod.mp h1.2).2⟩
  · rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

/-! ### 2. `PairMixes` from `CaptureBranch.Table.mix` -/

/-- Any Case 1 Souslin-tree (`S`) row produced by `PairIter.pushBranch`
satisfies `PairMixes` directly from `CaptureBranch.Table.mix`. -/
theorem PairMixes.of_branch {I : PairIter C B f j}
    (H : CaptureBranch.Table (normPoset I.poset) U X)
    (heq : ∀ a ∈ B.P, ∀ u ∈ C.pool j,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f j a u e e' ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true) :
    PairMixes I := by
  intro n hn A hA hnum huniq
  let R (x e : ZFSet.{u}) : Prop :=
    ∃ a ∈ B.P, ∃ u ∈ C.pool j, x = normElem I.poset.one (ZFSet.pair a u) ∧ A a u e
  have hR : Definable2 M.carrier R := by
    have _ := B.P_mem; have _ := C.pool_mem I.mem
    have hne := def_normElem_eq_wst I.poset.one I.poset.one_mem
    unfold R; zfdef [hne, hA]
  have hnum' : ∀ x ∈ (normPoset I.poset).P, ∀ e ∈ entries M.carrier true, R x e →
      ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair n ξ := by
    rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h
  have huniq' : ∀ x ∈ (normPoset I.poset).P, ∀ y ∈ (normPoset I.poset).P,
      (normPoset I.poset).Compat x y →
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      R x e → R y e' → e = e' := by
    rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
      ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
    obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
    have hp₁ : ZFSet.pair a u ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
    have hp₂ : ZFSet.pair b v ∈ I.poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
    have hcomp : I.poset.Compat (ZFSet.pair a u) (ZFSet.pair b v) :=
      ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
    exact huniq a ha u hu b hb v hv hcomp e he e' he' h1 h2
  obtain ⟨ξ, hξ, hmix⟩ := H.mix hn hR hnum' huniq'
  have hξe : ZFSet.pair n ξ ∈ entries M.carrier true :=
    ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
  refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
  have hx : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  have hRx : R (normElem I.poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
  rw [heq a ha u hu (ZFSet.pair n ξ) hξe e he, heq a ha u hu e he (ZFSet.pair n ξ) hξe]
  exact ⟨(H.row_iff hx hξe he).mpr fun G hG hGmem ↦
      by rw [hmix _ hx e he hRx G hG hGmem],
    (H.row_iff hx he hξe).mpr fun G hG hGmem ↦
      by rw [hmix _ hx e he hRx G hG hGmem]⟩

/-! ### 3. Case 1 `PairStageData` successor transition -/

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairStageData

set_option linter.longDeclaration false in
/-- Complete Case 1 Souslin-tree (`S`) successor transition on `PairStageData`,
building `PairStageData s c (insert δ δ)` from a coherent family of
`CaptureBranch.Table`s `H n` with `pair_row` compatibility, `hcompat_new`,
`hcccs'`, and `hdecide` (zero `GuideFixed`!). -/
theorem push_tree_step (S : PairStageData s c δ) (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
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
  have hpush := fun n ↦ (S.iters n).pushBranch hδ (H n)
  let y : ℕ → ZFSet.{u} := fun n ↦ (hpush n).choose
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hpush n).choose_spec.2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hpush n).choose_spec.2.2.1
  have htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true :=
    fun n ↦ (hpush n).choose_spec.2.2.2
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
      have hne := def_normElem_eq_wst (S.iters n).poset.one (S.iters n).poset.one_mem
      unfold R; zfdef [hne, hA]
    obtain ⟨ξ, hξ, hmix⟩ := (H n).mix hidx hR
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
    exact ⟨((H n).row_iff hx hξe he).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm],
      ((H n).row_iff hx he hξe).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm]⟩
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
  have hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m,
      m ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n m J hmj
    have hlt_eq : ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun l hl ↦ by
      have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
      have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
        rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
      exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l hl ↦ (S.iters n).domain (hmj hl), fun l hl ↦ (S.iters n).laws l (hmj hl)⟩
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
      have hres_m : ∀ l ∈ m, apply (books' n) l = apply (S.books n) l :=
        fun l hl ↦ hlt_eq l (hmj hl)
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
    have h := hanswers_top n m J₀ hmj hs' (hJ_eq ▸ hG) hT ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) m G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) m G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  exact ⟨S.push_row_auto hδ books' iters' hres hbooks_earlier'
    (fun n ↦ hcccs' n (y n) (htest_iff n) (iters' n))
    hmix_new hcompat_p hmono_p hanswers_top, hres⟩

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
