/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanDone
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanTower
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeStepDone
public import TopologyByExample.Forcing.CaptureTheta.FanPureK1
public import TopologyByExample.Forcing.CaptureTheta.FanStepCodePos
public import TopologyByExample.Forcing.CaptureIteration.Names

/-!
# Completion of `IndExtState.step_fan` (Case 1 Laver-fan `L` successor step)

Finishes the Case 1 Laver-fan (`L`) successor step on `IndExtState` without
modifying `IndExtFanDone.lean` or any earlier committed file:

1. Minimal `H(θ)` reflection helpers (`ht_isWFCode_sd`, `reflect_code_in_N0`),
   code-operation persistence lemmas, and `evalLaverNice_downward_stem`.
2. `evalLaverNice_mem_fanPoset` (`n > 0` and `n = 0`).
3. `coupleFanFilter_directed` via direct `H(θ)^M` reflection of an entry
   `e ∈ entries M true ∩ N` lying below `τ₁, τ₂` and containing their
   intersection above `stem T`.
4. `fan_winning_tree_hit` and `coupleFanFilter_isElemGeneric` via
   `CaptureRank.chain`, `LargeTransfer`, and
   `Tools.couple_isElemGeneric_of_maxAntichain`.
5. `G₀'_elem_eq_couple_fan`, `indGenAt_fan_step`, `elemExtAt_fan_step`,
   `hasIndExt_fan_step`, and `IndExtState.step_fan`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition
open Tools (HThetaTerm HThetaFormula elem_witness_of_HTheta elem_sep_mem_of_HTheta
  htheta_of_pureDelta0 dom_mem_heredCardLtIn_h)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Local `H(θ)`, code, and `evalLaverNice` helpers -/

private theorem finSeqs_sub_N_sd {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) :
    ∀ t ∈ finSeqs ZFSet.omega.{u}, t ∈ N := by
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hnatN : ∀ k : ℕ, zfNat.{u} k ∈ N := fun k ↦ by
    induction k with
    | zero => exact h0N
    | succ k ih => exact elemSubmodel_insert_mem hθM hθReg hωθ hEl ih ih
  have hωsub : ∀ a ∈ ZFSet.omega.{u}, a ∈ N := fun a ha ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp ha; exact hnatN k
  have haux : ∀ (k : ℕ) (t : ZFSet.{u}), ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} t → t ∈ N :=
    fun k ↦ by
      induction k with
      | zero =>
        intro t ht
        have he : t = ∅ := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
            obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            exact (ZFSet.notMem_empty _ hi).elim,
           fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
        exact he ▸ h0N
      | succ k ih =>
        intro t ht
        let t' := ZFSet.sep (fun z ↦ ∃ i ∈ zfNat k, ∃ y ∈ ZFSet.omega.{u}, z = ZFSet.pair i y) t
        have ht'f : ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} t' :=
          ⟨fun z hz ↦ by
              obtain ⟨_, i, hi, y, hy, rfl⟩ := ZFSet.mem_sep.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
           fun i hi ↦ by
              obtain ⟨y, hy, hyu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
              exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, i, hi, y,
                  (ZFSet.pair_mem_prod.mp (ht.1 hy)).2, rfl⟩,
                fun y' hy' ↦ hyu y' (ZFSet.mem_sep.mp hy').1⟩⟩
        have ht'N := ih t' ht'f
        obtain ⟨y, hy, _⟩ := ht.2 (zfNat k) (ZFSet.mem_insert_iff.mpr (.inl rfl))
        have hyN := hωsub y (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
        have hteq : t = insert (ZFSet.pair (zfNat k) y) t' := ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
          constructor
          · intro hz
            obtain ⟨i, hi, y', hy', rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
            · have heq := (isFunction_of_isFunc ht).2 _ _ _ hz hy
              exact Or.inl (heq ▸ rfl)
            · exact Or.inr ⟨hz, i, hi', y', hy', rfl⟩
          · rintro (rfl | ⟨hz, _⟩)
            · exact hy
            · exact hz
        rw [hteq]
        exact elemSubmodel_insert_mem hθM hθReg hωθ hEl
          (elemSubmodel_pair_mem hθM hθReg hωθ hEl (hnatN k) hyN) ht'N
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact haux k t htf

private theorem ht_pm_sd {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

private theorem ht_ball_sd {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {φ : (ℕ → ZFSet.{u}) → Prop}
    (ht : HThetaTerm M θ t) (hφ : HThetaFormula M θ φ) :
    HThetaFormula M θ fun ρ ↦ ∀ x ∈ t ρ, φ (envCons x ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ht.shift).imp hφ)).of_iff
    fun ρ hρ ↦ ⟨fun h x hx ↦ h x (heredCardLtIn_isTransitive hθM hθReg.1 _ (ht.mem ρ hρ) hx) hx,
      fun h x _ hx ↦ h x hx⟩

private theorem ht_bex_sd {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {φ : (ℕ → ZFSet.{u}) → Prop}
    (ht : HThetaTerm M θ t) (hφ : HThetaFormula M θ φ) :
    HThetaFormula M θ fun ρ ↦ ∃ x ∈ t ρ, φ (envCons x ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ht.shift).and hφ)).of_iff
    fun ρ hρ ↦ ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
      fun ⟨x, hx, hp⟩ ↦ ⟨x, heredCardLtIn_isTransitive hθM hθReg.1 _ (ht.mem ρ hρ) hx, hx, hp⟩⟩

private theorem htt_snoc_sd {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {ts tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : HThetaTerm M θ ts) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ fun ρ ↦ snocSeq (ts ρ) (tk ρ) :=
  ⟨fun ρ hρ ↦ insert_mem_heredCardLtIn hθM hθReg hωθ
      (pair_mem_heredCardLtIn hθM hθReg hωθ (dom_mem_heredCardLtIn_h hθM hθReg.1 (hs.mem ρ hρ))
        (hk.mem ρ hρ)) (hs.mem ρ hρ),
   (HThetaFormula.eq (HThetaTerm.var 0)
      (HThetaTerm.insert hθM hθReg hωθ
        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 hs.shift) hk.shift)
        hs.shift)).of_iff fun _ _ ↦ by simp [snocSeq]⟩

/-- `HThetaTerm` for `normElem one r` where `one` is a term. -/
private theorem htt_normElem_sd {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {t1 tr : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h1 : HThetaTerm M θ t1) (hr : HThetaTerm M θ tr) :
    HThetaTerm M θ fun ρ ↦ normElem (t1 ρ) (tr ρ) :=
  ⟨fun ρ hρ ↦ by
      unfold normElem; split_ifs
      · exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
      · exact singleton_mem_heredCardLtIn hθM hθReg hωθ (hr.mem ρ hρ),
   (((HThetaFormula.eq hr.shift h1.shift).and
      (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.empty hθM hθReg.1 hωθ))).or
    ((HThetaFormula.eq hr.shift h1.shift).not.and
      (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.singleton hθM hθReg hωθ hr.shift)))).of_iff
      fun ρ _ ↦ by unfold normElem; by_cases h : tr (fun i ↦ ρ (i + 1)) = t1 (fun i ↦ ρ (i + 1)) <;>
        simp [h]⟩

/-- `HThetaFormula` for `IsWFCode W C (zfNat n)` when `aleph1In W ∈ θ`. -/
private theorem ht_isWFCode_sd {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (h1θ : aleph1In W ∈ θ)
    (n : ℕ) {tC : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hC : HThetaTerm W θ tC) :
    HThetaFormula W θ fun ρ ↦ IsWFCode W (tC ρ) (zfNat n) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hωt := HThetaTerm.omega hθW hθReg.1 hωθ
  have hnt := HThetaTerm.zfNat hθW hθReg hωθ n
  have h0t := HThetaTerm.zfNat hθW hθReg hωθ 0
  have h1t := HThetaTerm.zfNat hθW hθReg hωθ 1
  have h2t := HThetaTerm.zfNat hθW hθReg hωθ 2
  have he := HThetaTerm.empty hθW hθReg.1 hωθ
  have hdet := HThetaFormula.all (HThetaFormula.all (HThetaFormula.all
    (((ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1) (hC.shiftN 3)).and
      (ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0) (hC.shiftN 3))).imp
      (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0)))))
  have hisF := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.dom hθW hθReg.1 (HThetaTerm.var 1)) hωt.shift.shift.shift (HThetaTerm.var 1)
  have htag := (HThetaFormula.eq (HThetaTerm.var 0) h0t).or
    ((HThetaFormula.eq (HThetaTerm.var 0) h1t).or
      (ht_bex_sd hθW hθReg hnt
        (ht_bex_sd hθW hθReg hωt
          (ht_bex_sd hθW hθReg hωt
            (HThetaFormula.eq (HThetaTerm.var 3)
              (HThetaTerm.pair hθW hθReg hωθ h2t
                (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2)
                  (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))))
  have hwf := ht_ball_sd hθW hθReg hC
    (HThetaFormula.ex (HThetaFormula.ex
      ((HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
        (hisF.and ((HThetaFormula.mem (HThetaTerm.dom hθW hθReg.1 (HThetaTerm.var 1)) hωt).and
          htag)))))
  have hOrd := HThetaFormula.app₁
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isOrdinal 0)) (HThetaTerm.var 1)
  have hrFn := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.var 2) (HThetaTerm.var 1) (HThetaTerm.var 0)
  have hch_ok : ∀ {tt : (ℕ → ZFSet.{u}) → ZFSet.{u}}, HThetaTerm W θ tt →
      HThetaFormula W θ fun ρ ↦ ∃ st ∈ ρ 3, st = tt ρ ∧
        ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair st γ' ∈ ρ 1 :=
    fun htt ↦ ht_bex_sd hθW hθReg (HThetaTerm.var 3)
      ((HThetaFormula.eq (HThetaTerm.var 0) htt.shift).and
        (ht_bex_sd hθW hθReg (HThetaTerm.var 3)
          (ht_bex_sd hθW hθReg (HThetaTerm.var 0)
            ((ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 4)).and
              (ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 4))))))
  have hrank := HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
    (hOrd.and (hrFn.and ((HThetaFormula.mem he (HThetaTerm.var 2)).and
      (ht_ball_sd hθW hθReg (HThetaTerm.var 2)
        ((ht_bex_sd hθW hθReg hnt
            (ht_bex_sd hθW hθReg hωt
              (ht_bex_sd hθW hθReg hωt
                (ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ h2t
                    (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2)
                      (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))
                  (hC.shiftN 7))))).or
         (((ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 0) h0t (hC.shiftN 4)).and
            (hch_ok (htt_snoc_sd hθW hθReg hωθ (HThetaTerm.var 0) h0t))).or
          ((ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 0) h1t (hC.shiftN 4)).and
            (ht_ball_sd hθW hθReg hωt
              (ht_bex_sd hθW hθReg (HThetaTerm.var 4)
                ((HThetaFormula.eq (HThetaTerm.var 0)
                    (htt_snoc_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1))).and
                  (ht_bex_sd hθW hθReg (HThetaTerm.var 4)
                    (ht_bex_sd hθW hθReg (HThetaTerm.var 0)
                      ((ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 1)
                          (HThetaTerm.var 5)).and
                        (ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
                          (HThetaTerm.var 5)))))))))))))))))
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
  refine (hdet.and (hwf.and hrank)).of_iff fun ρ hρ ↦ ?_
  have hCm := ((mem_heredCardLtIn hθW hθReg.1).mp (hC.mem ρ hρ)).1
  have hCH := hC.mem ρ hρ
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hd, hw, D, hDH, α, hαH, r, hrH, hord, hrf, hd0, hall⟩
    have hDm := ((mem_heredCardLtIn hθW hθReg.1).mp hDH).1
    have hαm := ((mem_heredCardLtIn hθW hθReg.1).mp hαH).1
    have hrm := ((mem_heredCardLtIn hθW hθReg.1).mp hrH).1
    refine ⟨fun s _ y1 _ y2 _ h1 h2 ↦
        hd s (hH _ (hH _ (hH _ hCH h1) (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl))
          y1 (hH _ (hH _ (hH _ hCH h1) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          y2 (hH _ (hH _ (hH _ hCH h2) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          ⟨h1, h2⟩,
      fun w hwm ↦ by
        obtain ⟨s, _, y, _, hwe, hsf, hdl, ht⟩ := hw w hwm
        have hsm := TransitiveModel.trans (TransitiveModel.trans
          (hwe ▸ TransitiveModel.trans hCm hwm) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hym := TransitiveModel.trans (TransitiveModel.trans
          (hwe ▸ TransitiveModel.trans hCm hwm) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨s, hsm, y, hym, hwe, hsf, hdl, ht⟩,
      D, hDm, α, hαm, r, hrm, hord, hrf, hd0, fun s hs ↦ ?_⟩
    rcases hall s hs with ⟨i, hi, j, hj, b, hb, hc⟩ |
      ⟨hc0, st, hst, hste, γ, hγ, γ', hγ', hsγ, hstγ⟩ | ⟨hc1, hch⟩
    · exact Or.inl ⟨i, hi, j, hj, b, hb, hc⟩
    · rw [hste] at hst hstγ
      exact Or.inr (Or.inl ⟨hc0, _, hst, rfl, γ, hγ, γ', hγ', hsγ, hstγ⟩)
    · refine Or.inr (Or.inr ⟨hc1, fun m hm ↦ ?_⟩)
      obtain ⟨st, hst, hste, γ, hγ, γ', hγ', hsγ, hstγ⟩ := hch m hm
      rw [hste] at hst hstγ
      exact ⟨_, hst, rfl, γ, hγ, γ', hγ', hsγ, hstγ⟩
  · intro hwfC
    obtain ⟨A, _, hEv⟩ := (isWFCode_iff_exists_hasEval hCm).mp hwfC
    obtain ⟨E, hEm, α₀, hα₀, rk, hrkm, hce, hd0, _⟩ := hasEval_countable_rank hEv
    have hDsub : dom E ⊆ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
      rcases hce.node s hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _⟩ | ⟨hc, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hEv.1 hc)).1
    have hDH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (dom_mem hEm) hfsH hDsub
    have hαH := ordinal_mem_heredCardLtIn hθW hθReg.1 (hθReg.1.1.isTransitive.mem_trans hα₀ h1θ)
    have hrf : ZFSet.IsFunc (dom E) α₀ rk :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          exact ZFSet.pair_mem_prod.mpr ⟨ha,
            (apply_eq_of_mem hce.rFun hz).symm ▸ hce.rank_mem a ha⟩,
        fun a ha ↦ ⟨apply rk a, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ha),
          fun b hb ↦ (apply_eq_of_mem hce.rFun hb).symm⟩⟩
    have hrH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hrkm
      (prod_mem_heredCardLtIn hθW hθReg hωθ hDH hαH) hrf.1
    refine ⟨fun s hs _ _ _ _ ⟨h1, h2⟩ ↦ hwfC.1 s
        ((mem_heredCardLtIn hθW hθReg.1).mp hs).1
        _ (TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCm h1)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        _ (TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCm h2)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) h1 h2,
      fun w hwm ↦ by
        obtain ⟨s, _, y, _, he, hsf, hdl, ht⟩ := hwfC.2.1 w hwm
        have hsH := hH _ (hH _ (he ▸ hH _ hCH hwm) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hyH := hH _ (hH _ (he ▸ hH _ hCH hwm) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨s, hsH, y, hyH, he, hsf, hdl, ht⟩,
      dom E, hDH, α₀, hαH, rk, hrH, hce.ord, hrf, hd0, fun s hs ↦ ?_⟩
    rcases hce.node s hs with ⟨i, hi, j, hj, b, _, hc, _⟩ | ⟨hc, hst, hlt, _⟩ | ⟨hc, hch, _⟩
    · have hbω : b ∈ ZFSet.omega.{u} := by
        have hpr := (ZFSet.pair_mem_prod.mp (hEv.1 hc)).2
        rcases ZFSet.mem_union.mp hpr with h01 | h2'
        · exfalso; rcases ZFSet.mem_pair.mp h01 with h0' | h1'
          · have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
                (ZFSet.pair i (ZFSet.pair j b)) := ZFSet.mem_pair.mpr (.inl rfl)
            rw [h0'] at hm; exact ZFSet.notMem_empty _ hm
          · have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
                (ZFSet.pair i (ZFSet.pair j b)) := ZFSet.mem_pair.mpr (.inl rfl)
            rw [h1'] at hm
            exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm ▸ ZFSet.mem_singleton.mpr rfl)
        · obtain ⟨_, _, _, _, _, b', hb', he'⟩ := ZFSet.mem_sep.mp h2'
          exact (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he').2).2)).2 ▸ hb'
      exact Or.inl ⟨i, hi, j, hj, b, hbω, hc⟩
    · exact Or.inr (Or.inl ⟨hc, snocSeq s (zfNat 0), hst, rfl,
        apply rk s, apply_mem_codomain hrf hs, apply rk (snocSeq s (zfNat 0)), hlt,
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hs),
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hst)⟩)
    · refine Or.inr (Or.inr ⟨hc, fun m hm ↦ ?_⟩)
      obtain ⟨hst, hlt⟩ := hch m hm
      exact ⟨snocSeq s m, hst, rfl,
        apply rk s, apply_mem_codomain hrf hs, apply rk (snocSeq s m), hlt,
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hs),
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hst)⟩

/-- Helper: `ZFSet.prod A B ∈ N` when `A, B ∈ N`. -/
private theorem elemSubmodel_prod_sd {W : Set ZFSet.{u}} [TransitiveModel W] {θ N A B : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) (hBN : B ∈ N) : ZFSet.prod A B ∈ N := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hPH := prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hAN) (hEl.1 hBN)
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ z ∈ heredCardLtIn W θ, z ∈ ρ 0 ↔ ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b :=
    HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (ht_bex_sd hθW hθReg (HThetaTerm.var 2)
        (ht_bex_sd hθW hθReg (HThetaTerm.var 4)
          (HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))))
  obtain ⟨P', hP'N, hP'R⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := [A, B]) (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
                      · exact hAN
                      · exact (List.mem_singleton.mp hx) ▸ hBN)
    ⟨∅, h0N⟩ ⟨ZFSet.prod A B, hPH, fun _ _ ↦ ZFSet.mem_prod⟩
  exact (ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn W θ
    · exact (hP'R z hz).trans ZFSet.mem_prod.symm
    · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hP'N) h)).elim, fun h ↦ (hz (hH _ hPH h)).elim⟩) ▸ hP'N

/-- Helper: `powersetIn W A ∈ N` when `A ∈ N` and `powersetIn W A ∈ H(θ)^W`. -/
private theorem elemSubmodel_powersetIn_sd {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ N A : ZFSet.{u}} (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) (hpH : TransitiveModel.powersetIn W A ∈ heredCardLtIn W θ) :
    TransitiveModel.powersetIn W A ∈ N := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hAM := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hAN)).1
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ B ∈ heredCardLtIn W θ, B ∈ ρ 0 ↔ ∀ x ∈ B, x ∈ ρ 1 :=
    HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (ht_ball_sd hθW hθReg (HThetaTerm.var 0) (HThetaFormula.mem (HThetaTerm.var 0)
        (HThetaTerm.var 3))))
  have hiff : ∀ B ∈ heredCardLtIn W θ,
      B ∈ TransitiveModel.powersetIn W A ↔ ∀ x ∈ B, x ∈ A := fun B hBH ↦ by
    rw [mem_powersetIn hAM]; exact and_iff_right ((mem_heredCardLtIn hθW hθReg.1).mp hBH).1
  obtain ⟨P', hP'N, hP'R⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := [A]) (by intro x hx; exact (List.mem_singleton.mp hx) ▸ hAN)
    ⟨∅, h0N⟩ ⟨TransitiveModel.powersetIn W A, hpH, hiff⟩
  exact (ZFSet.ext fun B ↦ by
    by_cases hB : B ∈ heredCardLtIn W θ
    · exact (hP'R B hB).trans (hiff B hB).symm
    · exact ⟨fun h ↦ (hB (hH _ (hEl.1 hP'N) h)).elim, fun h ↦ (hB (hH _ hpH h)).elim⟩) ▸ hP'N

/-- Helper: `tuples W X (zfNat n) ∈ N` when `X, zfNat n ∈ N`. -/
private theorem tuples_mem_elem {W : Set ZFSet.{u}} [TransitiveModel W] {θ N X : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N) (hXN : X ∈ N) (n : ℕ) (hnN : zfNat.{u} n ∈ N) :
    tuples W X (zfNat n) ∈ N := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hXM := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hXN)).1
  have hnv := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hnN)).1
  have hTm : tuples W X (zfNat n) ∈ W := tuples_mem _ hXM _ hnv
  have hTH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hTm
    (finSeqs_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hXN))
    (fun z hz ↦ mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
      (mem_tuples hXM (zfNat_mem_omega n)).mp hz⟩)
  have hisF := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.var 3) (HThetaTerm.var 2) (HThetaTerm.var 0)
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ y ∈ heredCardLtIn W θ, y ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 2) (ρ 1) y :=
    HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (hisF.of_iff fun _ _ ↦ Iff.rfl))
  obtain ⟨T', hT'N, hT'R⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := [X, zfNat n]) (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
                            · exact hXN
                            · exact (List.mem_singleton.mp hx) ▸ hnN)
    ⟨zfNat n, hnN⟩ ⟨tuples W X (zfNat n), hTH, fun y _ ↦ mem_tuples hXM (zfNat_mem_omega n)⟩
  have heq : T' = tuples W X (zfNat n) := ZFSet.ext fun y ↦ by
    by_cases hy : y ∈ heredCardLtIn W θ
    · exact (hT'R y hy).trans (mem_tuples hXM (zfNat_mem_omega n)).symm
    · exact ⟨fun h ↦ (hy (hH _ (hEl.1 hT'N) h)).elim, fun h ↦ (hy (hH _ hTH h)).elim⟩
  exact heq ▸ hT'N

/-- `finSeqs ω ∈ N`, `codeLabel (zfNat n) ∈ N`, and `codeBase (zfNat n) ∈ N`
for any `N ≺ H(θ)^W` containing `∅, ω`. -/
private theorem codeBase_parts_mem_N {W : Set ZFSet.{u}} [TransitiveModel W] {θ N : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hωN : ZFSet.omega.{u} ∈ N) (n : ℕ) :
    finSeqs ZFSet.omega.{u} ∈ N ∧ codeLabel.{u} (zfNat n) ∈ N ∧ codeBase.{u} (zfNat n) ∈ N := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hnatN : ∀ k : ℕ, zfNat.{u} k ∈ N := fun k ↦ by
    induction k with
    | zero => exact h0N
    | succ k ih => exact elemSubmodel_insert_mem hθW hθReg hωθ hEl ih ih
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hωN)
    have hisF := HThetaFormula.app₃
      (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
      (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1)
    have hfm : HThetaFormula W θ fun ρ ↦
        ∀ s ∈ heredCardLtIn W θ, s ∈ ρ 0 ↔ ∃ k ∈ ρ 1, ZFSet.IsFunc k (ρ 1) s :=
      HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        (ht_bex_sd hθW hθReg (HThetaTerm.var 2) hisF))
    obtain ⟨S', hS'N, hS'R⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
      (l := [ZFSet.omega.{u}]) (by intro x hx; exact (List.mem_singleton.mp hx) ▸ hωN)
      ⟨∅, h0N⟩ ⟨finSeqs ZFSet.omega.{u}, hfsH, fun _ _ ↦ mem_finSeqs⟩
    exact (ZFSet.ext fun s ↦ by
      by_cases hs : s ∈ heredCardLtIn W θ
      · exact (hS'R s hs).trans mem_finSeqs.symm
      · exact ⟨fun h ↦ (hs (hH _ (hEl.1 hS'N) h)).elim, fun h ↦ (hs (hH _ hfsH h)).elim⟩) ▸ hS'N
  have hclN : codeLabel.{u} (zfNat n) ∈ N := by
    have hfm : HThetaFormula W θ fun ρ ↦
        ∀ y ∈ heredCardLtIn W θ, y ∈ ρ 0 ↔
          y = ρ 1 ∨ y = ρ 2 ∨ ∃ i ∈ ρ 3, ∃ j ∈ ρ 4, ∃ k ∈ ρ 4,
            y = ZFSet.pair (ρ 5) (ZFSet.pair i (ZFSet.pair j k)) :=
      HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 2)).or
         ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 3)).or
          (ht_bex_sd hθW hθReg (HThetaTerm.var 4)
            (ht_bex_sd hθW hθReg (HThetaTerm.var 6)
              (ht_bex_sd hθW hθReg (HThetaTerm.var 7)
                (HThetaFormula.eq (HThetaTerm.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 9)
                    (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2)
                      (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1)
                        (HThetaTerm.var 0)))))))))))
    have hmem_cl : ∀ y, y ∈ codeLabel.{u} (zfNat n) ↔
        y = zfNat 0 ∨ y = zfNat 1 ∨ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun y ↦ by
      unfold codeLabel; rw [ZFSet.mem_union, ZFSet.mem_pair, ZFSet.mem_sep]
      constructor
      · rintro ((rfl | rfl) | ⟨_, h⟩)
        · exact .inl rfl
        · exact .inr (.inl rfl)
        · exact .inr (.inr h)
      · rintro (rfl | rfl | ⟨i, hi, j, hj, k, hk, he⟩)
        · exact .inl (.inl rfl)
        · exact .inl (.inr rfl)
        · exact .inr ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
            i, hi, j, hj, k, hk, he⟩
    have hclH : codeLabel.{u} (zfNat n) ∈ heredCardLtIn W θ := by
      have hP := prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hωN)
        (prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN n))
          (prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 hωN) (hEl.1 hωN)))
      exact subset_mem_heredCardLtIn_of_mem hθW hθReg.1
        (codeLabel_mem (V := W) (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
        (union_mem_heredCardLtIn hθW hθReg hωθ
          (insert_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN 0))
            (singleton_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN 1)))) hP)
        (fun _ hz ↦ by
          unfold codeLabel at hz
          rcases ZFSet.mem_union.mp hz with h | h
          · exact ZFSet.mem_union.mpr (.inl h)
          · exact ZFSet.mem_union.mpr (.inr (ZFSet.sep_subset h)))
    obtain ⟨L', hL'N, hL'R⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
      (l := [zfNat 0, zfNat 1, zfNat n, ZFSet.omega.{u}, zfNat 2])
      (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
          · exact hnatN 0
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hnatN 1
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hnatN n
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hωN
          · exact (List.mem_singleton.mp hx) ▸ hnatN 2)
      ⟨∅, h0N⟩ ⟨codeLabel (zfNat n), hclH, fun y _ ↦ hmem_cl y⟩
    exact (ZFSet.ext fun y ↦ by
      by_cases hy : y ∈ heredCardLtIn W θ
      · exact (hL'R y hy).trans (hmem_cl y).symm
      · exact ⟨fun h ↦ (hy (hH _ (hEl.1 hL'N) h)).elim, fun h ↦ (hy (hH _ hclH h)).elim⟩) ▸ hL'N
  exact ⟨hfsN, hclN, elemSubmodel_prod_sd hθW hθReg hωθ hEl h0N hfsN hclN⟩

set_option linter.longDeclaration false in
/-- `unroName P τ ∈ N` when `τ ∈ N`, `P.P, P.le ∈ N`, and `𝒫^M(P.P) ∈ H(θ)^M`. -/
private theorem unroName_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hpowP : TransitiveModel.powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hτN : τ ∈ N) (hτn : IsName (CaptureTheta.roPoset P).P τ) :
    Tools.unroName P τ ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hro_H : Tools.roCarrier P ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (Tools.roCarrier_mem P) hpowP ZFSet.sep_subset
  have hro_N : Tools.roCarrier P ∈ N := by
    have hpowN := elemSubmodel_powersetIn_sd hθM hθReg hωθ hEl h0N hPN hpowP
    have hfm : HThetaFormula M.carrier θ fun ρ ↦
        ∀ A ∈ heredCardLtIn M.carrier θ, A ∈ ρ 0 ↔
          A ∈ ρ 1 ∧ A ≠ ρ 2 ∧
          ∀ p ∈ ρ 3, (∀ q ∈ ρ 3, ZFSet.pair q p ∈ ρ 4 →
            ∃ a ∈ A, ∃ z ∈ ρ 3, ZFSet.pair z q ∈ ρ 4 ∧ ZFSet.pair z a ∈ ρ 4) → p ∈ A :=
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
         ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 3)).not.and
          (ht_ball_sd hθM hθReg (HThetaTerm.var 4)
            ((ht_ball_sd hθM hθReg (HThetaTerm.var 5)
              ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                  (HThetaTerm.var 7)).imp
                (ht_bex_sd hθM hθReg (HThetaTerm.var 2)
                  (ht_bex_sd hθM hθReg (HThetaTerm.var 7)
                    ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 2)
                        (HThetaTerm.var 9)).and
                     (ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                        (HThetaTerm.var 9))))))).imp
              (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)))))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, ne_eq]
    have hmem_ro : ∀ A, A ∈ Tools.roCarrier P ↔
        A ∈ TransitiveModel.powersetIn M.carrier P.P ∧ A ≠ ∅ ∧
        ∀ p ∈ P.P, (∀ q ∈ P.P, P.Le q p →
          ∃ a ∈ A, ∃ z ∈ P.P, P.Le z q ∧ P.Le z a) → p ∈ A := fun A ↦ by
      simp only [Tools.mem_roCarrier, mem_powersetIn P.P_mem, Tools.IsRegular, ForcingPoset.Compat]
      exact ⟨fun ⟨hAm, hAs, hne, hreg⟩ ↦ ⟨⟨hAm, hAs⟩, hne, fun p hp hq ↦ hreg p hp fun q hqP hle ↦
          let ⟨a, ha, z, h1, h2, h3⟩ := hq q hqP hle; ⟨a, ha, z, h1, h2, h3⟩⟩,
        fun ⟨⟨hAm, hAs⟩, hne, hreg⟩ ↦ ⟨hAm, hAs, hne, fun p hp hq ↦ hreg p hp fun q hqP hle ↦
          let ⟨a, ha, z, h1, h2, h3⟩ := hq q hqP hle; ⟨a, ha, z, h1, h2, h3⟩⟩⟩
    obtain ⟨R', hR'N, hR'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [TransitiveModel.powersetIn M.carrier P.P, ∅, P.P, P.le])
      (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
          · exact hpowN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact h0N
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hPN
          · exact (List.mem_singleton.mp hx) ▸ hLN)
      ⟨∅, h0N⟩ ⟨Tools.roCarrier P, hro_H, fun A _ ↦ hmem_ro A⟩
    exact (ZFSet.ext fun A ↦ by
      by_cases hA : A ∈ heredCardLtIn M.carrier θ
      · exact (hR'R A hA).trans (hmem_ro A).symm
      · exact ⟨fun h ↦ (hA (hH _ (hEl.1 hR'N) h)).elim, fun h ↦ (hA (hH _ hro_H h)).elim⟩) ▸ hR'N
  -- Build the `M`-internal graph `F` of `unroName P` on `tc {τ}` via `IsUA`.
  have hτH := hEl.1 hτN
  have htcH : tc {τ} ∈ heredCardLtIn M.carrier θ :=
    tc_mem_heredCardLtIn hθM hθReg.1 (singleton_mem_heredCardLtIn hθM hθReg hωθ hτH)
  have hτ_in_tc : τ ∈ tc {τ} := subset_tc {τ} (ZFSet.mem_singleton.mpr rfl)
  have htc_m : tc {τ} ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp htcH).1
  let IsUA (G : ZFSet.{u}) : Prop :=
    IsFunction G ∧ (∀ x ∈ dom G, ∀ σ ∈ dom x, σ ∈ dom G) ∧
    (∀ x ∈ dom G, ∀ z, z ∈ apply G x ↔
      ∃ σ ∈ dom x, ∃ A ∈ Tools.roCarrier P, ∃ p ∈ A,
        ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply G σ) p)
  have hAgree : ∀ G, IsUA G → ∀ x ∈ dom G, apply G x = Tools.unroName P x := by
    intro G hG x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      refine ZFSet.ext fun z ↦ (hG.2.2 x hx z).trans ?_
      rw [Tools.mem_unroName P]
      constructor
      · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
        exact ⟨σ, A, p, hσA, hAro, hpA, by
          rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hG.2.1 x hx σ hσd) rfl]⟩
      · rintro ⟨σ, A, p, hσA, hAro, hpA, rfl⟩
        have hσd := mem_dom.mpr ⟨A, hσA⟩
        exact ⟨σ, hσd, A, hAro, p, hpA, hσA, by
          rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hG.2.1 x hx σ hσd) rfl]⟩
  have hdef_ua : Definable1 M.carrier IsUA := by
    have _ := Tools.roCarrier_mem P
    have hdm : ∀ {a f : ZFSet.{u}}, f ∈ M.carrier →
        ((∃ b ∈ M.carrier, ZFSet.pair a b ∈ f) ↔ a ∈ dom f) := fun {a f} hf ↦ by
      rw [mem_dom]
      exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
        fun ⟨b, hb⟩ ↦ ⟨b, TransitiveModel.trans (ran_mem hf) (mem_ran.mpr ⟨a, hb⟩), hb⟩⟩
    have h1 : Definable1 M.carrier IsFunction := by
      have hT := TransitiveModel.trans (M := M.carrier)
      have hN := TransitiveModel.nonempty (M := M.carrier)
      have h : Definable1 M.carrier fun G ↦
          (∀ p ∈ G, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, p = ZFSet.pair a b) ∧
          (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
            ZFSet.pair a b₁ ∈ G → ZFSet.pair a b₂ ∈ G → b₁ = b₂) :=
        ((DefinablePred.ball hT 0
          (DefinablePred.ex (DefinablePred.ex
            (Delta0Pred.isPair hT hN 1 0 2).toDefinable))).and
         (DefinablePred.all (DefinablePred.all (DefinablePred.all
           ((Delta0Pred.pair_mem hT hN 2 1 3).toDefinable.imp
            ((Delta0Pred.pair_mem hT hN 2 0 3).toDefinable.imp
              (DefinablePred.eq hN 1 0))))))).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
      exact h.of_iff fun ρ hρ ↦ by
        unfold IsFunction
        refine and_congr ?_ ?_
        · exact forall₂_congr fun p hp ↦
            let hpM := TransitiveModel.trans (hρ 0) hp
            ⟨fun ⟨a, _, b, _, hab⟩ ↦ ⟨a, b, hab⟩,
             fun ⟨a, b, hab⟩ ↦
               have hab' := hab ▸ hpM
               ⟨a, TransitiveModel.trans (TransitiveModel.trans hab'
                   (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
                b, TransitiveModel.trans (TransitiveModel.trans hab'
                   (ZFSet.mem_pair.mpr (.inr rfl)))
                   (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hab⟩⟩
        · exact ⟨fun hh a b₁ b₂ h1 h2 ↦
              have ha := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h1) (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
              have hb1 := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h1) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              have hb2 := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h2) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              hh a ha b₁ hb1 b₂ hb2 h1 h2,
            fun hh a _ b₁ _ b₂ _ h1 h2 ↦ hh a b₁ b₂ h1 h2⟩
    have h2 : Definable1 M.carrier fun G ↦ ∀ x ∈ dom G, ∀ σ ∈ dom x, σ ∈ dom G := by
      have h : Definable1 M.carrier fun G ↦
          ∀ x ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair x y ∈ G) →
            ∀ σ ∈ M.carrier, (∃ A ∈ M.carrier, ZFSet.pair σ A ∈ x) →
              ∃ u ∈ M.carrier, ZFSet.pair σ u ∈ G := by zfdef
      exact h.of_iff fun ρ hρ ↦
        ⟨fun hh x hx σ hσ ↦ (hdm (hρ 0)).mp (hh x (TransitiveModel.trans (dom_mem (hρ 0)) hx)
            ((hdm (hρ 0)).mpr hx) σ (TransitiveModel.trans (dom_mem (TransitiveModel.trans
              (dom_mem (hρ 0)) hx)) hσ) ((hdm (TransitiveModel.trans (dom_mem (hρ 0)) hx)).mpr hσ)),
         fun hh x hxm hx σ hσm hσ ↦ (hdm (hρ 0)).mpr
            (hh x ((hdm (hρ 0)).mp hx) σ ((hdm hxm).mp hσ))⟩
    have h3 : Definable1 M.carrier fun G ↦
        ∀ x ∈ M.carrier, ∀ ux ∈ M.carrier, ZFSet.pair x ux ∈ G →
          ∀ z ∈ M.carrier, z ∈ ux ↔
            ∃ σ ∈ M.carrier, ∃ A ∈ Tools.roCarrier P, ∃ p ∈ A,
              ZFSet.pair σ A ∈ x ∧ ∃ uσ ∈ M.carrier, ZFSet.pair σ uσ ∈ G ∧
                z = ZFSet.pair uσ p := by
      exact (DefinablePred.all (DefinablePred.all
        ((Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.imp
          (DefinablePred.all (DefinablePred.iff
            (DefinablePred.mem TransitiveModel.nonempty 0 1)
            (DefinablePred.ex (DefinablePred.bex_const TransitiveModel.trans
              (Tools.roCarrier_mem P)
              (DefinablePred.bex TransitiveModel.trans 0
                ((Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty
                    2 1 5).toDefinable.and
                 (DefinablePred.ex
                   ((Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty
                       3 0 7).toDefinable.and
                    (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty
                      0 1 4).toDefinable))))))))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    exact (h1.and (h2.and h3)).of_iff fun ρ hρ ↦
      and_congr_right fun hfn ↦ and_congr_right fun hcl ↦ by
        constructor
        · intro hall x hx z
          have hxm := TransitiveModel.trans (dom_mem (hρ 0)) hx
          have hxu := pair_apply_mem hfn hx
          have huxm := apply_mem (hρ 0) hxm
          by_cases hzm : z ∈ M.carrier
          · rw [hall x hxm (apply (ρ 0) x) huxm hxu z hzm]
            constructor
            · rintro ⟨σ, _, A, hAro, p, hpA, hσA, uσ, _, hσu, rfl⟩
              exact ⟨σ, mem_dom.mpr ⟨A, hσA⟩, A, hAro, p, hpA, hσA,
                by rw [apply_eq_of_mem hfn hσu]⟩
            · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
              have hσm := TransitiveModel.trans (dom_mem hxm) hσd
              exact ⟨σ, hσm, A, hAro, p, hpA, hσA, apply (ρ 0) σ, apply_mem (hρ 0) hσm,
                pair_apply_mem hfn (hcl x hx σ hσd), rfl⟩
          · constructor
            · intro h; exact (hzm (TransitiveModel.trans huxm h)).elim
            · rintro ⟨σ, hσd, A, hAro, p, hpA, _, rfl⟩
              have hσm := TransitiveModel.trans (dom_mem hxm) hσd
              have hpm := TransitiveModel.trans (TransitiveModel.trans (Tools.roCarrier_mem P)
                hAro) hpA
              exact (hzm (pair_mem (apply_mem (hρ 0) hσm) hpm)).elim
        · intro hall x hxm ux huxm hxu z _
          have hx := mem_dom.mpr ⟨ux, hxu⟩
          have heq_u := apply_eq_of_mem hfn hxu
          rw [← heq_u, hall x hx z]
          constructor
          · rintro ⟨σ, hσd, A, hAro, p, hpA, hσA, rfl⟩
            have hσm := TransitiveModel.trans (dom_mem hxm) hσd
            exact ⟨σ, hσm, A, hAro, p, hpA, hσA, apply (ρ 0) σ, apply_mem (hρ 0) hσm,
              pair_apply_mem hfn (hcl x hx σ hσd), rfl⟩
          · rintro ⟨σ, _, A, hAro, p, hpA, hσA, uσ, _, hσu, rfl⟩
            exact ⟨σ, mem_dom.mpr ⟨A, hσA⟩, A, hAro, p, hpA, hσA,
              by rw [apply_eq_of_mem hfn hσu]⟩
  have hex_F : ∃ F ∈ M.carrier, IsUA F ∧ τ ∈ dom F ∧ (∀ x ∈ dom F, x ∈ tc {τ}) := by
    have hEx_all : ∀ x ∈ M.carrier, ∃ G ∈ M.carrier, IsUA G ∧ x ∈ dom G := by
      intro x hxM
      induction hr : x.rank using WellFoundedLT.induction generalizing x with
      | ind α ih =>
        have hPDef : Definable2 M.carrier fun σ G ↦ IsUA G ∧ σ ∈ dom G := by
          have hd : Definable2 M.carrier fun σ G ↦
              IsUA G ∧ ∃ u ∈ M.carrier, ZFSet.pair σ u ∈ G := by zfdef [hdef_ua]
          exact hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨u, _, hu⟩ ↦ mem_dom.mpr ⟨u, hu⟩,
             fun h ↦ let ⟨u, hu⟩ := mem_dom.mp h
               ⟨u, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hu⟩), hu⟩⟩
        obtain ⟨B, hBM, hB⟩ := collection_of_definable hPDef (dom_mem hxM)
          fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ
            (TransitiveModel.trans (dom_mem hxM) hσ) rfl
        let B' := ZFSet.sep IsUA B
        let F₀ := ZFSet.sUnion B'
        have hB'M : B' ∈ M.carrier := sep_mem_of_definable hdef_ua hBM
        have hF₀M : F₀ ∈ M.carrier := sUnion_mem hB'M
        have hF₀fn : IsFunction F₀ :=
          ⟨fun p hp ↦ let ⟨G, hGB', hpG⟩ := ZFSet.mem_sUnion.mp hp
              (ZFSet.mem_sep.mp hGB').2.1.1 p hpG,
           fun a b₁ b₂ h₁ h₂ ↦ by
              obtain ⟨G₁, hG₁, hp₁⟩ := ZFSet.mem_sUnion.mp h₁
              obtain ⟨G₂, hG₂, hp₂⟩ := ZFSet.mem_sUnion.mp h₂
              rw [← apply_eq_of_mem (ZFSet.mem_sep.mp hG₁).2.1 hp₁,
                  ← apply_eq_of_mem (ZFSet.mem_sep.mp hG₂).2.1 hp₂,
                  hAgree G₁ (ZFSet.mem_sep.mp hG₁).2 a (mem_dom.mpr ⟨b₁, hp₁⟩),
                  hAgree G₂ (ZFSet.mem_sep.mp hG₂).2 a (mem_dom.mpr ⟨b₂, hp₂⟩)]⟩
        have hdom_sub : ∀ G ∈ B', dom G ⊆ dom F₀ := fun G hGB' a ha ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp ha
          exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨G, hGB', hb⟩⟩
        have hF₀_app : ∀ a ∈ dom F₀, apply F₀ a = Tools.unroName P a := fun a ha ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp ha
          obtain ⟨G, hGB', hbG⟩ := ZFSet.mem_sUnion.mp hb
          rw [apply_eq_of_mem hF₀fn hb, ← apply_eq_of_mem (ZFSet.mem_sep.mp hGB').2.1 hbG,
            hAgree G (ZFSet.mem_sep.mp hGB').2 a (mem_dom.mpr ⟨b, hbG⟩)]
        have hF₀_cl : ∀ a ∈ dom F₀, ∀ σ ∈ dom a, σ ∈ dom F₀ := fun a ha σ hσ ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp ha
          obtain ⟨G, hGB', hbG⟩ := ZFSet.mem_sUnion.mp hb
          exact hdom_sub G hGB' ((ZFSet.mem_sep.mp hGB').2.2.1 a (mem_dom.mpr ⟨b, hbG⟩) σ hσ)
        have hF₀_eq : ∀ a ∈ dom F₀, ∀ z, z ∈ apply F₀ a ↔
            ∃ σ ∈ dom a, ∃ A ∈ Tools.roCarrier P, ∃ p ∈ A,
              ZFSet.pair σ A ∈ a ∧ z = ZFSet.pair (apply F₀ σ) p := fun a ha z ↦ by
          rw [hF₀_app a ha, Tools.mem_unroName P]
          exact ⟨fun ⟨σ, A, p, hσA, hAro, hpA, he⟩ ↦
              let hσd := mem_dom.mpr ⟨A, hσA⟩
              ⟨σ, hσd, A, hAro, p, hpA, hσA,
                by rw [hF₀_app σ (hF₀_cl a ha σ hσd)]; exact he⟩,
            fun ⟨σ, hσd, A, hAro, p, hpA, hσA, he⟩ ↦
              ⟨σ, A, p, hσA, hAro, hpA,
                by rw [← hF₀_app σ (hF₀_cl a ha σ hσd)]; exact he⟩⟩
        by_cases hxF : x ∈ dom F₀
        · exact ⟨F₀, hF₀M, ⟨hF₀fn, hF₀_cl, hF₀_eq⟩, hxF⟩
        · have hdom_x : ∀ σ ∈ dom x, σ ∈ dom F₀ := fun σ hσ ↦ by
            obtain ⟨G, hGB, hGa, hσG⟩ := hB σ hσ
            exact hdom_sub G (ZFSet.mem_sep.mpr ⟨hGB, hGa⟩) hσG
          let ux := Tools.unroName P x
          have huxm := Tools.unroName_mem P hxM
          have hFn' : IsFunction (insert (ZFSet.pair x ux) F₀) :=
            ⟨fun p hp ↦ by
                rcases ZFSet.mem_insert_iff.mp hp with rfl | hp'
                · exact ⟨x, ux, rfl⟩
                · exact hF₀fn.1 p hp',
             fun a' b₁ b₂ h₁ h₂ ↦ by
                rcases ZFSet.mem_insert_iff.mp h₁ with e1 | h1' <;>
                rcases ZFSet.mem_insert_iff.mp h₂ with e2 | h2'
                · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
                · exact (hxF ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h2'⟩)).elim
                · exact (hxF ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h1'⟩)).elim
                · exact hF₀fn.2 a' b₁ b₂ h1' h2'⟩
          have hap_old : ∀ σ ∈ dom F₀,
              apply (insert (ZFSet.pair x ux) F₀) σ = apply F₀ σ := fun σ hσ ↦
            apply_eq_of_mem hFn' (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn hσ))
          refine ⟨insert (ZFSet.pair x ux) F₀, insert_mem (pair_mem hxM huxm) hF₀M,
            ⟨hFn', fun a ha σ hσ ↦ by
                obtain ⟨b, hb⟩ := mem_dom.mp ha
                rcases ZFSet.mem_insert_iff.mp hb with he | hb'
                · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
                  obtain ⟨c, hc⟩ := mem_dom.mp (hdom_x σ hσ)
                  exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
                · obtain ⟨c, hc⟩ := mem_dom.mp (hF₀_cl a (mem_dom.mpr ⟨b, hb'⟩) σ hσ)
                  exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩,
             fun a ha z ↦ by
                obtain ⟨b, hb⟩ := mem_dom.mp ha
                rcases ZFSet.mem_insert_iff.mp hb with he | hb'
                · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                  rw [apply_eq_of_mem hFn' (ZFSet.mem_insert_iff.mpr (.inl rfl)),
                    Tools.mem_unroName P]
                  exact ⟨fun ⟨σ, A, p, hσA, hAro, hpA, he⟩ ↦
                      let hσd := mem_dom.mpr ⟨A, hσA⟩
                      ⟨σ, hσd, A, hAro, p, hpA, hσA,
                        by rw [hap_old σ (hdom_x σ hσd), hF₀_app σ (hdom_x σ hσd)]; exact he⟩,
                    fun ⟨σ, hσd, A, hAro, p, hpA, hσA, he⟩ ↦
                      ⟨σ, A, p, hσA, hAro, hpA, by
                        rw [hap_old σ (hdom_x σ hσd), hF₀_app σ (hdom_x σ hσd)] at he
                        exact he⟩⟩
                · have haF := mem_dom.mpr ⟨b, hb'⟩
                  rw [apply_eq_of_mem hFn' (ZFSet.mem_insert_of_mem _ hb'),
                    ← apply_eq_of_mem hF₀fn hb', hF₀_eq a haF z]
                  exact exists_congr fun σ ↦ and_congr_right fun hσd ↦
                    exists_congr fun A ↦ and_congr_right fun _ ↦
                    exists_congr fun p ↦ and_congr_right fun _ ↦
                    and_congr_right fun _ ↦ by rw [hap_old σ (hF₀_cl a haF σ hσd)]⟩,
            mem_dom.mpr ⟨ux, ZFSet.mem_insert_iff.mpr (.inl rfl)⟩⟩
    obtain ⟨G, hGm, hGua, hτG⟩ := hEx_all τ ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1
    let F := ZFSet.sep (fun p ↦ ∃ x ∈ tc {τ}, ∃ u ∈ ran G, p = ZFSet.pair x u ∧ ZFSet.pair x u ∈ G)
      (ZFSet.prod (tc {τ}) (ran G))
    have hFm : F ∈ M.carrier := sep_mem_of_definable (by
      have _ := ran_mem hGm; zfdef) (prod_mem htc_m (ran_mem hGm))
    have hFf : IsFunction F :=
      ⟨fun p hp ↦ by
          obtain ⟨_, x, _, u, _, rfl, _⟩ := ZFSet.mem_sep.mp hp; exact ⟨x, u, rfl⟩,
       fun a b₁ b₂ h1 h2 ↦ by
          obtain ⟨_, x1, _, u1, _, e1, hm1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, x2, _, u2, _, e2, hm2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          exact hGua.1.2 a b₁ b₂ hm1 hm2⟩
    have hdom_F : ∀ x, x ∈ dom F ↔ x ∈ tc {τ} ∧ x ∈ dom G := fun x ↦ by
      constructor
      · intro hx; obtain ⟨u, hu⟩ := mem_dom.mp hx
        obtain ⟨_, x', hx', _, _, he, hmem⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hx', mem_dom.mpr ⟨u, hmem⟩⟩
      · rintro ⟨hx, hxd⟩; obtain ⟨u, hu⟩ := mem_dom.mp hxd
        exact mem_dom.mpr ⟨u, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hu⟩⟩, x, hx, u, mem_ran.mpr ⟨x, hu⟩,
           rfl, hu⟩⟩
    have hF_app : ∀ x ∈ dom F, apply F x = apply G x := fun x hx ↦ by
      obtain ⟨u, hu⟩ := mem_dom.mp hx
      obtain ⟨_, x', _, u', _, he, hmem⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hFf hu).trans (apply_eq_of_mem hGua.1 hmem).symm
    refine ⟨F, hFm, ⟨hFf, fun x hx σ hσ ↦ ?_, fun x hx z ↦ ?_⟩,
      (hdom_F τ).mpr ⟨hτ_in_tc, hτG⟩, fun x hx ↦ ((hdom_F x).mp hx).1⟩
    · obtain ⟨hxtc, hxG⟩ := (hdom_F x).mp hx
      refine (hdom_F σ).mpr ⟨?_, hGua.2.1 x hxG σ hσ⟩
      obtain ⟨A, hσA⟩ := mem_dom.mp hσ
      exact isTransitive_tc {τ} _ (isTransitive_tc {τ} _ hxtc hσA)
        (ZFSet.mem_pair.mpr (.inl rfl)) |> fun h ↦
          isTransitive_tc {τ} _ h (ZFSet.mem_singleton.mpr rfl)
    · obtain ⟨hxtc, hxG⟩ := (hdom_F x).mp hx
      rw [hF_app x hx, hGua.2.2 x hxG z]
      refine exists_congr fun σ ↦ and_congr_right fun hσd ↦
        exists_congr fun A ↦ and_congr_right fun _ ↦
        exists_congr fun p ↦ and_congr_right fun _ ↦
        and_congr_right fun hσA ↦ by
          have hσF : σ ∈ dom F := (hdom_F σ).mpr
            ⟨isTransitive_tc {τ} _ (isTransitive_tc {τ} _ (isTransitive_tc {τ} _ hxtc hσA)
              (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
             hGua.2.1 x hxG σ hσd⟩
          rw [hF_app σ hσF]
  obtain ⟨F, hFm, hFua, hτF, hFsub⟩ := hex_F
  have hun_eq := hAgree F hFua
  have himg_H : ∀ A ∈ heredCardLtIn M.carrier θ, A ⊆ dom F →
      ZFSet.sep (fun y ↦ ∃ x ∈ A, apply F x = y) (ran F) ⊆ heredCardLtIn M.carrier θ →
      ZFSet.sep (fun y ↦ ∃ x ∈ A, apply F x = y) (ran F) ∈ heredCardLtIn M.carrier θ := by
    intro A hAH hAsd hsubB
    have hAm := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
    obtain ⟨κ, hκθ, f, hfm, hff, hfinj⟩ := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).2
    let B := ZFSet.sep (fun y ↦ ∃ x ∈ A, apply F x = y) (ran F)
    have hBm : B ∈ M.carrier := sep_mem_of_definable
      (by have _ := hFm; zfdef [def_app, app_mem]) (ran_mem hFm)
    have hκO : ZFSet.IsOrdinal κ := hθReg.1.1.mem hκθ
    let g := ZFSet.pairSep (fun y α ↦
        (∃ x ∈ A, apply F x = y ∧ apply f x = α) ∧
        ∀ β ∈ α, ¬ ∃ x ∈ A, apply F x = y ∧ apply f x = β) B κ
    have hgm : g ∈ M.carrier := pairSep_mem (by
      have _ := hFm; have _ := hfm; zfdef [def_app, app_mem]) hBm (TransitiveModel.trans hθM hκθ)
    have hgf : ZFSet.IsFunc B κ g := ⟨Filling.pairSep_subset, fun y hy ↦ by
      obtain ⟨_, x₀, hx₀, hxy₀⟩ := ZFSet.mem_sep.mp hy
      have hex : ∃ α ∈ κ, ∃ x ∈ A, apply F x = y ∧ apply f x = α :=
        ⟨apply f x₀, apply_mem_codomain hff (subset_tc A hx₀), x₀, hx₀, hxy₀, rfl⟩
      have hmin : ∃ α ∈ κ, (∃ x ∈ A, apply F x = y ∧ apply f x = α) ∧
          ∀ β ∈ α, ¬ ∃ x ∈ A, apply F x = y ∧ apply f x = β := by
        have hstep : ∀ γ : Ordinal, ∀ α ∈ κ, α.rank = γ →
            (∃ x ∈ A, apply F x = y ∧ apply f x = α) →
            ∃ α' ∈ κ, (∃ x ∈ A, apply F x = y ∧ apply f x = α') ∧
              ∀ β ∈ α', ¬ ∃ x ∈ A, apply F x = y ∧ apply f x = β := fun γ ↦ by
          induction γ using WellFoundedLT.induction with
          | ind γ ih =>
            intro α hα hr hαp
            by_cases h0 : ∀ β ∈ α, ¬ ∃ x ∈ A, apply F x = y ∧ apply f x = β
            · exact ⟨α, hα, hαp, h0⟩
            · push Not at h0; obtain ⟨β, hβα, hβp⟩ := h0
              exact ih β.rank (hr ▸ ZFSet.rank_lt_of_mem hβα) β (hκO.isTransitive α hα hβα) rfl hβp
        obtain ⟨α, hα, hαp⟩ := hex
        exact hstep α.rank α hα rfl hαp
      obtain ⟨α, hα, hαp, hαm⟩ := hmin
      exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hy, hα, hαp, hαm⟩, fun α' hα' ↦ by
        obtain ⟨_, hα'κ, hα'p, hα'm⟩ := Filling.pair_mem_pairSep.mp hα'
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκO.mem hα) (hκO.mem hα'κ) with hlt | rfl | hgt
        · exact (hα'm α hlt hαp).elim
        · rfl
        · exact (hαm α' hgt hα'p).elim⟩⟩
    have hginj : IsInjection B κ g := ⟨hgf, fun y₁ _ y₂ _ α hα h1 h2 ↦ by
      obtain ⟨_, _, ⟨x₁, hx₁, hFy₁, hfx₁⟩, _⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨_, _, ⟨x₂, hx₂, hFy₂, hfx₂⟩, _⟩ := Filling.pair_mem_pairSep.mp h2
      have hxe := hfinj x₁ (subset_tc A hx₁) x₂ (subset_tc A hx₂) α hα
        (hfx₁ ▸ pair_apply_mem (isFunction_of_isFunc hff)
          (by rw [dom_eq_of_isFunc hff]; exact subset_tc A hx₁))
        (hfx₂ ▸ pair_apply_mem (isFunction_of_isFunc hff)
          (by rw [dom_eq_of_isFunc hff]; exact subset_tc A hx₂))
      rw [← hFy₁, ← hFy₂, hxe]⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hBm hsubB ⟨κ, hκθ, g, hgm, hginj⟩
  have hF_elem_H : ∀ x ∈ dom F, apply F x ∈ heredCardLtIn M.carrier θ := by
    intro x hxF
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      have hxH := hH _ htcH (hFsub x hxF)
      have hdomH := dom_mem_heredCardLtIn_h hθM hθReg.1 hxH
      have hdom_sub : dom x ⊆ dom F := fun σ hσ ↦ hFua.2.1 x hxF σ hσ
      have hB_H := himg_H (dom x) hdomH hdom_sub fun y hy ↦ by
        obtain ⟨_, σ, hσ, rfl⟩ := ZFSet.mem_sep.mp hy
        exact ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hdom_sub hσ) rfl
      have hsub_u : apply F x ⊆ ZFSet.prod
          (ZFSet.sep (fun y ↦ ∃ σ ∈ dom x, apply F σ = y) (ran F)) P.P := fun z hz ↦ by
        obtain ⟨σ, hσd, A, hAro, p, hpA, _, rfl⟩ := (hFua.2.2 x hxF z).mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨σ, pair_apply_mem hFua.1 (hdom_sub hσd)⟩,
            σ, hσd, rfl⟩, (Tools.mem_roCarrier.mp hAro).2.1 hpA⟩
      exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (apply_mem hFm (TransitiveModel.trans (dom_mem hFm) hxF))
        (prod_mem_heredCardLtIn hθM hθReg hωθ hB_H (hEl.1 hPN)) hsub_u
  have hdomF_H : dom F ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (dom_mem hFm) htcH hFsub
  have hranF_H : ran F ∈ heredCardLtIn M.carrier θ := by
    have heq : ZFSet.sep (fun y ↦ ∃ x ∈ dom F, apply F x = y) (ran F) = ran F :=
      ZFSet.ext fun y ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun hy ↦ by
        obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact ZFSet.mem_sep.mpr ⟨hy, x, mem_dom.mpr ⟨y, hx⟩, apply_eq_of_mem hFua.1 hx⟩⟩
    exact heq ▸ himg_H (dom F) hdomF_H (fun _ h ↦ h) fun y hy ↦ by
      obtain ⟨_, x, hx, rfl⟩ := ZFSet.mem_sep.mp hy; exact hF_elem_H x hx
  have hFH : F ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hFm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hdomF_H hranF_H)
      fun p hp ↦ by
        obtain ⟨a, b, rfl⟩ := hFua.1.1 p hp
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hp⟩, mem_ran.mpr ⟨a, hp⟩⟩
  have hfm_ua : HThetaFormula M.carrier θ fun ρ ↦
      (∀ p ∈ ρ 0, ∃ a ∈ heredCardLtIn M.carrier θ, ∃ b ∈ heredCardLtIn M.carrier θ,
        p = ZFSet.pair a b) ∧
      (∀ a ∈ dom (ρ 0), ∀ b₁ ∈ heredCardLtIn M.carrier θ, ∀ b₂ ∈ heredCardLtIn M.carrier θ,
        ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂) ∧
      ρ 1 ∈ dom (ρ 0) ∧
      (∀ x ∈ dom (ρ 0), ∀ σ ∈ dom x, σ ∈ dom (ρ 0)) ∧
      (∀ x ∈ dom (ρ 0), ∀ z ∈ heredCardLtIn M.carrier θ,
        z ∈ apply (ρ 0) x ↔
          ∃ σ ∈ dom x, ∃ A ∈ ρ 2, ∃ p ∈ A,
            ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply (ρ 0) σ) p) := by
    let domT {tf : (ℕ → ZFSet.{u}) → ZFSet.{u}} (t : HThetaTerm M.carrier θ tf) :=
      HThetaTerm.dom hθM hθReg.1 t
    let h1 := ht_ball_sd hθM hθReg (HThetaTerm.var 0)
      (HThetaFormula.ex (HThetaFormula.ex
        (HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))
    let h2 := ht_ball_sd hθM hθReg (domT (HThetaTerm.var 0))
      (HThetaFormula.all (HThetaFormula.all
        ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1) (HThetaTerm.var 3)).imp
         ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 3)).imp
          (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0))))))
    let h3 := HThetaFormula.mem (HThetaTerm.var 1) (domT (HThetaTerm.var 0))
    let h4 := ht_ball_sd hθM hθReg (domT (HThetaTerm.var 0))
      (ht_ball_sd hθM hθReg (domT (HThetaTerm.var 0))
        (HThetaFormula.mem (HThetaTerm.var 0) (domT (HThetaTerm.var 2))))
    let h5 := ht_ball_sd hθM hθReg (domT (HThetaTerm.var 0))
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0)
          (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 2) (HThetaTerm.var 1)))
        (ht_bex_sd hθM hθReg (domT (HThetaTerm.var 1))
          (ht_bex_sd hθM hθReg (HThetaTerm.var 5)
            (ht_bex_sd hθM hθReg (HThetaTerm.var 0)
              ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                  (HThetaTerm.var 4)).and
               (HThetaFormula.eq (HThetaTerm.var 3)
                  (HThetaTerm.pair hθM hθReg hωθ
                    (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 5) (HThetaTerm.var 2))
                    (HThetaTerm.var 0)))))))))
    exact (h1.and (h2.and (h3.and (h4.and h5)))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  have hF_spec : (∀ p ∈ F, ∃ a ∈ heredCardLtIn M.carrier θ, ∃ b ∈ heredCardLtIn M.carrier θ,
        p = ZFSet.pair a b) ∧
      (∀ a ∈ dom F, ∀ b₁ ∈ heredCardLtIn M.carrier θ, ∀ b₂ ∈ heredCardLtIn M.carrier θ,
        ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) ∧
      τ ∈ dom F ∧
      (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
      (∀ x ∈ dom F, ∀ z ∈ heredCardLtIn M.carrier θ,
        z ∈ apply F x ↔ ∃ σ ∈ dom x, ∃ A ∈ Tools.roCarrier P, ∃ p ∈ A,
          ZFSet.pair σ A ∈ x ∧ z = ZFSet.pair (apply F σ) p) :=
    ⟨fun p hp ↦ let ⟨a, b, hab⟩ := hFua.1.1 p hp
        ⟨a, hH _ hdomF_H (mem_dom.mpr ⟨b, hab ▸ hp⟩),
         b, hH _ hranF_H (mem_ran.mpr ⟨a, hab ▸ hp⟩), hab⟩,
     fun a _ b₁ _ b₂ _ h1 h2 ↦ hFua.1.2 a b₁ b₂ h1 h2,
     hτF, hFua.2.1, fun x hx z _ ↦ hFua.2.2 x hx z⟩
  obtain ⟨F', hF'N, hF'1, hF'2, hτF', hF'4, hF'5⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
    hfm_ua (l := [τ, Tools.roCarrier P])
    (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
        · exact hτN
        · exact (List.mem_singleton.mp hz) ▸ hro_N)
    ⟨∅, h0N⟩ ⟨F, hFH, hF_spec⟩
  have hF'H := hEl.1 hF'N
  have hF'fn : IsFunction F' :=
    ⟨fun p hp ↦ let ⟨a, _, b, _, hab⟩ := hF'1 p hp; ⟨a, b, hab⟩,
     fun a b₁ b₂ h1 h2 ↦ hF'2 a (mem_dom.mpr ⟨b₁, h1⟩)
       b₁ (hH _ (Tools.ran_mem_heredCardLtIn_h hθM hθReg.1 hF'H) (mem_ran.mpr ⟨a, h1⟩))
       b₂ (hH _ (Tools.ran_mem_heredCardLtIn_h hθM hθReg.1 hF'H) (mem_ran.mpr ⟨a, h2⟩)) h1 h2⟩
  have hF'ua : IsUA F' := ⟨hF'fn, hF'4, fun x hx z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · exact hF'5 x hx z hz
    · constructor
      · intro h; exact (hz (hH _ (Tools.apply_mem_heredCardLtIn_h hθM hθReg.1 hF'H
          (hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) hx)) h)).elim
      · rintro ⟨σ, hσd, A, hAro, p, hpA, _, rfl⟩
        exact (hz (pair_mem_heredCardLtIn hθM hθReg hωθ
          (Tools.apply_mem_heredCardLtIn_h hθM hθReg.1 hF'H
            (hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) (hF'4 x hx σ hσd)))
          (hH _ (hH _ hro_H hAro) hpA))).elim⟩
  rw [← hAgree F' hF'ua τ hτF']
  exact elemSubmodel_apply_mem_h hθM hθReg hEl hF'N hτN

/-- Density helper: if `r₀ ∈ G_x` and every `P`-generic `G₁ ∋ r₀` places
`t ∈ val (normFilter P G₁) τ`, then `t ∈ evalLaverNice P G_x τ`. -/
private theorem exists_hit_in_Gx_of_dense {M : CTM.{u}}
    {P : ForcingPoset M.carrier} {θ N τ t r₀ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hτN : τ ∈ N) (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hτm : τ ∈ M.carrier)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric P N G_x) (hr₀G : r₀ ∈ G_x)
    (hforce : ∀ G₁, ∀ _hG₁ : IsGeneric P G₁, r₀ ∈ G₁ →
      ∃ w ∈ G₁, ZFSet.pair (check ∅ t) (normElem P.one w) ∈ τ) :
    t ∈ evalLaverNice P G_x τ := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hr₀P := (hGx.subset _ hr₀G).1
  have hr₀N := (hGx.subset _ hr₀G).2
  have htN := finSeqs_sub_N_sd hθM hθReg hωθ hEl h0N t ht
  have hctN := Tools.check_mem_N hθM hθReg hωθ hEl h0N htN
  have hctM : check ∅ t ∈ M.carrier := check_mem (empty_mem _)
    (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht)
  have h1M : P.one ∈ M.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
  have hr₀M : r₀ ∈ M.carrier := TransitiveModel.trans P.P_mem hr₀P
  let D := ZFSet.sep (fun q ↦ ¬ P.Compat q r₀ ∨
    ∃ w ∈ P.P, P.Le q w ∧ ZFSet.pair (check ∅ t) (normElem P.one w) ∈ τ) P.P
  have hDN : D ∈ N := by
    have _ := P.P_mem; have _ := P.le_mem
    have hne_d : Definable2 M.carrier fun ne w ↦ ne = normElem P.one w := by
      have h : Definable2 M.carrier fun ne w ↦
          (w = P.one ∧ ne = ∅) ∨ (w ≠ P.one ∧ ∀ z ∈ M.carrier, z ∈ ne ↔ z = w) := by
        have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
        have _ : P.one ∈ M.carrier := h1M
        zfdef
      exact h.of_iff fun ρ hρ ↦ by
        unfold normElem
        have hsing : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} :=
          ⟨fun hall ↦ ZFSet.ext fun z ↦ by
              by_cases hz : z ∈ M.carrier
              · exact (hall z hz).trans ZFSet.mem_singleton.symm
              · exact ⟨fun h' ↦ (hz (TransitiveModel.trans (hρ 0) h')).elim,
                  fun h' ↦ (hz ((ZFSet.mem_singleton.mp h') ▸ hρ 1)).elim⟩,
           fun he z _ ↦ by rw [he, ZFSet.mem_singleton]⟩
        dsimp only; rw [hsing]; by_cases h1 : ρ 1 = P.one <;> simp [h1]
    have hDm : D ∈ M.carrier := sep_mem_of_definable
      (by
        have h : Definable1 M.carrier fun q ↦ ¬ P.Compat q r₀ ∨
            ∃ w ∈ P.P, P.Le q w ∧ ∃ ne ∈ M.carrier, ne = normElem P.one w ∧
              ZFSet.pair (check ∅ t) ne ∈ τ := by
          zfdef [compat_def P, CapturePatterns.le_def P, hne_d]
        exact h.of_iff fun _ _ ↦ or_congr_right (exists_congr fun w ↦ and_congr_right fun hw ↦
          and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
             fun hm ↦ ⟨_, by unfold normElem; split_ifs
                             · exact empty_mem _
                             · exact singleton_mem (TransitiveModel.trans P.P_mem hw), rfl, hm⟩⟩))
      P.P_mem
    have hfm : HThetaFormula M.carrier θ fun ρ ↦
        (¬ ∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2) ∨
        ∃ w ∈ ρ 1, ZFSet.pair (ρ 0) w ∈ ρ 2 ∧ ZFSet.pair (ρ 4) (normElem (ρ 5) w) ∈ ρ 6 :=
      (((ht_bex_sd hθM hθReg (HThetaTerm.var 1)
          ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 3)).and
           (ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 4) (HThetaTerm.var 3)))).not
        ).or
        (ht_bex_sd hθM hθReg (HThetaTerm.var 1)
          ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 3)).and
           (ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 5)
             (htt_normElem_sd hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
             (HThetaTerm.var 7))))).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    have _ := hDm
    exact elem_sep_mem_of_HTheta hθM hθReg hωθ hEl hPN hfm
      [P.P, P.le, r₀, check ∅ t, P.one, τ]
      (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
          · exact hPN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hLN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hr₀N
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hctN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact h1N
          · exact (List.mem_singleton.mp hx) ▸ hτN)
      hDm (fun _ _ ↦ Iff.rfl)
  have hDd : P.IsDense D := fun q hq ↦ by
    by_cases hc : P.Compat q r₀
    · obtain ⟨u, hu, huq, hur⟩ := hc
      obtain ⟨G₁, hG₁, huG₁⟩ := exists_generic M P hu
      obtain ⟨w, hwG₁, hwt⟩ := hforce G₁ hG₁ (hG₁.upward huG₁ hr₀P hur)
      obtain ⟨z, hzG₁, hzu, hzw⟩ := hG₁.directed huG₁ hwG₁
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hG₁.subset hzG₁, Or.inr ⟨w, hG₁.subset hwG₁, hzw, hwt⟩⟩,
        hzu.trans huq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc⟩, P.le_refl q hq⟩
  obtain ⟨q, hqG, hqD⟩ := hGx.meets_dense D hDN hDd
  rcases (ZFSet.mem_sep.mp hqD).2 with hnc | ⟨w, hwP, hqw, hwt⟩
  · obtain ⟨u, hu, huq, hur⟩ := hGx.directed hqG hr₀G
    exact (hnc ⟨u, (hGx.subset _ hu).1, huq, hur⟩).elim
  · obtain ⟨w', hw'N, hqw', hw't⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
      ((ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (ht_pm_sd hθM hθReg hωθ (HThetaTerm.var 3)
          (htt_normElem_sd hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0))
          (HThetaTerm.var 5)))
      (l := [q, P.le, check ∅ t, P.one, τ])
      (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
          · exact (hGx.subset _ hqG).2
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hLN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact hctN
          rcases List.mem_cons.mp hx with rfl | hx
          · exact h1N
          · exact (List.mem_singleton.mp hx) ▸ hτN)
      ⟨∅, h0N⟩ ⟨w, hH _ (hEl.1 hPN) hwP, hqw, hwt⟩
    exact mem_evalLaverNice.mpr
      ⟨ht, w', hGx.upward hqG (ZFSet.pair_mem_prod.mp (P.le_subset hqw')).2 hw'N hqw', hw't⟩

/-- Downward closure, stem membership, and comparability for `evalLaverNice P G_x τ`. -/
private theorem evalLaverNice_downward_stem {M : CTM.{u}}
    {P : ForcingPoset M.carrier} {m U X : ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset P) m U X true)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    {e : ZFSet.{u}} (he : e ∈ entries M.carrier true) (hτN : apply X e ∈ N)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric P N G_x) :
    let T := evalLaverNice P G_x (apply X e)
    let st := apply m (Capture.Trace.unpack e).1
    T ⊆ finSeqs ZFSet.omega.{u} ∧
    (∀ t ∈ T, ∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ t → v ∈ T) ∧
    st ∈ T ∧
    (∀ t ∈ T, t ⊆ st ∨ st ⊆ t) := by
  intro T st
  have hτ := apply_mem_codomain L.indexes.1 he
  have hτm : apply X e ∈ M.carrier :=
    TransitiveModel.trans (laverNiceB_mem (normPoset P).P_mem (normPoset P).le_mem) hτ
  obtain ⟨idx, hidx, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
  have hgood := L.indexes.2.1 idx hidx ξ hξ
  have hst_eq : st = apply m idx := by dsimp only [st]; rw [Capture.Trace.unpack_pair]
  have hst_fs : st ∈ finSeqs ZFSet.omega.{u} := hst_eq ▸ L.numbering.stem_at idx
  have hval_good : ∀ G, ∀ hG : IsGeneric P G,
      let F := L.fan.system (normFilter_generic hG)
      val (normFilter P G) (apply X (ZFSet.pair idx ξ)) ∈ F.poset.P ∧
      F.Stem (val (normFilter P G) (apply X (ZFSet.pair idx ξ))) st := fun G hG ↦ by
    rw [hst_eq]
    exact (good_iff L.top L.fan (L.numbering.stem_at idx) (nice_name L.top hτ)).mp hgood
      (normFilter P G) (normFilter_generic hG)
  have hmem_val : ∀ G, ∀ hG : IsGeneric P G, ∀ t ∈ finSeqs ZFSet.omega.{u},
      t ∈ val (normFilter P G) (apply X (ZFSet.pair idx ξ)) ↔
        ∃ r ∈ G, ZFSet.pair (check ∅ t) (normElem P.one r) ∈ apply X (ZFSet.pair idx ξ) :=
    fun G hG t ht ↦ by
      rw [← evalLaverNice_eq_val hG hτ, mem_evalLaverNice]
      exact ⟨And.right, fun h ↦ ⟨ht, h⟩⟩
  refine ⟨fun _ ht ↦ (mem_evalLaverNice.mp ht).1, ?_, ?_, ?_⟩
  · intro t ht v hv hvt
    obtain ⟨htf, r, hrG, hrt⟩ := mem_evalLaverNice.mp ht
    exact exists_hit_in_Gx_of_dense hθM hθReg h1θ hEl hPN hLN h1N h0N hτN hv hτm hGx hrG
      fun G₁ hG₁ hrG₁ ↦
        (hmem_val G₁ hG₁ v hv).mp
          (((L.fan.system (normFilter_generic hG₁)).mem_poset.mp
            (hval_good G₁ hG₁).1).1.prefix_mem
            ((hmem_val G₁ hG₁ t htf).mpr ⟨r, hrG₁, hrt⟩) hv hvt)
  · exact exists_hit_in_Gx_of_dense hθM hθReg h1θ hEl hPN hLN h1N h0N hτN hst_fs hτm hGx
      hGx.one_mem fun G₁ hG₁ _ ↦
        (hmem_val G₁ hG₁ st hst_fs).mp (hval_good G₁ hG₁).2.1
  · intro t ht
    obtain ⟨htf, r, hrG, hrt⟩ := mem_evalLaverNice.mp ht
    obtain ⟨G₁, hG₁, hrG₁⟩ := exists_generic M P (hGx.subset _ hrG).1
    exact (hval_good G₁ hG₁).2.2.1 t ((hmem_val G₁ hG₁ t htf).mpr ⟨r, hrG₁, hrt⟩)

/-- Soundness of `IsPointwiseEvalRk H C k y b` into `IsPointwiseEvalRk W C k y b`
when `H ⊆ W`. -/
private theorem pointwiseEvalRk_mono {H W : Set ZFSet.{u}} (hHW : ∀ z ∈ H, z ∈ W)
    {C k y b : ZFSet.{u}} (h : IsPointwiseEvalRk H C k y b) :
    IsPointwiseEvalRk W C k y b := by
  obtain ⟨D, hD, α, hα, f, hf, rk, hrk, hrest⟩ := h
  exact ⟨D, hHW D hD, α, hHW α hα, f, hHW f hf, rk, hHW rk hrk, hrest⟩

/-- Reflect a `W₀`-code `C' ∈ N₀` with `IsWFCode W₀ C' (zfNat n)` deciding an
`HThetaFormula`-definable predicate `ψ` over `tuples W₀ X (zfNat n)`. -/
private theorem reflect_code_in_N0 {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {θ N₀ X : ZFSet.{u}} (hθW : θ ∈ W₀) (hθReg : IsRegularCardinalIn W₀ θ)
    (h1θ : aleph1In W₀ ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn W₀ θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) (hXN : X ∈ N₀) (hXsub : X ⊆ cantorRealsIn W₀)
    {n : ℕ}
    {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N₀)
    {ψ : (ℕ → ZFSet.{u}) → Prop} (hψ : HThetaFormula W₀ θ ψ)
    (hex : ∃ C ∈ W₀, ∃ A ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C A ∧
      ∀ y ∈ tuples W₀ X (zfNat n), y ∈ A ↔ ψ (envCons y (envOfList l))) :
    ∃ C' ∈ N₀, C' ⊆ codeBase (zfNat n) ∧
      (∃ A' ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C' A' ∧
        ∀ y ∈ tuples W₀ X (zfNat n), evalCodeOn W₀ n C' y ↔ ψ (envCons y (envOfList l))) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hωN := elemSubmodel_omega_mem hθW hθReg hωθ hEl ⟨∅, h0N⟩
  have hnatN : ∀ k : ℕ, zfNat.{u} k ∈ N₀ := fun k ↦ by
    induction k with
    | zero => exact h0N
    | succ k ih => exact elemSubmodel_insert_mem hθW hθReg hωθ hEl ih ih
  have hTN := tuples_mem_elem hθW hθReg hωθ hEl hXN n (hnatN n)
  have hω_mem_H : ZFSet.omega.{u} ∈ heredCardLtIn W₀ θ := hEl.1 hωN
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ hω_mem_H
  have hclH : codeLabel.{u} (zfNat n) ∈ heredCardLtIn W₀ θ := by
    have hP := prod_mem_heredCardLtIn hθW hθReg hωθ hω_mem_H
      (prod_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN n))
        (prod_mem_heredCardLtIn hθW hθReg hωθ hω_mem_H hω_mem_H))
    exact subset_mem_heredCardLtIn_of_mem hθW hθReg.1
      (codeLabel_mem (V := W₀) (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
      (union_mem_heredCardLtIn hθW hθReg hωθ
        (insert_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN 0))
          (singleton_mem_heredCardLtIn hθW hθReg hωθ (hEl.1 (hnatN 1)))) hP)
      (fun _ hz ↦ by
        unfold codeLabel at hz
        rcases ZFSet.mem_union.mp hz with h | h
        · exact ZFSet.mem_union.mpr (.inl h)
        · exact ZFSet.mem_union.mpr (.inr (ZFSet.sep_subset h)))
  have hcbH : codeBase.{u} (zfNat n) ∈ heredCardLtIn W₀ θ :=
    prod_mem_heredCardLtIn hθW hθReg hωθ hfsH hclH
  obtain ⟨C, hCm, A, hAm, hEv, hAiff⟩ := hex
  have hCH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hCm hcbH hEv.1
  have hwfC : IsWFCode W₀ C (zfNat n) := (isWFCode_iff_exists_hasEval hCm).mpr ⟨A, hAm, hEv⟩
  have hXM := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hXN)).1
  have hTsub : ∀ y ∈ tuples W₀ X (zfNat n), y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) :=
    fun y hy ↦ by
      have hf := (mem_tuples hXM (zfNat_mem_omega n)).mp hy
      exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
        ⟨fun z hz ↦ by
          obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub hv⟩, hf.2⟩
  -- `0=C', 1=tuples, 2=zfNat n, 3+i=l[i]` (under `ball`, `0=y, 1=C', 2=tuples, ...`).
  have h1t := HThetaTerm.zfNat hθW hθReg hωθ 1
  have hfm_ev := htheta_pointwiseEvalRk hθW hθReg hωθ
    (HThetaTerm.var 1) (HThetaTerm.var 3) (HThetaTerm.var 0) h1t
  have hψ_shift : HThetaFormula W₀ θ fun ρ ↦ ψ (envCons (ρ 0) (fun i ↦ ρ (i + 4))) :=
    (hψ.reindex fun | 0 => 0 | i + 1 => i + 4).of_iff fun ρ _ ↦ by
      have heq : (ρ ∘ fun | 0 => 0 | i + 1 => i + 4) =
          envCons (ρ 0) (fun i ↦ ρ (i + 4)) := by funext i; cases i <;> rfl
      rw [heq]
  have hfm : HThetaFormula W₀ θ fun ρ ↦
      IsWFCode W₀ (ρ 0) (zfNat n) ∧
      ∀ y ∈ ρ 1,
        IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (ρ 0) (ρ 2) y (zfNat 1) ↔
        ψ (envCons y (fun i ↦ ρ (i + 3))) :=
    ((ht_isWFCode_sd hθW hθReg h1θ n (HThetaTerm.var 0)).and
      (ht_ball_sd hθW hθReg (HThetaTerm.var 1) (hfm_ev.iff hψ_shift))).of_iff fun ρ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  have hHW : ∀ z ∈ heredCardLtIn W₀ θ, z ∈ W₀ := fun _ hz ↦
    ((mem_heredCardLtIn hθW hθReg.1).mp hz).1
  obtain ⟨C', hC'N, hwf', hall'⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := tuples W₀ X (zfNat n) :: zfNat n :: l)
    (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
        · exact hTN
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hnatN n
        · exact hl x hx)
    ⟨∅, h0N⟩
    ⟨C, hCH, hwfC, fun y hy ↦ by
      constructor
      · intro hpt
        have hev := (evalCodeOn_iff_pointwiseEvalRk hEv (hTsub y hy)).mpr
          (pointwiseEvalRk_mono hHW hpt)
        exact (hAiff y hy).mp ((evalCodeOn_iff_of_hasEval hEv).mp hev)
      · intro hψy
        exact pointwiseEvalRk_in_HTheta hθW hθReg h1θ hEv (hTsub y hy)
          ⟨A, hAm, hEv, (hAiff y hy).mpr hψy⟩⟩
  have hC'm := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hC'N)).1
  obtain ⟨A', hA'm, hEv'⟩ := (isWFCode_iff_exists_hasEval hC'm).mp hwf'
  refine ⟨C', hC'N, hEv'.1, A', hA'm, hEv', fun y hy ↦ ?_⟩
  constructor
  · intro hev
    exact (hall' y hy).mp (pointwiseEvalRk_in_HTheta hθW hθReg h1θ hEv' (hTsub y hy) hev)
  · intro hψy
    exact (evalCodeOn_iff_pointwiseEvalRk hEv' (hTsub y hy)).mpr
      (pointwiseEvalRk_mono hHW ((hall' y hy).mpr hψy))

/-- `HThetaFormula` for `cs = consSeq k s`. -/
private theorem ht_consSeq_eq_sd {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tc tk ts : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hc : HThetaTerm W θ tc) (hk : HThetaTerm W θ tk) (hs : HThetaTerm W θ ts) :
    HThetaFormula W θ fun ρ ↦ tc ρ = consSeq (tk ρ) (ts ρ) := by
  have h0t := HThetaTerm.zfNat hθW hθReg hωθ 0
  have hωt := HThetaTerm.omega hθW hθReg.1 hωθ
  have hdom := HThetaTerm.dom hθW hθReg.1 hs
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ z ∈ heredCardLtIn W θ, z ∈ tc ρ ↔
        z = ZFSet.pair (zfNat 0) (tk ρ) ∨
        ∃ j ∈ dom (ts ρ),
          z = ZFSet.pair (insert j j) (apply (ts ρ) j) ∧
          insert j j ∈ ZFSet.omega.{u} ∧ apply (ts ρ) j ∈ ZFSet.omega.{u} :=
    (HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) hc.shift)
      ((HThetaFormula.eq (HThetaTerm.var 0)
          (HThetaTerm.pair hθW hθReg hωθ h0t hk.shift)).or
        (ht_bex_sd hθW hθReg hdom.shift
          (HThetaFormula.ex
            ((HThetaFormula.app₃ (R := fun f a b ↦ b = apply f a)
                (htheta_of_pureDelta0 hθW hθReg.1 CapturePairing.apply_test)
                hs.shift.shift.shift (HThetaTerm.var 1) (HThetaTerm.var 0)).and
              ((HThetaFormula.eq (HThetaTerm.var 2)
                  (HThetaTerm.pair hθW hθReg hωθ
                    (HThetaTerm.insert hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 1))
                    (HThetaTerm.var 0))).and
               ((HThetaFormula.mem
                   (HThetaTerm.insert hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 1))
                   hωt.shift.shift.shift).and
                (HThetaFormula.mem (HThetaTerm.var 0) hωt.shift.shift.shift))))))))).of_iff
      fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl (or_congr_right
          (exists_congr fun j ↦ and_congr_right fun hj ↦ ?_))
        have hH := heredCardLtIn_isTransitive hθW hθReg.1
        have hsH := hs.mem ρ hρ
        have hsm := ((mem_heredCardLtIn hθW hθReg.1).mp hsH).1
        have hjH := hH _ (dom_mem_heredCardLtIn_h hθW hθReg.1 hsH) hj
        exact ⟨fun ⟨_, _, he, hw, hi, hy⟩ ↦ by subst he; exact ⟨hw, hi, hy⟩,
          fun ⟨hw, hi, hy⟩ ↦ ⟨apply (ts ρ) j,
            Tools.apply_mem_heredCardLtIn_h hθW hθReg.1 hsH hjH, rfl, hw, hi, hy⟩⟩
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  refine hfm.of_iff fun ρ hρ ↦ ?_
  have hsm := ((mem_heredCardLtIn hθW hθReg.1).mp (hs.mem ρ hρ)).1
  have hcsH : consSeq (tk ρ) (ts ρ) ∈ heredCardLtIn W θ :=
    insert_mem_heredCardLtIn hθW hθReg hωθ
      (pair_mem_heredCardLtIn hθW hθReg hωθ
        (hH _ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ) (zfNat_mem_omega 0)) (hk.mem ρ hρ))
      (subset_mem_heredCardLtIn_of_mem hθW hθReg.1
        (pairSep_mem (by have _ := dom_mem hsm; have _ := hsm; zfdef [def_app, app_mem])
          omega_mem omega_mem)
        (prod_mem_heredCardLtIn hθW hθReg hωθ
          (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
          (omega_mem_heredCardLtIn hθW hθReg.1 hωθ))
        Filling.pairSep_subset)
  have hmem_cs : ∀ z, z ∈ consSeq (tk ρ) (ts ρ) ↔
      z = ZFSet.pair (zfNat 0) (tk ρ) ∨
      ∃ j ∈ dom (ts ρ), z = ZFSet.pair (insert j j) (apply (ts ρ) j) ∧
        insert j j ∈ ZFSet.omega.{u} ∧ apply (ts ρ) j ∈ ZFSet.omega.{u} := fun z ↦ by
    unfold consSeq; rw [ZFSet.mem_insert_iff]
    refine or_congr_right ⟨fun hz ↦ ?_, fun ⟨j, hj, he, hi, hy⟩ ↦ ?_⟩
    · obtain ⟨i, hi, y, hy, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨j, hj, rfl, hi, hy⟩
    · subst he; exact Filling.pair_mem_pairSep.mpr ⟨hi, hy, j, hj, rfl, rfl⟩
  constructor
  · intro hall; exact ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ heredCardLtIn W θ
      · exact (hall z hz).trans (hmem_cs z).symm
      · exact ⟨fun h ↦ (hz (hH _ (hc.mem ρ hρ) h)).elim, fun h ↦ (hz (hH _ hcsH h)).elim⟩
  · intro he z _; rw [he]; exact hmem_cs z

/-- `negCode C ∈ N₀` when `C ∈ N₀`, `C ⊆ codeBase (zfNat n)`. -/
private theorem negCode_mem_elem_sd {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {θ N₀ C : ZFSet.{u}} (hθW : θ ∈ W₀) (hθReg : IsRegularCardinalIn W₀ θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn W₀ θ) N₀)
    (h0N : (∅ : ZFSet.{u}) ∈ N₀) {n : ℕ}
    (hCN : C ∈ N₀) (hCs : C ⊆ codeBase (zfNat n)) :
    negCode C ∈ N₀ := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hωN := elemSubmodel_omega_mem hθW hθReg hωθ hEl ⟨∅, h0N⟩
  obtain ⟨hfsN, hclN, hcbN⟩ := codeBase_parts_mem_N hθW hθReg hωθ hEl h0N hωN n
  have hnat0N : zfNat.{u} 0 ∈ N₀ := h0N
  have hCm := ((mem_heredCardLtIn hθW hθReg.1).mp (hEl.1 hCN)).1
  have hnc_sub : negCode C ⊆ codeBase (zfNat n) := fun w hw ↦ by
    unfold negCode at hw; rcases ZFSet.mem_insert_iff.mp hw with rfl | h2
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inl rfl)))⟩
    · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp h2
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
        (ZFSet.pair_mem_prod.mp (hCs hsy)).2⟩
  have hncH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (negCode_mem hCm) (hEl.1 hcbN) hnc_sub
  have hmem_neg : ∀ w, w ∈ negCode C ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
      w ∈ codeBase (zfNat n) ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ∃ cs ∈ heredCardLtIn W₀ θ, cs = consSeq (zfNat 0) s ∧ w = ZFSet.pair cs y ∧
        ZFSet.pair s y ∈ C := fun w ↦ by
    unfold negCode; rw [ZFSet.mem_insert_iff]
    refine or_congr_right ⟨fun hw ↦ ?_, fun ⟨_, s, hs, y, _, _, _, hc, he, hp⟩ ↦ ?_⟩
    · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
      have hy := (ZFSet.pair_mem_prod.mp (hCs hsy)).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩,
        s, hs, y, hy, consSeq (zfNat 0) s,
        hH _ (hEl.1 hfsN) (consSeq_mem_finSeqs hs (zfNat_mem_omega 0)), rfl, rfl, hsy⟩
    · subst hc; subst he
      exact Filling.pair_mem_pairSep.mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hp⟩, s, hs, rfl, hp⟩
  have hfm : HThetaFormula W₀ θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W₀ θ, w ∈ ρ 0 ↔
        w = ZFSet.pair (ρ 1) (ρ 2) ∨
        w ∈ ρ 3 ∧ ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, ∃ cs ∈ heredCardLtIn W₀ θ,
          cs = consSeq (ρ 2) s ∧ w = ZFSet.pair cs y ∧ ZFSet.pair s y ∈ ρ 6 :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.eq (HThetaTerm.var 0)
          (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3))).or
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
          (ht_bex_sd hθW hθReg (HThetaTerm.var 5)
            (ht_bex_sd hθW hθReg (HThetaTerm.var 7)
              (HThetaFormula.ex
                ((ht_consSeq_eq_sd hθW hθReg hωθ (HThetaTerm.var 0)
                    (HThetaTerm.var 6) (HThetaTerm.var 2)).and
                  ((HThetaFormula.eq (HThetaTerm.var 3)
                      (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))).and
                    (ht_pm_sd hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                      (HThetaTerm.var 10))))))))))
  obtain ⟨D, hDN, hDR⟩ := elem_witness_of_HTheta hθW hθReg hωθ hEl hfm
    (l := [∅, zfNat 0, codeBase (zfNat n), finSeqs ZFSet.omega.{u}, codeLabel (zfNat n), C])
    (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx
        · exact h0N
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hnat0N
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hcbN
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hfsN
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hclN
        · exact (List.mem_singleton.mp hx) ▸ hCN)
    ⟨∅, h0N⟩ ⟨negCode C, hncH, fun w _ ↦ hmem_neg w⟩
  exact (ZFSet.ext fun w ↦ by
    by_cases hw : w ∈ heredCardLtIn W₀ θ
    · exact (hDR w hw).trans (hmem_neg w).symm
    · exact ⟨fun h ↦ (hw (hH _ (hEl.1 hDN) h)).elim, fun h ↦ (hw (hH _ hncH h)).elim⟩) ▸ hDN

/-- `evalCodeOn W n (negCode C) y ↔ ¬ evalCodeOn W n C y` when `HasEval V` holds. -/
private theorem evalCodeOn_negCode_of_hasEval {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W) {n : ℕ} {C A y : ZFSet.{u}}
    (hCm : C ∈ V) (hEv : HasEval V (cantorRealsIn V) (zfNat n) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (negCode C) y ↔ ¬ evalCodeOn W n C y := by
  obtain ⟨A', _, hEvW⟩ := hasEval_cantor_lift hVW hCm hEv
  have hev_neg := hasEval_negCode cantorRealsIn_mem hEvW
  rw [evalCodeOn_iff_of_hasEval hev_neg, ZFSet.mem_sdiff, evalCodeOn_iff_of_hasEval hEvW]
  exact ⟨And.right, fun h ↦ ⟨hy, h⟩⟩

/-- Build the `W₀`-function `negSeq` with `apply negSeq k = negCode (apply C_seq k)`. -/
private theorem exists_negSeq_in_W {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {n : ℕ} {C_seq : ZFSet.{u}}
    (hCm : C_seq ∈ W₀)
    (hCf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) C_seq) :
    ∃ negSeq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))),
      ∀ k ∈ ZFSet.omega.{u}, apply negSeq k = negCode (apply C_seq k) := by
  have hcbm := codeBase_mem (V := W₀) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hpm := powersetIn_mem hcbm
  let negSeq := ZFSet.pairSep (fun k D ↦ D = negCode (apply C_seq k))
    ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
  have hneg_sub : ∀ k ∈ ZFSet.omega.{u}, negCode (apply C_seq k) ⊆ codeBase (zfNat n) :=
    fun k hk w hw ↦ by
      have hCs := ((mem_powersetIn hcbm).mp (apply_mem_codomain hCf hk)).2
      unfold negCode at hw; rcases ZFSet.mem_insert_iff.mp hw with rfl | h2
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inl rfl)))⟩
      · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp h2
        exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
          (ZFSet.pair_mem_prod.mp (hCs hsy)).2⟩
  have hnf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) negSeq :=
    ⟨Filling.pairSep_subset, fun k hk ↦
      ⟨negCode (apply C_seq k), Filling.pair_mem_pairSep.mpr ⟨hk,
          (mem_powersetIn hcbm).mpr
            ⟨negCode_mem (apply_mem hCm (TransitiveModel.trans omega_mem hk)),
             hneg_sub k hk⟩, rfl⟩,
       fun D hD ↦ (Filling.pair_mem_pairSep.mp hD).2.2⟩⟩
  have hnm : negSeq ∈ W₀ := by
    have hdef_nc : Definable2 W₀ fun D C ↦ D = negCode C := by
      have h : Definable2 W₀ fun D C ↦
          ∀ w ∈ W₀, w ∈ D ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
            ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ W₀,
              ∃ cs ∈ W₀, cs = consSeq (zfNat 0) s ∧ w = ZFSet.pair cs y ∧ ZFSet.pair s y ∈ C := by
        have _ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
        have _ : zfNat.{u} 0 ∈ W₀ := empty_mem W₀
        have _ : ∅ ∈ W₀ := empty_mem W₀
        zfdef [CaptureBorelStep.def_consSeq]
      exact h.of_iff fun ρ hρ ↦ by
        have hmem : ∀ w, w ∈ negCode (ρ 1) ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
            ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ W₀,
              ∃ cs ∈ W₀, cs = consSeq (zfNat 0) s ∧ w = ZFSet.pair cs y ∧ ZFSet.pair s y ∈ ρ 1 :=
          fun w ↦ by
            unfold negCode; rw [ZFSet.mem_insert_iff]
            refine or_congr_right ⟨fun hw ↦ ?_, fun ⟨s, hs, y, _, _, _, hc, he, hp⟩ ↦ ?_⟩
            · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
              have hy := TransitiveModel.trans (TransitiveModel.trans
                (TransitiveModel.trans (hρ 1) hsy) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              exact ⟨s, hs, y, hy, consSeq (zfNat 0) s,
                consSeq_mem (empty_mem W₀)
                  (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs),
                rfl, rfl, hsy⟩
            · subst hc; subst he
              exact Filling.pair_mem_pairSep.mpr
                ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hp⟩, s, hs, rfl, hp⟩
        exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ W₀
            · exact (hall w hw).trans (hmem w).symm
            · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ 0) h')).elim,
                fun h' ↦ (hw (TransitiveModel.trans (negCode_mem (hρ 1)) h')).elim⟩,
          fun he w _ ↦ by rw [he]; exact hmem w⟩
    have hdef : Definable2 W₀ fun k D ↦ D = negCode (apply C_seq k) := by
      have h : Definable2 W₀ fun k D ↦ ∃ C ∈ W₀, C = apply C_seq k ∧ D = negCode C := by
        zfdef [def_app, hdef_nc]
      exact h.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, h1, h2⟩ ↦ by subst h1; exact h2,
         fun h2 ↦ ⟨_, apply_mem hCm (hρ 0), rfl, h2⟩⟩
    exact pairSep_mem hdef omega_mem hpm
  exact ⟨negSeq, (mem_funsIn omega_mem hpm).mpr ⟨hnm, hnf⟩, fun k hk ↦
    apply_eq_of_mem (isFunction_of_isFunc hnf)
      (Filling.pair_mem_pairSep.mpr ⟨hk,
        (mem_powersetIn hcbm).mpr ⟨negCode_mem (apply_mem hCm (TransitiveModel.trans omega_mem hk)),
          hneg_sub k hk⟩, rfl⟩)⟩

private theorem def1_eval_app {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {f y : ZFSet.{u}} (hf : f ∈ W) (hy : y ∈ W) :
    Definable1 W fun j ↦ evalCodeOn W n (apply f j) y := by
  have hcr := cantorRealsIn_mem (M := W)
  have hnv : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)
  have _ : f ∈ W := hf
  have _ : y ∈ W := hy
  unfold evalCodeOn
  zfdef [def_hasEval hcr hnv, def_app, app_mem]

/-! ### 2. `evalLaverNice_mem_fanPoset` (`n > 0` and `n = 0`) -/

set_option linter.longDeclaration false in
/-- Every evaluated `laverNiceB` tree `evalLaverNice (S.iters n).poset G_x (apply (X n) e)`
lies in `F₀.poset.P` with stem `apply m (unpack e).1`, for all `n : ℕ`. -/
theorem evalLaverNice_mem_fanPoset
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (hUn : ∀ k, Name (roPoset (S.iters k).poset) (U_ro k))
    (hfam : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters k).poset) hG).carrier (val G (U_ro k)))
    (hU_eq : ∀ k, ∀ G, ∀ _hG : IsGeneric (S.iters k).poset G,
      val (normFilter (S.iters k).poset G) (U k) =
        val (roFilter (S.iters k).poset G) (U_ro k))
    (hLim : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G, ∀ j : ℕ,
      CaptureRank.Limits (familySystem ((hUn k).value hG) (hfam k G hG)) c.X (zfNat j))
    (hLift : ∀ k, 0 < k → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters k).poset G₁,
      let G₀ := (S.emb 0 k).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 k).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters k).poset G₁) (U_ro k) =
        familyLift (s.middle.extend (S.iters k).poset hG₁).carrier
          (val (roFilter (S.iters k).poset G₁) (iterZName S k))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) k) k)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ k, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 k).fn p ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {n : ℕ} {e : ZFSet.{u}} (he : e ∈ entries s.middle.carrier true)
    (heN : e ∈ gm.middleSubmodel)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hbase : MatchesBase S n gm.middleSubmodel x G_x)
    (hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier, ∀ p, p ∈ G_x ↔ p ∈ g) :
    let F₀ := (L 0).fan.system (normFilter_generic hG₀)
    let T := evalLaverNice (S.iters n).poset G_x (apply (X n) e)
    T ∈ F₀.poset.P ∧ F₀.Stem T (apply m (Capture.Trace.unpack e).1) := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1_0N := iter_one_mem_elem mp 0
  cases n with
  | zero =>
    have hEq : G_x = { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } :=
      elem_generic_eq_of_subset hθM hθReg hEl (mp.iterP_mem 0) (mp.iterLe_mem 0) hGx
        (elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0) (mp.iterP_mem 0) (mp.iterLe_mem 0)
          h1_0N hG₀)
        fun p hp ↦ ⟨(hext p (hGx.subset _ hp).1 (hGx.subset _ hp).2).mpr
          ⟨p, hp, by rw [S.apply_emb_zero 0 (hGx.subset _ hp).1]
                     exact (S.iters 0).poset.le_refl p (hGx.subset _ hp).1⟩, (hGx.subset _ hp).2⟩
    rw [hEq]
    exact evalLaverNice_mem_fanPoset_zero mp (L 0) h1_0N (hXN 0) he heN hG₀
  | succ k =>
    let n := 0 + (k + 1)
    have hn_eq : n = k + 1 := Nat.zero_add (k + 1)
    have hpos : 0 < n := by omega
    let M := s.middle.carrier
    let P₀ := (S.iters 0).poset
    let Pₙ := (S.iters n).poset
    let N := gm.middleSubmodel
    let W₀ := (s.middle.extend P₀ hG₀).carrier
    let N₀ := genericSubmodel P₀ N G₀
    let G₀_ro := roFilter P₀ G₀
    have hG₀_ro : IsGeneric (roPoset P₀) G₀_ro := (ro_generic_of hG₀).1
    have hW₀_eq : (s.middle.extend (roPoset P₀) hG₀_ro).carrier = W₀ := (ro_generic_of hG₀).2
    let U₀ := val G₀_ro (U_ro 0)
    have hsub_W0 : M ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
    have hτN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN n) heN
    have hτ := apply_mem_codomain (L n).indexes.1 he
    let T := evalLaverNice Pₙ G_x (apply (X n) e)
    let st := apply m (Capture.Trace.unpack e).1
    have h1_nN := iter_one_mem_elem mp n
    have hGx' : IsElemGeneric Pₙ N G_x := by simpa [Pₙ, n] using hGx
    have hbase' : MatchesBase S n N x G_x := by simpa [n] using hbase
    have hext' : ExtendsElem S 0 n N G₀ G_x := by simpa [n] using hext
    have hx' : x ∈ tuples M c.X (zfNat n) := by simpa [M, n] using hx
    have hxd' : Distinct (zfNat n) x := by simpa [n] using hxd
    have hxN' : CaptureVertices.Avoids (zfNat n) x N := by simpa [N, n] using hxN
    have ⟨hTsub, hTdown, hstT, hTcomp⟩ :
        T ⊆ finSeqs ZFSet.omega.{u} ∧
        (∀ t ∈ T, ∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ t → v ∈ T) ∧
        st ∈ T ∧
        (∀ t ∈ T, t ⊆ st ∨ st ⊆ t) :=
      evalLaverNice_downward_stem (L n) hθM hθReg h1θ hEl (mp.iterP_mem n) (mp.iterLe_mem n)
        h1_nN h0N he hτN hGx'
    -- `T ∈ W₀` and `N₀ ≺ H(θ)^{W₀}`
    have hTW₀ : T ∈ W₀ := evalLaverNice_mem_ext
      (hsub_W0 (TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P))
      (hsub_W0 (TransitiveModel.trans (laverNiceB_mem (normPoset Pₙ).P_mem
        (normPoset Pₙ).le_mem) hτ)) hGx_m
    obtain ⟨_, _, hEl₀⟩ := elemSubmodel_W0 mp hpow_P0 hG₀
    have hθW₀ : θ ∈ W₀ := hsub_W0 hθM
    have hθRegW₀ : IsRegularCardinalIn W₀ θ :=
      isRegularCardinalIn_of_mem_heredCardLtIn s.middle P₀ hθM hθReg hωθ
        (hEl.1 (mp.iterP_mem 0)) hG₀
    have h1θW₀ : aleph1In W₀ ∈ θ := by
      rw [CaptureFinal.ccc_preserves_aleph1 P₀ (S.cccs 0) hG₀]; exact h1θ
    have hH₀ := heredCardLtIn_isTransitive hθW₀ hθRegW₀.1
    have hsub_N0 : ∀ z ∈ N, z ∈ N₀ := fun z hz ↦
      (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
        ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
          isName_check P₀.one_mem_P z,
          val_check hG₀.one_mem z⟩
    have hU₀_eq : val (normFilter P₀ G₀) (U 0) = U₀ := hU_eq 0 G₀ hG₀
    have hU₀_N0 : U₀ ∈ N₀ := by
      have huN := unroName_mem_N hθM hθReg hωθ hEl (mp.iterP_mem 0) (mp.iterLe_mem 0)
        h0N hpow_P0 hU0N (hUn 0).isName
      exact (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
        ⟨Tools.unroName P₀ (U_ro 0), huN, Tools.unroName_isName P₀ (hUn 0).isName,
          Tools.val_unroName P₀ hG₀ (hUn 0).isName⟩
    have h0n_eq : 0 + n = n := Nat.zero_add n
    obtain ⟨codeMap, hcm_N0, hcm_func, hcm_ev, hcm_W0, hcm_W1⟩ :=
      build_laver_code_map mp R hpow_P0 h1_0N hpos (by simpa [n] using h1_nN) h0N
        (hEmb0N n) (hemb_appN n) (by simpa [n] using hτN) (by simpa [n] using hτ) hG₀
    simp only [h0n_eq] at hcm_ev hcm_W0 hcm_W1
    have hcm_W0_m : codeMap ∈ W₀ := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hcm_N0)).1
    have hX_W0 : c.X ∈ W₀ := hsub_W0 (s.ground_sub c.mem_X)
    have hX_N0 : c.X ∈ N₀ := hsub_N0 _ (gm.M₀_subset_middleSubmodel (by
      have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
      rw [← hfix.aleph1]; exact h1θ) mp.X_mem)
    have hXsub_W0 : c.X ⊆ cantorRealsIn W₀ := fun a ha ↦
      (mem_cantorRealsIn).mpr ⟨hsub_W0 (mem_cantorRealsIn.mp
        ((baseTowerLift s c).X_sub_cantor ha)).1,
        (mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor ha)).2⟩
    have hXN_M : c.X ∈ N := gm.M₀_subset_middleSubmodel (by
      have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
      rw [← hfix.aleph1]; exact h1θ) mp.X_mem
    have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have hcbN := (codeBase_parts_mem_N hθM hθReg hωθ hEl h0N hωN n).2.2
    have hcb_W0 : codeBase (zfNat n) ∈ W₀ :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have htuples_sub : tuples M c.X (zfNat n) ⊆ tuples W₀ c.X (zfNat n) :=
      tuples_sub_of_subset hsub_W0 (s.ground_sub c.mem_X) (zfNat_mem_omega n)
    have hultra_up : ∀ {U' a b : ZFSet.{u}}, Narrow.IsUltra W₀ U' →
        a ∈ U' → b ∈ powersetIn W₀ ZFSet.omega.{u} → a ⊆ b → b ∈ U' := by
      intro U' a b hu ha hbm hab
      by_contra hnb
      have hcm := (hu.ultra b hbm).resolve_left hnb
      obtain ⟨j, _, _, hj⟩ := hu.unbounded (a ∩ (ZFSet.omega.{u} \ b))
        (hu.inter a ha _ hcm) ∅ (zfNat_mem_omega 0)
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hj).2).2
        (hab (ZFSet.mem_inter.mp hj).1)
    have hultra_ne : ∀ {U' : ZFSet.{u}}, Narrow.IsUltra W₀ U' → ∅ ∉ U' := fun hu h0 ↦ by
      obtain ⟨_, _, _, hj⟩ := hu.unbounded ∅ h0 ∅ (zfNat_mem_omega 0)
      exact ZFSet.notMem_empty _ hj
    have hlarge : ∀ t ∈ T, st ⊆ t →
        CreatureQSet.lab T t ∈ ((L 0).fan.system (normFilter_generic hG₀)).fan t := by
      intro t htT hst_t
      have htf : t ∈ finSeqs ZFSet.omega.{u} := hTsub htT
      have htN0 : t ∈ N₀ := hsub_N0 _ (finSeqs_sub_N_sd hθM hθReg hωθ hEl h0N t htf)
      have hUt_N0 : fanAt U₀ t ∈ N₀ := by
        unfold fanAt
        split_ifs
        · exact hU₀_N0
        · exact elemSubmodel_apply_mem_h hθW₀ hθRegW₀ hEl₀ hU₀_N0 htN0
      -- Build `C_seq ∈ N₀` mapping `j ∈ ω` to `apply codeMap (snocSeq t j)`.
      let C_seq := ZFSet.pairSep (fun j C ↦ C = apply codeMap (snocSeq t j))
        ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
      have hCseq_f : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) C_seq :=
        ⟨Filling.pairSep_subset, fun j hj ↦ by
          have hsj := snocSeq_mem_finSeqs htf hj
          obtain ⟨A, _, hEv⟩ := hcm_ev (snocSeq t j) hsj
          exact ⟨apply codeMap (snocSeq t j),
            Filling.pair_mem_pairSep.mpr ⟨hj,
              (mem_powersetIn hcb_W0).mpr ⟨apply_mem hcm_W0_m
                (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsj), hEv.1⟩, rfl⟩,
            fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2⟩⟩
      have hCseq_app : ∀ j ∈ ZFSet.omega.{u},
          apply C_seq j = apply codeMap (snocSeq t j) := fun j hj ↦ by
        have hsj := snocSeq_mem_finSeqs htf hj
        obtain ⟨_, _, hEv⟩ := hcm_ev (snocSeq t j) hsj
        exact apply_eq_of_mem (isFunction_of_isFunc hCseq_f)
          (Filling.pair_mem_pairSep.mpr ⟨hj,
            (mem_powersetIn hcb_W0).mpr ⟨apply_mem hcm_W0_m
              (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsj), hEv.1⟩, rfl⟩)
      have hCseq_N0 : C_seq ∈ N₀ := by
        have hCseq_m : C_seq ∈ W₀ := by
          have htm : t ∈ W₀ := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf
          have hdef_cs : Definable2 W₀ fun j C ↦ C = apply codeMap (snocSeq t j) := by
            refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
              ((DefinablePred.eq_const htm 1).and
               ((DefinablePred.eq_const hcm_W0_m 0).and
                (((CaptureBorelStep.def_snocSeq (V := W₀)).reindex
                    (fun | 0 => 2 | 1 => 1 | _ => 3)).and
                 ((def_app : Definable3 W₀ _).reindex
                    (fun | 0 => 4 | 1 => 0 | _ => 2)))))))).of_iff fun ρ hρ ↦ ?_
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
            constructor
            · rintro ⟨_, _, _, _, _, _, h1, h0, hsn, hap⟩
              rw [hap, h0, hsn, h1]
            · intro h
              exact ⟨snocSeq t (ρ 0), snocSeq_mem htm (hρ 0), t, htm, codeMap, hcm_W0_m,
                rfl, rfl, rfl, h⟩
          exact pairSep_mem hdef_cs omega_mem (powersetIn_mem hcb_W0)
        have hCseq_H : C_seq ∈ heredCardLtIn W₀ θ := by
          have hinj : HasInjectionIn W₀ C_seq ZFSet.omega.{u} := by
            let g := ZFSet.pairSep (fun p j ↦ ∃ C ∈ ran C_seq, p = ZFSet.pair j C)
              C_seq ZFSet.omega.{u}
            have hgm : g ∈ W₀ := pairSep_mem (by
              have _ := ran_mem hCseq_m; zfdef) hCseq_m omega_mem
            have hgf : ZFSet.IsFunc C_seq ZFSet.omega.{u} g :=
              ⟨Filling.pairSep_subset, fun p hp ↦ by
                obtain ⟨j, hj, C, _, rfl⟩ := ZFSet.mem_prod.mp (hCseq_f.1 hp)
                exact ⟨j, Filling.pair_mem_pairSep.mpr ⟨hp, hj, C, mem_ran.mpr ⟨j, hp⟩, rfl⟩,
                  fun j' hj' ↦ by
                    obtain ⟨_, _, C', _, he⟩ := Filling.pair_mem_pairSep.mp hj'
                    exact (ZFSet.pair_inj.mp he).1.symm⟩⟩
            exact ⟨g, hgm, hgf, fun p₁ _ p₂ _ j _ h1 h2 ↦ by
              obtain ⟨_, _, C₁, _, he₁⟩ := Filling.pair_mem_pairSep.mp h1
              obtain ⟨_, _, C₂, _, he₂⟩ := Filling.pair_mem_pairSep.mp h2
              have hp₁' : ZFSet.pair j C₁ ∈ C_seq := by
                rw [← he₁]; exact (Filling.pair_mem_pairSep.mp h1).1
              have hp₂' : ZFSet.pair j C₂ ∈ C_seq := by
                rw [← he₂]; exact (Filling.pair_mem_pairSep.mp h2).1
              rw [he₁, he₂, (isFunction_of_isFunc hCseq_f).2 j C₁ C₂ hp₁' hp₂']⟩
          exact mem_heredCardLtIn_of_subset hθW₀ hθRegW₀ hωθ hCseq_m
            (fun p hp ↦ by
              obtain ⟨j, hj, C, _, rfl⟩ := ZFSet.mem_prod.mp (hCseq_f.1 hp)
              have hjN0 := hH₀ _ (hEl₀.1 (hsub_N0 _ hωN)) hj
              have hCN0 : C ∈ heredCardLtIn W₀ θ := by
                have hCe := apply_eq_of_mem (isFunction_of_isFunc hCseq_f) hp
                rw [← hCe, hCseq_app j hj]
                have hsj := snocSeq_mem_finSeqs htf hj
                exact hEl₀.1 (elemSubmodel_apply_mem_h hθW₀ hθRegW₀ hEl₀ hcm_N0
                  (hsub_N0 _ (finSeqs_sub_N_sd hθM hθReg hωθ hEl h0N _ hsj)))
              exact pair_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hjN0 hCN0)
            ⟨ZFSet.omega.{u}, hωθ, hinj⟩
        have hfm : HThetaFormula W₀ θ fun ρ ↦
            ∀ z ∈ heredCardLtIn W₀ θ, z ∈ ρ 0 ↔
              ∃ j ∈ ρ 1, z = ZFSet.pair j (apply (ρ 2) (snocSeq (ρ 3) j)) :=
          (HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            (ht_bex_sd hθW₀ hθRegW₀ (HThetaTerm.var 2)
              (HThetaFormula.ex
                ((HThetaFormula.app₃ (R := fun f a b ↦ b = apply f a)
                    (htheta_of_pureDelta0 hθW₀ hθRegW₀.1 CapturePairing.apply_test)
                    (HThetaTerm.var 5)
                    (htt_snoc_sd hθW₀ hθRegW₀ hωθ (HThetaTerm.var 6) (HThetaTerm.var 1))
                    (HThetaTerm.var 0)).and
                 (HThetaFormula.eq (HThetaTerm.var 2)
                    (HThetaTerm.pair hθW₀ hθRegW₀ hωθ
                      (HThetaTerm.var 1) (HThetaTerm.var 0)))))))).of_iff
            fun ρ hρ ↦ by
              simp only [envCons_zero, envCons_succ]
              refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl (exists_congr fun j ↦
                and_congr_right fun hj ↦ ?_)
              have hsnH := (htt_snoc_sd hθW₀ hθRegW₀ hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)).mem
                (envCons j ρ) (fun | 0 => hH₀ _ (hρ 1) hj | i + 1 => hρ i)
              simp only [envCons_zero, envCons_succ] at hsnH
              exact ⟨fun ⟨_, _, he, hz⟩ ↦ by subst he; exact hz,
                fun hz ↦ ⟨_, Tools.apply_mem_heredCardLtIn_h hθW₀ hθRegW₀.1 (hρ 2) hsnH, rfl, hz⟩⟩
        obtain ⟨S', hS'N, hS'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
          (l := [ZFSet.omega.{u}, codeMap, t])
          (by intro a ha; rcases List.mem_cons.mp ha with rfl | ha
              · exact hsub_N0 _ hωN
              rcases List.mem_cons.mp ha with rfl | ha
              · exact hcm_N0
              · exact (List.mem_singleton.mp ha) ▸ htN0)
          ⟨∅, hsub_N0 _ h0N⟩
          ⟨C_seq, hCseq_H, fun z _ ↦ by
            constructor
            · intro hz
              obtain ⟨j, hj, C, _, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
              exact ⟨j, hj, rfl⟩
            · rintro ⟨j, hj, rfl⟩
              have hsj := snocSeq_mem_finSeqs htf hj
              obtain ⟨_, _, hEv⟩ := hcm_ev (snocSeq t j) hsj
              exact Filling.pair_mem_pairSep.mpr ⟨hj,
                (mem_powersetIn hcb_W0).mpr ⟨apply_mem hcm_W0_m
                  (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsj), hEv.1⟩, rfl⟩⟩
        have hS'eq : S' = C_seq := ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ heredCardLtIn W₀ θ
          · have hR := hS'R z hz
            simp only [envCons_zero, envCons_succ, envOfList] at hR
            refine hR.trans ?_
            constructor
            · rintro ⟨j, hj, rfl⟩
              have hsj := snocSeq_mem_finSeqs htf hj
              obtain ⟨_, _, hEv⟩ := hcm_ev (snocSeq t j) hsj
              exact Filling.pair_mem_pairSep.mpr ⟨hj,
                (mem_powersetIn hcb_W0).mpr ⟨apply_mem hcm_W0_m
                  (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsj), hEv.1⟩, rfl⟩
            · intro hz'; obtain ⟨j, hj, _, _, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz'
              exact ⟨j, hj, rfl⟩
          · exact ⟨fun h ↦ (hz (hH₀ _ (hEl₀.1 hS'N) h)).elim,
              fun h ↦ (hz (hH₀ _ hCseq_H h)).elim⟩
        exact hS'eq ▸ hS'N
      -- Use `hLim 0` to get `B ∈ borel W₀ c.X (zfNat n)`, then `exists_cantor_code_of_borel`
      -- and `reflect_code_in_N0` to get `C_B ∈ N₀`.
      have hB_borel :
          let B := ZFSet.sep (fun y ↦
            Capture.Trace.Large (fanAt U₀ t) (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y))
            (tuples W₀ c.X (zfNat n))
          B ∈ borel W₀ c.X (zfNat n) := by
        have hdefE : Definable2 W₀ fun j y ↦ evalCodeOn W₀ n (apply C_seq j) y := by
          have hCseq_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCseq_N0)).1
          have hcr := cantorRealsIn_mem (M := W₀)
          have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
          unfold evalCodeOn; zfdef [def_hasEval hcr hnv, def_app, app_mem]
        have hslice : ∀ j ∈ ZFSet.omega.{u},
            Test W₀ c.X (zfNat n) (fun y ↦ evalCodeOn W₀ n (apply C_seq j) y) := fun j hj ↦ by
          rw [hCseq_app j hj]
          obtain ⟨A, hAm, hEv⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hj)
          have hT := hasEval_trace hX_W0 hXsub_W0 hEv
          have hb := hT.borel hX_W0 (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
          have heq : ZFSet.sep (fun y ↦ evalCodeOn W₀ n (apply codeMap (snocSeq t j)) y)
              (tuples W₀ c.X (zfNat n)) = A ∩ tuples W₀ c.X (zfNat n) := ZFSet.ext fun y ↦ by
            rw [ZFSet.mem_sep, ZFSet.mem_inter, evalCodeOn_iff_of_hasEval hEv]; tauto
          change ZFSet.sep (fun y ↦ evalCodeOn W₀ n (apply codeMap (snocSeq t j)) y)
            (tuples W₀ c.X (zfNat n)) ∈ borel W₀ c.X (zfNat n)
          rw [heq]; exact hb
        have hL0 : Test W₀ c.X (zfNat n) fun y ↦
            Capture.Trace.Large (fanAt U₀ t) (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (hV : V₁ = V₂) {U' : ZFSet.{u}},
              (∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ E : ZFSet.{u} → ZFSet.{u} → Prop,
                Definable2 V₁ E → (∀ k ∈ ZFSet.omega.{u}, Test V₁ c.X (zfNat n) (E k)) →
                Test V₁ c.X (zfNat n) fun y ↦
                  Capture.Trace.Large (fanAt U' s) fun k ↦ E k y) →
              ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ E : ZFSet.{u} → ZFSet.{u} → Prop,
                Definable2 V₂ E → (∀ k ∈ ZFSet.omega.{u}, Test V₂ c.X (zfNat n) (E k)) →
                Test V₂ c.X (zfNat n) fun y ↦
                  Capture.Trace.Large (fanAt U' s) fun k ↦ E k y := by
            intro V₁ V₂ _ _ hV; subst hV; exact id
          exact aux hW₀_eq (hLim 0 G₀_ro hG₀_ro n) t htf _ hdefE hslice
        exact hL0
      obtain ⟨C_B0, hCB0_m, A_B0, hAB0_m, hEv0, hAB0_eq⟩ :=
        exists_cantor_code_of_borel hX_W0 hXsub_W0 hpos hB_borel
      have hψ_fm : HThetaFormula W₀ θ fun ρ ↦
          ∃ a ∈ ρ 1, ∀ j ∈ a,
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (apply (ρ 2) j) (ρ 3) (ρ 0)
              (zfNat 1) :=
        (ht_bex_sd hθW₀ hθRegW₀ (HThetaTerm.var 1)
          (ht_ball_sd hθW₀ hθRegW₀ (HThetaTerm.var 0)
            (HThetaFormula.ex
              ((HThetaFormula.app₃ (R := fun f a b ↦ b = apply f a)
                  (htheta_of_pureDelta0 hθW₀ hθRegW₀.1 CapturePairing.apply_test)
                  (HThetaTerm.var 5) (HThetaTerm.var 1) (HThetaTerm.var 0)).and
               (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
                  (HThetaTerm.var 0) (HThetaTerm.var 6) (HThetaTerm.var 3)
                  (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)))))).of_iff fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          refine exists_congr fun a ↦ and_congr_right fun ha ↦ forall₂_congr fun j hj ↦ ?_
          exact ⟨fun ⟨_, _, he, hpt⟩ ↦ he ▸ hpt,
            fun hpt ↦ ⟨_, Tools.apply_mem_heredCardLtIn_h hθW₀ hθRegW₀.1 (hρ 2)
              (hH₀ _ (hH₀ _ (hρ 1) ha) hj), rfl, hpt⟩⟩
      have hHW₀ : ∀ z ∈ heredCardLtIn W₀ θ, z ∈ W₀ := fun _ hz ↦
        ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp hz).1
      have hnatN0 : ∀ r : ℕ, zfNat.{u} r ∈ N₀ := fun r ↦ by
        induction r with
        | zero => exact hsub_N0 _ h0N
        | succ r ih => exact elemSubmodel_insert_mem hθW₀ hθRegW₀ hωθ hEl₀ ih ih
      obtain ⟨C_B, hCB_N0, hCB_sub, A_B, hAB_m, hEvB, hCB_iff⟩ :=
        reflect_code_in_N0 hθW₀ hθRegW₀ h1θW₀ hEl₀ (hsub_N0 _ h0N) hX_N0 hXsub_W0
          (l := [fanAt U₀ t, C_seq, zfNat n])
          (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
              · exact hUt_N0
              rcases List.mem_cons.mp hz with rfl | hz
              · exact hCseq_N0
              · exact (List.mem_singleton.mp hz) ▸ hnatN0 n)
          hψ_fm
          ⟨C_B0, hCB0_m, A_B0,
            TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
              (hEv0.borel cantorRealsIn_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))),
            hEv0, fun y hy ↦ by
            have hy_mem : y ∈ A_B0 ↔ y ∈ ZFSet.sep (fun y ↦
                Capture.Trace.Large (fanAt U₀ t) (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y))
                (tuples W₀ c.X (zfNat n)) := by
              rw [← hAB0_eq, ZFSet.mem_inter]; exact (and_iff_left hy).symm
            rw [hy_mem, ZFSet.mem_sep]
            simp only [and_iff_right hy, Capture.Trace.Large, envCons_zero,
              envCons_succ, envOfList]
            exact exists_congr fun a ↦ and_congr_right fun ha ↦ forall₂_congr fun j hj ↦ by
              have hUt_u : Narrow.IsUltra W₀ (fanAt U₀ t) := by
                have := hfam 0 G₀_ro hG₀_ro t htf
                have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                    V₁ = V₂ → Narrow.IsUltra V₁ (fanAt U₀ t) → Narrow.IsUltra V₂ (fanAt U₀ t) := by
                  rintro V₁ V₂ _ _ rfl; exact id
                exact aux hW₀_eq this
              have hjω : j ∈ ZFSet.omega.{u} :=
                ((mem_powersetIn omega_mem).mp (hUt_u.sub ha)).2 hj
              obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hjω)
              rw [← hCseq_app j hjω] at hEvj
              have hyC : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) := by
                have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hy
                exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
                  ⟨fun z hz ↦ by
                    obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                    exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩
              exact ⟨fun hev ↦ pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEvj hyC hev,
                fun hpt ↦ (evalCodeOn_iff_pointwiseEvalRk hEvj hyC).mpr
                  (pointwiseEvalRk_mono hHW₀ hpt)⟩⟩
      -- Show `evalCodeOn W₀ n C_B x` (otherwise lift a full generic `G₁` for a contradiction!).
      have hCB_x : evalCodeOn W₀ n C_B x := by
        by_contra hnCB
        have hxW₀ : x ∈ tuples W₀ c.X (zfNat n) := htuples_sub hx'
        have hCt_N0 : apply codeMap t ∈ N₀ :=
          elemSubmodel_apply_mem_h hθW₀ hθRegW₀ hEl₀ hcm_N0 htN0
        obtain ⟨At, hAt_m, hEvt⟩ := hcm_ev t htf
        have hCt_sub : apply codeMap t ⊆ codeBase (zfNat n) := hEvt.1
        have hnegB_N0 := negCode_mem_elem_sd hθW₀ hθRegW₀ hωθ hEl₀ (hsub_N0 _ h0N) hCB_N0 hCB_sub
        let C_bad := pairInterCode W₀ n (apply codeMap t) (negCode C_B)
        have hCt_m : apply codeMap t ∈ W₀ :=
          apply_mem hcm_W0_m (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf)
        have hCB_m : C_B ∈ W₀ := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCB_N0)).1
        have hEv_badC := hasEval_pairInterCode cantorRealsIn_mem hCt_m (negCode_mem hCB_m) hEvt
          (hasEval_negCode cantorRealsIn_mem hEvB)
        have hEv_bad := hasEval_trace hX_W0 hXsub_W0 hEv_badC
        have hbad_m : C_bad ∈ W₀ := pairInterCode_mem_bcl hCt_m (negCode_mem hCB_m)
        have hbad_x : evalCodeOn W₀ n C_bad x := by
          rw [evalCodeOn_pairInterCode hCt_m (negCode_mem hCB_m) hEvt
            (hasEval_negCode cantorRealsIn_mem hEvB)]
          have hext_cm : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
              (p ∈ G₀ ↔ ∃ r ∈ G_x,
                (S.iters n).poset.Le r (apply (S.emb 0 n).fn p)) := by
            intro p hp hpN
            have hfn_eq : (S.emb 0 (k + 1)).fn = (S.emb 0 n).fn :=
              congrArg (fun j ↦ (S.emb 0 j).fn) hn_eq.symm
            have hle_eq : (S.iters (0 + (k + 1))).poset.Le = (S.iters n).poset.Le :=
              congrArg (fun j ↦ (S.iters j).poset.Le) (by rw [Nat.zero_add, hn_eq])
            have h' := hext p hp hpN
            rwa [hfn_eq, hle_eq] at h'
          have htT' : t ∈ evalLaverNice (S.iters n).poset G_x (apply (X (k + 1)) e) := by
            simpa only [T, Pₙ, n, Nat.zero_add] using htT
          exact ⟨(hcm_W0 x hx' G_x hGx' hbase' hext_cm t htf).mp htT',
            (evalCodeOn_negCode_of_hasEval (fun _ h ↦ h) hCB_m hEvB
              (by
                have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hxW₀
                exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
                  ⟨fun z hz ↦ by
                    obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                    exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩)).mpr hnCB⟩
        have hpos_bad : Positive W₀ c.X (zfNat n)
            ((At ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B)) ∩
              tuples W₀ c.X (zfNat n)) := by
          by_contra hnp
          have hCbad_N0 : C_bad ∈ N₀ := by
            have hneg_t_N0 := negCode_mem_elem_sd hθW₀ hθRegW₀ hωθ hEl₀ (hsub_N0 _ h0N)
              hCt_N0 hCt_sub
            have hneg_nB_N0 := negCode_mem_elem_sd hθW₀ hθRegW₀ hωθ hEl₀ (hsub_N0 _ h0N)
              hnegB_N0 (hasEval_negCode cantorRealsIn_mem hEvB).1
            obtain ⟨hfsN0, hclN0, hcbN0⟩ :=
              codeBase_parts_mem_N hθW₀ hθRegW₀ hωθ hEl₀ (hsub_N0 _ h0N) (hsub_N0 _ hωN) n
            have hpu_m :
                pairUnionCode W₀ n (negCode (apply codeMap t)) (negCode (negCode C_B)) ∈ W₀ := by
              unfold pairUnionCode
              have hpm := powersetIn_mem hcb_W0
              have _ : negCode (apply codeMap t) ∈ W₀ := negCode_mem hCt_m
              have _ : negCode (negCode C_B) ∈ W₀ := negCode_mem (negCode_mem hCB_m)
              have _ : zfNat.{u} 0 ∈ W₀ := empty_mem W₀
              exact unionCode_mem (V := W₀) n (pairSep_mem (by zfdef) omega_mem hpm)
            have hpu_sub : pairUnionCode W₀ n (negCode (apply codeMap t))
                (negCode (negCode C_B)) ⊆ codeBase (zfNat n) := fun w hw ↦ by
              unfold pairUnionCode unionCode at hw
              rcases ZFSet.mem_insert_iff.mp hw with rfl | h2
              · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
                  ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inr rfl)))⟩
              · exact ZFSet.sep_subset h2
            have hpu_H :=
              subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hpu_m (hEl₀.1 hcbN0) hpu_sub
            have hmem_pu : ∀ w, w ∈ pairUnionCode W₀ n (negCode (apply codeMap t))
                (negCode (negCode C_B)) ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
                w ∈ codeBase (zfNat n) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
                  ∃ y ∈ codeLabel (zfNat n), ∃ cs ∈ heredCardLtIn W₀ θ,
                    cs = consSeq j s ∧ w = ZFSet.pair cs y ∧
                    ((j = zfNat 0 ∧ ZFSet.pair s y ∈ negCode (apply codeMap t)) ∨
                     (j ≠ zfNat 0 ∧ ZFSet.pair s y ∈ negCode (negCode C_B))) := fun w ↦ by
              let Fp := ZFSet.pairSep (fun j C ↦
                  (j = zfNat 0 ∧ C = negCode (apply codeMap t)) ∨
                  (j ≠ zfNat 0 ∧ C = negCode (negCode C_B)))
                ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
              have hFpf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) Fp :=
                ⟨Filling.pairSep_subset, fun j hj ↦ by
                  by_cases h0 : j = zfNat 0
                  · exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj, (mem_powersetIn hcb_W0).mpr
                      ⟨negCode_mem (apply_mem hcm_W0_m (TransitiveModel.trans
                        (finSeqs_mem_of_mem omega_mem) htf)),
                        (hasEval_negCode cantorRealsIn_mem hEvt).1⟩, .inl ⟨h0, rfl⟩⟩,
                      fun _ hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim And.right
                        fun h' ↦ (h'.1 h0).elim⟩
                  · exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj, (mem_powersetIn hcb_W0).mpr
                      ⟨negCode_mem (negCode_mem ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp
                        (hEl₀.1 hCB_N0)).1),
                        (hasEval_negCode cantorRealsIn_mem
                          (hasEval_negCode cantorRealsIn_mem hEvB)).1⟩, .inr ⟨h0, rfl⟩⟩,
                      fun _ hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
                        (fun h' ↦ (h0 h'.1).elim) And.right⟩⟩
              have hFps : ∀ j ∈ ZFSet.omega.{u}, apply Fp j ⊆ codeBase (zfNat n) := fun j hj ↦
                ((mem_powersetIn hcb_W0).mp (apply_mem_codomain hFpf hj)).2
              have hFpa : ∀ j ∈ ZFSet.omega.{u},
                  (j = zfNat 0 → apply Fp j = negCode (apply codeMap t)) ∧
                  (j ≠ zfNat 0 → apply Fp j = negCode (negCode C_B)) := fun j hj ↦ by
                obtain ⟨C, hC, _⟩ := hFpf.2 j hj
                have he := apply_eq_of_mem (isFunction_of_isFunc hFpf) hC
                rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨h0, rfl⟩ | ⟨h0, rfl⟩
                · exact ⟨fun _ ↦ he, fun h ↦ (h h0).elim⟩
                · exact ⟨fun h ↦ (h0 h).elim, fun _ ↦ he⟩
              change w ∈ unionCode n Fp ↔ _
              rw [mem_unionCode hFps]
              refine or_congr_right ⟨?_, ?_⟩
              · rintro ⟨j, hj, s, y, hsy, rfl⟩
                by_cases h0 : j = zfNat 0
                · rw [(hFpa j hj).1 h0] at hsy
                  obtain ⟨s', hs, y', hy, hpe⟩ := ZFSet.mem_prod.mp
                    ((hasEval_negCode cantorRealsIn_mem hEvt).1 hsy)
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
                  exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hj, hy⟩, j, hj, s, hs,
                    y, hy, consSeq j s, hH₀ _ (hEl₀.1 hfsN0) (consSeq_mem_finSeqs hs hj), rfl, rfl,
                    .inl ⟨h0, hsy⟩⟩
                · rw [(hFpa j hj).2 h0] at hsy
                  obtain ⟨s', hs, y', hy, hpe⟩ := ZFSet.mem_prod.mp
                    ((hasEval_negCode cantorRealsIn_mem
                      (hasEval_negCode cantorRealsIn_mem hEvB)).1 hsy)
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
                  exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hj, hy⟩, j, hj, s, hs,
                    y, hy, consSeq j s, hH₀ _ (hEl₀.1 hfsN0) (consSeq_mem_finSeqs hs hj), rfl, rfl,
                    .inr ⟨h0, hsy⟩⟩
              · rintro ⟨_, j, hj, s, _, y, _, _, _, rfl, rfl, ⟨h0, hp⟩ | ⟨h0, hp⟩⟩
                · exact ⟨j, hj, s, y, by rw [(hFpa j hj).1 h0]; exact hp, rfl⟩
                · exact ⟨j, hj, s, y, by rw [(hFpa j hj).2 h0]; exact hp, rfl⟩
            have hfm_pu : HThetaFormula W₀ θ fun ρ ↦
                ∀ w ∈ heredCardLtIn W₀ θ, w ∈ ρ 0 ↔ w = ZFSet.pair (ρ 1) (ρ 2) ∨
                  w ∈ ρ 3 ∧ ∃ j ∈ ρ 4, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, ∃ cs ∈ heredCardLtIn W₀ θ,
                    cs = consSeq j s ∧ w = ZFSet.pair cs y ∧
                    ((j = ρ 1 ∧ ZFSet.pair s y ∈ ρ 7) ∨ (j ≠ ρ 1 ∧ ZFSet.pair s y ∈ ρ 8)) :=
              (HThetaFormula.all (HThetaFormula.iff
                (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
                ((HThetaFormula.eq (HThetaTerm.var 0)
                    (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 2) (HThetaTerm.var 3))).or
                  ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
                    (ht_bex_sd hθW₀ hθRegW₀ (HThetaTerm.var 5)
                      (ht_bex_sd hθW₀ hθRegW₀ (HThetaTerm.var 7)
                        (ht_bex_sd hθW₀ hθRegW₀ (HThetaTerm.var 9)
                          (HThetaFormula.ex
                            ((ht_consSeq_eq_sd hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                                (HThetaTerm.var 3) (HThetaTerm.var 2)).and
                              ((HThetaFormula.eq (HThetaTerm.var 4)
                                  (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                                    (HThetaTerm.var 1))).and
                                (((HThetaFormula.eq (HThetaTerm.var 3) (HThetaTerm.var 6)).and
                                    (ht_pm_sd hθW₀ hθRegW₀ hωθ (HThetaTerm.var 2)
                                      (HThetaTerm.var 1) (HThetaTerm.var 12))).or
                                 ((HThetaFormula.eq (HThetaTerm.var 3) (HThetaTerm.var 6)).not.and
                                    (ht_pm_sd hθW₀ hθRegW₀ hωθ (HThetaTerm.var 2)
                                      (HThetaTerm.var 1) (HThetaTerm.var 13)))))))))))))).of_iff
                fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
            obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm_pu
              (l := [∅, zfNat 1, codeBase (zfNat n), ZFSet.omega.{u}, finSeqs ZFSet.omega.{u},
                codeLabel (zfNat n), negCode (apply codeMap t), negCode (negCode C_B)])
              (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                  rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
                  · exact hsub_N0 _ h0N
                  · exact hnatN0 1
                  · exact hcbN0
                  · exact hsub_N0 _ hωN
                  · exact hfsN0
                  · exact hclN0
                  · exact hneg_t_N0
                  · exact hneg_nB_N0)
              ⟨∅, hsub_N0 _ h0N⟩ ⟨_, hpu_H, fun w _ ↦ hmem_pu w⟩
            have hpu_N0 : pairUnionCode W₀ n (negCode (apply codeMap t))
                (negCode (negCode C_B)) ∈ N₀ :=
              (ZFSet.ext fun w ↦ by
                by_cases hw : w ∈ heredCardLtIn W₀ θ
                · exact (hD'R w hw).trans (hmem_pu w).symm
                · exact ⟨fun h ↦ (hw (hH₀ _ (hEl₀.1 hD'N) h)).elim,
                    fun h ↦ (hw (hH₀ _ hpu_H h)).elim⟩) ▸ hD'N
            exact negCode_mem_elem_sd hθW₀ hθRegW₀ hωθ hEl₀ (hsub_N0 _ h0N) hpu_N0 hpu_sub
          have hTW₀_N0 := tuples_mem_elem hθW₀ hθRegW₀ hωθ hEl₀ hX_N0 n (hnatN0 n)
          let B_bad := (At ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B)) ∩
            tuples W₀ c.X (zfNat n)
          have hBbad_N0 : B_bad ∈ N₀ := by
            have hBb_m : B_bad ∈ W₀ := inter_mem (inter_mem hAt_m
              (sdiff_mem (tuples_mem _ cantorRealsIn_mem _
                (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hAB_m))
              (tuples_mem _ hX_W0 _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
            have hBb_H := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hBb_m (hEl₀.1 hTW₀_N0)
              (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
            have hfm_b : HThetaFormula W₀ θ fun ρ ↦
                ∀ y ∈ heredCardLtIn W₀ θ, y ∈ ρ 0 ↔
                  y ∈ ρ 1 ∧ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (ρ 2) (ρ 3) y
                    (zfNat 1) :=
              HThetaFormula.all (HThetaFormula.iff
                (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
                ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
                 (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
                   (HThetaTerm.var 3) (HThetaTerm.var 4) (HThetaTerm.var 0)
                   (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1))))
            have hBb_iff : ∀ y, y ∈ B_bad ↔ y ∈ tuples W₀ c.X (zfNat n) ∧
                IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C_bad (zfNat n) y (zfNat 1) :=
              fun y ↦ by
                constructor
                · intro hy
                  have hyT := (ZFSet.mem_inter.mp hy).2
                  have hyC : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) := by
                    have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hyT
                    exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
                      ⟨fun z hz ↦ by
                        obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                        exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩
                  exact ⟨hyT, pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEv_badC hyC
                    ⟨_, inter_mem hAt_m (sdiff_mem (tuples_mem _ cantorRealsIn_mem _
                        (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hAB_m),
                      hEv_badC, (ZFSet.mem_inter.mp hy).1⟩⟩
                · rintro ⟨hyT, hpt⟩
                  have hyC : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) := by
                    have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hyT
                    exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
                      ⟨fun z hz ↦ by
                        obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                        exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩
                  obtain ⟨_, _, hEv0, hy0⟩ := (evalCodeOn_iff_pointwiseEvalRk hEv_badC hyC).mpr
                    (pointwiseEvalRk_mono hHW₀ hpt)
                  exact ZFSet.mem_inter.mpr
                    ⟨((evalCodeOn_iff_of_hasEval hEv_badC).mp
                      ((evalCodeOn_iff_of_hasEval hEv0).mpr hy0)), hyT⟩
            obtain ⟨B', hB'N, hB'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm_b
              (l := [tuples W₀ c.X (zfNat n), C_bad, zfNat n])
              (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
                  · exact hTW₀_N0
                  rcases List.mem_cons.mp hz with rfl | hz
                  · exact hCbad_N0
                  · exact (List.mem_singleton.mp hz) ▸ hnatN0 n)
              ⟨∅, hsub_N0 _ h0N⟩ ⟨B_bad, hBb_H, fun y _ ↦ hBb_iff y⟩
            exact (ZFSet.ext fun y ↦ by
              by_cases hy : y ∈ heredCardLtIn W₀ θ
              · exact (hB'R y hy).trans (hBb_iff y).symm
              · exact ⟨fun h ↦ (hy (hH₀ _ (hEl₀.1 hB'N) h)).elim,
                  fun h ↦ (hy (hH₀ _ hBb_H h)).elim⟩) ▸ hB'N
          obtain ⟨B_name, hBnN, hBn_is, hBn_eq⟩ :=
            (mem_genericSubmodel_iff P₀ hG₀.one_mem).mp hBbad_N0
          have hnp' : ¬ Positive (s.middle.extend P₀ hG₀).carrier c.X (zfNat (k + 1)) B_bad := by
            simpa only [n, Nat.zero_add, B_bad] using hnp
          have hmem' : x ∈ B_bad := by
            simpa only [n, Nat.zero_add, B_bad] using ZFSet.mem_inter.mpr
              ⟨(evalCodeOn_iff_of_hasEval hEv_badC).mp hbad_x, hxW₀⟩
          exact avoids_nonpos_of_elem_ccc (S.cccs 0) hθM hθReg h1θ hEl
            (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N mp.pow_X_H hXN_M hG₀ hBnN hBn_is
            (by rw [hBn_eq]; exact hnp') hx hxd hxN (by rw [hBn_eq]; exact hmem')
        have hEv_bad' : HasEval (s.middle.extend (roPoset P₀) hG₀_ro).carrier c.X (zfNat n)
            C_bad ((At ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B)) ∩
              tuples W₀ c.X (zfNat n)) := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ B, HasEval V₁ c.X (zfNat n) C_bad B →
              HasEval V₂ c.X (zfNat n) C_bad B := by rintro _ _ _ _ rfl _ h; exact h
          exact aux hW₀_eq.symm _ hEv_bad
        have hpos_bad' : Positive (s.middle.extend (roPoset P₀) hG₀_ro).carrier c.X (zfNat n)
            ((At ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B)) ∩
              tuples W₀ c.X (zfNat n)) := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ B, Positive V₁ c.X (zfNat n) B → Positive V₂ c.X (zfNat n) B := by
            rintro _ _ _ _ rfl _ h; exact h
          exact aux hW₀_eq.symm _ hpos_bad
        obtain ⟨rq, hrq, hlift_ev⟩ := R.code_pos_mem_quotient 0 n G₀_ro hG₀_ro C_bad
          ((At ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B)) ∩ tuples W₀ c.X (zfNat n))
          (by rw [hW₀_eq]; exact hbad_m) hEv_bad' hpos_bad'
        obtain ⟨G₁_ro, hG₁_ro, hrqG₁, hproj⟩ :=
          exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀_ro hrq
        change projImage (roPoset P₀) (roProjGraph (S.emb 0 n)) G₁_ro = G₀_ro at hproj
        let G₁ := roPreFilter (S.iters (0 + n)).poset G₁_ro
        obtain ⟨hG₁, hG₁_ro_eq, hW₁_eq⟩ := roPreFilter_generic hG₁_ro
        have hproj0 : (S.emb 0 n).preimage G₁ = G₀ := by
          have hG₁_n : IsGeneric (S.iters n).poset G₁ :=
            (congrArg (fun j ↦ IsGeneric (S.iters j).poset G₁) (Nat.zero_add n)).mp hG₁
          have hp := projImage_roFilter_eq S n hG₁_n
          have hG₁_f : roFilter (S.iters n).poset G₁ = G₁_ro := by
            have aux : ∀ {a b : ℕ} (hab : a = b) (hg : roFilter (S.iters a).poset G₁ = G₁_ro),
                roFilter (S.iters b).poset G₁ = G₁_ro := by rintro _ _ rfl; exact id
            exact aux (Nat.zero_add n) hG₁_ro_eq
          change projImage (roPoset P₀) (roProjGraph (S.emb 0 n))
            (roFilter (S.iters n).poset G₁) = roFilter P₀ ((S.emb 0 n).preimage G₁) at hp
          rw [hG₁_f, hproj] at hp
          have hpre := congrArg (roPreFilter P₀) hp
          rw [roPreFilter_roFilter_eq hG₀, roPreFilter_roFilter_eq
            ((S.emb 0 n).preimage_isGeneric hG₁)] at hpre
          exact hpre.symm
        let W₁ := (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
        have hW01 : W₀ ⊆ W₁ := by
          have hsub : (s.middle.extend (S.iters 0).poset
              ((S.emb 0 n).preimage_isGeneric hG₁)).carrier ⊆ W₁ :=
            fun _ hx ↦ CompleteEmbedding.genericExtension_subset (S.emb 0 n) G₁ hx
          have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
              (s.middle.extend P₀ hG').carrier ⊆ W₁ → W₀ ⊆ W₁ := by
            rintro G' hG' rfl h; exact h
          exact aux ((S.emb 0 n).preimage_isGeneric hG₁) hproj0 hsub
        have hbad_z_ro := hlift_ev G₁_ro hG₁_ro hrqG₁ hproj
        have hz_eq_drop : dropFirst 0 n (val G₁_ro (iterZName S (0 + n))) =
            val G₁_ro (iterZName S (0 + n)) := by
          let v := val G₁_ro (iterZName S (0 + n))
          have hz_m : v ∈ tuples (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁_ro).carrier
              (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁_ro).carrier)
              (zfNat (0 + n)) := iterZName_mem_tuples S (0 + n) hG₁_ro
          have hf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mp hz_m
          have hvf := isFunction_of_isFunc hf
          have hvd : dom v = zfNat n := by rw [dom_eq_of_isFunc hf, Nat.zero_add]
          have hzf_mem : ∀ (m : ℕ) (f : Fin m → ZFSet.{u}) (z : ZFSet.{u}),
              z ∈ zfFinSeq m f ↔ ∃ i : Fin m, z = ZFSet.pair (zfNat i.val) (f i) := by
            intro m; induction m with
            | zero => intro f z; simp [zfFinSeq]
            | succ m ih =>
              intro f z
              rw [zfFinSeq, ZFSet.mem_insert_iff, ih]
              constructor
              · rintro (rfl | ⟨i, rfl⟩)
                · exact ⟨Fin.last m, rfl⟩
                · exact ⟨i.castSucc, rfl⟩
              · rintro ⟨i, rfl⟩
                refine Fin.lastCases ?_ (fun j ↦ ?_) i
                · exact .inl rfl
                · exact .inr ⟨j, rfl⟩
          unfold dropFirst; refine ZFSet.ext fun z ↦ ?_
          rw [hzf_mem]
          constructor
          · rintro ⟨i, rfl⟩
            have h0i : 0 + i.val = i.val := Nat.zero_add i.val
            rw [h0i]
            exact pair_apply_mem hvf (by rw [hvd]; exact (zfNat_mem_zfNat_iff i.val n).mpr i.isLt)
          · intro hz
            obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
            have ha' : a ∈ zfNat n := by simpa only [Nat.zero_add] using ha
            obtain ⟨j, hjlt, rfl⟩ := mem_zfNat_nat_iff.mp ha'
            exact ⟨⟨j, hjlt⟩, by
              have h0j : 0 + j = j := Nat.zero_add j
              rw [h0j]; exact congrArg (ZFSet.pair (zfNat j)) (apply_eq_of_mem hvf hz).symm⟩
        have hbad_z : evalCodeOn W₁ n C_bad (val G₁_ro (iterZName S (0 + n))) := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ y, evalCodeOn V₁ n C_bad y → evalCodeOn V₂ n C_bad y := by
            rintro _ _ _ _ rfl _ h; exact h
          exact aux hW₁_eq.symm _ (hz_eq_drop ▸ hbad_z_ro)
        have hz_mem : val G₁_ro (iterZName S (0 + n)) ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) := by
          have h := iterZName_mem_tuples S (0 + n) hG₁_ro
          change _ ∈ tuples (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁_ro).carrier
            (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁_ro).carrier)
            (zfNat (0 + n)) at h
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → val G₁_ro (iterZName S (0 + n)) ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
              val G₁_ro (iterZName S (0 + n)) ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) := by
            rintro _ _ _ _ rfl; exact id
          exact aux hW₁_eq.symm (by simpa only [Nat.zero_add] using h)
        have hpair_eq_W : pairInterCode W₀ n (apply codeMap t) (negCode C_B) =
            pairInterCode W₁ n (apply codeMap t) (negCode C_B) := by
          unfold pairInterCode pairUnionCode unionCode
          congr 2; refine ZFSet.ext fun w ↦ by
            simp only [ZFSet.mem_sep]
            refine and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun hj ↦
              exists_congr fun s' ↦ and_congr_right fun _ ↦
              exists_congr fun y' ↦ and_congr_right fun _ ↦
              and_congr_left fun _ ↦ ?_
            have happ_eq :
                apply (ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = negCode (apply codeMap t)) ∨
                  (k ≠ zfNat 0 ∧ C = negCode (negCode C_B)))
                  ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))) j =
                apply (ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = negCode (apply codeMap t)) ∨
                  (k ≠ zfNat 0 ∧ C = negCode (negCode C_B)))
                  ZFSet.omega.{u} (powersetIn W₁ (codeBase (zfNat n)))) j := by
              have hsub1 : negCode (apply codeMap t) ⊆ codeBase (zfNat n) :=
                (hasEval_negCode cantorRealsIn_mem hEvt).1
              have hsub2 : negCode (negCode C_B) ⊆ codeBase (zfNat n) :=
                (hasEval_negCode cantorRealsIn_mem (hasEval_negCode cantorRealsIn_mem hEvB)).1
              have hm1 := negCode_mem hCt_m
              have hm2 := negCode_mem (negCode_mem hCB_m)
              have hcb1 :=
                codeBase_mem (V := W₀) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
              have hcb2 :=
                codeBase_mem (V := W₁) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
              have hfn1 : IsFunction (ZFSet.pairSep (fun k C ↦
                  (k = zfNat 0 ∧ C = negCode (apply codeMap t)) ∨
                  (k ≠ zfNat 0 ∧ C = negCode (negCode C_B)))
                  ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))) :=
                ⟨fun _ hp ↦ let ⟨_, _, _, _, he, _⟩ := ZFSet.mem_pairSep.mp hp; ⟨_, _, he⟩,
                 fun _ _ _ h1 h2 ↦ by
                  rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨h0, rfl⟩ | ⟨h0, rfl⟩ <;>
                  rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h0', rfl⟩ | ⟨h0', rfl⟩
                  · rfl
                  · exact (h0' h0).elim
                  · exact (h0 h0').elim
                  · rfl⟩
              have hfn2 : IsFunction (ZFSet.pairSep (fun k C ↦
                  (k = zfNat 0 ∧ C = negCode (apply codeMap t)) ∨
                  (k ≠ zfNat 0 ∧ C = negCode (negCode C_B)))
                  ZFSet.omega.{u} (powersetIn W₁ (codeBase (zfNat n)))) :=
                ⟨fun _ hp ↦ let ⟨_, _, _, _, he, _⟩ := ZFSet.mem_pairSep.mp hp; ⟨_, _, he⟩,
                 fun _ _ _ h1 h2 ↦ by
                  rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨h0, rfl⟩ | ⟨h0, rfl⟩ <;>
                  rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h0', rfl⟩ | ⟨h0', rfl⟩
                  · rfl
                  · exact (h0' h0).elim
                  · exact (h0 h0').elim
                  · rfl⟩
              by_cases hj0 : j = zfNat 0
              · rw [apply_eq_of_mem hfn1 (Filling.pair_mem_pairSep.mpr ⟨hj,
                    (mem_powersetIn hcb1).mpr ⟨hm1, hsub1⟩, .inl ⟨hj0, rfl⟩⟩),
                  apply_eq_of_mem hfn2 (Filling.pair_mem_pairSep.mpr ⟨hj,
                    (mem_powersetIn hcb2).mpr ⟨hW01 hm1, hsub1⟩, .inl ⟨hj0, rfl⟩⟩)]
              · rw [apply_eq_of_mem hfn1 (Filling.pair_mem_pairSep.mpr ⟨hj,
                    (mem_powersetIn hcb1).mpr ⟨hm2, hsub2⟩, .inr ⟨hj0, rfl⟩⟩),
                  apply_eq_of_mem hfn2 (Filling.pair_mem_pairSep.mpr ⟨hj,
                    (mem_powersetIn hcb2).mpr ⟨hW01 hm2, hsub2⟩, .inr ⟨hj0, rfl⟩⟩)]
            rw [happ_eq]
        obtain ⟨At1, _, hEvt1⟩ := hasEval_cantor_lift hW01 hCt_m hEvt
        obtain ⟨nB1, _, hEvnB1⟩ := hasEval_cantor_lift hW01 (negCode_mem hCB_m)
          (hasEval_negCode cantorRealsIn_mem hEvB)
        have hbad_z1 : evalCodeOn W₁ n (pairInterCode W₁ n (apply codeMap t) (negCode C_B))
            (val G₁_ro (iterZName S (0 + n))) := by
          change evalCodeOn W₁ n (pairInterCode W₀ n (apply codeMap t) (negCode C_B)) _ at hbad_z
          rwa [hpair_eq_W] at hbad_z
        have ⟨ht_z, hnB_z⟩ := (evalCodeOn_pairInterCode (hW01 hCt_m) (hW01 (negCode_mem hCB_m))
          hEvt1 hEvnB1).mp hbad_z1
        have hG₁_n : IsGeneric (S.iters n).poset G₁ :=
          (congrArg (fun j ↦ IsGeneric (S.iters j).poset G₁) (Nat.zero_add n)).mp hG₁
        have hG₁_f : roFilter (S.iters n).poset G₁ = G₁_ro := by
          have aux : ∀ {a b : ℕ} (hab : a = b) (hg : roFilter (S.iters a).poset G₁ = G₁_ro),
              roFilter (S.iters b).poset G₁ = G₁_ro := by rintro _ _ rfl; exact id
          exact aux (Nat.zero_add n) hG₁_ro_eq
        have hz_eq_n : val G₁_ro (iterZName S (0 + n)) =
            val (roFilter (S.iters n).poset G₁) (iterZName S n) := by
          rw [hG₁_f]; exact congrArg (fun j ↦ val G₁_ro (iterZName S j)) (Nat.zero_add n)
        have hW₁_eq_n : W₁ = (s.middle.extend (S.iters n).poset hG₁_n).carrier := by
          have aux : ∀ {a b : ℕ} (hab : a = b) (ha : IsGeneric (S.iters a).poset G₁)
              (hb : IsGeneric (S.iters b).poset G₁),
              (s.middle.extend (S.iters a).poset ha).carrier =
              (s.middle.extend (S.iters b).poset hb).carrier := by rintro _ _ rfl _ _; rfl
          exact aux (Nat.zero_add n) hG₁ hG₁_n
        have ht_in_val : t ∈ val (normFilter (S.iters n).poset G₁) (apply (X (k + 1)) e) :=
          (hcm_W1 G₁ hG₁_n hproj0 t htf).mpr (by
            have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                V₁ = V₂ → ∀ y, evalCodeOn V₁ n (apply codeMap t) y →
                evalCodeOn V₂ n (apply codeMap t) y := by rintro _ _ _ _ rfl _ h; exact h
            exact aux hW₁_eq_n _ (hz_eq_n ▸ ht_z))
        obtain ⟨idx, hidx, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp he
        have hval_good := (good_iff (L n).top (L n).fan ((L n).numbering.stem_at idx)
          (nice_name (L n).top (he_eq ▸ hτ))).mp ((L n).indexes.2.1 idx hidx ξ hξ)
          (normFilter (S.iters n).poset G₁) (normFilter_generic hG₁_n)
        have hst_eq' : st = apply m idx := by dsimp only [st]; rw [he_eq, Capture.Trace.unpack_pair]
        have hX_eq_n : X (k + 1) = X n := congrArg X hn_eq.symm
        have hlab_in : CreatureQSet.lab (val (normFilter (S.iters n).poset G₁)
            (apply (X n) (ZFSet.pair idx ξ))) t ∈
            fanAt (val (normFilter (S.iters n).poset G₁) (U n)) t :=
          hval_good.2.2.2 t (he_eq ▸ hX_eq_n ▸ ht_in_val) (hst_eq' ▸ hst_t)
        have hU1_eq := hU_eq n G₁ hG₁_n
        rw [hU1_eq, hLift n hpos G₁ hG₁_n] at hlab_in
        have hfam_eq : pairOfUltraFam (s.middle.extend (S.iters 0).poset
              ((S.emb 0 n).preimage_isGeneric (by simpa [Nat.zero_add] using hG₁_n))).carrier c.X
            (val (roFilter P₀ ((S.emb 0 n).preimage G₁)) (U_ro 0)) n =
            pairOfUltraFam W₀ c.X U₀ n := by
          have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
              pairOfUltraFam (s.middle.extend P₀ hG').carrier c.X
                (val (roFilter P₀ G') (U_ro 0)) n = pairOfUltraFam W₀ c.X U₀ n := by
            rintro _ _ rfl; rfl
          exact aux ((S.emb 0 n).preimage_isGeneric (by simpa [Nat.zero_add] using hG₁_n)) hproj0
        have hlab_in' : CreatureQSet.lab (val (normFilter (S.iters n).poset G₁)
            (apply (X n) (ZFSet.pair idx ξ))) t ∈
            fanAt (familyLift W₁ (val G₁_ro (iterZName S (0 + n)))
              (pairOfUltraFam W₀ c.X U₀ n) n) t := by
          rw [hfam_eq] at hlab_in
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ z,
              CreatureQSet.lab (val (normFilter (S.iters n).poset G₁)
                (apply (X n) (ZFSet.pair idx ξ))) t ∈
                fanAt (familyLift V₁ z (pairOfUltraFam W₀ c.X U₀ n) n) t →
              CreatureQSet.lab (val (normFilter (S.iters n).poset G₁)
                (apply (X n) (ZFSet.pair idx ξ))) t ∈
                fanAt (familyLift V₂ z (pairOfUltraFam W₀ c.X U₀ n) n) t := by
            rintro _ _ _ _ rfl _ h; exact h
          exact aux hW₁_eq_n.symm _ (hz_eq_n.symm ▸ hlab_in)
        have hU0_W0 : U₀ ∈ W₀ := by
          have hU_ro0_m : U_ro 0 ∈ s.middle.carrier :=
            ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hU0N)).1
          have : U₀ ∈ (s.middle.extend (roPoset P₀) hG₀_ro).carrier :=
            ⟨U_ro 0, hU_ro0_m, (hUn 0).isName, rfl⟩
          rwa [hW₀_eq] at this
        have hzm_W1 : val G₁_ro (iterZName S (0 + n)) ∈ W₁ :=
          TransitiveModel.trans
            (tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
            hz_mem
        rw [fanAt_familyLift hzm_W1 (hW01 (pairOfUltraFam_mem hX_W0 hU0_W0 n)) n htf,
          apply_pairOfUltraFam hX_W0 hU0_W0 n htf] at hlab_in'
        have hlab_in := hlab_in'
        obtain ⟨negSeq, hneg_f, hneg_app⟩ := exists_negSeq_in_W
          ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCseq_N0)).1 hCseq_f
        have hpair_in : ZFSet.pair negSeq (negCode C_B) ∈
            pairOfUltraC W₀ c.X (fanAt U₀ t) n := by
          unfold pairOfUltraC
          refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hneg_f,
            (mem_powersetIn hcb_W0).mpr ⟨negCode_mem hCB_m,
              (hasEval_negCode cantorRealsIn_mem hEvB).1⟩⟩, ?_⟩
          rw [Capture.Trace.unpack_pair]
          refine ⟨fun j hj ↦ ?_, tuples W₀ (cantorRealsIn W₀) (zfNat n) \ A_B,
            sdiff_mem (tuples_mem _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hAB_m,
            hasEval_negCode cantorRealsIn_mem hEvB, fun y hy ↦ ?_⟩
          · rw [hneg_app j hj, hCseq_app j hj]
            obtain ⟨Aj, hAjm, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hj)
            exact ⟨_, sdiff_mem (tuples_mem _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hAjm,
              hasEval_negCode cantorRealsIn_mem hEvj⟩
          · have hyC : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) := by
              have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hy
              exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
                ⟨fun z hz ↦ by
                  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                  exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩
            rw [ZFSet.mem_sdiff, and_iff_right hyC]
            have hneg_ev_iff : evalCodeOn W₀ n C_B y ↔ y ∈ A_B :=
              evalCodeOn_iff_of_hasEval hEvB
            have hCB_y : evalCodeOn W₀ n C_B y ↔
                Capture.Trace.Large (fanAt U₀ t) (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) := by
              rw [hCB_iff y hy]
              simp only [Capture.Trace.Large, envCons_zero, envCons_succ, envOfList]
              exact exists_congr fun a ↦ and_congr_right fun ha ↦ forall₂_congr fun j hj ↦ by
                have hUt_u : Narrow.IsUltra W₀ (fanAt U₀ t) := by
                  have := hfam 0 G₀_ro hG₀_ro t htf
                  have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                      V₁ = V₂ → Narrow.IsUltra V₁ (fanAt U₀ t) → Narrow.IsUltra V₂ (fanAt U₀ t) :=
                    by rintro _ _ _ _ rfl; exact id
                  exact aux hW₀_eq this
                have hjω : j ∈ ZFSet.omega.{u} :=
                  ((mem_powersetIn omega_mem).mp (hUt_u.sub ha)).2 hj
                obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hjω)
                rw [← hCseq_app j hjω] at hEvj
                exact ⟨fun hpt ↦ (evalCodeOn_iff_pointwiseEvalRk hEvj hyC).mpr
                    (pointwiseEvalRk_mono hHW₀ hpt),
                  fun hev ↦ pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEvj hyC hev⟩
            rw [← hneg_ev_iff, hCB_y]
            have hS_eq : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply negSeq j) y) ZFSet.omega.{u} =
                ZFSet.omega.{u} \
                  ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u} :=
              ZFSet.ext fun j ↦ by
                rw [ZFSet.mem_sep, ZFSet.mem_sdiff, ZFSet.mem_sep]
                constructor
                · rintro ⟨hj, hne⟩
                  rw [hneg_app j hj] at hne
                  obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hj)
                  rw [← hCseq_app j hj] at hEvj
                  exact ⟨hj, fun ⟨_, he⟩ ↦
                    (evalCodeOn_negCode_of_hasEval (fun _ h ↦ h)
                      (apply_mem ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCseq_N0)).1
                        (TransitiveModel.trans omega_mem hj)) hEvj hyC).mp hne he⟩
                · rintro ⟨hj, hno⟩
                  rw [hneg_app j hj]
                  obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hj)
                  rw [← hCseq_app j hj] at hEvj
                  exact ⟨hj, (evalCodeOn_negCode_of_hasEval (fun _ h ↦ h)
                    (apply_mem ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCseq_N0)).1
                      (TransitiveModel.trans omega_mem hj)) hEvj hyC).mpr
                    fun he ↦ hno ⟨hj, he⟩⟩
            have hpos_m : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u} ∈
                powersetIn W₀ ZFSet.omega.{u} :=
              (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable
                (def1_eval_app ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCseq_N0)).1
                  (TransitiveModel.trans
                    (tuples_mem _ hX_W0 _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
                    hy))
                omega_mem, ZFSet.sep_subset⟩
            have hUt_u : Narrow.IsUltra W₀ (fanAt U₀ t) := by
              have := hfam 0 G₀_ro hG₀_ro t htf
              have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                  V₁ = V₂ → Narrow.IsUltra V₁ (fanAt U₀ t) → Narrow.IsUltra V₂ (fanAt U₀ t) := by
                rintro _ _ _ _ rfl; exact id
              exact aux hW₀_eq this
            have hnot_iff : (¬ Capture.Trace.Large (fanAt U₀ t)
                (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y)) ↔
                ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u} ∉
                  fanAt U₀ t := by
              constructor
              · intro hno hm
                exact hno ⟨_, hm, fun _ hj ↦ (ZFSet.mem_sep.mp hj).2⟩
              · rintro hno ⟨a, haU, hall⟩
                have ha_sub : a ⊆ ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y)
                    ZFSet.omega.{u} := fun j hj ↦
                  ZFSet.mem_sep.mpr ⟨((mem_powersetIn omega_mem).mp (hUt_u.sub haU)).2 hj,
                    hall j hj⟩
                exact hno (hultra_up hUt_u haU hpos_m ha_sub)
            rw [hS_eq, hnot_iff]
            rcases hUt_u.ultra _ hpos_m with hm | hcm
            · exact ⟨fun h ↦ (h hm).elim, fun h ↦ by
                have hd : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u} ∩
                    (ZFSet.omega.{u} \
                      ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u}) =
                    ∅ := ZFSet.ext fun z ↦
                      ⟨fun hz ↦ ((ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hz).2).2
                        (ZFSet.mem_inter.mp hz).1).elim,
                       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
                exact (hultra_ne hUt_u (hd ▸ hUt_u.inter _ hm _ h)).elim⟩
            · exact ⟨fun _ ↦ hcm, fun _ h ↦ by
                have hd : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u} ∩
                    (ZFSet.omega.{u} \
                      ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_seq j) y) ZFSet.omega.{u}) =
                    ∅ := ZFSet.ext fun z ↦
                      ⟨fun hz ↦ ((ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hz).2).2
                        (ZFSet.mem_inter.mp hz).1).elim,
                       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
                exact (hultra_ne hUt_u (hd ▸ hUt_u.inter _ h _ hcm)).elim⟩
        have hneg_set_m : ZFSet.sep (fun j ↦ evalCodeOn W₁ n (apply negSeq j)
            (val G₁_ro (iterZName S (0 + n)))) ZFSet.omega.{u} ∈ W₁ :=
          sep_mem_of_definable
            (def1_eval_app
              (hW01 ((mem_funsIn omega_mem (powersetIn_mem hcb_W0)).mp hneg_f).1) hzm_W1)
            omega_mem
        have hneg_in : ZFSet.sep (fun j ↦ evalCodeOn W₁ n (apply negSeq j)
            (val G₁_ro (iterZName S (0 + n)))) ZFSet.omega.{u} ∈
            liftUltraOfPairs W₁ (val G₁_ro (iterZName S (0 + n)))
              (pairOfUltraC W₀ c.X (fanAt U₀ t) n) n :=
          ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hneg_set_m, ZFSet.sep_subset⟩,
            ZFSet.pair negSeq (negCode C_B), hpair_in,
            (by rw [Capture.Trace.unpack_pair]
                exact fun j hj ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hj),
            (by rw [Capture.Trace.unpack_pair]; exact hnB_z)⟩
        have hdisj : CreatureQSet.lab (val (normFilter (S.iters n).poset G₁)
            (apply (X n) (ZFSet.pair idx ξ))) t ∩
            ZFSet.sep (fun j ↦ evalCodeOn W₁ n (apply negSeq j)
              (val G₁_ro (iterZName S (0 + n)))) ZFSet.omega.{u} = ∅ := ZFSet.ext fun j ↦ by
          rw [ZFSet.mem_inter, CreatureQSet.lab, ZFSet.mem_sep, ZFSet.mem_sep]
          constructor
          · rintro ⟨⟨hjω, hsn⟩, ⟨_, hneg_ev⟩⟩
            have hsn' : snocSeq t j ∈ val (normFilter (S.iters n).poset G₁)
                (apply (X (k + 1)) e) := by
              rw [hX_eq_n, he_eq]; exact hsn
            have hev_j := (hcm_W1 G₁ hG₁_n hproj0 (snocSeq t j)
              (snocSeq_mem_finSeqs htf hjω)).mp hsn'
            have hev_j1 : evalCodeOn W₁ n (apply codeMap (snocSeq t j))
                (val G₁_ro (iterZName S (0 + n))) := by
              rw [hz_eq_n]
              have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                  V₁ = V₂ → ∀ y, evalCodeOn V₁ n (apply codeMap (snocSeq t j)) y →
                  evalCodeOn V₂ n (apply codeMap (snocSeq t j)) y := by
                rintro _ _ _ _ rfl _ h; exact h
              exact aux hW₁_eq_n.symm _ hev_j
            rw [hneg_app j hjω, hCseq_app j hjω] at hneg_ev
            obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hjω)
            have hCj_m : apply codeMap (snocSeq t j) ∈ W₀ :=
              apply_mem hcm_W0_m (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem)
                (snocSeq_mem_finSeqs htf hjω))
            exact (((evalCodeOn_negCode_of_hasEval hW01 hCj_m hEvj hz_mem).mp hneg_ev) hev_j1).elim
          · intro h; exact (ZFSet.notMem_empty _ h).elim
        have hG₁_ro_n : IsGeneric (roPoset (S.iters n).poset) G₁_ro :=
          (congrArg (fun j ↦ IsGeneric (roPoset (S.iters j).poset) G₁_ro) (Nat.zero_add n)).mp
            hG₁_ro
        have hfam_n : Narrow.IsUltra W₁
            (liftUltraOfPairs W₁ (val G₁_ro (iterZName S (0 + n)))
              (pairOfUltraC W₀ c.X (fanAt U₀ t) n) n) := by
          have hf := hfam n G₁_ro hG₁_ro_n t htf
          have hU_eq : val G₁_ro (U_ro n) =
              familyLift (s.middle.extend (S.iters n).poset hG₁_n).carrier
                (val G₁_ro (iterZName S n))
                (pairOfUltraFam W₀ c.X U₀ n) n := by
            have hL1 := hLift n hpos G₁ hG₁_n
            dsimp only at hL1
            rw [hG₁_f] at hL1
            exact hL1.trans (congrArg (fun p ↦
              familyLift (s.middle.extend (S.iters n).poset hG₁_n).carrier
                (val G₁_ro (iterZName S n)) p n) hfam_eq)
          rw [hU_eq] at hf
          have hW_ro : (s.middle.extend (roPoset (S.iters n).poset) hG₁_ro_n).carrier = W₁ := by
            have h1 : (s.middle.extend (roPoset (S.iters n).poset)
                (ro_generic_of hG₁_n).1).carrier =
                (s.middle.extend (S.iters n).poset hG₁_n).carrier := (ro_generic_of hG₁_n).2
            have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (h1 : IsGeneric (roPoset (S.iters n).poset) H₁)
                (h2 : IsGeneric (roPoset (S.iters n).poset) H₂), H₁ = H₂ →
                (s.middle.extend (roPoset (S.iters n).poset) h1).carrier =
                (s.middle.extend (roPoset (S.iters n).poset) h2).carrier := by
              rintro _ _ _ _ rfl; rfl
            exact (aux hG₁_ro_n (ro_generic_of hG₁_n).1 hG₁_f.symm).trans (h1.trans hW₁_eq_n.symm)
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ U', Narrow.IsUltra V₁ U' → Narrow.IsUltra V₂ U' := by
            rintro _ _ _ _ rfl _ h; exact h
          have hf' := aux hW_ro _ hf
          have hf'' : Narrow.IsUltra W₁
              (fanAt (familyLift W₁ (val G₁_ro (iterZName S (0 + n)))
                (pairOfUltraFam W₀ c.X U₀ n) n) t) := by
            have aux2 : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
                V₁ = V₂ → ∀ z,
                Narrow.IsUltra W₁ (fanAt (familyLift V₁ z (pairOfUltraFam W₀ c.X U₀ n) n) t) →
                Narrow.IsUltra W₁ (fanAt (familyLift V₂ z (pairOfUltraFam W₀ c.X U₀ n) n) t) := by
              rintro _ _ _ _ rfl _ h; exact h
            have hf'_ro : Narrow.IsUltra W₁
                (fanAt (familyLift (s.middle.extend (S.iters n).poset hG₁_n).carrier
                  (val (roFilter (S.iters n).poset G₁) (iterZName S n))
                  (pairOfUltraFam W₀ c.X U₀ n) n) t) := by
              rw [hG₁_f]; exact hf'
            exact aux2 hW₁_eq_n.symm _ (hz_eq_n.symm ▸ hf'_ro)
          rwa [fanAt_familyLift hzm_W1 (hW01 (pairOfUltraFam_mem hX_W0 hU0_W0 n)) n htf,
            apply_pairOfUltraFam hX_W0 hU0_W0 n htf] at hf''
        obtain ⟨_, _, _, h0_in⟩ := hfam_n.unbounded ∅
          (hdisj ▸ hfam_n.inter _ hlab_in _ hneg_in) ∅ (zfNat_mem_omega 0)
        exact ZFSet.notMem_empty _ h0_in
      -- From `evalCodeOn W₀ n C_B x`, deduce `lab T t ∈ fanAt U₀ t`!
      have hxW₀ : x ∈ tuples W₀ c.X (zfNat n) := htuples_sub hx'
      obtain ⟨a, haU, hall_a⟩ := (hCB_iff x hxW₀).mp hCB_x
      have hlab_sub : a ⊆ CreatureQSet.lab T t := fun j hj ↦ by
        have hUt_u : Narrow.IsUltra W₀ (fanAt U₀ t) := by
          have := hfam 0 G₀_ro hG₀_ro t htf
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → Narrow.IsUltra V₁ (fanAt U₀ t) → Narrow.IsUltra V₂ (fanAt U₀ t) := by
            rintro _ _ _ _ rfl; exact id
          exact aux hW₀_eq this
        have hjω : j ∈ ZFSet.omega.{u} :=
          ((mem_powersetIn omega_mem).mp (hUt_u.sub haU)).2 hj
        have hpt := hall_a j hj
        obtain ⟨_, _, hEvj⟩ := hcm_ev (snocSeq t j) (snocSeq_mem_finSeqs htf hjω)
        rw [← hCseq_app j hjω] at hEvj
        have hxC : x ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) := by
          have hf := (mem_tuples hX_W0 (zfNat_mem_omega n)).mp hxW₀
          exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr
            ⟨fun z hz ↦ by
              obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub_W0 hv⟩, hf.2⟩
        have hev := (evalCodeOn_iff_pointwiseEvalRk hEvj hxC).mpr (pointwiseEvalRk_mono hHW₀ hpt)
        rw [hCseq_app j hjω] at hev
        exact ZFSet.mem_sep.mpr ⟨hjω, by
          have hext_cm : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
              (p ∈ G₀ ↔ ∃ r ∈ G_x,
                (S.iters n).poset.Le r (apply (S.emb 0 n).fn p)) := by
            intro p hp hpN
            have hfn_eq : (S.emb 0 (k + 1)).fn = (S.emb 0 n).fn :=
              congrArg (fun j ↦ (S.emb 0 j).fn) hn_eq.symm
            have hle_eq : (S.iters (0 + (k + 1))).poset.Le = (S.iters n).poset.Le :=
              congrArg (fun j ↦ (S.iters j).poset.Le) (by rw [Nat.zero_add, hn_eq])
            have h' := hext p hp hpN
            rwa [hfn_eq, hle_eq] at h'
          have hhit := (hcm_W0 x hx' G_x hGx' hbase' hext_cm
            (snocSeq t j) (snocSeq_mem_finSeqs htf hjω)).mpr hev
          have hpos_eq : (S.iters n).poset = Pₙ := rfl
          have hX_eq : X (k + 1) = X n := congrArg X hn_eq.symm
          rw [hpos_eq, hX_eq] at hhit
          exact hhit⟩
      have hlab_m : CreatureQSet.lab T t ∈ powersetIn W₀ ZFSet.omega.{u} :=
        (mem_powersetIn omega_mem).mpr
          ⟨CreatureQSet.lab_mem hTW₀ (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf),
           ZFSet.sep_subset⟩
      have hUt_u : Narrow.IsUltra W₀ (fanAt U₀ t) := by
        have := hfam 0 G₀_ro hG₀_ro t htf
        have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
            V₁ = V₂ → Narrow.IsUltra V₁ (fanAt U₀ t) → Narrow.IsUltra V₂ (fanAt U₀ t) := by
          rintro V₁ V₂ _ _ rfl; exact id
        exact aux hW₀_eq this
      have hup := hultra_up hUt_u haU hlab_m hlab_sub
      change CreatureQSet.lab T t ∈ fanAt (val (normFilter P₀ G₀) (U 0)) t
      rw [hU₀_eq]; exact hup
    let F₀ := (L 0).fan.system (normFilter_generic hG₀)
    have hstem : F₀.Stem T st := ⟨hstT, hTcomp, hlarge⟩
    have hpref : ∀ v ∈ T, ∀ r ∈ dom v, restrict v r ∈ T := fun v hv r hr ↦ by
      have hvf := hTsub hv
      have hrω : r ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hvf) hr
      have hsub_r : r ⊆ dom v := fun a ha ↦
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega hvf)).isTransitive _ hr ha
      exact hTdown v hv (restrict v r) (restrict_mem_finSeqs hvf hsub_r hrω)
        fun _ h ↦ (mem_restrict.mp h).1
    have hEq_W0 : (s.middle.extend (normPoset P₀) (normFilter_generic hG₀)).carrier = W₀ :=
      genericExtension_normFilter_eq hG₀
    have hres_n : T ∈ F₀.poset.P ∧ F₀.Stem T st :=
      ⟨F₀.mem_poset.mpr ⟨⟨hEq_W0.symm ▸ hTW₀, hTsub, hpref, st, hstem.laver hTsub⟩, st, hstem⟩,
        hstem⟩
    dsimp only [T, st, Pₙ, n] at hres_n
    simpa only [Nat.zero_add] using hres_n

end TopologyByExample.Forcing.CaptureWideModels
