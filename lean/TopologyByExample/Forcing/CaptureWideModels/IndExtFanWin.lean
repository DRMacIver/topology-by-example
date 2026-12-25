/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanApply

/-!
# Winning-tree hit for the Case 1 Laver-fan (`L`) successor step

Proves `fan_winning_tree_hit_pos` and `fan_winning_tree_hit` on top of
the green committed `IndExtFanApply.lean`, reused by `IndExtFanMain.lean`
to finish `IndExtState.step_fan`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition
open Capture.Trace (Large)
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def
  normElemFn dom_mem_heredCardLtIn_h)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `fan_winning_tree_hit_pos` and `fan_winning_tree_hit` -/

/-- Transport a `CaptureFan.System` across an equality of transitive models. -/
private def castSys {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (hV : V₁ = V₂) (f : CaptureFan.System V₁) : CaptureFan.System V₂ := by
  subst hV; exact f

/-- `castSys` preserves the ultrafilter family pointwise. -/
private theorem castSys_fan {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (hV : V₁ = V₂) (f : CaptureFan.System V₁) (t : ZFSet.{u}) :
    (castSys hV f).fan t = f.fan t := by subst hV; rfl

/-- Helper: `restrict t k ∈ finSeqs ω` whenever `t ∈ finSeqs ω` and `k ∈ dom t`. -/
private theorem res_fs {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ dom t) : restrict t k ∈ finSeqs ZFSet.omega.{u} :=
  have hd := finSeqs_dom_mem_omega ht
  restrict_mem_finSeqs ht ((isOrdinal_omega.mem hd).isTransitive _ hk)
    (isOrdinal_omega.isTransitive _ hd hk)

/-- Helper: `HThetaFormula` for `IsFunction (tf ρ)`. -/
private theorem ht_isFunction_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tf : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : HThetaTerm W θ tf) :
    HThetaFormula W θ fun ρ ↦ IsFunction (tf ρ) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let hp {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (ha : HThetaTerm W θ ta) (hb : HThetaTerm W θ tb) := HThetaTerm.pair hθW hθReg hωθ ha hb
  have h1 := ht_ball_fa hθW hθReg hf
    (HThetaFormula.ex (HThetaFormula.ex
      (HThetaFormula.eq (HThetaTerm.var 2) (hp (HThetaTerm.var 1) (HThetaTerm.var 0)))))
  have h2 := HThetaFormula.all (HThetaFormula.all (HThetaFormula.all
    ((HThetaFormula.mem (hp (HThetaTerm.var 2) (HThetaTerm.var 1)) hf.shift.shift.shift).imp
      ((HThetaFormula.mem (hp (HThetaTerm.var 2) (HThetaTerm.var 0)) hf.shift.shift.shift).imp
        (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0))))))
  refine (h1.and h2).of_iff fun ρ hρ ↦ ?_
  have hp_mem : ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn W θ → p = ZFSet.pair a b →
      a ∈ heredCardLtIn W θ ∧ b ∈ heredCardLtIn W θ := fun h e ↦ by
    rw [e] at h
    exact ⟨hH _ (hH _ h (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
      hH _ (hH _ h (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
  exact ⟨fun ⟨hs, hu⟩ ↦ ⟨fun p hp' ↦ let ⟨a, _, b, _, e⟩ := hs p hp'; ⟨a, b, e⟩,
      fun a b₁ b₂ m1 m2 ↦ by
        obtain ⟨ha, hb1⟩ := hp_mem (hH _ (hf.mem ρ hρ) m1) rfl
        have hb2 := (hp_mem (hH _ (hf.mem ρ hρ) m2) rfl).2
        exact hu a ha b₁ hb1 b₂ hb2 m1 m2⟩,
    fun ⟨hs, hu⟩ ↦ ⟨fun p hp' ↦ by
        obtain ⟨a, b, e⟩ := hs p hp'
        obtain ⟨ha, hb⟩ := hp_mem (hH _ (hf.mem ρ hρ) hp') e
        exact ⟨a, ha, b, hb, e⟩,
      fun a _ b₁ _ b₂ _ m1 m2 ↦ hu a b₁ b₂ m1 m2⟩⟩

/-- Helper: `HThetaFormula` for `tC = codeOf q` restricted to `heredCardLtIn W θ`. -/
private theorem ht_code_eq_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tC tq tcb tGe : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hC : HThetaTerm W θ tC) (hq : HThetaTerm W θ tq)
    (hcb : HThetaTerm W θ tcb) (hGe : HThetaTerm W θ tGe) :
    HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ tC ρ ↔ w ∈ tcb ρ ∧ ZFSet.pair (tq ρ) w ∈ tGe ρ :=
  HThetaFormula.all (HThetaFormula.iff (HThetaFormula.mem (HThetaTerm.var 0) hC.shift)
    ((HThetaFormula.mem (HThetaTerm.var 0) hcb.shift).and
      (HThetaFormula.mem
        (HThetaTerm.pair hθW hθReg hωθ hq.shift (HThetaTerm.var 0)) hGe.shift)))

/-- Helper: `Definable2` for `i = (Capture.Trace.unpack e).1`. -/
private theorem def_unpack1_fa {W : Set ZFSet.{u}} [TransitiveModel W] :
    Definable2 W fun i e ↦ i = (Capture.Trace.unpack e).1 := by
  have h : Definable2 W fun i e ↦ (∃ j ∈ W, e = ZFSet.pair i j) ∨
      (¬ (∃ a ∈ W, ∃ j ∈ W, e = ZFSet.pair a j) ∧ i = ∅) := by
    have _ := empty_mem W; zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  rcases Capture.Trace.unpack_cases (ρ 1) with he | hd
  · have h12 := pair_mem_coords_fa (by rw [← he]; exact hρ 1)
    constructor
    · rintro (⟨j, _, hj⟩ | ⟨hno, _⟩)
      · exact (ZFSet.pair_inj.mp (hj.symm.trans he)).1
      · exact (hno ⟨_, h12.1, _, h12.2, he⟩).elim
    · intro hi
      exact .inl ⟨_, h12.2, by rw [hi]; exact he⟩
  · constructor
    · rintro (⟨j, _, hj⟩ | ⟨_, hi⟩)
      · have hup : (Capture.Trace.unpack (ρ 1)).1 = ρ 0 := by
          rw [hj, Capture.Trace.unpack_pair]
        exact hup.symm.trans (by rw [hd])
      · exact hi.trans (congrArg Prod.fst hd).symm
    · intro hi
      have hti : ρ 0 = ∅ := hi.trans (congrArg Prod.fst hd)
      by_cases hpr : ∃ j ∈ W, ρ 1 = ZFSet.pair ∅ j
      · exact .inl (by rw [hti]; exact hpr)
      · refine .inr ⟨fun ⟨a, _, j, hj, hje⟩ ↦ ?_, hti⟩
        have heq : (a, j) = (∅, ∅) :=
          (Capture.Trace.unpack_pair a j).symm.trans
            ((congrArg Capture.Trace.unpack hje.symm).trans hd)
        exact hpr ⟨j, hj, (Prod.mk.inj heq).1 ▸ hje⟩

/-- Helper: `Definable2` for `j = (Capture.Trace.unpack e).2`. -/
private theorem def_unpack2_fa {W : Set ZFSet.{u}} [TransitiveModel W] :
    Definable2 W fun j e ↦ j = (Capture.Trace.unpack e).2 := by
  have h : Definable2 W fun j e ↦ (∃ i ∈ W, e = ZFSet.pair i j) ∨
      (¬ (∃ a ∈ W, ∃ b ∈ W, e = ZFSet.pair a b) ∧ j = ∅) := by
    have _ := empty_mem W; zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  rcases Capture.Trace.unpack_cases (ρ 1) with he | hd
  · have h12 := pair_mem_coords_fa (by rw [← he]; exact hρ 1)
    constructor
    · rintro (⟨i, _, hi⟩ | ⟨hno, _⟩)
      · exact (ZFSet.pair_inj.mp (hi.symm.trans he)).2
      · exact (hno ⟨_, h12.1, _, h12.2, he⟩).elim
    · intro hj
      exact .inl ⟨_, h12.1, by rw [hj]; exact he⟩
  · constructor
    · rintro (⟨i, _, hi⟩ | ⟨_, hj⟩)
      · have hup : (Capture.Trace.unpack (ρ 1)).2 = ρ 0 := by
          rw [hi, Capture.Trace.unpack_pair]
        exact hup.symm.trans (by rw [hd])
      · exact hj.trans (congrArg Prod.snd hd).symm
    · intro hj
      have htj : ρ 0 = ∅ := hj.trans (congrArg Prod.snd hd)
      by_cases hpr : ∃ i ∈ W, ρ 1 = ZFSet.pair i ∅
      · exact .inl (by rw [htj]; exact hpr)
      · refine .inr ⟨fun ⟨a, ha, b, _, hbe⟩ ↦ ?_, htj⟩
        have heq : (a, b) = (∅, ∅) :=
          (Capture.Trace.unpack_pair a b).symm.trans
            ((congrArg Capture.Trace.unpack hbe.symm).trans hd)
        exact hpr ⟨a, ha, (Prod.mk.inj heq).2 ▸ hbe⟩

private theorem mem_shiftRel_win {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    w ∈ shiftRel k R ↔ ∃ s y, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq k s) y := by
  constructor
  · intro hw
    obtain ⟨_, _, _, _, rfl, s, _, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨s, _, hsy, rfl⟩
  · rintro ⟨s, y, hsy, rfl⟩
    exact (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs (hdom s y hsy) hk, mem_ran.mpr ⟨s, hsy⟩,
        s, hdom s y hsy, rfl, hsy⟩

private theorem negCode_sub_win {n : ℕ} {R : ZFSet.{u}}
    (hR : R ⊆ codeBase (zfNat n)) : negCode R ⊆ codeBase (zfNat n) := by
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr
      ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_win (zfNat_mem_omega 0)
      (fun _ _ h ↦ (ZFSet.pair_mem_prod.mp (hR h)).1)).mp hsh
    obtain ⟨s', hsf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hR hsy)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf (zfNat_mem_omega 0), hy'⟩

private theorem def_negCode_eq_apply_win {W : Set ZFSet.{u}} [TransitiveModel W]
    {C_H : ZFSet.{u}} (hCHm : C_H ∈ W)
    (hsub : ∀ r ∈ finSeqs ZFSet.omega.{u}, apply C_H r ∈ W ∧
      ∀ t' y', ZFSet.pair t' y' ∈ apply C_H r → t' ∈ finSeqs ZFSet.omega.{u}) :
    Definable2 W fun r C' ↦ r ∈ finSeqs ZFSet.omega.{u} ∧ C' = negCode (apply C_H r) := by
  have h0w := zfNat_mem_omega.{u} 0; have h0m : zfNat.{u} 0 ∈ W := empty_mem W
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have h : Definable2 W fun r C' ↦ r ∈ finSeqs ZFSet.omega.{u} ∧ ∀ w ∈ W, w ∈ C' ↔
      w = ZFSet.pair ∅ (zfNat 0) ∨ ∃ t' ∈ W, ∃ y' ∈ W,
        ZFSet.pair t' y' ∈ apply C_H r ∧ ∃ sc ∈ W, sc = consSeq (zfNat 0) t' ∧
          w = ZFSet.pair sc y' := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, CaptureBorelStep.consSeq_mem_all]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hr ↦ ?_
  obtain ⟨hCr, hsubC⟩ := hsub (ρ 0) hr
  exact ⟨fun hh ↦ ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W
      · rw [hh w hw, negCode, ZFSet.mem_insert_iff, mem_shiftRel_win h0w hsubC]
        exact or_congr_right ⟨fun ⟨t', _, y', _, h', _, _, hsc, e⟩ ↦ ⟨t', y', h', hsc ▸ e⟩,
          fun ⟨t', y', h', e⟩ ↦ by
            obtain ⟨h1, h2⟩ := pair_mem_coords_fa (TransitiveModel.trans hCr h')
            exact ⟨t', h1, y', h2, h', consSeq (zfNat 0) t', consSeq_mem h0m h1, rfl, e⟩⟩
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h2 ↦ (hw (TransitiveModel.trans (negCode_mem hCr) h2)).elim⟩,
    fun he' w _ ↦ by
      rw [he', negCode, ZFSet.mem_insert_iff, mem_shiftRel_win h0w hsubC]
      exact or_congr_right ⟨fun ⟨t', y', h', e⟩ ↦ by
          obtain ⟨h1, h2⟩ := pair_mem_coords_fa (TransitiveModel.trans hCr h')
          exact ⟨t', h1, y', h2, h', consSeq (zfNat 0) t', consSeq_mem h0m h1, rfl, e⟩,
        fun ⟨t', _, y', _, h', _, _, hsc, e⟩ ↦ ⟨t', y', h', hsc ▸ e⟩⟩⟩

/-- Helper: `HThetaFormula` for `tA ∈ fanAt tU ts`. -/
private theorem ht_fan_mem_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tA tU ts : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hA : HThetaTerm W θ tA) (hU : HThetaTerm W θ tU) (hs : HThetaTerm W θ ts) :
    HThetaFormula W θ fun ρ ↦ tA ρ ∈ fanAt (tU ρ) (ts ρ) :=
  let hω := HThetaTerm.omega hθW hθReg.1 hωθ
  (((HThetaFormula.mem hω hU).and (HThetaFormula.mem hA hU)).or
    ((HThetaFormula.mem hω hU).not.and
      (HThetaFormula.mem hA (HThetaTerm.apply hθW hθReg.1 hU hs)))).of_iff
    fun ρ _ ↦ by unfold fanAt; by_cases h : ZFSet.omega.{u} ∈ tU ρ <;> simp [h]

/-- Helper: `HThetaFormula` for `ti = (Capture.Trace.unpack te).1`. -/
private theorem ht_unpack_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {ti te : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hi : HThetaTerm W θ ti) (he : HThetaTerm W θ te) :
    HThetaFormula W θ fun ρ ↦ ti ρ = (Capture.Trace.unpack (te ρ)).1 := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let hp {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (ha : HThetaTerm W θ ta) (hb : HThetaTerm W θ tb) := HThetaTerm.pair hθW hθReg hωθ ha hb
  exact ((HThetaFormula.ex (HThetaFormula.eq he.shift (hp hi.shift (HThetaTerm.var 0)))).or
    (((HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.eq he.shift.shift
        (hp (HThetaTerm.var 1) (HThetaTerm.var 0))))).not).and
      (HThetaFormula.eq hi (HThetaTerm.empty hθW hθReg.1 hωθ)))).of_iff fun ρ hρ ↦ by
    rcases Capture.Trace.unpack_cases (te ρ) with hpr | hd
    · have hpH := hpr ▸ he.mem ρ hρ
      have h1 := hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have h2 := hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨fun h ↦ h.elim (fun ⟨_, _, hj⟩ ↦ (ZFSet.pair_inj.mp (hj.symm.trans hpr)).1)
          (fun ⟨hno, _⟩ ↦ (hno ⟨_, h1, _, h2, hpr⟩).elim),
        fun h' ↦ .inl ⟨_, h2, h' ▸ hpr⟩⟩
    · constructor
      · rintro (⟨j, _, hj⟩ | ⟨_, h'⟩)
        · have hj' : te ρ = ZFSet.pair (ti ρ) j := by
            simpa only [envCons_zero, envCons_succ] using hj
          have heq : (Capture.Trace.unpack (te ρ)).1 = ti ρ := by
            rw [hj', Capture.Trace.unpack_pair]
          exact heq.symm.trans (by rw [hd])
        · exact h'.trans (congrArg Prod.fst hd).symm
      · intro h'
        by_cases hpr : ∃ j ∈ heredCardLtIn W θ, te ρ = ZFSet.pair ∅ j
        · refine .inl ?_
          obtain ⟨j, hj, hje⟩ := hpr
          refine ⟨j, hj, ?_⟩
          have hti : ti ρ = ∅ := h'.trans (congrArg Prod.fst hd)
          simpa only [envCons_zero, envCons_succ, hti] using hje
        · refine .inr ⟨fun ⟨a, _, j, hj, hje⟩ ↦ ?_, h'.trans (congrArg Prod.fst hd)⟩
          have hje' : te ρ = ZFSet.pair a j := by
            simpa only [envCons_zero, envCons_succ] using hje
          have h1 := Capture.Trace.unpack_pair a j
          have heq : (a, j) = (∅, ∅) :=
            h1.symm.trans ((congrArg Capture.Trace.unpack hje'.symm).trans hd)
          exact hpr ⟨j, hj, (Prod.mk.inj heq).1 ▸ hje'⟩

/-- Helper: `HThetaFormula` for `ta ⊆ tb`. -/
private theorem ht_sub_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm W θ ta) (hb : HThetaTerm W θ tb) :
    HThetaFormula W θ fun ρ ↦ ta ρ ⊆ tb ρ :=
  (ht_ball_fa hθW hθReg ha (HThetaFormula.mem (HThetaTerm.var 0) hb.shift)).of_iff
    fun _ _ ↦ by simp [ZFSet.subset_def]

/-- Helper: `HThetaFormula` for `InTaR` in `heredCardLtIn W θ`. -/
private theorem ht_InTaR_fm {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tu tt ty tB tcb tGe t0 t1n tXn tδ tn : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hu : HThetaTerm W θ tu) (ht : HThetaTerm W θ tt) (hy : HThetaTerm W θ ty)
    (hB : HThetaTerm W θ tB) (hcb : HThetaTerm W θ tcb) (hGe : HThetaTerm W θ tGe)
    (h0 : HThetaTerm W θ t0) (h1n : HThetaTerm W θ t1n) (hXn : HThetaTerm W θ tXn)
    (hδ : HThetaTerm W θ tδ) (hn : HThetaTerm W θ tn) :
    HThetaFormula W θ fun ρ ↦
      ∃ q ∈ tB ρ,
        ZFSet.pair (check (t0 ρ) (tt ρ)) (normElem (t1n ρ) q) ∈
          apply (tXn ρ) (apply (tu ρ) (tδ ρ)) ∧
        ∃ C ∈ heredCardLtIn W θ,
          (∀ w ∈ heredCardLtIn W θ, w ∈ C ↔ w ∈ tcb ρ ∧ ZFSet.pair q w ∈ tGe ρ) ∧
          IsPointwiseEvalRk { z | z ∈ heredCardLtIn W θ } C (tn ρ) (ty ρ) (zfNat 1) :=
  ht_bex_fa hθW hθReg hB
    ((HThetaFormula.mem
        (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.check hθW hθReg hωθ h0.shift ht.shift)
          (HThetaTerm.normElemFn hθW hθReg hωθ h1n.shift (HThetaTerm.var 0)))
        (HThetaTerm.apply hθW hθReg.1 hXn.shift
          (HThetaTerm.apply hθW hθReg.1 hu.shift hδ.shift))).and
      (HThetaFormula.ex
        ((ht_code_eq_fm hθW hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
            hcb.shift.shift hGe.shift.shift).and
          (htheta_pointwiseEvalRk hθW hθReg hωθ (HThetaTerm.var 0) hn.shift.shift
            hy.shift.shift (HThetaTerm.zfNat hθW hθReg hωθ 1)))))

/-- Helper: `t ∈ N₀` for `t ∈ finSeqs ω` when `∅, ω ∈ N₀`. -/
private theorem finSeq_mem_elem {W : Set ZFSet.{u}} [TransitiveModel W] {N₀ t : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N₀) (h0N : (∅ : ZFSet.{u}) ∈ N₀)
    (hωN : ZFSet.omega.{u} ∈ N₀) (ht : t ∈ finSeqs ZFSet.omega.{u}) : t ∈ N₀ :=
  elemSubmodel_countable_subset hθW hθReg hωθ hEl
    (finSeqs_mem_N_fa hθW hθReg hωθ hEl h0N hωN) isCountableIn_finSeqs_omega ht

/-- Helper: `evalCodeOn` on a Cantor-space `C ∈ W₀` matches `IsPointwiseEvalRk W₀`. -/
private theorem def_code_eval {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {C A : ZFSet.{u}} (hEv : HasEval W (cantorRealsIn W) (zfNat n) C A)
    {X : ZFSet.{u}} (hX : X ∈ W) (hXsub : X ⊆ cantorRealsIn W) :
    ∀ y ∈ tuples W X (zfNat n), evalCodeOn W n C y ↔ IsPointwiseEvalRk W C (zfNat n) y (zfNat 1) :=
  fun _ hy ↦ evalCodeOn_iff_pointwiseEvalRk hEv (tuples_mono_cantor_fa hX hXsub hy)

/-- Helper: `code` existence for any `Test W X (zfNat n) P` (for `0 < n`). -/
private theorem exists_code_of_test {W : Set ZFSet.{u}} [TransitiveModel W]
    {X : ZFSet.{u}} {n : ℕ} {P : ZFSet.{u} → Prop}
    (hX : X ∈ W) (hXsub : X ⊆ cantorRealsIn W) (hn : 0 < n)
    (hT : Test W X (zfNat n) P) :
    ∃ C ∈ W, ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C A ∧
      A ∩ tuples W X (zfNat n) = ZFSet.sep P (tuples W X (zfNat n)) := by
  have hB : ZFSet.sep P (tuples W X (zfNat n)) ∈ borel W X (zfNat n) := hT
  obtain ⟨C, hCm, A, hAb, hEv, hAe⟩ := exists_cantor_code_of_borel hX hXsub hn hB
  exact ⟨C, hCm, A,
    TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hAb,
    hEv, hAe⟩

/-- `evalCodeOn` of `negCode C` in an outer transitive model `W₁ ⊇ W₀`. -/
private theorem evalCodeOn_negCode_lift {W₀ W₁ : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W₁] (hsub : W₀ ⊆ W₁) {n : ℕ}
    {C A y : ZFSet.{u}} (hCm : C ∈ W₀)
    (he : HasEval W₀ (cantorRealsIn W₀) (zfNat n) C A)
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n)) :
    evalCodeOn W₁ n (negCode C) y ↔ ¬ evalCodeOn W₁ n C y := by
  obtain ⟨_, _, he1⟩ := hasEval_cantor_lift hsub hCm he
  have hneg2 := hasEval_negCode cantorRealsIn_mem he1
  rw [evalCodeOn_iff_of_hasEval hneg2, evalCodeOn_iff_of_hasEval he1, ZFSet.mem_sdiff]
  exact ⟨And.right, fun h ↦ ⟨hy, h⟩⟩

/-- `evalCodeOn` of `pairInterCode W₀ n C₁ C₂` in an outer transitive model `W₁ ⊇ W₀`. -/
private theorem evalCodeOn_pairInterCode_lift {W₀ W₁ : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel W₁] (hsub : W₀ ⊆ W₁) {n : ℕ}
    {C₁ C₂ A₁ A₂ y : ZFSet.{u}} (hC₁ : C₁ ∈ W₀) (hC₂ : C₂ ∈ W₀)
    (he₁ : HasEval W₀ (cantorRealsIn W₀) (zfNat n) C₁ A₁)
    (he₂ : HasEval W₀ (cantorRealsIn W₀) (zfNat n) C₂ A₂) :
    evalCodeOn W₁ n (pairInterCode W₀ n C₁ C₂) y ↔
      evalCodeOn W₁ n C₁ y ∧ evalCodeOn W₁ n C₂ y := by
  have hcb_m : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], codeBase (zfNat n) ∈ V :=
    fun {_ _} ↦ codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hne : pairInterCode W₀ n C₁ C₂ = pairInterCode W₁ n C₁ C₂ := by
    unfold pairInterCode pairUnionCode
    refine congrArg negCode (congrArg (unionCode n) (ZFSet.ext fun z ↦ ?_))
    simp only [ZFSet.mem_pairSep]; constructor
    · rintro ⟨a, ha, b, hb, rfl, hd⟩
      obtain ⟨hbm, hbs⟩ := (mem_powersetIn hcb_m).mp hb
      exact ⟨a, ha, b, (mem_powersetIn hcb_m).mpr ⟨hsub hbm, hbs⟩, rfl, hd⟩
    · rintro ⟨a, ha, b, hb, rfl, hd⟩
      have hbs := ((mem_powersetIn hcb_m).mp hb).2
      refine ⟨a, ha, b, (mem_powersetIn hcb_m).mpr ⟨?_, hbs⟩, rfl, hd⟩
      rcases hd with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact negCode_mem hC₁
      · exact negCode_mem hC₂
  rw [hne]
  exact evalCodeOn_pairInterCode (hsub hC₁) (hsub hC₂)
    (hasEval_cantor_lift hsub hC₁ he₁).choose_spec.2
    (hasEval_cantor_lift hsub hC₂ he₂).choose_spec.2

set_option linter.longDeclaration false in
set_option maxHeartbeats 800000 in
-- Large combined proof over bounded forcing, H(θ) reflection, and Borel-code evaluation.
/-- Winning-tree hit for `n > 0`: given a countable maximal antichain `𝒜 ∈ N` of
`(S'.iters n).poset`, there exists `a ∈ coupleFanFilter S S' X n N G_x K ∩ 𝒜`. -/
theorem fan_winning_tree_hit_pos
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hres : ∀ k, restrict (S'.books k) δ = restrict (S.books k) δ)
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
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (hδ : δ ∈ s.base.κ)
    (hmN : m ∈ gm.middleSubmodel)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hUN0 : U 0 ∈ gm.middleSubmodel)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ k, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 k).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}} (hK : IsGeneric ((L 0).fan.system (normFilter_generic hG₀)).poset K)
    {n : ℕ} (hn : 0 < n)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hbase : MatchesBase S n gm.middleSubmodel x G_x)
    (hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier, ∀ p, p ∈ G_x ↔ p ∈ g)
    {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel)
    (h𝒜max : (S'.iters n).poset.IsMaxAntichain 𝒜)
    (h𝒜cnt : IsCountableIn s.middle.carrier 𝒜) :
    ∃ a ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K, a ∈ 𝒜 := by
  let M := s.middle.carrier
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters n).poset
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  let hG₀n := normFilter_generic hG₀
  let hG₀r := (Tools.ro_generic_of hG₀).1
  have hW₀_eq_n : (s.middle.extend (normPoset (S.iters 0).poset) hG₀n).carrier =
      (s.middle.extend (S.iters 0).poset hG₀).carrier := genericExtension_normFilter_eq hG₀
  let F₀ : CaptureFan.System (s.middle.extend (S.iters 0).poset hG₀).carrier :=
    castSys hW₀_eq_n ((L 0).fan.system hG₀n)
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  have h1_0N : P₀.one ∈ N := iter_one_mem_elem mp 0
  have h1_nN : Pₙ.one ∈ N := iter_one_mem_elem mp n
  have hXN_c : c.X ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.X_mem
  have hXM : c.X ∈ M := s.ground_sub c.mem_X
  have hW₀_eq_ro : (s.middle.extend (roPoset P₀) hG₀r).carrier = W₀ :=
    (Tools.ro_generic_of hG₀).2
  have hsub_W0 : M ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hXW₀ : c.X ∈ W₀ := hsub_W0 hXM
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦
    let ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    mem_cantorRealsIn.mpr ⟨hsub_W0 hvm, hvf⟩
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnW₀ : zfNat.{u} n ∈ W₀ := hsub_W0 (TransitiveModel.trans omega_mem hnw)
  have hT₀_m : tuples W₀ c.X (zfNat n) ∈ W₀ := tuples_mem c.X hXW₀ (zfNat n) hnW₀
  have hfsW₀ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
  have h0n : 0 + n = n := Nat.zero_add n
  have hEl₀ : IsElemSubmodel (heredCardLtIn W₀ θ) (genericSubmodel P₀ N G₀) :=
    (elemSubmodel_W0 mp hpow_P0 hG₀).2.2
  let N₀ := genericSubmodel P₀ N G₀
  have hθW₀ : θ ∈ W₀ := hsub_W0 hθM
  have hθRegW₀ : IsRegularCardinalIn W₀ θ :=
    isRegularCardinalIn_of_mem_heredCardLtIn s.middle P₀ hθM hθReg hωθ
      (hEl.1 (mp.iterP_mem 0)) hG₀
  have h1θW₀ : aleph1In W₀ ∈ θ := by
    rw [CaptureFinal.ccc_preserves_aleph1 P₀ (S.cccs 0) hG₀]; exact h1θ
  have hH₀ := heredCardLtIn_isTransitive hθW₀ hθRegW₀.1
  have hHW₀ : ∀ z ∈ heredCardLtIn W₀ θ, z ∈ W₀ := fun _ hz ↦
    ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp hz).1
  have hsub_N0 : ∀ z ∈ N, z ∈ N₀ := fun z hz ↦
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
      ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
        isName_check P₀.one_mem_P z, val_check hG₀.one_mem z⟩
  have h0N₀ := hsub_N0 ∅ h0N; have hωN₀ := hsub_N0 _ hωN; have hXN₀ := hsub_N0 _ hXN_c
  have h𝒜N₀ := hsub_N0 _ h𝒜N; have hδN₀ := hsub_N0 _ hδN; have hmN₀ := hsub_N0 _ hmN
  have hXnN₀ := hsub_N0 _ (hXN n); have h1nN₀ := hsub_N0 _ h1_nN
  have hfsN₀ : finSeqs ZFSet.omega.{u} ∈ N₀ := finSeqs_mem_N_fa hθW₀ hθRegW₀ hωθ hEl₀ h0N₀ hωN₀
  have hnatN₀ : ∀ r : ℕ, zfNat.{u} r ∈ N₀ := fun r ↦
    hsub_N0 _ (elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega r))
  have hcbN₀ : codeBase (zfNat n) ∈ N₀ :=
    codeBase_mem_N hθW₀ hθRegW₀ hωθ hEl₀ hωN₀ n
  let U₀ := val (normFilter P₀ G₀) (U 0)
  have hU₀_N0 : U₀ ∈ N₀ := by
    obtain ⟨u0, hu0N, hu0n, hu0v⟩ := exists_unnormName_in_N_ff hθM hθReg hωθ hEl h1_0N h0N
      hUN0 (L 0).fan.isName
    exact (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨u0, hu0N, hu0n, hu0v G₀ hG₀⟩
  -- Build countable `B ∈ N` and invoke `read_countable_set_name` once.
  let B := ZFSet.sep (InFanReadSet S X n 𝒜) Pₙ.P
  obtain ⟨hBN, hBsub, hBcnt⟩ := fanReadSet_exists mp hδ L hXN h𝒜N h𝒜max h𝒜cnt
  have hBN₀ := hsub_N0 B hBN
  have hBcntW₀ : IsCountableIn W₀ B :=
    let ⟨f, hfM, hff, hfi⟩ := hBcnt; ⟨f, hsub_W0 hfM, hff, hfi⟩
  have h𝒜cntW₀ : IsCountableIn W₀ 𝒜 :=
    let ⟨f, hfM, hff, hfi⟩ := h𝒜cnt; ⟨f, hsub_W0 hfM, hff, hfi⟩
  obtain ⟨G_name, hGnN, hGn_name, hread⟩ := read_countable_set_name mp R h1_0N h0N hn
    (hEmb0N n) (hemb_appN n) hBN (by simpa [h0n] using hBsub) hBcnt hG₀
  let G_eval := val G₀ G_name
  have hGe_N0 : G_eval ∈ N₀ :=
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨G_name, hGnN, hGn_name, rfl⟩
  let codeOf (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ G_eval) (codeBase (zfNat n))
  have hcode_ev : ∀ q ∈ B, ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (codeOf q) A :=
    fun q hq ↦ by simpa [h0n, codeOf, G_eval] using (hread q hq).2.1
  have hcode_W0 : ∀ q ∈ B, (q ∈ G_x ↔ evalCodeOn W₀ n (codeOf q) x) := fun q hq ↦ by
    simpa [h0n, codeOf, G_eval] using (hread q hq).2.2.1 x (by simpa [h0n] using hx)
      G_x (by simpa [h0n] using hGx) (by simpa [h0n] using hbase)
      (fun p hp hpN ↦ by simpa [h0n] using hext p hp hpN)
  have hcode_W1 : ∀ q ∈ B, ∀ G₁, ∀ hG₁ : IsGeneric Pₙ G₁, (S.emb 0 n).preimage G₁ = G₀ →
      (q ∈ G₁ ↔ evalCodeOn (s.middle.extend Pₙ hG₁).carrier n (codeOf q)
        (val (roFilter Pₙ G₁) (iterZName S n))) := fun q hq G₁ hG₁ hp ↦ by
    simpa [h0n, codeOf, G_eval] using (hread q hq).2.2.2 G₁ (by simpa [h0n] using hG₁) hp
  have hF0_fan : ∀ t, F₀.fan t = fanAt U₀ t := fun t ↦ castSys_fan hW₀_eq_n _ t
  have hlim0 : CaptureRank.Limits F₀ c.X (zfNat n) := by
    have hUeq : U₀ = val (roFilter P₀ G₀) (U_ro 0) := hU_eq 0 G₀ hG₀
    have hraw := hLim 0 _ hG₀r n
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
        (hV : V₁ = V₂) {U₁ U₂ : ZFSet.{u}} (hU : U₁ = U₂)
        (f₁ : CaptureFan.System V₁) (f₂ : CaptureFan.System V₂),
        (∀ t, f₁.fan t = fanAt U₁ t) → (∀ t, f₂.fan t = fanAt U₂ t) →
        CaptureRank.Limits f₁ c.X (zfNat n) → CaptureRank.Limits f₂ c.X (zfNat n) := by
      rintro V _ _ _ rfl U _ rfl f₁ f₂ h1 h2 hl
      have he : f₁ = f₂ := by
        have hf : f₁.fan = f₂.fan := funext fun t ↦ (h1 t).trans (h2 t).symm
        cases f₁; cases f₂; simp only [CaptureFan.System.mk.injEq]; exact hf
      rwa [← he]
    exact aux hW₀_eq_ro hUeq.symm _ F₀ (fun _ ↦ rfl) hF0_fan hraw
  have hTa_W1 : ∀ {a b u}, a ∈ 𝒜 → a = ZFSet.pair b u → δ ∈ dom u →
      ∀ G₁, ∀ hG₁ : IsGeneric Pₙ G₁, (S.emb 0 n).preimage G₁ = G₀ →
        let F₁ := (L n).fan.system (normFilter_generic hG₁)
        let T₁ := val (normFilter Pₙ G₁) (apply (X n) (apply u δ))
        T₁ ∈ F₁.poset.P ∧ F₁.Stem T₁ (apply m (Capture.Trace.unpack (apply u δ)).1) ∧
        ∀ t ∈ finSeqs ZFSet.omega.{u},
          t ∈ T₁ ↔ ∃ q ∈ B,
            ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
            evalCodeOn (s.middle.extend Pₙ hG₁).carrier n (codeOf q)
              (val (roFilter Pₙ G₁) (iterZName S n)) := fun {a b u} ha he hδu G₁ hG₁ hp ↦ by
    have hu_p := (ZFSet.pair_mem_prod.mp (he ▸ h𝒜max.1.1 ha)).2
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
      (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
    obtain ⟨idx, hidx, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp heu
    have hτ := apply_mem_codomain (L n).indexes.1 heu
    have hgood := (L n).indexes.2.1 idx hidx ξ hξ
    have hst_eq : apply m (Capture.Trace.unpack (apply u δ)).1 = apply m idx := by
      rw [he_eq, Capture.Trace.unpack_pair]
    have hgood' := (good_iff (L n).top (L n).fan ((L n).numbering.stem_at idx)
      (nice_name (L n).top hτ)).mp (he_eq ▸ hgood) (normFilter Pₙ G₁) (normFilter_generic hG₁)
    refine ⟨hgood'.1, hst_eq ▸ hgood'.2, fun t ht ↦ ?_⟩
    rw [← evalLaverNice_eq_val hG₁ hτ, mem_evalLaverNice]
    constructor
    · rintro ⟨_, q, hqG, hqt⟩
      have hqB := exists_q_in_B_of_tree_mem ha he hδu ht (hG₁.subset hqG) hqt
      exact ⟨q, hqB, hqt, (hcode_W1 q hqB G₁ hG₁ hp).mp hqG⟩
    · rintro ⟨q, hqB, hqt, hev⟩
      exact ⟨ht, q, (hcode_W1 q hqB G₁ hG₁ hp).mpr hev, hqt⟩
  let InTa (u t y : ZFSet.{u}) : Prop :=
    ∃ q ∈ B, ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
      evalCodeOn W₀ n (codeOf q) y
  let InTaR (u t y : ZFSet.{u}) : Prop :=
    ∃ q ∈ B, ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
      IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1)
  have hInTa_iff : ∀ u t y, y ∈ tuples W₀ c.X (zfNat n) → (InTa u t y ↔ InTaR u t y) :=
    fun _ _ y hy ↦ exists_congr fun q ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
      def_code_eval (hcode_ev q hq).choose_spec.2 hXW₀ hXsubW₀ y hy
  let PaR (u y : ZFSet.{u}) : Prop :=
    let sa := apply m (Capture.Trace.unpack (apply u δ)).1
    InTaR u sa y ∧
    (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → sa ⊆ t ∨ t ⊆ sa) ∧
    (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → ∀ k ∈ dom t, InTaR u (restrict t k) y) ∧
    (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → sa ⊆ t →
      Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y)
  let R_winR (s' y : ZFSet.{u}) : Prop :=
    ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
      IsPointwiseEvalRk W₀ (codeOf (ZFSet.pair b (restrict u δ))) (zfNat n) y (zfNat 1) ∧
      (δ ∈ dom u → apply m (Capture.Trace.unpack (apply u δ)).1 ⊆ s' ∧ InTaR u s' y ∧ PaR u y)
  have hBM₀ : B ∈ W₀ := hHW₀ _ (hEl₀.1 hBN₀)
  have hGeM₀ : G_eval ∈ W₀ := hHW₀ _ (hEl₀.1 hGe_N0)
  have h𝒜M₀ : 𝒜 ∈ W₀ := hHW₀ _ (hEl₀.1 h𝒜N₀)
  have hmM₀ : m ∈ W₀ := hHW₀ _ (hEl₀.1 hmN₀)
  have hδM₀ : δ ∈ W₀ := hHW₀ _ (hEl₀.1 hδN₀)
  have h1nM₀ : Pₙ.one ∈ W₀ := hHW₀ _ (hEl₀.1 h1nN₀)
  have hXnM₀ : X n ∈ W₀ := hHW₀ _ (hEl₀.1 hXnN₀)
  have hcbM₀ : codeBase (zfNat n) ∈ W₀ := hHW₀ _ (hEl₀.1 hcbN₀)
  have hcode_mem_W₀ : ∀ q ∈ W₀, codeOf q ∈ W₀ := fun q hq ↦
    sep_mem_of_definable (by have _ := hq; have _ := hGeM₀; zfdef) hcbM₀
  have hcode_test : ∀ q ∈ B, Test W₀ c.X (zfNat n) (evalCodeOn W₀ n (codeOf q)) := fun q hq ↦ by
    obtain ⟨A, _, hEv⟩ := hcode_ev q hq
    have hb : A ∩ tuples W₀ c.X (zfNat n) ∈ borel W₀ c.X (zfNat n) :=
      (hasEval_trace hXW₀ hXsubW₀ hEv).borel hXW₀ hnW₀
    have heq : ZFSet.sep (evalCodeOn W₀ n (codeOf q)) (tuples W₀ c.X (zfNat n)) =
        A ∩ tuples W₀ c.X (zfNat n) := ZFSet.ext fun y ↦ by
      simp only [ZFSet.mem_sep, ZFSet.mem_inter, evalCodeOn_iff_of_hasEval hEv, and_comm]
    exact show ZFSet.sep (evalCodeOn W₀ n (codeOf q)) (tuples W₀ c.X (zfNat n)) ∈ _ by
      rwa [heq]
  have hcodeOf_d : Definable2 W₀ fun C q ↦ C = codeOf q := by
    have h : Definable2 W₀ fun C q ↦ ∀ w ∈ W₀, w ∈ C ↔
        w ∈ codeBase (zfNat n) ∧ ZFSet.pair q w ∈ G_eval := by
      have _ := hcbM₀; have _ := hGeM₀; zfdef
    exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ by
        by_cases hw : w ∈ W₀
        · rw [hall w hw, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h2 ↦ (hw (TransitiveModel.trans hcbM₀ (ZFSet.mem_sep.mp h2).1)).elim⟩,
      fun he w _ ↦ by rw [he, ZFSet.mem_sep]⟩
  have hck_d : Definable2 W₀ fun ck t ↦ ck = check ∅ t :=
    (definable2_check (M := W₀) (empty_mem W₀)).reindex fun | 0 => 1 | _ => 0
  have hne_d : Definable2 W₀ fun nq r ↦ nq = normElem Pₙ.one r := def_normElem_eq_ff h1nM₀
  have hpw_d := def_pointwiseEvalRk_fa (W := W₀) (n := n)
  have hpw_H_iff : ∀ q ∈ B, ∀ y ∈ tuples W₀ c.X (zfNat n),
      IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (codeOf q) (zfNat n) y (zfNat 1) ↔
      IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) := fun q hq y hy ↦
    let ⟨_, _, hEv⟩ := hcode_ev q hq
    let hyC := tuples_mono_cantor_fa hXW₀ hXsubW₀ hy
    ⟨pointwiseEvalRk_mono_fa hHW₀, fun h ↦
      pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEv hyC
        ((evalCodeOn_iff_pointwiseEvalRk hEv hyC).mpr h)⟩
  have hInTaR_def : Definable3 W₀ InTaR := by
    have _ := hBM₀; have _ := hXnM₀; have _ := hδM₀
    have hd : Definable3 W₀ fun u t y ↦ ∃ q ∈ B,
        ∃ ck ∈ W₀, ck = check ∅ t ∧ ∃ nq ∈ W₀, nq = normElem Pₙ.one q ∧
        ZFSet.pair ck nq ∈ apply (X n) (apply u δ) ∧
        ∃ C ∈ W₀, C = codeOf q ∧ IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1) := by
      zfdef [hck_d, hne_d, hcodeOf_d, hpw_d, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦ exists_congr fun q ↦ and_congr_right fun hq ↦
      ⟨fun ⟨_, _, hc, _, _, hnn, hm, _, _, hC, hp⟩ ↦ ⟨hc ▸ hnn ▸ hm, hC ▸ hp⟩,
       fun ⟨hm, hp⟩ ↦ ⟨check ∅ (ρ 1), check_mem (empty_mem W₀) (hρ 1), rfl,
         normElem Pₙ.one q, normElem_mem_fa (TransitiveModel.trans hBM₀ hq), rfl, hm,
         codeOf q, hcode_mem_W₀ q (TransitiveModel.trans hBM₀ hq), rfl, hp⟩⟩
  have hunpack_mem : ∀ x ∈ W₀, (Capture.Trace.unpack x).1 ∈ W₀ := fun x hx ↦ by
    rcases Capture.Trace.unpack_cases x with he | hd
    · exact (pair_mem_coords_fa (he ▸ hx)).1
    · rw [hd]; exact empty_mem W₀
  have hunpack_d : Definable2 W₀ fun i e ↦ i = (Capture.Trace.unpack e).1 := def_unpack1_fa
  have hPaR_def : Definable2 W₀ PaR := by
    have _ := hfsW₀; have _ := hmM₀; have _ := hδM₀
    have hd : Definable2 W₀ fun u y ↦
        ∃ sa ∈ W₀, (∃ i ∈ W₀, i = (Capture.Trace.unpack (apply u δ)).1 ∧ sa = apply m i) ∧
          InTaR u sa y ∧
          (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → sa ⊆ t ∨ t ⊆ sa) ∧
          (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → ∀ k ∈ dom t, InTaR u (restrict t k) y) ∧
          (∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → sa ⊆ t →
            ∃ A ∈ F₀.fan t, ∀ j ∈ A, InTaR u (snoc t j) y) := by
      zfdef [hInTaR_def, hunpack_d, F₀.defn, F₀.mem, CreatureQSet.definable_snoc,
        CreatureQSet.snoc_mem_model, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦ by
      have hiM : (Capture.Trace.unpack (apply (ρ 0) δ)).1 ∈ W₀ :=
        hunpack_mem _ (apply_mem (hρ 0) hδM₀)
      have hsaM : apply m (Capture.Trace.unpack (apply (ρ 0) δ)).1 ∈ W₀ := apply_mem hmM₀ hiM
      exact ⟨fun ⟨_, _, ⟨_, _, hi, hsa⟩, hrest⟩ ↦ by subst hi; subst hsa; exact hrest,
        fun hrest ↦ ⟨_, hsaM, ⟨_, hiM, rfl, rfl⟩, hrest⟩⟩
  have hRW_def : Definable2 W₀ R_winR := by
    have _ := h𝒜M₀; have _ := hδM₀; have _ := hmM₀
    have hd : Definable2 W₀ fun s' y ↦ ∃ a ∈ 𝒜, ∃ b ∈ W₀, ∃ u ∈ W₀, a = ZFSet.pair b u ∧
        (∃ C ∈ W₀, C = codeOf (ZFSet.pair b (restrict u δ)) ∧
          IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1)) ∧
        (δ ∈ dom u → ∃ sa ∈ W₀, (∃ i ∈ W₀, i = (Capture.Trace.unpack (apply u δ)).1 ∧
            sa = apply m i) ∧ sa ⊆ s' ∧ InTaR u s' y ∧ PaR u y) := by
      zfdef [hcodeOf_d, hpw_d, hunpack_d, hInTaR_def, hPaR_def, def_app, app_mem]
    exact hd.of_iff fun _ _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      ⟨fun ⟨b, _, u, _, e, ⟨_, _, hC, hp⟩, himp⟩ ↦ ⟨b, u, e, hC ▸ hp, fun hδu ↦ by
          obtain ⟨_, _, ⟨_, _, hi, hsa⟩, hrest⟩ := himp hδu
          subst hi; subst hsa; exact hrest⟩,
       fun ⟨b, u, e, hp, himp⟩ ↦ by
        obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ TransitiveModel.trans h𝒜M₀ ha)
        have hqB : ZFSet.pair b (restrict u δ) ∈ B := ZFSet.mem_sep.mpr ⟨by
          obtain ⟨b', hb', u', hu', he'⟩ := ZFSet.mem_prod.mp (e ▸ h𝒜max.1.1 ha)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          exact ZFSet.pair_mem_prod.mpr ⟨hb', mem_pool.mpr ((mem_pool.mp hu').cut (S.iters n).mem)⟩,
          .inl ⟨a, ha, b, u, e, rfl⟩⟩
        have hiM := hunpack_mem _ (apply_mem hu hδM₀)
        exact ⟨b, hb, u, hu, e, ⟨_, hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ hqB), rfl, hp⟩,
          fun hδu ↦ ⟨_, apply_mem hmM₀ hiM, ⟨_, hiM, rfl, rfl⟩, himp hδu⟩⟩⟩
  have hqa_B : ∀ {a b u}, a ∈ 𝒜 → a = ZFSet.pair b u → ZFSet.pair b (restrict u δ) ∈ B :=
    fun {a b u} ha e ↦ ZFSet.mem_sep.mpr ⟨by
      obtain ⟨b', hb', u', hu', he'⟩ := ZFSet.mem_prod.mp (e ▸ h𝒜max.1.1 ha)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ZFSet.pair_mem_prod.mpr ⟨hb', mem_pool.mpr ((mem_pool.mp hu').cut (S.iters n).mem)⟩,
      .inl ⟨a, ha, b, u, e, rfl⟩⟩
  have hstem_fs : ∀ {a b u}, a ∈ 𝒜 → a = ZFSet.pair b u → δ ∈ dom u →
      apply m (Capture.Trace.unpack (apply u δ)).1 ∈ finSeqs ZFSet.omega.{u} :=
    fun {a b u} ha he hδu ↦ by
      have hu_p := (ZFSet.pair_mem_prod.mp (he ▸ h𝒜max.1.1 ha)).2
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
        (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
      obtain ⟨idx, _, _, _, he_eq⟩ := ZFSet.mem_prod.mp heu
      rw [he_eq, Capture.Trace.unpack_pair]; exact (L n).numbering.stem_at idx
  -- `Test W₀ c.X (zfNat n)` for `InTaR`, `PaR`, and `R_winR`.
  have hInTa_q_d : ∀ {u t}, u ∈ W₀ → t ∈ W₀ →
      Definable2 W₀ fun q y ↦
        ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
          IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) := fun {u t} hu ht ↦ by
    have _ := hXnM₀; have _ := hδM₀; have _ := check_mem (empty_mem W₀) ht
    have ha0 : Definable1 W₀ fun q ↦
        ∃ ne ∈ W₀, ne = normElem Pₙ.one q ∧
          ZFSet.pair (check ∅ t) ne ∈ apply (X n) (apply u δ) := by
      zfdef [hne_d, def_app, app_mem]
    have ha : Definable1 W₀ fun q ↦
        ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) :=
      ha0.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, hn', hm⟩ ↦ by rw [hn'] at hm; exact hm,
        fun hm ↦ ⟨normElem Pₙ.one (ρ 0), normElem_mem_fa (hρ 0), rfl, hm⟩⟩
    have hb0 : Definable2 W₀ fun q y ↦
        ∃ C ∈ W₀, C = codeOf q ∧ IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1) :=
      DefinablePred.ex ((hcodeOf_d.reindex fun | 0 => 0 | _ => 1).and
        (hpw_d.reindex fun | 0 => 0 | _ => 2))
    have hb : Definable2 W₀ fun q y ↦
        IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) := by
      have hcb_m' := hcbM₀; have hge_m' := hGeM₀; have _ := hnW₀
      refine (hb0.of_iff fun ρ hρ ↦ ?_)
      constructor
      · rintro ⟨C, _, hC, hp⟩; rw [← hC]; exact hp
      · intro hp; exact ⟨codeOf (ρ 0), hcode_mem_W₀ (ρ 0) (hρ 0), rfl, hp⟩
    exact (ha.reindex fun | _ => 0).and hb
  have hInTa_test : ∀ a ∈ 𝒜, ∀ b u, a = ZFSet.pair b u → δ ∈ dom u →
      ∀ t ∈ finSeqs ZFSet.omega.{u}, Test W₀ c.X (zfNat n) (InTaR u t) := by
    intro a ha b u he _ t ht
    have huM : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
    refine Test.ex hXW₀ hnW₀ hBM₀ hBcntW₀ (hInTa_q_d huM (TransitiveModel.trans hfsW₀ ht))
      fun q hq ↦ by
        by_cases hcond : ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ)
        · exact (hcode_test q hq).of_iff fun y hy ↦
            ⟨fun h ↦ ⟨hcond, (def_code_eval (hcode_ev q hq).choose_spec.2 hXW₀ hXsubW₀ y hy).mp h⟩,
             fun ⟨_, h⟩ ↦ (def_code_eval (hcode_ev q hq).choose_spec.2 hXW₀ hXsubW₀ y hy).mpr h⟩
        · exact (Test.const hXW₀ hnW₀ False).of_iff fun _ _ ↦ ⟨False.elim, fun ⟨h, _⟩ ↦ hcond h⟩
  have hPa_test : ∀ a ∈ 𝒜, ∀ b u, a = ZFSet.pair b u → δ ∈ dom u →
      Test W₀ c.X (zfNat n) (PaR u) := by
    intro a ha b u he hδu
    have _ : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
    let sa := apply m (Capture.Trace.unpack (apply u δ)).1
    have _ : sa ∈ W₀ := TransitiveModel.trans hfsW₀ (hstem_fs ha he hδu)
    have ht1 := hInTa_test a ha b u he hδu sa (hstem_fs ha he hδu)
    have ht2 := Test.all hXW₀ hnW₀ hfsW₀ isCountableIn_finSeqs_omega
      (by zfdef [hInTaR_def]) fun t ht ↦
        ((hInTa_test a ha b u he hδu t ht).not hXW₀ hnW₀).or
          (Test.const hXW₀ hnW₀ (sa ⊆ t ∨ t ⊆ sa)) hXW₀ hnW₀
    have ht3 : Test W₀ c.X (zfNat n) fun y ↦
        ∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → ∀ k ∈ dom t, InTaR u (restrict t k) y := by
      have hQ3 : Definable2 W₀ fun t y ↦ ¬ InTaR u t y ∨ ∀ k ∈ dom t, InTaR u (restrict t k) y := by
        zfdef [hInTaR_def]
      refine (Test.all hXW₀ hnW₀ hfsW₀ isCountableIn_finSeqs_omega hQ3 fun t ht ↦ ?_).of_iff
        fun y _ ↦ ⟨fun h t ht hI ↦ (h t ht).elim (fun hn' ↦ (hn' hI).elim) id,
          fun h t ht ↦ by by_cases hI : InTaR u t y <;> [exact .inr (h t ht hI); exact .inl hI]⟩
      have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
      have hnt := (hInTa_test a ha b u he hδu t ht).not hXW₀ hnW₀
      have hQk : Definable2 W₀ fun k y ↦ InTaR u (restrict t k) y := by zfdef [hInTaR_def]
      have hall := Test.all hXW₀ hnW₀ (dom_mem (TransitiveModel.trans hfsW₀ ht))
        (isCountableIn_of_mem_omega (finSeqs_dom_mem_omega ht)) hQk
        fun k hk ↦ hInTa_test a ha b u he hδu (restrict t k) (res_fs ht hk)
      exact hnt.or hall hXW₀ hnW₀
    have ht4 : Test W₀ c.X (zfNat n) fun y ↦
        ∀ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y → sa ⊆ t →
          Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y := by
      have hQ4 : Definable2 W₀ fun t y ↦
          ¬ InTaR u t y ∨ ¬ sa ⊆ t ∨ Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y := by
        unfold Large; zfdef [hInTaR_def, F₀.defn, F₀.mem, CreatureQSet.definable_snoc,
          CreatureQSet.snoc_mem_model]
      refine (Test.all hXW₀ hnW₀ hfsW₀ isCountableIn_finSeqs_omega hQ4 fun t ht ↦ ?_).of_iff
        fun y _ ↦ ⟨fun h t ht hI hst ↦ (h t ht).elim (fun hn' ↦ (hn' hI).elim)
            fun h' ↦ h'.elim (fun hn' ↦ (hn' hst).elim) id,
          fun h t ht ↦ by
            by_cases hI : InTaR u t y
            · by_cases hst : sa ⊆ t
              · exact .inr (.inr (h t ht hI hst))
              · exact .inr (.inl hst)
            · exact .inl hI⟩
      have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
      have hnt := (hInTa_test a ha b u he hδu t ht).not hXW₀ hnW₀
      have hns := Test.const hXW₀ hnW₀ (¬ sa ⊆ t)
      have hQj : Definable2 W₀ fun j y ↦ InTaR u (snoc t j) y := by
        zfdef [hInTaR_def, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
      have hl := hlim0 t ht (fun j y ↦ InTaR u (snoc t j) y) hQj
        fun j hj ↦ hInTa_test a ha b u he hδu (snoc t j) (snoc_mem_finSeqs ht hj)
      exact hnt.or (hns.or hl hXW₀ hnW₀) hXW₀ hnW₀
    exact (ht1.and (ht2.and (ht3.and ht4 hXW₀ hnW₀) hXW₀ hnW₀) hXW₀ hnW₀).of_iff fun y _ ↦
      ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1,
          fun t ht hI ↦ (h2 t ht).elim (fun hn' ↦ (hn' hI).elim) id, h3, h4⟩,
        fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1,
          fun t ht ↦ by by_cases hI : InTaR u t y <;> [exact .inr (h2 t ht hI); exact .inl hI],
          h3, h4⟩⟩
  have hRW_test : ∀ s₀ ∈ finSeqs ZFSet.omega.{u}, Test W₀ c.X (zfNat n) (R_winR s₀) := by
    intro s₀ hs₀
    have _ : s₀ ∈ W₀ := TransitiveModel.trans hfsW₀ hs₀
    have _ := h𝒜M₀; have _ := hδM₀; have _ := hmM₀
    let Q (a y : ZFSet.{u}) : Prop := a ∈ 𝒜 ∧ ∃ b u, a = ZFSet.pair b u ∧
      IsPointwiseEvalRk W₀ (codeOf (ZFSet.pair b (restrict u δ))) (zfNat n) y (zfNat 1) ∧
      (δ ∈ dom u → apply m (Capture.Trace.unpack (apply u δ)).1 ⊆ s₀ ∧ InTaR u s₀ y ∧ PaR u y)
    have hQd : Definable2 W₀ Q := by
      have hd : Definable2 W₀ fun a y ↦ a ∈ 𝒜 ∧ ∃ b ∈ W₀, ∃ u ∈ W₀, a = ZFSet.pair b u ∧
          (∃ C ∈ W₀, C = codeOf (ZFSet.pair b (restrict u δ)) ∧
            IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1)) ∧
          (δ ∈ dom u → ∃ sa ∈ W₀, (∃ i ∈ W₀, i = (Capture.Trace.unpack (apply u δ)).1 ∧
              sa = apply m i) ∧ sa ⊆ s₀ ∧ InTaR u s₀ y ∧ PaR u y) := by
        zfdef [hcodeOf_d, hpw_d, hunpack_d, hInTaR_def, hPaR_def, def_app, app_mem]
      exact hd.of_iff fun _ _ ↦ and_congr_right fun ha ↦
        ⟨fun ⟨b, _, u, _, e, ⟨_, _, hC, hp⟩, hi⟩ ↦ ⟨b, u, e, hC ▸ hp, fun hδu ↦ by
            obtain ⟨_, _, ⟨_, _, h1, h2⟩, hr⟩ := hi hδu; subst h1; subst h2; exact hr⟩,
         fun ⟨b, u, e, hp, hi⟩ ↦ by
          obtain ⟨hb, hu⟩ := pair_mem_coords_fa (e ▸ TransitiveModel.trans h𝒜M₀ ha)
          have hiM := hunpack_mem _ (apply_mem hu hδM₀)
          exact ⟨b, hb, u, hu, e,
            ⟨_, hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ (hqa_B ha e)), rfl, hp⟩,
            fun hδu ↦ ⟨_, apply_mem hmM₀ hiM, ⟨_, hiM, rfl, rfl⟩, hi hδu⟩⟩⟩
    refine (Test.ex hXW₀ hnW₀ h𝒜M₀ h𝒜cntW₀ hQd fun a ha ↦ ?_).of_iff fun _ _ ↦
      exists_congr fun a ↦ and_congr_right fun ha ↦ ⟨And.right, fun h ↦ ⟨ha, h⟩⟩
    obtain ⟨b, _, u, _, he⟩ := ZFSet.mem_prod.mp (h𝒜max.1.1 ha)
    have hc_t := (hcode_test _ (hqa_B ha he)).of_iff fun y hy ↦
      def_code_eval (hcode_ev _ (hqa_B ha he)).choose_spec.2 hXW₀ hXsubW₀ y hy
    by_cases hδu : δ ∈ dom u
    · refine (hc_t.and ((Test.const hXW₀ hnW₀
          (apply m (Capture.Trace.unpack (apply u δ)).1 ⊆ s₀)).and
        ((hInTa_test a ha b u he hδu s₀ hs₀).and (hPa_test a ha b u he hδu) hXW₀ hnW₀)
        hXW₀ hnW₀) hXW₀ hnW₀).of_iff fun _ _ ↦
        ⟨fun ⟨hc, h⟩ ↦ ⟨ha, b, u, he, hc, fun _ ↦ h⟩,
         fun ⟨_, b', u', he', hc, hi⟩ ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.symm.trans he); exact ⟨hc, hi hδu⟩⟩
    · refine hc_t.of_iff fun _ _ ↦
        ⟨fun hc ↦ ⟨ha, b, u, he, hc, fun h ↦ (hδu h).elim⟩,
         fun ⟨_, b', u', he', hc, _⟩ ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.symm.trans he); exact hc⟩
  -- Run `CaptureRank.chain` + `stabilizes` in `W₀`.
  obtain ⟨H_rk, hH_rk⟩ := CaptureRank.chain hfsW₀ hT₀_m (CaptureRank.def_add F₀ hRW_def)
  have hadd_sl : ∀ A ∈ W₀, Slices W₀ c.X (zfNat n) (finSeqs ZFSet.omega.{u}) A →
      ∀ s₀ ∈ finSeqs ZFSet.omega.{u}, Test W₀ c.X (zfNat n) (Add F₀ R_winR A s₀) :=
    fun _ hA hSl _ hs₀ ↦ CaptureRank.add_slices hXW₀ hnW₀ hlim0 hRW_test hA hSl hs₀
  obtain ⟨α_rk, hα_rk, hstab⟩ := hH_rk.stabilizes hXW₀ hnw
    (hTr₀ G₀ hG₀) isCountableIn_finSeqs_omega (CaptureRank.pointwise_add F₀ _) hadd_sl
  -- Reflect `(H', α') ∈ N₀` from `(restrict H_rk (insert α_rk α_rk), α_rk)`.
  have hT₀_H₀ : tuples W₀ c.X (zfNat n) ∈ heredCardLtIn W₀ θ :=
    subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hT₀_m
      (finSeqs_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 hXN₀))
      fun _ ht ↦ mem_finSeqs.mpr ⟨zfNat n, hnw, (mem_tuples hXW₀ hnw).mp ht⟩
  have hT₀_N₀ : tuples W₀ c.X (zfNat n) ∈ N₀ := by
    have hfc_h : HThetaFormula W₀ θ fun ρ ↦ ZFSet.IsFunc (ρ 2) (ρ 3) (ρ 0) := by
      htheta_auto
    have hfm : HThetaFormula W₀ θ fun ρ ↦
        ∀ y ∈ heredCardLtIn W₀ θ, y ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 1) (ρ 2) y :=
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        (hfc_h.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3))).of_iff fun _ _ ↦
        forall_congr' fun _ ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl (by simp)
    obtain ⟨T', hT'N, hT'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
      (l := [zfNat n, c.X])
      (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hnatN₀ n
        · exact hXN₀) ⟨∅, h0N₀⟩
      ⟨_, hT₀_H₀, fun _ _ ↦ mem_tuples hXW₀ hnw⟩
    have heq : T' = tuples W₀ c.X (zfNat n) := ZFSet.ext fun y ↦ by
      by_cases hy : y ∈ heredCardLtIn W₀ θ
      · exact (hT'R y hy).trans (mem_tuples hXW₀ hnw).symm
      · exact ⟨fun h ↦ (hy (hH₀ _ (hEl₀.1 hT'N) h)).elim, fun h ↦ (hy (hH₀ _ hT₀_H₀ h)).elim⟩
    exact heq ▸ hT'N
  have hprod_N₀ : ZFSet.prod (finSeqs ZFSet.omega.{u}) (tuples W₀ c.X (zfNat n)) ∈ N₀ := by
    have hprodH := prod_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 hfsN₀) hT₀_H₀
    have hfm : HThetaFormula W₀ θ fun ρ ↦
        ∀ p ∈ heredCardLtIn W₀ θ, p ∈ ρ 0 ↔ ∃ s ∈ ρ 1, ∃ y ∈ ρ 2, p = ZFSet.pair s y :=
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 2)
          (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 4)
            (HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))))).of_iff
        fun _ _ ↦ by simp
    obtain ⟨Q', hQ'N, hQ'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
      (l := [finSeqs ZFSet.omega.{u}, tuples W₀ c.X (zfNat n)])
      (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hfsN₀
        · exact hT₀_N₀) ⟨∅, h0N₀⟩
      ⟨_, hprodH, fun _ _ ↦ ZFSet.mem_prod⟩
    have heq : Q' = ZFSet.prod (finSeqs ZFSet.omega.{u}) (tuples W₀ c.X (zfNat n)) :=
      ZFSet.ext fun p ↦ by
        by_cases hp : p ∈ heredCardLtIn W₀ θ
        · exact (hQ'R p hp).trans ZFSet.mem_prod.symm
        · exact ⟨fun h ↦ (hp (hH₀ _ (hEl₀.1 hQ'N) h)).elim, fun h ↦ (hp (hH₀ _ hprodH h)).elim⟩
    exact heq ▸ hQ'N
  -- Reflect `R_set := { p ∈ fs × T₀ | ∃ s' y, p = (s', y) ∧ R_winR s' y } ∈ N₀`.
  let R_pred (p : ZFSet.{u}) : Prop := ∃ s' ∈ finSeqs ZFSet.omega.{u},
    ∃ y ∈ tuples W₀ c.X (zfNat n), p = ZFSet.pair s' y ∧ R_winR s' y
  let R_set := ZFSet.sep R_pred (ZFSet.prod (finSeqs ZFSet.omega.{u}) (tuples W₀ c.X (zfNat n)))
  have hR_set_N₀ : R_set ∈ N₀ := by
    let hp_t {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (ha : HThetaTerm W₀ θ ta) (hb : HThetaTerm W₀ θ tb) :=
      HThetaTerm.pair hθW₀ hθRegW₀ hωθ ha hb
    let ha_t {tf tx : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (hf : HThetaTerm W₀ θ tf) (hx : HThetaTerm W₀ θ tx) := HThetaTerm.apply hθW₀ hθRegW₀.1 hf hx
    let hr_t {tu tv : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (hu : HThetaTerm W₀ θ tu) (hv : HThetaTerm W₀ θ tv) :=
      HThetaTerm.restrict hθW₀ hθRegW₀.1 hu hv
    let hd_t {tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (hu : HThetaTerm W₀ θ tu) := HThetaTerm.dom hθW₀ hθRegW₀.1 hu
    have hH₀_pair : ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn W₀ θ → p = ZFSet.pair a b →
        a ∈ heredCardLtIn W₀ θ ∧ b ∈ heredCardLtIn W₀ θ := fun hp e ↦ by
      rw [e] at hp
      exact ⟨hH₀ _ (hH₀ _ hp (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        hH₀ _ (hH₀ _ hp (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
    have hcsat : ∀ {C q : ZFSet.{u}}, C ∈ heredCardLtIn W₀ θ →
        (∀ w ∈ heredCardLtIn W₀ θ, w ∈ C ↔ w ∈ codeBase (zfNat n) ∧ ZFSet.pair q w ∈ G_eval) →
        C = codeOf q := fun {C q} hCH hCR ↦ ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ heredCardLtIn W₀ θ
      · rw [hCR w hw, ZFSet.mem_sep]
      · exact ⟨fun h ↦ (hw (hH₀ _ hCH h)).elim,
          fun h ↦ (hw (hH₀ _ (hEl₀.1 hcbN₀) (ZFSet.mem_sep.mp h).1)).elim⟩
    have hIsat : ∀ (u t y : ZFSet.{u}), y ∈ tuples W₀ c.X (zfNat n) →
        ((∃ q ∈ B, ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
          ∃ C ∈ heredCardLtIn W₀ θ,
            (∀ w ∈ heredCardLtIn W₀ θ, w ∈ C ↔ w ∈ codeBase (zfNat n) ∧ ZFSet.pair q w ∈ G_eval) ∧
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C (zfNat n) y (zfNat 1)) ↔
        InTaR u t y) := fun u t y hy ↦ exists_congr fun q ↦ and_congr_right fun hq ↦
      and_congr_right fun _ ↦
        ⟨fun ⟨C, hCH, hCR, hp⟩ ↦ (hpw_H_iff q hq y hy).mp (hcsat hCH hCR ▸ hp),
        fun hp ↦ ⟨codeOf q, subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1
            (hcode_mem_W₀ q (TransitiveModel.trans hBM₀ hq))
            (hEl₀.1 hcbN₀) ZFSet.sep_subset, fun _ _ ↦ ZFSet.mem_sep, (hpw_H_iff q hq y hy).mpr hp⟩⟩
    -- `lR`: 0=fs, 1=T₀, 2=𝒜, 3=B, 4=cb, 5=Ge, 6=∅, 7=1n, 8=Xn, 9=δ, 10=n, 11=U₀, 12=ω, 13=m.
    let lR : List ZFSet.{u} :=
      [finSeqs ZFSet.omega.{u}, tuples W₀ c.X (zfNat n), 𝒜, B, codeBase (zfNat n), G_eval,
       ∅, Pₙ.one, X n, δ, zfNat n, U₀, ZFSet.omega.{u}, m]
    have hlR : ∀ z ∈ lR, z ∈ N₀ := by
      intro z hz; simp only [lR, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact hfsN₀
      · exact hT₀_N₀
      · exact h𝒜N₀
      · exact hBN₀
      · exact hcbN₀
      · exact hGe_N0
      · exact h0N₀
      · exact h1nN₀
      · exact hXnN₀
      · exact hδN₀
      · exact hnatN₀ n
      · exact hU₀_N0
      · exact hωN₀
      · exact hmN₀
    have hIn : ∀ {tu tt ty : (ℕ → ZFSet.{u}) → ZFSet.{u}} (d : ℕ),
        HThetaTerm W₀ θ tu → HThetaTerm W₀ θ tt → HThetaTerm W₀ θ ty → _ :=
      fun d hu ht hy ↦ ht_InTaR_fm hθW₀ hθRegW₀ hωθ hu ht hy
        (HThetaTerm.var (3 + d)) (HThetaTerm.var (4 + d)) (HThetaTerm.var (5 + d))
        (HThetaTerm.var (6 + d)) (HThetaTerm.var (7 + d)) (HThetaTerm.var (8 + d))
        (HThetaTerm.var (9 + d)) (HThetaTerm.var (10 + d))
    -- Under `p=0, s'=1, y=2, a=3, b=4, u=5`, shifted by `7` inside `∃ sa`.
    have hPa_fm :=
      let h1 := hIn 7 (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 4)
      let h2 := ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var (0 + 7))
        ((hIn 8 (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 5)).imp
          ((ht_sub_fm hθW₀ hθRegW₀ (HThetaTerm.var 1) (HThetaTerm.var 0)).or
            (ht_sub_fm hθW₀ hθRegW₀ (HThetaTerm.var 0) (HThetaTerm.var 1))))
      let h3 := ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var (0 + 7))
        ((hIn 8 (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 5)).imp
          (ht_ball_fa hθW₀ hθRegW₀ (hd_t (HThetaTerm.var 0))
            (hIn 9 (HThetaTerm.var 3) (hr_t (HThetaTerm.var 1) (HThetaTerm.var 0))
              (HThetaTerm.var 6))))
      let h4 := ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var (0 + 7))
        ((hIn 8 (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 5)).imp
          ((ht_sub_fm hθW₀ hθRegW₀ (HThetaTerm.var 1) (HThetaTerm.var 0)).imp
            (HThetaFormula.ex
              ((ht_fan_mem_fm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0) (HThetaTerm.var (11 + 9))
                  (HThetaTerm.var 1)).and
                (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 0)
                  (HThetaFormula.ex
                    ((ht_snoc_eq_fa hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                        (HThetaTerm.var 3) (HThetaTerm.var 1)).and
                      (hIn 11 (HThetaTerm.var 5) (HThetaTerm.var 0) (HThetaTerm.var 8)))))))))
      h1.and (h2.and (h3.and h4))
    have hR_fm := ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 1)
      (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 3)
        ((HThetaFormula.eq (HThetaTerm.var 2) (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))).and
          (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 5)
            (HThetaFormula.ex (HThetaFormula.ex
              ((HThetaFormula.eq (HThetaTerm.var 2)
                (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))).and
                ((HThetaFormula.ex
                    ((ht_code_eq_fm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                        (hp_t (HThetaTerm.var 2) (hr_t (HThetaTerm.var 1) (HThetaTerm.var (9 + 7))))
                        (HThetaTerm.var (4 + 7)) (HThetaTerm.var (5 + 7))).and
                      (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                        (HThetaTerm.var (10 + 7)) (HThetaTerm.var 4)
                        (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)))).and
                  ((HThetaFormula.mem (HThetaTerm.var (9 + 6)) (hd_t (HThetaTerm.var 0))).imp
                    (HThetaFormula.ex
                      ((HThetaFormula.ex
                          ((ht_unpack_fm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                              (ha_t (HThetaTerm.var 2) (HThetaTerm.var (9 + 8)))).and
                            (HThetaFormula.eq (HThetaTerm.var 1)
                              (ha_t (HThetaTerm.var (13 + 8)) (HThetaTerm.var 0))))).and
                        ((ht_sub_fm hθW₀ hθRegW₀ (HThetaTerm.var 0) (HThetaTerm.var 5)).and
                          ((hIn 7 (HThetaTerm.var 1) (HThetaTerm.var 5) (HThetaTerm.var 4)).and
                            hPa_fm))))))))))))
    have hR_def : Definable1 W₀ R_pred := by
      have _ := hfsW₀; have _ := hT₀_m; unfold R_pred; zfdef [hRW_def]
    exact elem_sep_mem_of_HTheta_def hθW₀ hθRegW₀ hωθ hEl₀ hprod_N₀ hR_fm hR_def lR hlR
      fun p _ ↦ by
        simp only [lR, R_pred, R_winR, envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun s' ↦ and_congr_right fun _ ↦
          exists_congr fun y' ↦ and_congr_right fun hy' ↦ and_congr_right fun _ ↦
          exists_congr fun a ↦ and_congr_right fun ha ↦ ⟨?_, ?_⟩
        · rintro ⟨b, _, u, _, he, ⟨C, hCH, hCR, hcp⟩, himp⟩
          refine ⟨b, u, he, (hpw_H_iff _ (hqa_B ha he) y' hy').mp (hcsat hCH hCR ▸ hcp),
            fun hδu ↦ ?_⟩
          obtain ⟨_, _, ⟨_, _, hi, hsa⟩, hsub, hin, hp1, hp2, hp3, hp4⟩ := himp hδu
          subst hi; subst hsa
          refine ⟨hsub, (hIsat u s' y' hy').mp hin, (hIsat u _ y' hy').mp hp1,
            fun t ht hI ↦ hp2 t ht ((hIsat u t y' hy').mpr hI),
            fun t ht hI k hk ↦ (hIsat u _ y' hy').mp (hp3 t ht ((hIsat u t y' hy').mpr hI) k hk),
            fun t ht hI hst ↦ ?_⟩
          obtain ⟨A, _, hA, hAj⟩ := hp4 t ht ((hIsat u t y' hy').mpr hI) hst
          exact ⟨A, hF0_fan t ▸ hA, fun j hj ↦ by
            obtain ⟨sn, _, hsn, hI'⟩ := hAj j hj
            rw [← hsn]; exact (hIsat u sn y' hy').mp hI'⟩
        · rintro ⟨b, u, he, hcp, himp⟩
          obtain ⟨hbH, huH⟩ := hH₀_pair (hH₀ _ (hEl₀.1 h𝒜N₀) ha) he
          refine ⟨b, hbH, u, huH, he, ⟨codeOf _, subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1
              (hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ (hqa_B ha he)))
              (hEl₀.1 hcbN₀) ZFSet.sep_subset,
            fun _ _ ↦ ZFSet.mem_sep, (hpw_H_iff _ (hqa_B ha he) y' hy').mpr hcp⟩, fun hδu ↦ ?_⟩
          obtain ⟨hsub, hin, hp1, hp2, hp3, hp4⟩ := himp hδu
          have hu_p := (ZFSet.pair_mem_prod.mp (he ▸ h𝒜max.1.1 ha)).2
          have hi_H : (Capture.Trace.unpack (apply u δ)).1 ∈ heredCardLtIn W₀ θ := by
            obtain ⟨idx, _, ξ, _, he_eq⟩ := ZFSet.mem_prod.mp
              ((ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
                (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2)
            rw [he_eq, Capture.Trace.unpack_pair]
            have h1 := (hH₀_pair (hH₀ _ huH (pair_apply_mem (mem_pool.mp hu_p).fn hδu)) rfl).2
            rw [he_eq] at h1
            exact (hH₀_pair h1 rfl).1
          refine ⟨_, hH₀ _ (hEl₀.1 hfsN₀) (hstem_fs ha he hδu), ⟨_, hi_H, rfl, rfl⟩,
            hsub, (hIsat u s' y' hy').mpr hin, (hIsat u _ y' hy').mpr hp1,
            fun t ht hI ↦ hp2 t ht ((hIsat u t y' hy').mp hI),
            fun t ht hI k hk ↦ (hIsat u _ y' hy').mpr (hp3 t ht ((hIsat u t y' hy').mp hI) k hk),
            fun t ht hI hst ↦ ?_⟩
          obtain ⟨A, hA, hAj⟩ := hp4 t ht ((hIsat u t y' hy').mp hI) hst
          have hAH := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1
            (TransitiveModel.trans (F₀.mem t (TransitiveModel.trans hfsW₀ ht)) hA)
            (hEl₀.1 hωN₀) (sub_omega (F₀.ultra t ht) hA)
          exact ⟨A, hAH, hF0_fan t ▸ hA, fun j hj ↦
            ⟨snoc t j, hH₀ _ (hEl₀.1 hfsN₀) (snoc_mem_finSeqs ht (sub_omega (F₀.ultra t ht) hA hj)),
              rfl, (hIsat u _ y' hy').mpr (hAj j hj)⟩⟩
  -- Reflect `(H', α') ∈ N₀` from `(restrict H_rk (insert α_rk α_rk), α_rk)`.
  have hR_iff : ∀ s' ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ tuples W₀ c.X (zfNat n),
      ZFSet.pair s' y ∈ R_set ↔ R_winR s' y := fun s' hs' y hy ↦ by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, s'', _, y'', _, he, hR⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hR
    · intro hR
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs', hy⟩, s', hs', y, hy, rfl, hR⟩
  let H_cut := restrict H_rk (insert α_rk α_rk)
  have hα_H₀ := hH₀ _ (hEl₀.1 (elemSubmodel_aleph1In_mem hθW₀ hθRegW₀ h1θW₀ hEl₀ ⟨∅, h0N₀⟩)) hα_rk
  have hHcut_H₀ : H_cut ∈ heredCardLtIn W₀ θ := by
    have hprodH := prod_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 hfsN₀) hT₀_H₀
    have hsubH : H_cut ⊆ heredCardLtIn W₀ θ := fun pr hpr ↦ by
      have hpr_m := (mem_restrict.mp hpr).1
      obtain ⟨β, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hH_rk.func.1 hpr_m)
      have hβi : β ∈ insert α_rk α_rk := (pair_mem_restrict.mp hpr).2
      have hβ1 : β ∈ aleph1In W₀ :=
        (ZFSet.mem_insert_iff.mp hβi).elim (· ▸ hα_rk) (isOrdinal_aleph1In.isTransitive _ hα_rk ·)
      have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hH_rk.func) hpr_m
      exact pair_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ
        (hH₀ _ (insert_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα_H₀ hα_H₀) hβi)
        (subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 (hy_eq ▸ hH_rk.stage hβ1) hprodH
          (hy_eq ▸ hH_rk.sub hβ1))
    have hHcut_m := restrict_mem hH_rk.mem
      (insert_mem (TransitiveModel.trans aleph1In_mem hα_rk)
        (TransitiveModel.trans aleph1In_mem hα_rk))
    have hdom_sub : dom H_cut ⊆ insert α_rk α_rk := fun _ hβ ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hβ
      exact (pair_mem_restrict.mp hy).2
    obtain ⟨κ, hκθ, g, hgm, hgf, hgi⟩ :=
      ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp
        (insert_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα_H₀ hα_H₀)).2
    refine mem_heredCardLtIn_of_subset hθW₀ hθRegW₀ hωθ hHcut_m hsubH ⟨κ, hκθ,
      ZFSet.sep (fun p ↦ ∃ β ∈ dom H_cut, ∃ y ∈ ran H_cut, ZFSet.pair β y ∈ H_cut ∧
        ∃ c' ∈ κ, ZFSet.pair β c' ∈ g ∧ p = ZFSet.pair (ZFSet.pair β y) c')
        (ZFSet.prod H_cut κ),
      sep_mem_of_definable (by
        have _ := dom_mem hHcut_m; have _ := ran_mem hHcut_m; have _ := hHcut_m
        have _ := hgm; have _ := TransitiveModel.trans hθW₀ hκθ; zfdef)
        (prod_mem hHcut_m (TransitiveModel.trans hθW₀ hκθ)),
      ⟨ZFSet.sep_subset, fun p hp ↦ by
        obtain ⟨β, y, rfl⟩ := (isFunction_of_isFunc hH_rk.func).1 p (mem_restrict.mp hp).1
        have hβ := mem_dom.mpr ⟨y, hp⟩
        obtain ⟨c', hc', hcu⟩ := hgf.2 β (subset_tc _ (hdom_sub hβ))
        exact ⟨c', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hp, (ZFSet.pair_mem_prod.mp (hgf.1 hc')).2⟩, β, hβ, y, mem_ran.mpr ⟨β, hp⟩, hp, c',
          (ZFSet.pair_mem_prod.mp (hgf.1 hc')).2, hc', rfl⟩, fun _ hc'' ↦ by
          obtain ⟨_, _, _, _, _, _, c2, _, hc2, e⟩ := ZFSet.mem_sep.mp hc''
          obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp e
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1; exact e2.trans (hcu c2 hc2)⟩⟩,
      fun p1 _ p2 _ c' _ h1 h2 ↦ by
        obtain ⟨_, β1, _, y1, _, m1, _, _, hc1, e1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, β2, _, y2, _, m2, _, _, hc2, e2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        have hβeq := hgi β1 (subset_tc _ (hdom_sub (mem_dom.mpr ⟨y1, m1⟩)))
          β2 (subset_tc _ (hdom_sub (mem_dom.mpr ⟨y2, m2⟩))) c' ‹_› hc1 hc2
        subst hβeq
        rw [(isFunction_of_isFunc hH_rk.func).2 β1 y1 y2
          (mem_restrict.mp m1).1 (mem_restrict.mp m2).1]⟩
  have hΦ_ex : ∃ p' ∈ N₀, ∃ H' α', p' = ZFSet.pair H' α' ∧ α'.IsOrdinal ∧
      IsFunction H' ∧ dom H' = insert α' α' ∧
      (∀ β ∈ insert α' α', apply H' β ⊆
        ZFSet.prod (finSeqs ZFSet.omega.{u}) (tuples W₀ c.X (zfNat n))) ∧
      (∀ β ∈ insert α' α', ∀ s' ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ tuples W₀ c.X (zfNat n),
        ZFSet.pair s' y ∈ apply H' β ↔ ∃ γ ∈ β, Add F₀ R_winR (apply H' γ) s' y) ∧
      (∀ s' ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ tuples W₀ c.X (zfNat n),
        Add F₀ R_winR (apply H' α') s' y → ZFSet.pair s' y ∈ apply H' α') ∧
      IsCountableIn W₀ α' := by
    let hp_t {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (ha : HThetaTerm W₀ θ ta) (hb : HThetaTerm W₀ θ tb) :=
      HThetaTerm.pair hθW₀ hθRegW₀ hωθ ha hb
    let ha_t {tf tx : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (hf : HThetaTerm W₀ θ tf) (hx : HThetaTerm W₀ θ tx) := HThetaTerm.apply hθW₀ hθRegW₀.1 hf hx
    let hd_t {tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        (hu : HThetaTerm W₀ θ tu) := HThetaTerm.dom hθW₀ hθRegW₀.1 hu
    have ht_add : ∀ {tA ts ty tR tU tω : (ℕ → ZFSet.{u}) → ZFSet.{u}},
        HThetaTerm W₀ θ tA → HThetaTerm W₀ θ ts → HThetaTerm W₀ θ ty →
        HThetaTerm W₀ θ tR → HThetaTerm W₀ θ tU → HThetaTerm W₀ θ tω →
        HThetaFormula W₀ θ fun ρ ↦ ZFSet.pair (ts ρ) (ty ρ) ∈ tR ρ ∨
          ∃ A ∈ heredCardLtIn W₀ θ, A ∈ fanAt (tU ρ) (ts ρ) ∧ ∀ j ∈ A,
            ∃ sn ∈ heredCardLtIn W₀ θ, sn = snoc (ts ρ) j ∧ ZFSet.pair sn (ty ρ) ∈ tA ρ :=
      fun hA hs hy hR hU hω ↦ (HThetaFormula.mem (hp_t hs hy) hR).or
        (HThetaFormula.ex ((ht_fan_mem_fm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0) hU.shift hs.shift).and
          (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 0)
            (HThetaFormula.ex ((ht_snoc_eq_fa hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                hs.shift.shift.shift (HThetaTerm.var 1)).and
              (HThetaFormula.mem (hp_t (HThetaTerm.var 0) hy.shift.shift.shift)
                hA.shift.shift.shift))))))
    -- `α'=0, H'=1, p'=2, R=3, U=4, fs=5, T₀=6, ω=7`.
    have hfn_t : HThetaFormula W₀ θ fun ρ ↦ IsFunction (ρ 1) :=
      ht_isFunction_fm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 1)
    have hord_t : HThetaFormula W₀ θ fun ρ ↦ (ρ 0).IsOrdinal := by htheta_auto
    have hcnt_t : HThetaFormula W₀ θ fun ρ ↦ ∃ g ∈ heredCardLtIn W₀ θ,
        ZFSet.IsFunc (ρ 0) (ρ 7) g ∧
        ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, ∀ c' ∈ ρ 7, ZFSet.pair a c' ∈ g → ZFSet.pair b c' ∈ g → a = b := by
      have hf : HThetaFormula W₀ θ fun ρ ↦ ZFSet.IsFunc (ρ 1) (ρ 8) (ρ 0) := by htheta_auto
      exact HThetaFormula.ex (hf.and
        (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 1)
          (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 2)
            (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 10)
              ((HThetaFormula.mem (hp_t (HThetaTerm.var 2) (HThetaTerm.var 0))
                (HThetaTerm.var 3)).imp
                ((HThetaFormula.mem (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))
                  (HThetaTerm.var 3)).imp
                  (HThetaFormula.eq (HThetaTerm.var 2) (HThetaTerm.var 1))))))))
    have hdom_eq : HThetaFormula W₀ θ fun ρ ↦
        ∀ β ∈ heredCardLtIn W₀ θ, β ∈ dom (ρ 1) ↔ β ∈ ρ 0 ∨ β = ρ 0 :=
      HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (hd_t (HThetaTerm.var 2)))
        ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).or
          (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1))))
    have hsub_st : HThetaFormula W₀ θ fun ρ ↦
        ∀ β ∈ heredCardLtIn W₀ θ, (β ∈ ρ 0 ∨ β = ρ 0) →
          ∀ q ∈ apply (ρ 1) β, ∃ s' ∈ ρ 5, ∃ y ∈ ρ 6, q = ZFSet.pair s' y :=
      HThetaFormula.all (((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).or
          (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1))).imp
        (ht_ball_fa hθW₀ hθRegW₀ (ha_t (HThetaTerm.var 2) (HThetaTerm.var 0))
          (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 7)
            (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 9)
              (HThetaFormula.eq (HThetaTerm.var 2) (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0)))))))
    have hrec_st : HThetaFormula W₀ θ fun ρ ↦
        ∀ β ∈ heredCardLtIn W₀ θ, (β ∈ ρ 0 ∨ β = ρ 0) →
          ∀ s' ∈ ρ 5, ∀ y ∈ ρ 6, ZFSet.pair s' y ∈ apply (ρ 1) β ↔
              ∃ γ ∈ β, ZFSet.pair s' y ∈ ρ 3 ∨
                ∃ A ∈ heredCardLtIn W₀ θ, A ∈ fanAt (ρ 4) s' ∧ ∀ j ∈ A,
                  ∃ sn ∈ heredCardLtIn W₀ θ, sn = snoc s' j ∧ ZFSet.pair sn y ∈ apply (ρ 1) γ :=
      HThetaFormula.all (((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).or
          (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1))).imp
        (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 6)
          (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 8)
            (HThetaFormula.iff
              (HThetaFormula.mem (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))
                (ha_t (HThetaTerm.var 4) (HThetaTerm.var 2)))
              (ht_bex_fa hθW₀ hθRegW₀ (HThetaTerm.var 2)
                (ht_add (ha_t (HThetaTerm.var 5) (HThetaTerm.var 0))
                  (HThetaTerm.var 2) (HThetaTerm.var 1) (HThetaTerm.var 7)
                  (HThetaTerm.var 8) (HThetaTerm.var 11)))))))
    have hcl_st : HThetaFormula W₀ θ fun ρ ↦
        ∀ s' ∈ ρ 5, ∀ y ∈ ρ 6, (ZFSet.pair s' y ∈ ρ 3 ∨
            ∃ A ∈ heredCardLtIn W₀ θ, A ∈ fanAt (ρ 4) s' ∧ ∀ j ∈ A,
              ∃ sn ∈ heredCardLtIn W₀ θ, sn = snoc s' j ∧ ZFSet.pair sn y ∈ apply (ρ 1) (ρ 0)) →
          ZFSet.pair s' y ∈ apply (ρ 1) (ρ 0) :=
      ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 5)
        (ht_ball_fa hθW₀ hθRegW₀ (HThetaTerm.var 7)
          ((ht_add (ha_t (HThetaTerm.var 3) (HThetaTerm.var 2))
              (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 5)
              (HThetaTerm.var 6) (HThetaTerm.var 9)).imp
            (HThetaFormula.mem (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))
              (ha_t (HThetaTerm.var 3) (HThetaTerm.var 2)))))
    have hΦ := HThetaFormula.ex (HThetaFormula.ex
      ((HThetaFormula.eq (HThetaTerm.var 2) (hp_t (HThetaTerm.var 1) (HThetaTerm.var 0))).and
        (hord_t.and (hfn_t.and (hcnt_t.and (hdom_eq.and (hsub_st.and (hrec_st.and hcl_st))))))))
    have hcut_app : ∀ {β}, β ∈ insert α_rk α_rk → apply H_cut β = apply H_rk β := fun {β} hβ ↦
      apply_restrict (isFunction_of_isFunc hH_rk.func)
        ((dom_eq_of_isFunc hH_rk.func).symm ▸
          (ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hα_rk) (isOrdinal_aleph1In.isTransitive _ hα_rk ·))
        hβ
    have hadd_eq : ∀ (A s' y : ZFSet.{u}), s' ∈ finSeqs ZFSet.omega.{u} →
        y ∈ tuples W₀ c.X (zfNat n) →
        ((ZFSet.pair s' y ∈ R_set ∨ ∃ A' ∈ heredCardLtIn W₀ θ, A' ∈ fanAt U₀ s' ∧ ∀ j ∈ A',
            ∃ sn ∈ heredCardLtIn W₀ θ, sn = snoc s' j ∧ ZFSet.pair sn y ∈ A) ↔
        Add F₀ R_winR A s' y) := fun A s' y hs hy ↦ by
      refine or_congr (hR_iff s' hs y hy) ⟨?_, ?_⟩
      · rintro ⟨A', _, hA', hj⟩
        exact ⟨A', by rwa [hF0_fan], fun j hjm ↦ by
          obtain ⟨sn, _, hsn, hm⟩ := hj j hjm; rwa [← hsn]⟩
      · rintro ⟨A', hA', hj⟩
        have hA'H := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1
          (TransitiveModel.trans (F₀.mem s' (TransitiveModel.trans hfsW₀ hs)) hA')
          (hEl₀.1 hωN₀) (sub_omega (F₀.ultra s' hs) hA')
        exact ⟨A', hA'H, by rwa [← hF0_fan], fun j hjm ↦
          ⟨snoc s' j, hH₀ _ (hEl₀.1 hfsN₀)
            (snoc_mem_finSeqs hs (sub_omega (F₀.ultra s' hs) hA' hjm)), rfl, hj j hjm⟩⟩
    obtain ⟨g₀, hg₀m, hg₀f, hg₀i⟩ := isCountableIn_of_mem_aleph1In hα_rk
    have hg₀H : g₀ ∈ heredCardLtIn W₀ θ :=
      subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hg₀m
        (prod_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα_H₀ (hEl₀.1 hωN₀)) hg₀f.1
    obtain ⟨p', hp'N, H', hH'H, α', hα'H, hpe, hord', hfn', ⟨g', hg'H, hg'f, hg'i⟩,
        hdom', hsub', hrec', hcl'⟩ :=
      elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hΦ
        (l := [R_set, U₀, finSeqs ZFSet.omega.{u}, tuples W₀ c.X (zfNat n), ZFSet.omega.{u}])
        (fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl|rfl|rfl|rfl|rfl
          · exact hR_set_N₀
          · exact hU₀_N0
          · exact hfsN₀
          · exact hT₀_N₀
          · exact hωN₀) ⟨∅, h0N₀⟩
        ⟨ZFSet.pair H_cut α_rk, pair_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hHcut_H₀ hα_H₀,
          H_cut, hHcut_H₀, α_rk, hα_H₀, rfl, isOrdinal_aleph1In.mem hα_rk,
          ⟨fun z hz ↦ (isFunction_of_isFunc hH_rk.func).1 z (mem_restrict.mp hz).1,
           fun a b₁ b₂ h1 h2 ↦ (isFunction_of_isFunc hH_rk.func).2 a b₁ b₂
             (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
          ⟨g₀, hg₀H, hg₀f, hg₀i⟩,
          fun β _ ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            exact ⟨fun hβ ↦ let ⟨_, hy⟩ := mem_dom.mp hβ
                (ZFSet.mem_insert_iff.mp (pair_mem_restrict.mp hy).2).symm,
              fun hβ ↦ let hβi := ZFSet.mem_insert_iff.mpr hβ.symm
                let hβ1 := (ZFSet.mem_insert_iff.mp hβi).elim (· ▸ hα_rk)
                  (isOrdinal_aleph1In.isTransitive _ hα_rk ·)
                mem_dom.mpr ⟨apply H_rk β, pair_mem_restrict.mpr
                  ⟨pair_apply_mem (isFunction_of_isFunc hH_rk.func)
                    ((dom_eq_of_isFunc hH_rk.func).symm ▸ hβ1), hβi⟩⟩⟩,
          fun β _ hβ q hq ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ] at hβ hq ⊢
            let hβi := ZFSet.mem_insert_iff.mpr hβ.symm
            let hβ1 := (ZFSet.mem_insert_iff.mp hβi).elim (· ▸ hα_rk)
              (isOrdinal_aleph1In.isTransitive _ hα_rk ·)
            exact ZFSet.mem_prod.mp (hH_rk.sub hβ1 (hcut_app hβi ▸ hq)),
          fun β _ hβ s' hs y hy ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ] at hβ hs hy ⊢
            have hβi := ZFSet.mem_insert_iff.mpr hβ.symm
            have hβ1 := (ZFSet.mem_insert_iff.mp hβi).elim (· ▸ hα_rk)
              (isOrdinal_aleph1In.isTransitive _ hα_rk ·)
            rw [hcut_app hβi, hH_rk.iff β hβ1 s' hs y hy]
            exact exists_congr fun γ ↦ and_congr_right fun hγ ↦ by
              have hγi : γ ∈ insert α_rk α_rk := ZFSet.mem_insert_of_mem _
                ((ZFSet.mem_insert_iff.mp hβi).elim (· ▸ hγ)
                  ((isOrdinal_aleph1In.mem hα_rk).isTransitive _ · hγ))
              rw [hcut_app hγi]; exact (hadd_eq _ _ _ hs hy).symm,
          fun s' hs y hy hA ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ] at hs hy hA ⊢
            rw [hcut_app (ZFSet.mem_insert _ _)] at hA ⊢
            exact hstab y hy s' hs ((hadd_eq _ _ _ hs hy).mp hA)⟩
    have hdom_eq' : dom H' = insert α' α' := ZFSet.ext fun β ↦ by
      by_cases hβ : β ∈ heredCardLtIn W₀ θ
      · have hd' := hdom' β hβ
        dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ] at hd'
        rw [hd', ZFSet.mem_insert_iff, or_comm]
      · exact ⟨fun h ↦ (hβ (hH₀ _ (dom_mem_heredCardLtIn_h hθW₀ hθRegW₀.1 hH'H) h)).elim,
          fun h ↦ (hβ (hH₀ _ (insert_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα'H hα'H) h)).elim⟩
    exact ⟨p', hp'N, H', α', hpe, hord', hfn', hdom_eq',
      fun β hβ q hq ↦ by
        obtain ⟨s', hs, y, hy, e⟩ :=
          hsub' β (hH₀ _ (insert_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα'H hα'H) hβ)
            (ZFSet.mem_insert_iff.mp hβ).symm q hq
        exact e ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩,
      fun β hβ s' hs y hy ↦ (hrec' β
          (hH₀ _ (insert_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ hα'H hα'H) hβ)
          (ZFSet.mem_insert_iff.mp hβ).symm s' hs y hy).trans
        (exists_congr fun _ ↦ and_congr_right fun _ ↦ hadd_eq _ _ _ hs hy),
      fun s' hs y hy hA ↦ hcl' s' hs y hy ((hadd_eq _ _ _ hs hy).mpr hA),
      ⟨g', hHW₀ _ hg'H, hg'f, hg'i⟩⟩
  obtain ⟨p', hp'N₀, H', α', hp'_eq, hα'_ord, hH'_fn, hH'_dom, hH'_sub, hH'_iff, hH'_cl, hα'_cnt⟩ :=
    hΦ_ex
  have hH'_N₀ : H' ∈ N₀ := by
    have hfm : HThetaFormula W₀ θ fun ρ ↦ ∃ a ∈ heredCardLtIn W₀ θ, ρ 1 = ZFSet.pair (ρ 0) a :=
      HThetaFormula.ex (HThetaFormula.eq (HThetaTerm.var 2)
        (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
    have hpH := hp'_eq ▸ hEl₀.1 hp'N₀
    obtain ⟨H'', hH''N, _, _, he⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
      (l := [p']) (fun z hz ↦ by rcases List.mem_singleton.mp hz with rfl; exact hp'N₀) ⟨∅, h0N₀⟩
      ⟨H', hH₀ _ (hH₀ _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        α', hH₀ _ (hH₀ _ hpH (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hp'_eq⟩
    exact (ZFSet.pair_inj.mp (he.symm.trans hp'_eq)).1 ▸ hH''N
  have hα'_N₀ : α' ∈ N₀ := by
    have hfm : HThetaFormula W₀ θ fun ρ ↦ ∃ a ∈ heredCardLtIn W₀ θ, ρ 1 = ZFSet.pair a (ρ 0) :=
      HThetaFormula.ex (HThetaFormula.eq (HThetaTerm.var 2)
        (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)))
    have hpH := hp'_eq ▸ hEl₀.1 hp'N₀
    obtain ⟨α'', hα''N, _, _, he⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
      (l := [p']) (fun z hz ↦ by rcases List.mem_singleton.mp hz with rfl; exact hp'N₀) ⟨∅, h0N₀⟩
      ⟨α', hH₀ _ (hH₀ _ hpH (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
        H', hH₀ _ (hH₀ _ hpH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hp'_eq⟩
    exact (ZFSet.pair_inj.mp (he.symm.trans hp'_eq)).2 ▸ hα''N
  have hH'_m := hHW₀ _ (hEl₀.1 hH'_N₀); have hα'_m := hHW₀ _ (hEl₀.1 hα'_N₀)
  -- Slices and soundness on `H'`.
  have hSl' : ∀ β ∈ insert α' α',
      Slices W₀ c.X (zfNat n) (finSeqs ZFSet.omega.{u}) (apply H' β) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ s' hs
      have hβm := TransitiveModel.trans (insert_mem hα'_m hα'_m) hβ
      have hβc : IsCountableIn W₀ β := hasInjectionIn_trans hβm hα'_m omega_mem
        (hasInjectionIn_of_subset hβm fun z hz ↦
          (ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hz) (hα'_ord.isTransitive _ · hz)) hα'_cnt
      have hhd : Definable2 W₀ fun γ y ↦ Add F₀ R_winR (apply H' γ) s' y := by
        have _ := hH'_m; have _ : s' ∈ W₀ := TransitiveModel.trans hfsW₀ hs
        zfdef [CaptureRank.def_add F₀ hRW_def, def_app, app_mem]
      exact (Test.ex hXW₀ hnW₀ hβm hβc hhd fun γ hγ ↦
        let hγi : γ ∈ insert α' α' := ZFSet.mem_insert_of_mem _
          ((ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hγ) (hα'_ord.isTransitive _ · hγ))
        hadd_sl _ (apply_mem hH'_m (TransitiveModel.trans (insert_mem hα'_m hα'_m) hγi))
          (ih γ hγ hγi) s' hs).of_iff fun _ hy ↦ (hH'_iff β hβ s' hs _ hy).symm
  let E_win (T y' : ZFSet.{u}) : Prop :=
    y' ∈ tuples W₀ c.X (zfNat n) ∧ ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
      evalCodeOn W₀ n (codeOf (ZFSet.pair b (restrict u δ))) y' ∧
      (δ ∈ dom u → ∀ t ∈ T, t ∈ finSeqs ZFSet.omega.{u} ∧ InTaR u t y')
  have hE_def : Definable2 W₀ E_win := by
    have h : Definable2 W₀ fun T y' ↦ y' ∈ tuples W₀ c.X (zfNat n) ∧
        ∃ a ∈ 𝒜, ∃ b ∈ W₀, ∃ u ∈ W₀, a = ZFSet.pair b u ∧
        (∃ C ∈ W₀, C = codeOf (ZFSet.pair b (restrict u δ)) ∧
          IsPointwiseEvalRk W₀ C (zfNat n) y' (zfNat 1)) ∧
        (δ ∈ dom u → ∀ t ∈ T, t ∈ finSeqs ZFSet.omega.{u} ∧ InTaR u t y') := by
      have _ := hT₀_m; have _ := h𝒜M₀; have _ := hδM₀; have _ := hfsW₀
      zfdef [hcodeOf_d, hpw_d, hInTaR_def]
    exact h.of_iff fun _ _ ↦ and_congr_right fun hy ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      ⟨fun ⟨b, _, u, _, he, ⟨_, _, hC, hcp⟩, hi⟩ ↦ ⟨b, u, he,
          (def_code_eval (hcode_ev _ (hqa_B ha he)).choose_spec.2 hXW₀ hXsubW₀ _ hy).mpr (hC ▸ hcp),
          hi⟩,
       fun ⟨b, u, he, hev, hi⟩ ↦ by
        obtain ⟨hb, hu⟩ := pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)
        exact ⟨b, hb, u, hu, he, ⟨codeOf _,
          hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ (hqa_B ha he)), rfl,
          (def_code_eval (hcode_ev _ (hqa_B ha he)).choose_spec.2 hXW₀ hXsubW₀ _ hy).mp hev⟩,
          hi⟩⟩
  have hsound' : ∀ β ∈ insert α' α', ∀ s' ∈ finSeqs ZFSet.omega.{u},
      ∀ y ∈ tuples W₀ c.X (zfNat n), ZFSet.pair s' y ∈ apply H' β → Value F₀ E_win s' y := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ s' hs y hy hm
      obtain ⟨γ, hγ, hadd⟩ := (hH'_iff β hβ s' hs y hy).mp hm
      rcases hadd with ⟨a, ha, b, u, he, hcp, himp⟩ | ⟨A, hA, hj⟩
      · have hev_qa := (def_code_eval (hcode_ev _ (hqa_B ha he)).choose_spec.2
          hXW₀ hXsubW₀ y hy).mpr hcp
        by_cases hδu : δ ∈ dom u
        · obtain ⟨hsa_s', hsin, hpa⟩ := himp hδu
          let Ta := ZFSet.sep (fun t ↦ InTaR u t y) (finSeqs ZFSet.omega.{u})
          have hTa_m : Ta ∈ W₀ := sep_mem_of_definable (by
            have _ : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
            have _ : y ∈ W₀ := TransitiveModel.trans (M := W₀) hT₀_m hy
            zfdef [hInTaR_def]) hfsW₀
          have hTa_stem : F₀.Stem Ta (apply m (Capture.Trace.unpack (apply u δ)).1) :=
            ⟨ZFSet.mem_sep.mpr ⟨hstem_fs ha he hδu, hpa.1⟩,
              fun v hv ↦ (hpa.2.1 v (ZFSet.mem_sep.mp hv).1 (ZFSet.mem_sep.mp hv).2).symm,
              fun v hv hsv ↦ by
                have hlab : CreatureQSet.lab Ta v =
                    ZFSet.sep (fun j ↦ InTaR u (snoc v j) y) ZFSet.omega.{u} := ZFSet.ext fun j ↦ by
                  simp only [CreatureQSet.lab, Ta, ZFSet.mem_sep]
                  exact ⟨fun ⟨hj, _, h⟩ ↦ ⟨hj, h⟩,
                    fun ⟨hj, h⟩ ↦ ⟨hj, snoc_mem_finSeqs (ZFSet.mem_sep.mp hv).1 hj, h⟩⟩
                rw [hlab]; obtain ⟨A_l, hAl, hAl_j⟩ := hpa.2.2.2 v (ZFSet.mem_sep.mp hv).1
                  (ZFSet.mem_sep.mp hv).2 hsv
                exact CaptureFan.upward (F₀.ultra v (ZFSet.mem_sep.mp hv).1) hAl
                  (sep_mem_of_definable (by
                    have _ : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
                    have _ : v ∈ W₀ := TransitiveModel.trans (M := W₀) hfsW₀ (ZFSet.mem_sep.mp hv).1
                    have _ : y ∈ W₀ := TransitiveModel.trans (M := W₀) hT₀_m hy
                    zfdef [hInTaR_def, CreatureQSet.definable_snoc,
                      CreatureQSet.snoc_mem_model]) omega_mem)
                  ZFSet.sep_subset fun j hj ↦
                    ZFSet.mem_sep.mpr ⟨sub_omega (F₀.ultra v (ZFSet.mem_sep.mp hv).1) hAl hj,
                      hAl_j j hj⟩⟩
          have hTaP : Ta ∈ F₀.poset.P := F₀.mem_poset.mpr
            ⟨⟨hTa_m, ZFSet.sep_subset, fun t ht k hk ↦
                ZFSet.mem_sep.mpr ⟨res_fs (ZFSet.mem_sep.mp ht).1 hk,
                  hpa.2.2.1 t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2 k hk⟩,
              _, hTa_stem.laver ZFSet.sep_subset⟩, _, hTa_stem⟩
          obtain ⟨hle, hst_c⟩ := hTa_stem.cone hTaP (ZFSet.mem_sep.mpr ⟨hs, hsin⟩) hsa_s'
          exact ⟨laverSubtree Ta s', hle.mem_left, F₀.poset.le_one _ hle.mem_left, hst_c,
            fun T' hT'P hT'le ↦ ⟨T', hT'P, F₀.poset.le_refl T' hT'P, hy, a, ha, b, u, he, hev_qa,
              fun _ _ h ↦ ZFSet.mem_sep.mp
                (laverSubtree_subset Ta s' ((F₀.le_iff.mp hT'le).2.2 h))⟩⟩
        · obtain ⟨hle, hst_c⟩ := F₀.stem_full.cone F₀.poset.one_mem_P hs (ZFSet.empty_subset s')
          exact ⟨laverSubtree F₀.poset.one s', hle.mem_left, F₀.poset.le_one _ hle.mem_left, hst_c,
            fun T' hT'P hT'le ↦ ⟨T', hT'P, F₀.poset.le_refl T' hT'P, hy, a, ha, b, u, he, hev_qa,
              fun h ↦ (hδu h).elim⟩⟩
      · have hγi : γ ∈ insert α' α' := ZFSet.mem_insert_of_mem _
          ((ZFSet.mem_insert_iff.mp hβ).elim (· ▸ hγ) (hα'_ord.isTransitive _ · hγ))
        exact CaptureFan.System.join F₀.poset.one_mem_P hs hE_def
          (TransitiveModel.trans hT₀_m hy) hA fun k hk ↦
            ih γ hγ hγi (snoc s' k) (snoc_mem_finSeqs hs (sub_omega (F₀.ultra s' hs) hA hk)) y hy
              (hj k hk)
  -- Build Cantor reading code maps `C_Ta`, `C_H` in `W₀`.
  have hcb_m : codeBase (zfNat n) ∈ W₀ := hcbM₀
  have hmk_code : ∀ {I : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop},
      I ∈ W₀ → Definable2 W₀ P → (∀ i ∈ I, Test W₀ c.X (zfNat n) (P i)) →
      ∃ F ∈ W₀, ZFSet.IsFunc I (powersetIn W₀ (codeBase (zfNat n))) F ∧ ∀ i ∈ I, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F i) A ∧
        A ∩ tuples W₀ c.X (zfNat n) = ZFSet.sep (P i) (tuples W₀ c.X (zfNat n)) :=
    fun {I P} hI hPd hPt ↦ by
      have hrel : Definable2 W₀ fun i C ↦ C ∈ powersetIn W₀ (codeBase (zfNat n)) ∧
          IsWFCode W₀ C (zfNat n) ∧
          ∀ y ∈ tuples W₀ c.X (zfNat n), IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1) ↔ P i y := by
        have _ := powersetIn_mem hcb_m; have _ := hT₀_m
        have hwf_d : Definable1 W₀ fun C ↦ IsWFCode W₀ C (zfNat n) := by
          unfold IsWFCode
          have _ : zfNat.{u} 0 ∈ W₀ := empty_mem W₀
          have _ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have _ : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have _ := hnW₀
          have hsn_m : ∀ s m, s ∈ W₀ → m ∈ W₀ → snocSeq s m ∈ W₀ := fun s m hs hm ↦ by
            unfold snocSeq; exact insert_mem (pair_mem (dom_mem hs) hm) hs
          zfdef [CaptureBorelStep.def_snocSeq, hsn_m, definable1_isOrdinal, definable3_isFunc]
        zfdef [hpw_d, hPd, hwf_d]
      have htot : ∀ i ∈ I, ∃ C ∈ powersetIn W₀ (codeBase (zfNat n)),
          C ∈ powersetIn W₀ (codeBase (zfNat n)) ∧ IsWFCode W₀ C (zfNat n) ∧
          ∀ y ∈ tuples W₀ c.X (zfNat n), IsPointwiseEvalRk W₀ C (zfNat n) y (zfNat 1) ↔ P i y :=
        fun i hi ↦ by
          obtain ⟨C, hCm, A, hAm, hEv, hAe⟩ := exists_code_of_test hXW₀ hXsubW₀ hn (hPt i hi)
          have hCpow : C ∈ powersetIn W₀ (codeBase (zfNat n)) :=
            (mem_powersetIn hcb_m).mpr ⟨hCm, hEv.1⟩
          refine ⟨C, hCpow, hCpow, (isWFCode_iff_exists_hasEval hCm).mpr ⟨A, hAm, hEv⟩,
            fun y hy ↦ by
            rw [← def_code_eval hEv hXW₀ hXsubW₀ y hy, evalCodeOn_iff_of_hasEval hEv]
            have : y ∈ A ∩ tuples W₀ c.X (zfNat n) ↔
                y ∈ ZFSet.sep (P i) (tuples W₀ c.X (zfNat n)) :=
              by rw [hAe]
            simp only [ZFSet.mem_inter, ZFSet.mem_sep] at this; tauto⟩
      obtain ⟨F, hFm, hFf, hFe⟩ := exists_selector_of_definable hI (powersetIn_mem hcb_m) hrel htot
      refine ⟨F, hFm, hFf, fun i hi ↦ ?_⟩
      obtain ⟨hCpow, hwf, hiff⟩ := hFe i hi
      obtain ⟨A', hA'm, hEv'⟩ :=
        (isWFCode_iff_exists_hasEval ((mem_powersetIn hcb_m).mp hCpow).1).mp hwf
      exact ⟨A', hA'm, hEv', ZFSet.ext fun y ↦ by
        simp only [ZFSet.mem_inter, ZFSet.mem_sep]
        exact ⟨fun ⟨hA, hy⟩ ↦ ⟨hy, (hiff y hy).mp
            ((def_code_eval hEv' hXW₀ hXsubW₀ y hy).mp ((evalCodeOn_iff_of_hasEval hEv').mpr hA))⟩,
          fun ⟨hy, hP⟩ ↦ ⟨(evalCodeOn_iff_of_hasEval hEv').mp
            ((def_code_eval hEv' hXW₀ hXsubW₀ y hy).mpr ((hiff y hy).mpr hP)), hy⟩⟩⟩
  have hunpack2_d : Definable2 W₀ fun j e ↦ j = (Capture.Trace.unpack e).2 := def_unpack2_fa
  have hunpack2_mem : ∀ x ∈ W₀, (Capture.Trace.unpack x).2 ∈ W₀ := fun x hx ↦ by
    rcases Capture.Trace.unpack_cases x with he | hd
    · exact (pair_mem_coords_fa (by rw [← he]; exact hx)).2
    · rw [hd]; exact empty_mem W₀
  let P_Ta (p y : ZFSet.{u}) : Prop :=
    let u := (Capture.Trace.unpack (Capture.Trace.unpack p).1).2
    δ ∈ dom u ∧ InTaR u (Capture.Trace.unpack p).2 y
  have hP_Ta_d : Definable2 W₀ P_Ta := by
    have _ := hδM₀
    have hd : Definable2 W₀ fun p y ↦ ∃ a ∈ W₀, a = (Capture.Trace.unpack p).1 ∧
        ∃ u ∈ W₀, u = (Capture.Trace.unpack a).2 ∧
        ∃ t ∈ W₀, t = (Capture.Trace.unpack p).2 ∧ δ ∈ dom u ∧ InTaR u t y := by
      zfdef [hInTaR_def, hunpack_d, hunpack2_d]
    refine hd.of_iff fun ρ hρ ↦ ⟨fun ⟨a, _, ha, u, _, hu, t, _, ht, hrest⟩ ↦ by
        rw [ht, hu, ha] at hrest; exact hrest,
      fun hrest ↦ ⟨_, hunpack_mem _ (hρ 0), rfl,
        _, hunpack2_mem _ (hunpack_mem _ (hρ 0)), rfl,
        _, hunpack2_mem _ (hρ 0), rfl, hrest⟩⟩
  obtain ⟨C_Ta, hCTa_m, hCTa_f, hCTa⟩ := hmk_code (I := ZFSet.prod 𝒜 (finSeqs ZFSet.omega.{u}))
    (prod_mem h𝒜M₀ hfsW₀) hP_Ta_d fun p hp ↦ by
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, _, u, _, he⟩ := ZFSet.mem_prod.mp (h𝒜max.1.1 ha)
      by_cases hδu : δ ∈ dom u
      · exact (hInTa_test a ha b u he hδu t ht).of_iff fun _ _ ↦ by
          dsimp only [P_Ta]; simp only [he, Capture.Trace.unpack_pair]
          exact ⟨fun h ↦ ⟨hδu, h⟩, And.right⟩
      · exact (Test.const hXW₀ hnW₀ False).of_iff fun _ _ ↦ by
          dsimp only [P_Ta]; simp only [he, Capture.Trace.unpack_pair]
          exact ⟨False.elim, fun ⟨h, _⟩ ↦ hδu h⟩
  obtain ⟨C_H, hCH_m, hCH_f, hCH⟩ := hmk_code (I := finSeqs ZFSet.omega.{u})
    (P := fun s' y ↦ ZFSet.pair s' y ∈ apply H' α') hfsW₀
    (by have _ := hH'_m; have _ := hα'_m; zfdef [def_app, app_mem])
    fun s' hs ↦ hSl' α' (ZFSet.mem_insert _ _) s' hs
  -- Helper: `evalCodeOn W₁ n C₁ z_n → evalCodeOn W₁ n C₂ z_n` via `code_imp_of_nonpos`.
  have hcode_sub : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₙ G₁)
      (_ : (S.emb 0 n).preimage G₁ = G₀) {C₁ C₂ A₁ A₂ : ZFSet.{u}},
      C₁ ∈ W₀ → C₂ ∈ W₀ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C₁ A₁ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) C₂ A₂ →
      (∀ y ∈ tuples W₀ c.X (zfNat n), y ∈ A₁ → y ∈ A₂) →
      evalCodeOn (s.middle.extend Pₙ hG₁).carrier n C₁ (val (roFilter Pₙ G₁) (iterZName S n)) →
      evalCodeOn (s.middle.extend Pₙ hG₁).carrier n C₂ (val (roFilter Pₙ G₁) (iterZName S n)) :=
    fun hG₁ hp _ _ _ _ h1 h2 he1 he2 hsub h ↦
      code_imp_of_nonpos hnonpos_g hG₀ hG₁ hp h1 h2 he1 he2 hsub h
  have hCTa_mem : ∀ {a t}, a ∈ 𝒜 → t ∈ finSeqs ZFSet.omega.{u} →
      apply C_Ta (ZFSet.pair a t) ∈ W₀ := fun ha ht ↦
    apply_mem hCTa_m (pair_mem (TransitiveModel.trans h𝒜M₀ ha) (TransitiveModel.trans hfsW₀ ht))
  have hCH_mem : ∀ {s'}, s' ∈ finSeqs ZFSet.omega.{u} → apply C_H s' ∈ W₀ := fun hs ↦
    apply_mem hCH_m (TransitiveModel.trans hfsW₀ hs)
  have hTa_ev_iff : ∀ {a b u t y} (ha : a ∈ 𝒜) (_ : a = ZFSet.pair b u) (_ : δ ∈ dom u)
      (ht : t ∈ finSeqs ZFSet.omega.{u}) (_ : y ∈ tuples W₀ c.X (zfNat n)),
      (y ∈ (hCTa (ZFSet.pair a t) (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)).choose ↔ InTaR u t y) :=
    fun {a b u t y} ha he hδu ht hy ↦ by
      have hspec := (hCTa (ZFSet.pair a t) (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)).choose_spec.2.2
      have h1 : y ∈ (hCTa (ZFSet.pair a t) (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)).choose ∩
          tuples W₀ c.X (zfNat n) ↔
          y ∈ ZFSet.sep (P_Ta (ZFSet.pair a t)) (tuples W₀ c.X (zfNat n)) :=
        Iff.of_eq (congrArg (y ∈ ·) hspec)
      have hP_eq : P_Ta (ZFSet.pair a t) y ↔ δ ∈ dom u ∧ InTaR u t y := by
        dsimp only [P_Ta]; rw [he, Capture.Trace.unpack_pair, Capture.Trace.unpack_pair]
      exact ⟨fun h ↦ (hP_eq.mp (ZFSet.mem_sep.mp (h1.mp (ZFSet.mem_inter.mpr ⟨h, hy⟩))).2).2,
        fun h ↦ (ZFSet.mem_inter.mp (h1.mpr (ZFSet.mem_sep.mpr ⟨hy, hP_eq.mpr ⟨hδu, h⟩⟩))).1⟩
  have hH_ev_iff : ∀ {s' y} (hs : s' ∈ finSeqs ZFSet.omega.{u}) (_ : y ∈ tuples W₀ c.X (zfNat n)),
      (y ∈ (hCH s' hs).choose ↔ ZFSet.pair s' y ∈ apply H' α') := fun {s' y} hs hy ↦ by
    have hspec := (hCH s' hs).choose_spec.2.2
    have h1 : y ∈ (hCH s' hs).choose ∩ tuples W₀ c.X (zfNat n) ↔
        y ∈ ZFSet.sep (fun y ↦ ZFSet.pair s' y ∈ apply H' α') (tuples W₀ c.X (zfNat n)) :=
      Iff.of_eq (congrArg (y ∈ ·) hspec)
    simp only [ZFSet.mem_inter, ZFSet.mem_sep] at h1
    exact ⟨fun h ↦ (h1.mp ⟨h, hy⟩).2, fun h ↦ (h1.mpr ⟨hy, h⟩).1⟩
  -- Helpers for lifting `W₀ ⊆ W₁` and `z_n ∈ tuples W₁ (cantorRealsIn W₁) n`.
  have hsub01 : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₙ G₁),
      (S.emb 0 n).preimage G₁ = G₀ → W₀ ⊆ (s.middle.extend Pₙ hG₁).carrier :=
    fun {G₁} hG₁ hpre ↦ by
      have aux : ∀ {k : ℕ} (_ : 0 + n = k) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters k).poset G)
          {G' : Set ZFSet.{u}} (hG' : IsGeneric (S.iters 0).poset G')
          (_ : (S.emb 0 n).preimage G = G'),
          (s.middle.extend (S.iters 0).poset hG').carrier ⊆
            (s.middle.extend (S.iters k).poset hG).carrier := by
        rintro _ rfl G hG G' _ hpe; subst hpe; intro v ⟨τ, hτM, hτn, hv⟩; subst hv
        exact ⟨(S.emb 0 n).mapName τ, (S.emb 0 n).mapName_mem hτM,
          (S.emb 0 n).isName_mapName hτn, (S.emb 0 n).val_mapName hτn⟩
      exact aux h0n hG₁ hG₀ hpre
  have hzn_mem : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₙ G₁),
      val (roFilter Pₙ G₁) (iterZName S n) ∈
        tuples (s.middle.extend Pₙ hG₁).carrier
          (cantorRealsIn (s.middle.extend Pₙ hG₁).carrier) (zfNat n) := fun hG₁ ↦ by
    have hGr := Tools.ro_generic_of hG₁
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] {z : ZFSet.{u}},
        V₁ = V₂ → z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
          z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) := by rintro _ _ _ _ _ rfl; exact id
    exact aux hGr.2 (iterZName_mem_tuples S n hGr.1)
  have htr0 : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₙ G₁)
      (_ : (S.emb 0 n).preimage G₁ = G₀),
      LargeTransfer W₀ (s.middle.extend Pₙ hG₁).carrier F₀
        (castSys (genericExtension_normFilter_eq hG₁)
          ((L n).fan.system (normFilter_generic hG₁))) c.X
        (val (roFilter Pₙ G₁) (iterZName S n)) n := fun {G₁} hG₁ hpre ↦ by
    have hG₁r := ro_generic_of hG₁
    have hproj : projImage (roPoset P₀) (roProjGraph (S.emb 0 n)) (roFilter Pₙ G₁) =
        roFilter P₀ G₀ := by rw [← hpre]; exact projImage_roFilter_eq S n hG₁
    have hraw := htr 0 n hn (roFilter P₀ G₀) hG₀r
      (roFilter (S.iters (0 + n)).poset G₁)
      (ro_generic_of (by simpa [h0n] using hG₁)).1
      (by simpa [h0n] using hproj)
    have hdrop : dropFirst 0 n (val (roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))) =
        val (roFilter Pₙ G₁) (iterZName S n) := by
      simpa [h0n] using dropFirst_zero_eq_fls cantorRealsIn_mem (hzn_mem hG₁)
    have hF1_fan : ∀ t, (castSys (genericExtension_normFilter_eq hG₁)
        ((L n).fan.system (normFilter_generic hG₁))).fan t =
        fanAt (val (roFilter Pₙ G₁) (U_ro n)) t := fun t ↦ by
      rw [castSys_fan, show ((L n).fan.system (normFilter_generic hG₁)).fan t =
        fanAt (val (normFilter Pₙ G₁) (U n)) t from rfl, hU_eq n G₁ hG₁]
    have hcast_lt : ∀ {V₀ V₀' V₁ V₁' : Set ZFSet.{u}}
        [TransitiveModel V₀] [TransitiveModel V₀'] [TransitiveModel V₁] [TransitiveModel V₁']
        {y y' : ZFSet.{u}} {U₀' U₁' : ZFSet.{u}}
        (h0 : V₀ = V₀') (h1 : V₁ = V₁') (hy : y = y')
        (f₀ : CaptureFan.System V₀) (f₀' : CaptureFan.System V₀')
        (f₁ : CaptureFan.System V₁) (f₁' : CaptureFan.System V₁'),
        (∀ t, f₀.fan t = fanAt U₀' t) → (∀ t, f₀'.fan t = fanAt U₀' t) →
        (∀ t, f₁.fan t = fanAt U₁' t) → (∀ t, f₁'.fan t = fanAt U₁' t) →
        LargeTransfer V₀ V₁ f₀ f₁ c.X y n → LargeTransfer V₀' V₁' f₀' f₁' c.X y' n := by
      rintro V₀ _ V₁ _ _ _ _ _ y _ U₀' U₁' rfl rfl rfl f₀ f₀' f₁ f₁' h0 h0' h1 h1' hl
      have e0 : f₀ = f₀' := by
        have hf : f₀.fan = f₀'.fan := funext fun t ↦ (h0 t).trans (h0' t).symm
        cases f₀; cases f₀'; simp only [CaptureFan.System.mk.injEq]; exact hf
      have e1 : f₁ = f₁' := by
        have hf : f₁.fan = f₁'.fan := funext fun t ↦ (h1 t).trans (h1' t).symm
        cases f₁; cases f₁'; simp only [CaptureFan.System.mk.injEq]; exact hf
      rwa [← e0, ← e1]
    have hU0_eq := hU_eq 0 G₀ hG₀
    have hU_0n : val (roFilter (S.iters (0 + n)).poset G₁) (U_ro (0 + n)) =
        val (roFilter Pₙ G₁) (U_ro n) := by
      have aux : ∀ {k₁ k₂ : ℕ} (_ : k₁ = k₂) {G : Set ZFSet.{u}},
          val (roFilter (S.iters k₁).poset G) (U_ro k₁) =
            val (roFilter (S.iters k₂).poset G) (U_ro k₂) := by
        intro k₁ k₂ hk; subst hk; intro G; rfl
      exact aux h0n
    exact hcast_lt hW₀_eq_ro (by simpa [h0n] using hG₁r.2) hdrop _ F₀ _ _
      (fun t ↦ by change fanAt _ t = fanAt _ t; rw [hU0_eq.symm]) hF0_fan
      (fun t ↦ by change fanAt _ t = fanAt _ t; rw [hU_0n]) hF1_fan hraw
  have hcode_lift_Ta : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₙ G₁)
      (_ : (S.emb 0 n).preimage G₁ = G₀) {a b u t}, a ∈ 𝒜 → a = ZFSet.pair b u →
      δ ∈ dom u → t ∈ finSeqs ZFSet.omega.{u} →
      t ∈ val (normFilter Pₙ G₁) (apply (X n) (apply u δ)) →
      evalCodeOn (s.middle.extend Pₙ hG₁).carrier n (apply C_Ta (ZFSet.pair a t))
        (val (roFilter Pₙ G₁) (iterZName S n)) :=
    fun {G₁} hG₁ hp {a b u t} ha he hδu ht ht1 ↦ by
      obtain ⟨q, hq, hm, heq⟩ := ((hTa_W1 ha he hδu G₁ hG₁ hp).2.2 t ht).mp ht1
      obtain ⟨Aq, _, hEq⟩ := hcode_ev q hq
      have hEt := (hCTa (ZFSet.pair a t) (ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩)).choose_spec.2.1
      exact hcode_sub hG₁ hp
        (hcode_mem_W₀ q (TransitiveModel.trans hBM₀ hq)) (hCTa_mem ha ht) hEq hEt
        (fun y hy hq' ↦ (hTa_ev_iff ha he hδu ht hy).mpr
          ⟨q, hq, hm, (def_code_eval hEq hXW₀ hXsubW₀ y hy).mp
            ((evalCodeOn_iff_of_hasEval hEq).mpr hq')⟩) heq
  -- Helper: non-positivity of `evalCodeOn (codeOf q) ∧ C_bad` in `W₀`.
  have hnp_q_t : ∀ {a b u t q C_bad A_bad}, a ∈ 𝒜 → a = ZFSet.pair b u → δ ∈ dom u →
      t ∈ finSeqs ZFSet.omega.{u} → q ∈ B →
      ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) →
      C_bad ∈ W₀ → HasEval W₀ (cantorRealsIn W₀) (zfNat n) C_bad A_bad →
      (∀ G₁, ∀ hG₁ : IsGeneric Pₙ G₁, (S.emb 0 n).preimage G₁ = G₀ →
        t ∈ val (normFilter Pₙ G₁) (apply (X n) (apply u δ)) →
        ¬ evalCodeOn (s.middle.extend Pₙ hG₁).carrier n C_bad
            (val (roFilter Pₙ G₁) (iterZName S n))) →
      ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ evalCodeOn W₀ n (codeOf q) y ∧ y ∈ A_bad)
          (tuples W₀ c.X (zfNat n))) :=
    fun {a b u t q C_bad A_bad} ha he hδu ht hq hm hCb hEb hno ↦ by
      obtain ⟨Aq, _, hEq⟩ := hcode_ev q hq
      have hCq := hcode_mem_W₀ q (TransitiveModel.trans hBM₀ hq)
      have hI_m := pairInterCode_mem_cs n hCq hCb
      have heI := hasEval_pairInterCode cantorRealsIn_mem hCq hCb hEq hEb
      have hnp := lift_nonpos_W0_ff R hG₀ hI_m (by simpa [h0n] using heI) fun G₁ hG₁ hp hev ↦ by
        have hG₁n : IsGeneric Pₙ G₁ := by simpa [h0n] using hG₁
        have hp' : (S.emb 0 n).preimage G₁ = G₀ := by simpa [h0n] using hp
        obtain ⟨h1, h2⟩ := (evalCodeOn_pairInterCode_lift (hsub01 hG₁n hp') hCq hCb hEq hEb).mp
          (by simpa [h0n] using hev)
        exact hno G₁ hG₁n hp' (((hTa_W1 ha he hδu G₁ hG₁n hp').2.2 t ht).mpr ⟨q, hq, hm, h1⟩) h2
      have hEq_s : ZFSet.sep (fun y ↦ evalCodeOn W₀ n (codeOf q) y ∧ y ∈ A_bad)
          (tuples W₀ c.X (zfNat n)) =
          (Aq ∩ A_bad) ∩ tuples W₀ c.X (zfNat n) := by
        ext y; simp only [ZFSet.mem_sep, ZFSet.mem_inter, evalCodeOn_iff_of_hasEval hEq]; tauto
      rw [hEq_s]; exact hnp
  -- Prove `T₀ \ PaR u` is non-positive in `W₀` for every `a = (b, u) ∈ 𝒜` with `δ ∈ dom u`.
  have hPa_nonpos : ∀ a ∈ 𝒜, ∀ b u, a = ZFSet.pair b u → δ ∈ dom u →
      ¬ Positive W₀ c.X (zfNat n) (ZFSet.sep (fun y ↦ ¬ PaR u y) (tuples W₀ c.X (zfNat n))) := by
    intro a ha b u he hδu hpos
    let sa := apply m (Capture.Trace.unpack (apply u δ)).1
    have hsa : sa ∈ finSeqs ZFSet.omega.{u} := hstem_fs ha he hδu
    have hnp_1 : ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ ¬ InTaR u sa y) (tuples W₀ c.X (zfNat n))) := by
      obtain ⟨Asa, _, hEsa, hAsa_eq⟩ := hCTa (ZFSet.pair a sa) (ZFSet.pair_mem_prod.mpr ⟨ha, hsa⟩)
      have hnp := lift_nonpos_W0_ff R hG₀ (negCode_mem (hCTa_mem ha hsa))
        (hasEval_negCode cantorRealsIn_mem hEsa) fun G₁ hG₁ hp hev ↦ by
          have hG₁n : IsGeneric Pₙ G₁ := by simpa [h0n] using hG₁
          have hp' : (S.emb 0 n).preimage G₁ = G₀ := by simpa [h0n] using hp
          obtain ⟨_, hst1, _⟩ := hTa_W1 ha he hδu G₁ hG₁n hp'
          exact (evalCodeOn_negCode_lift (hsub01 hG₁n hp') (hCTa_mem ha hsa) hEsa
            (hzn_mem hG₁n)).mp (by simpa [h0n] using hev)
            (hcode_lift_Ta hG₁n hp' ha he hδu hsa hst1.1)
      have hEq_s : ZFSet.sep (fun y ↦ ¬ InTaR u sa y) (tuples W₀ c.X (zfNat n)) =
          (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ Asa) ∩ tuples W₀ c.X (zfNat n) := by
        ext y
        have h' : y ∈ Asa ∩ tuples W₀ c.X (zfNat n) ↔
            y ∈ ZFSet.sep (P_Ta (ZFSet.pair a sa)) (tuples W₀ c.X (zfNat n)) := by rw [hAsa_eq]
        simp only [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sdiff, P_Ta, he,
          Capture.Trace.unpack_pair, hδu, true_and] at h' ⊢
        exact ⟨fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
            fun hA ↦ hnn (h'.mp ⟨hA, hy⟩).2⟩, hy⟩,
          fun ⟨⟨_, hna⟩, hy⟩ ↦ ⟨hy, fun hI ↦ hna (h'.mpr ⟨hy, hI⟩).1⟩⟩
      rw [hEq_s]; exact hnp
    have hnp_2 : ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
          InTaR u t y ∧ ¬ (sa ⊆ t ∨ t ⊆ sa)) (tuples W₀ c.X (zfNat n))) := by
      refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hfsW₀ isCountableIn_finSeqs_omega
        (by have huM : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
            have _ : sa ∈ W₀ := TransitiveModel.trans hfsW₀ hsa
            have h1 : Definable2 W₀ fun t y ↦ InTaR u t y :=
              hInTaR_def.app (DefTerm.const huM) (DefTerm.var 0) (DefTerm.var 1)
            have h2 : Definable2 W₀ fun t _ ↦ ¬ (sa ⊆ t ∨ t ⊆ sa) := by zfdef
            exact h1.and h2) fun t ht ↦ ?_
      by_cases hcmp : sa ⊆ t ∨ t ⊆ sa
      · exact fun h ↦ by
          obtain ⟨y, _, _, _, hm⟩ := h ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
          exact (ZFSet.mem_sep.mp hm).2.2 hcmp
      · have hQ2 : Definable2 W₀ fun q y ↦
            ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
            IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) :=
          hInTa_q_d (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
            (TransitiveModel.trans hfsW₀ ht)
        have hEq2 : ZFSet.sep (fun y ↦ InTaR u t y ∧ ¬ (sa ⊆ t ∨ t ⊆ sa))
            (tuples W₀ c.X (zfNat n)) =
            ZFSet.sep (fun y ↦ ∃ q ∈ B,
              ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
              IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1)) (tuples W₀ c.X (zfNat n)) :=
          ZFSet.ext fun y ↦ by simp only [ZFSet.mem_sep, InTaR, hcmp, not_false_eq_true, and_true]
        rw [hEq2]
        refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hBM₀ hBcntW₀ hQ2 fun q hq ↦ ?_
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ)
        · obtain ⟨Aq, _, hEq⟩ := hcode_ev q hq
          have hnp := lift_nonpos_W0_ff R hG₀ (hcode_mem_W₀ q (TransitiveModel.trans hBM₀ hq))
            (by simpa [h0n] using hEq)
            fun G₁ hG₁ hp hev ↦ by
              have hG₁n : IsGeneric Pₙ G₁ := by simpa [h0n] using hG₁
              have hp' : (S.emb 0 n).preimage G₁ = G₀ := by simpa [h0n] using hp
              obtain ⟨_, hst1, hmem1⟩ := hTa_W1 ha he hδu G₁ hG₁n hp'
              have ht1 := (hmem1 t ht).mpr ⟨q, hq, hm, by simpa [h0n] using hev⟩
              exact hcmp (hst1.2.1 t ht1).symm
          have hEs : ZFSet.sep (fun y ↦
              ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
              IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1)) (tuples W₀ c.X (zfNat n)) =
              Aq ∩ tuples W₀ c.X (zfNat n) := ZFSet.ext fun y ↦ by
            simp only [ZFSet.mem_sep, ZFSet.mem_inter, hm, true_and]
            exact ⟨fun ⟨hy, hp⟩ ↦ ⟨(evalCodeOn_iff_of_hasEval hEq).mp
                ((def_code_eval hEq hXW₀ hXsubW₀ y hy).mpr hp), hy⟩,
              fun ⟨hA, hy⟩ ↦ ⟨hy, (def_code_eval hEq hXW₀ hXsubW₀ y hy).mp
                ((evalCodeOn_iff_of_hasEval hEq).mpr hA)⟩⟩
          exact hEs ▸ hnp
        · exact fun h ↦ by
            obtain ⟨y, _, _, _, hy⟩ := h ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
            exact hm (ZFSet.mem_sep.mp hy).2.1
    have hnp_3 : ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y ∧
          ∃ k ∈ dom t, ¬ InTaR u (restrict t k) y) (tuples W₀ c.X (zfNat n))) := by
      have huM : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
      have hEq3 : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ dom t,
          ZFSet.sep (fun y ↦ InTaR u t y ∧ ¬ InTaR u (restrict t k) y)
            (tuples W₀ c.X (zfNat n)) =
          ZFSet.sep (fun y ↦ ∃ q ∈ B,
            ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
            IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) ∧
            ¬ InTaR u (restrict t k) y) (tuples W₀ c.X (zfNat n)) :=
        fun t _ k _ ↦ ZFSet.ext fun y ↦ by
          simp only [ZFSet.mem_sep, InTaR]
          exact and_congr_right fun _ ↦ ⟨fun ⟨⟨q, hq, hm, hp⟩, hn'⟩ ↦ ⟨q, hq, hm, hp, hn'⟩,
            fun ⟨q, hq, hm, hp, hn'⟩ ↦ ⟨⟨q, hq, hm, hp⟩, hn'⟩⟩
      refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hfsW₀ isCountableIn_finSeqs_omega
        (by have h1 : Definable2 W₀ fun t y ↦ InTaR u t y :=
              hInTaR_def.app (DefTerm.const huM) (DefTerm.var 0) (DefTerm.var 1)
            have h2 : Definable2 W₀ fun t y ↦ ∃ k ∈ dom t, ¬ InTaR u (restrict t k) y := by
              zfdef [hInTaR_def]
            exact h1.and h2) fun t ht ↦ by
        have hEq_pull : ZFSet.sep
              (fun y ↦ InTaR u t y ∧ ∃ k ∈ dom t, ¬ InTaR u (restrict t k) y)
              (tuples W₀ c.X (zfNat n)) =
            ZFSet.sep (fun y ↦ ∃ k ∈ dom t, InTaR u t y ∧ ¬ InTaR u (restrict t k) y)
              (tuples W₀ c.X (zfNat n)) :=
          ZFSet.ext fun y ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦
              ⟨fun ⟨h1, k, hk, h2⟩ ↦ ⟨k, hk, h1, h2⟩,
                fun ⟨k, hk, h1, h2⟩ ↦ ⟨h1, k, hk, h2⟩⟩
        rw [hEq_pull]
        refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n)
          (dom_mem (TransitiveModel.trans hfsW₀ ht))
          (isCountableIn_of_mem_omega (finSeqs_dom_mem_omega ht))
          (Q := fun k y ↦ InTaR u t y ∧ ¬ InTaR u (restrict t k) y)
          (by have htM : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
              have h1 : Definable2 W₀ fun _ y ↦ InTaR u t y :=
                hInTaR_def.app (DefTerm.const huM) (DefTerm.const htM) (DefTerm.var 1)
              have h2 : Definable2 W₀ fun k y ↦ ¬ InTaR u (restrict t k) y :=
                (hInTaR_def.app (DefTerm.const huM)
                  (DefTerm.restrict (DefTerm.const htM) (DefTerm.var 0)) (DefTerm.var 1)).not
              exact h1.and h2) fun k hk ↦ ?_
        rw [hEq3 t ht k hk]
        refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hBM₀ hBcntW₀
          (by have hrtM : restrict t k ∈ W₀ := TransitiveModel.trans hfsW₀ (res_fs ht hk)
              have h1 := hInTa_q_d huM (TransitiveModel.trans hfsW₀ ht)
              have h2 : Definable2 W₀ fun _ y ↦ ¬ InTaR u (restrict t k) y :=
                (hInTaR_def.app (DefTerm.const huM) (DefTerm.const hrtM) (DefTerm.var 1)).not
              exact (h1.and h2).of_iff fun _ _ ↦
                ⟨fun ⟨⟨a1, a2⟩, a3⟩ ↦ ⟨a1, a2, a3⟩, fun ⟨a1, a2, a3⟩ ↦ ⟨⟨a1, a2⟩, a3⟩⟩)
          fun q hq ↦ ?_
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ)
        · have hrt := res_fs ht hk
          have hEr := (hCTa (ZFSet.pair a (restrict t k))
            (ZFSet.pair_mem_prod.mpr ⟨ha, hrt⟩)).choose_spec.2
          have hnp := hnp_q_t ha he hδu ht hq hm (negCode_mem (hCTa_mem ha hrt))
            (hasEval_negCode cantorRealsIn_mem hEr.1) fun G₁ hG₁ hp ht1 hneg ↦ by
              have hL1 := ((L n).fan.system (normFilter_generic hG₁)).mem_poset.mp
                (hTa_W1 ha he hδu G₁ hG₁ hp).1
              have hrt1 := hL1.1.2.2.1 t ht1 k hk
              exact (evalCodeOn_negCode_lift (hsub01 hG₁ hp) (hCTa_mem ha hrt) hEr.1
                (hzn_mem hG₁)).mp hneg (hcode_lift_Ta hG₁ hp ha he hδu hrt hrt1)
          have hEs : ZFSet.sep (fun y ↦
              ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
              IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) ∧
              ¬ InTaR u (restrict t k) y) (tuples W₀ c.X (zfNat n)) =
              ZFSet.sep (fun y ↦ evalCodeOn W₀ n (codeOf q) y ∧
                y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) \
                  (hCTa (ZFSet.pair a (restrict t k))
                    (ZFSet.pair_mem_prod.mpr ⟨ha, hrt⟩)).choose) (tuples W₀ c.X (zfNat n)) :=
            ZFSet.ext fun y ↦ by
              simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, hm, true_and]
              exact and_congr_right fun hy ↦ and_congr
                (def_code_eval (hcode_ev q hq).choose_spec.2 hXW₀ hXsubW₀ y hy).symm
                ⟨fun hn' ↦ ⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
                    fun h ↦ hn' ((hTa_ev_iff ha he hδu hrt hy).mp h)⟩,
                  fun ⟨_, hn'⟩ h ↦ hn' ((hTa_ev_iff ha he hδu hrt hy).mpr h)⟩
          exact hEs ▸ hnp
        · exact fun h ↦ by
            obtain ⟨y, _, _, _, hy⟩ := h ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
            exact hm (ZFSet.mem_sep.mp hy).2.1
    have hnp_4 : ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, InTaR u t y ∧ sa ⊆ t ∧
          ¬ Large (F₀.fan t) (fun j ↦ InTaR u (snoc t j) y)) (tuples W₀ c.X (zfNat n))) := by
      have huM : u ∈ W₀ := (pair_mem_coords_fa (he ▸ TransitiveModel.trans h𝒜M₀ ha)).2
      refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hfsW₀ isCountableIn_finSeqs_omega
        (by have _ : sa ∈ W₀ := TransitiveModel.trans hfsW₀ hsa
            have h1 : Definable2 W₀ fun t y ↦ InTaR u t y :=
              hInTaR_def.app (DefTerm.const huM) (DefTerm.var 0) (DefTerm.var 1)
            have h2 : Definable2 W₀ fun t _ ↦ sa ⊆ t := by zfdef
            have h3 : Definable2 W₀ fun t y ↦ ¬ ∃ A ∈ F₀.fan t, ∀ j ∈ A, InTaR u (snoc t j) y := by
              zfdef [hInTaR_def, F₀.defn, F₀.mem, CreatureQSet.definable_snoc,
                CreatureQSet.snoc_mem_model]
            exact (h1.and (h2.and h3)).of_iff fun _ _ ↦ Iff.rfl) fun t ht ↦ ?_
      by_cases hst : sa ⊆ t
      · have hEq4 : ZFSet.sep (fun y ↦ InTaR u t y ∧ sa ⊆ t ∧
            ¬ Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y) (tuples W₀ c.X (zfNat n)) =
          ZFSet.sep (fun y ↦ ∃ q ∈ B,
            ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
            IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) ∧
            sa ⊆ t ∧ ¬ Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y)
            (tuples W₀ c.X (zfNat n)) := ZFSet.ext fun y ↦ by
          simp only [ZFSet.mem_sep, InTaR]
          exact and_congr_right fun _ ↦
            ⟨fun ⟨⟨q, hq, hm, hp⟩, h1, h2⟩ ↦ ⟨q, hq, hm, hp, h1, h2⟩,
              fun ⟨q, hq, hm, hp, h1, h2⟩ ↦ ⟨⟨q, hq, hm, hp⟩, h1, h2⟩⟩
        rw [hEq4]
        refine not_positive_bex_ff hXW₀ (zfNat_mem_omega n) hBM₀ hBcntW₀
          (by have htM : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
              have h1 := hInTa_q_d huM htM
              have h2 : Definable2 W₀ fun _ _ ↦ sa ⊆ t := by
                have _ : sa ∈ W₀ := TransitiveModel.trans hfsW₀ hsa; zfdef
              have h3 : Definable2 W₀ fun _ y ↦
                  ¬ ∃ A ∈ F₀.fan t, ∀ j ∈ A, InTaR u (snoc t j) y := by
                zfdef [hInTaR_def, F₀.defn, F₀.mem, CreatureQSet.definable_snoc,
                  CreatureQSet.snoc_mem_model]
              exact (h1.and (h2.and h3)).of_iff fun _ _ ↦
                ⟨fun ⟨⟨a1, a2⟩, a3, a4⟩ ↦ ⟨a1, a2, a3, a4⟩,
                  fun ⟨a1, a2, a3, a4⟩ ↦ ⟨⟨a1, a2⟩, a3, a4⟩⟩) fun q hq ↦ ?_
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ)
        · let B_nL := ZFSet.sep (fun y ↦ ¬ Large (F₀.fan t) (fun j ↦ InTaR u (snoc t j) y))
            (tuples W₀ c.X (zfNat n))
          have hTnL : Test W₀ c.X (zfNat n)
              (fun y ↦ ¬ Large (F₀.fan t) (fun j ↦ InTaR u (snoc t j) y)) :=
            (hlim0 t ht (fun j y ↦ InTaR u (snoc t j) y)
              (by have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
                  zfdef [hInTaR_def, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model])
              fun j hj ↦ hInTa_test a ha b u he hδu (snoc t j) (snoc_mem_finSeqs ht hj)).not
              hXW₀ hnW₀
          obtain ⟨C_nL, hCnL_m, A_nL, hAnL_m, hEnL, hAnL_eq⟩ :=
            exists_code_of_test hXW₀ hXsubW₀ hn hTnL
          let R_neg := ZFSet.pairSep (fun j S' ↦ S' = ZFSet.sep (fun y ↦ ¬ InTaR u (snoc t j) y)
              (tuples W₀ c.X (zfNat n))) ZFSet.omega.{u} (borel W₀ c.X (zfNat n))
          have hRn_m : R_neg ∈ W₀ := pairSep_mem (M := W₀)
            (P := fun j S' ↦ S' = ZFSet.sep (fun y ↦ ¬ InTaR u (snoc t j) y)
              (tuples W₀ c.X (zfNat n)))
            (by have h : Definable2 W₀ fun j S' ↦ ∀ y ∈ W₀, y ∈ S' ↔
                  y ∈ tuples W₀ c.X (zfNat n) ∧ ¬ InTaR u (snoc t j) y := by
                  have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
                  zfdef [hInTaR_def, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
                exact h.of_iff fun ρ hρ ↦ ⟨fun hh ↦ ZFSet.ext fun y ↦ by
                    by_cases hy : y ∈ W₀
                    · rw [hh y hy, ZFSet.mem_sep]
                    · exact ⟨fun h1 ↦ (hy (TransitiveModel.trans (hρ 1) h1)).elim,
                        fun h2 ↦ (hy (TransitiveModel.trans hT₀_m (ZFSet.mem_sep.mp h2).1)).elim⟩,
                  fun h' y _ ↦ by rw [h', ZFSet.mem_sep]⟩)
            omega_mem (borel_mem _ hXW₀ _ hnW₀)
          have hRn_f : ZFSet.IsFunc ZFSet.omega.{u} (borel W₀ c.X (zfNat n)) R_neg :=
            ⟨Tools.pairSep_subset_prod, fun j hj ↦ ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj,
              (hInTa_test a ha b u he hδu (snoc t j) (snoc_mem_finSeqs ht hj)).not hXW₀ hnW₀, rfl⟩,
              fun _ h' ↦ (Filling.pair_mem_pairSep.mp h').2.2⟩⟩
          have hRn_app : ∀ j ∈ ZFSet.omega.{u},
              apply R_neg j =
                ZFSet.sep (fun y ↦ ¬ InTaR u (snoc t j) y) (tuples W₀ c.X (zfNat n)) :=
            fun j hj ↦ apply_eq_of_mem (isFunction_of_isFunc hRn_f)
              (Filling.pair_mem_pairSep.mpr ⟨hj,
                (hInTa_test a ha b u he hδu (snoc t j)
                  (snoc_mem_finSeqs ht hj)).not hXW₀ hnW₀, rfl⟩)
          have hCneg_rel : Definable2 W₀ fun j C' ↦
              j ∈ ZFSet.omega.{u} ∧ C' = negCode (apply C_Ta (ZFSet.pair a (snoc t j))) := by
            have h0w := zfNat_mem_omega.{u} 0; have h0m : zfNat.{u} 0 ∈ W₀ := empty_mem W₀
            have _ : a ∈ W₀ := TransitiveModel.trans h𝒜M₀ ha
            have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
            have _ := hCTa_m
            have h : Definable2 W₀ fun j C' ↦ j ∈ ZFSet.omega.{u} ∧ ∀ w ∈ W₀, w ∈ C' ↔
                w = ZFSet.pair ∅ (zfNat 0) ∨ ∃ s' ∈ W₀, ∃ y' ∈ W₀,
                  ZFSet.pair s' y' ∈ apply C_Ta (ZFSet.pair a (snoc t j)) ∧
                  ∃ sc ∈ W₀, sc = consSeq (zfNat 0) s' ∧ w = ZFSet.pair sc y' := by
              zfdef [def_app, app_mem, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model,
                CaptureBorelStep.def_consSeq]
            refine h.of_iff fun ρ hρ ↦ and_congr_right fun hj ↦ by
              have hsn := snoc_mem_finSeqs ht hj
              obtain ⟨_, _, hEj, _⟩ := hCTa (ZFSet.pair a (snoc t (ρ 0)))
                (ZFSet.pair_mem_prod.mpr ⟨ha, hsn⟩)
              have hsubC : ∀ s' y', ZFSet.pair s' y' ∈ apply C_Ta (ZFSet.pair a (snoc t (ρ 0))) →
                  s' ∈ finSeqs ZFSet.omega.{u} := fun _ _ h' ↦ (ZFSet.pair_mem_prod.mp (hEj.1 h')).1
              have hCj_m := hCTa_mem ha hsn
              exact ⟨fun hh ↦ ZFSet.ext fun w ↦ by
                  by_cases hw : w ∈ W₀
                  · rw [hh w hw, negCode, ZFSet.mem_insert_iff, mem_shiftRel_win h0w hsubC]
                    exact or_congr_right ⟨fun hx ↦ by
                        rcases hx with ⟨s', _, y', _, h', _, _, hsc, e⟩
                        exact ⟨s', y', h', hsc ▸ e⟩,
                      fun ⟨s', y', h', e⟩ ↦ by
                        obtain ⟨h1, h2⟩ := pair_mem_coords_fa (TransitiveModel.trans hCj_m h')
                        exact ⟨s', h1, y', h2, h', consSeq (zfNat 0) s', consSeq_mem h0m h1,
                          rfl, e⟩⟩
                  · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
                      fun h2 ↦ (hw (TransitiveModel.trans (negCode_mem hCj_m) h2)).elim⟩,
                fun he' w _ ↦ by
                  rw [he', negCode, ZFSet.mem_insert_iff, mem_shiftRel_win h0w hsubC]
                  exact or_congr_right ⟨fun ⟨s', y', h', e⟩ ↦ by
                      obtain ⟨h1, h2⟩ := pair_mem_coords_fa (TransitiveModel.trans hCj_m h')
                      exact ⟨s', h1, y', h2, h', consSeq (zfNat 0) s', consSeq_mem h0m h1,
                        rfl, e⟩,
                    fun hx ↦ by
                      rcases hx with ⟨s', _, y', _, h', _, _, hsc, e⟩
                      exact ⟨s', y', h', hsc ▸ e⟩⟩⟩
          obtain ⟨C_neg, hCn_m, hCn_f, hCn_e⟩ := exists_selector_of_definable omega_mem
            (powersetIn_mem hcb_m) hCneg_rel fun j hj ↦ by
              have hsn := snoc_mem_finSeqs ht hj
              obtain ⟨_, _, hEj, _⟩ :=
                hCTa (ZFSet.pair a (snoc t j)) (ZFSet.pair_mem_prod.mpr ⟨ha, hsn⟩)
              exact ⟨negCode (apply C_Ta (ZFSet.pair a (snoc t j))),
                (mem_powersetIn hcb_m).mpr ⟨negCode_mem (hCTa_mem ha hsn),
                  negCode_sub_win hEj.1⟩, hj, rfl⟩
          have hCn_app : ∀ j ∈ ZFSet.omega.{u},
              apply C_neg j = negCode (apply C_Ta (ZFSet.pair a (snoc t j))) := fun j hj ↦
            (hCn_e j hj).2
          have hnp := hnp_q_t ha he hδu ht hq hm hCnL_m hEnL fun G₁ hG₁ hp ht1 hevL ↦ by
            have hL1 := htr0 hG₁ hp t ht R_neg
              ((mem_funsIn omega_mem (borel_mem _ hXW₀ _ hnW₀)).mpr ⟨hRn_m, hRn_f⟩) B_nL hTnL
              (fun y hy hyB ↦ by
                have hnL := (ZFSet.mem_sep.mp hyB).2
                let S_j := ZFSet.sep (fun j ↦ InTaR u (snoc t j) y) ZFSet.omega.{u}
                have hSjm : S_j ∈ W₀ := sep_mem_of_definable (by
                  have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ ht
                  have _ : y ∈ W₀ := TransitiveModel.trans hT₀_m hy
                  zfdef [hInTaR_def, CreatureQSet.definable_snoc,
                    CreatureQSet.snoc_mem_model]) omega_mem
                rcases (F₀.ultra t ht).ultra S_j
                    ((mem_powersetIn omega_mem).mpr ⟨hSjm, ZFSet.sep_subset⟩)
                  with hS | hS
                · exact (hnL ⟨S_j, hS, fun j hj ↦ (ZFSet.mem_sep.mp hj).2⟩).elim
                · exact ⟨ZFSet.omega.{u} \ S_j, hS, fun j hj ↦ by
                    have hjω := (ZFSet.mem_sdiff.mp hj).1
                    change y ∈ apply R_neg j
                    rw [hRn_app j hjω, ZFSet.mem_sep]
                    exact ⟨hy, fun hI ↦ (ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sep.mpr ⟨hjω, hI⟩)⟩⟩)
              C_nL hCnL_m ⟨A_nL, hAnL_m, hEnL, hAnL_eq⟩
              C_neg ((mem_funsIn omega_mem (powersetIn_mem hcb_m)).mpr ⟨hCn_m, hCn_f⟩)
              (fun j hj ↦ by
                have hsn := snoc_mem_finSeqs ht hj
                obtain ⟨Aj, _, hEj, hAj_eq⟩ := hCTa (ZFSet.pair a (snoc t j))
                  (ZFSet.pair_mem_prod.mpr ⟨ha, hsn⟩)
                refine ⟨tuples W₀ (cantorRealsIn W₀) (zfNat n) \ Aj,
                  sdiff_mem (tuples_mem _ cantorRealsIn_mem _ hnW₀) (by
                    have := hEj.borel cantorRealsIn_mem hnW₀
                    exact TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ hnW₀) this),
                  by rw [hCn_app j hj]; exact hasEval_negCode cantorRealsIn_mem hEj, ?_⟩
                rw [hRn_app j hj]; ext y
                have h' : y ∈ Aj ∩ tuples W₀ c.X (zfNat n) ↔
                    y ∈ ZFSet.sep (P_Ta (ZFSet.pair a (snoc t j))) (tuples W₀ c.X (zfNat n)) :=
                  by rw [hAj_eq]
                have hP_eq : P_Ta (ZFSet.pair a (snoc t j)) y ↔
                    δ ∈ dom u ∧ InTaR u (snoc t j) y := by
                  dsimp only [P_Ta]; rw [he, Capture.Trace.unpack_pair, Capture.Trace.unpack_pair]
                simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
                exact ⟨fun ⟨⟨_, hna⟩, hy⟩ ↦ ⟨hy, fun hI ↦ hna
                    (ZFSet.mem_inter.mp (h'.mpr (ZFSet.mem_sep.mpr ⟨hy, hP_eq.mpr ⟨hδu, hI⟩⟩))).1⟩,
                  fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy, fun hAj ↦
                    hnn (hP_eq.mp (ZFSet.mem_sep.mp
                      (h'.mp (ZFSet.mem_inter.mpr ⟨hAj, hy⟩))).2).2⟩, hy⟩⟩)
              hevL
            have hT1 := hTa_W1 ha he hδu G₁ hG₁ hp
            have hlab1 := hT1.2.1.2.2 t ht1 hst
            obtain ⟨A_L, hAL, hAL_j⟩ := hL1
            let F₁ := (L n).fan.system (normFilter_generic hG₁)
            have hAL' : A_L ∈ F₁.fan t := by
              rwa [← castSys_fan (genericExtension_normFilter_eq hG₁)]
            have hne := (F₁.ultra t ht).unbounded _
              ((F₁.ultra t ht).inter _ hlab1 _ hAL') (zfNat 0) (zfNat_mem_omega 0)
            obtain ⟨j, hjω, _, hjm⟩ := hne
            obtain ⟨hj_lab, hj_neg⟩ := ZFSet.mem_inter.mp hjm
            have hj_n : evalCodeOn _ n (apply C_neg j) _ := hAL_j j hj_neg
            rw [hCn_app j hjω] at hj_n
            have hsn := snoc_mem_finSeqs ht hjω
            obtain ⟨Aj, _, hEj, _⟩ :=
              hCTa (ZFSet.pair a (snoc t j)) (ZFSet.pair_mem_prod.mpr ⟨ha, hsn⟩)
            exact (evalCodeOn_negCode_lift (hsub01 hG₁ hp) (hCTa_mem ha hsn) hEj
              (hzn_mem hG₁)).mp hj_n
              (hcode_lift_Ta hG₁ hp ha he hδu hsn (ZFSet.mem_sep.mp hj_lab).2)
          have hEs4 : ZFSet.sep (fun y ↦
              ZFSet.pair (check ∅ t) (normElem Pₙ.one q) ∈ apply (X n) (apply u δ) ∧
              IsPointwiseEvalRk W₀ (codeOf q) (zfNat n) y (zfNat 1) ∧
              sa ⊆ t ∧ ¬ Large (F₀.fan t) fun j ↦ InTaR u (snoc t j) y) (tuples W₀ c.X (zfNat n)) =
            ZFSet.sep (fun y ↦ evalCodeOn W₀ n (codeOf q) y ∧ y ∈ A_nL) (tuples W₀ c.X (zfNat n)) :=
            ZFSet.ext fun y ↦ by
              have h' : y ∈ A_nL ∩ tuples W₀ c.X (zfNat n) ↔ y ∈ B_nL := by rw [hAnL_eq]
              simp only [ZFSet.mem_sep, ZFSet.mem_inter, B_nL, hm, hst, true_and] at h' ⊢
              exact and_congr_right fun hy ↦ and_congr
                (def_code_eval (hcode_ev q hq).choose_spec.2 hXW₀ hXsubW₀ y hy).symm
                ⟨fun hnl ↦ (h'.mpr ⟨hy, hnl⟩).1, fun hA ↦ (h'.mp ⟨hA, hy⟩).2⟩
          exact hEs4 ▸ hnp
        · exact fun h ↦ by
            obtain ⟨y, _, _, _, hy⟩ := h ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
            exact hm (ZFSet.mem_sep.mp hy).2.1
      · exact fun h ↦ by
          obtain ⟨y, _, _, _, hy⟩ := h ∅ (empty_mem W₀) (ZFSet.empty_subset _) isCountableIn_empty
          exact hst (ZFSet.mem_sep.mp hy).2.2.1
    -- Combine the 4 non-positive clauses via `Positive`.
    have hnp_or : ∀ {P1 P2 : ZFSet.{u} → Prop},
        ¬ Positive W₀ c.X (zfNat n) (ZFSet.sep P1 (tuples W₀ c.X (zfNat n))) →
        ¬ Positive W₀ c.X (zfNat n) (ZFSet.sep P2 (tuples W₀ c.X (zfNat n))) →
        ¬ Positive W₀ c.X (zfNat n) (ZFSet.sep (fun y ↦ P1 y ∨ P2 y) (tuples W₀ c.X (zfNat n))) :=
      fun h1 h2 hp ↦ by
        unfold Positive at h1 h2; push Not at h1 h2
        obtain ⟨D1, hD1m, hD1X, hD1c, hn1⟩ := h1
        obtain ⟨D2, hD2m, hD2X, hD2c, hn2⟩ := h2
        have hDm := union_mem hD1m hD2m
        have hDX : D1 ∪ D2 ⊆ c.X := fun z hz ↦
          (ZFSet.mem_union.mp hz).elim (hD1X ·) (hD2X ·)
        have hDc : IsCountableIn W₀ (D1 ∪ D2) := by
          let pr : ZFSet.{u} := insert D1 {D2}
          have hprm : pr ∈ W₀ := insert_mem hD1m (singleton_mem hD2m)
          have hprc : IsCountableIn W₀ pr :=
            isCountableIn_insert hD1m (singleton_mem hD2m) (isCountableIn_singleton hD2m)
          have heq : ZFSet.sUnion pr = D1 ∪ D2 := ZFSet.ext fun z ↦ by
            simp [pr, ZFSet.mem_union]
          exact heq ▸ isCountableIn_sUnion_of_isCountableIn hprm hprc fun d hd ↦ by
            rcases ZFSet.mem_insert_iff.mp hd with rfl | h2'
            · exact hD1c
            · exact (ZFSet.mem_singleton.mp h2') ▸ hD2c
        obtain ⟨y, hy, hyd, hya, hmem⟩ := hp (D1 ∪ D2) hDm hDX hDc
        rcases (ZFSet.mem_sep.mp hmem).2 with hp1 | hp2
        · exact hn1 y hy hyd (fun i hi h ↦ hya i hi (ZFSet.mem_union.mpr (.inl h)))
            (ZFSet.mem_sep.mpr ⟨hy, hp1⟩)
        · exact hn2 y hy hyd (fun i hi h ↦ hya i hi (ZFSet.mem_union.mpr (.inr h)))
            (ZFSet.mem_sep.mpr ⟨hy, hp2⟩)
    refine (hnp_or hnp_1 (hnp_or hnp_2 (hnp_or hnp_3 hnp_4))) ?_
    exact fun D hDm hDX hDc ↦ by
      obtain ⟨y, hy, hyd, hya, hm⟩ := hpos D hDm hDX hDc
      refine ⟨y, hy, hyd, hya, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hm).1, ?_⟩⟩
      by_contra hno
      exact (ZFSet.mem_sep.mp hm).2 ⟨by
          by_contra hc; exact hno (.inl hc),
        fun t ht hI ↦ by
          by_contra hc; exact hno (.inr (.inl ⟨t, ht, hI, hc⟩)),
        fun t ht hI k hk ↦ by
          by_contra hc; exact hno (.inr (.inr (.inl ⟨t, ht, hI, k, hk, hc⟩))),
        fun t ht hI hst ↦ by
          by_contra hc; exact hno (.inr (.inr (.inr ⟨t, ht, hI, hst, hc⟩)))⟩
  -- Build `C_Pa` for `a ∈ 𝒜` (with `δ ∈ dom u`) and `C_H_neg` for `s' ∈ finSeqs ω`.
  have hPa_sub : ∀ {a b u}, a ∈ 𝒜 → a = ZFSet.pair b u → δ ∈ dom u →
      ∃ C_Pa ∈ W₀, ∃ A_Pa ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C_Pa A_Pa ∧
        A_Pa ∩ tuples W₀ c.X (zfNat n) = ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)) :=
    fun ha he hδu ↦ exists_code_of_test hXW₀ hXsubW₀ hn (hPa_test _ ha _ _ he hδu)
  -- For every `s₀ ∈ finSeqs ω`, `B_bad s₀ := { y ∈ T₀ | (s₀, y) ∉ apply H' α' }` is non-positive.
  have hBbad_np : ∀ s₀ ∈ finSeqs ZFSet.omega.{u},
      ¬ Positive W₀ c.X (zfNat n)
        (ZFSet.sep (fun y ↦ ZFSet.pair s₀ y ∉ apply H' α') (tuples W₀ c.X (zfNat n))) := by
    intro s₀ hs₀ hpos
    obtain ⟨As₀, _, hEs₀, hAs₀_eq⟩ := hCH s₀ hs₀
    -- Build `C_H_neg` on `finSeqs ω`.
    have hCHn_rel : Definable2 W₀ fun s' C' ↦
        s' ∈ finSeqs ZFSet.omega.{u} ∧ C' = negCode (apply C_H s') :=
      def_negCode_eq_apply_win hCH_m fun s' hs ↦ ⟨hCH_mem hs,
        fun _ _ h' ↦ (ZFSet.pair_mem_prod.mp ((hCH s' hs).choose_spec.2.1.1 h')).1⟩
    obtain ⟨C_H_neg, hCHn_m, hCHn_f, hCHn_e⟩ := exists_selector_of_definable hfsW₀
      (powersetIn_mem hcb_m) hCHn_rel fun s' hs ↦ by
        obtain ⟨_, _, hEs, _⟩ := hCH s' hs
        exact ⟨negCode (apply C_H s'), (mem_powersetIn hcb_m).mpr ⟨negCode_mem (hCH_mem hs),
          negCode_sub_win hEs.1⟩, hs, rfl⟩
    have hCHn_app : ∀ s' ∈ finSeqs ZFSet.omega.{u},
        apply C_H_neg s' = negCode (apply C_H s') := fun s' hs ↦ (hCHn_e s' hs).2
    -- Apply `lift_nonpos_W0_ff` to `negCode (apply C_H s₀)`.
    have hnp := lift_nonpos_W0_ff R hG₀ (negCode_mem (hCH_mem hs₀))
      (hasEval_negCode cantorRealsIn_mem hEs₀) fun G₁ hG₁ hp hev0 ↦ by
        have hG₁n : IsGeneric Pₙ G₁ := by simpa [h0n] using hG₁
        have hp' : (S.emb 0 n).preimage G₁ = G₀ := by simpa [h0n] using hp
        let W₁ := (s.middle.extend Pₙ hG₁n).carrier
        let z₁ := val (roFilter Pₙ G₁) (iterZName S n)
        let F₁ := (L n).fan.system (normFilter_generic hG₁n)
        have h01 := hsub01 hG₁n hp'
        have hz₁ := hzn_mem hG₁n
        -- Build `T_bad ∈ F₁.poset.P` with stem `s₀`.
        let Bad (t : ZFSet.{u}) : Prop :=
          t ⊆ s₀ ∨ (s₀ ⊆ t ∧ ∀ k ∈ insert (dom t) (dom t), dom s₀ ⊆ k →
            evalCodeOn W₁ n (negCode (apply C_H (restrict t k))) z₁)
        let T_bad := ZFSet.sep Bad (finSeqs ZFSet.omega.{u})
        have hTbad_m : T_bad ∈ W₁ := by
          have _ : s₀ ∈ W₁ := h01 (TransitiveModel.trans hfsW₀ hs₀)
          have _ : z₁ ∈ W₁ := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
            (h01 hnW₀)) hz₁
          have hdC : Definable2 W₁ fun r C ↦
              r ∈ finSeqs ZFSet.omega.{u} ∧ C = negCode (apply C_H r) :=
            def_negCode_eq_apply_win (h01 hCH_m) fun r hr ↦ ⟨h01 (hCH_mem hr),
              fun _ _ h' ↦ (ZFSet.pair_mem_prod.mp ((hCH r hr).choose_spec.2.1.1 h')).1⟩
          have h : Definable1 W₁ fun t ↦ t ∈ finSeqs ZFSet.omega.{u} ∧ (t ⊆ s₀ ∨ (s₀ ⊆ t ∧
              ∀ k ∈ insert (dom t) (dom t), dom s₀ ⊆ k →
                ∃ C ∈ W₁, (restrict t k ∈ finSeqs ZFSet.omega.{u} ∧
                  C = negCode (apply C_H (restrict t k))) ∧
                  IsPointwiseEvalRk W₁ C (zfNat n) z₁ (zfNat 1))) := by
            have _ : finSeqs ZFSet.omega.{u} ∈ W₁ := finSeqs_mem_of_mem omega_mem
            zfdef [hdC, def_pointwiseEvalRk_fa (W := W₁) (n := n)]
          have hTbad_eq : T_bad = ZFSet.sep (fun t ↦ t ∈ finSeqs ZFSet.omega.{u} ∧ Bad t)
              (finSeqs ZFSet.omega.{u}) := ZFSet.ext fun t ↦ by
            simp only [T_bad, ZFSet.mem_sep]; tauto
          exact hTbad_eq ▸ sep_mem_of_definable (h.of_iff fun ρ _ ↦
            and_congr_right fun htf ↦ or_congr_right <| and_congr_right fun _ ↦
              forall_congr' fun k ↦ imp_congr_right fun hk ↦ imp_congr_right fun _ ↦ by
                have hrf : restrict (ρ 0) k ∈ finSeqs ZFSet.omega.{u} := by
                  rcases ZFSet.mem_insert_iff.mp hk with rfl | hk'
                  · have hre : restrict (ρ 0) (dom (ρ 0)) = ρ 0 := by
                      obtain ⟨_, _, hf⟩ := mem_finSeqs.mp htf
                      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
                        obtain ⟨i, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                        exact pair_mem_restrict.mpr ⟨hz, mem_dom.mpr ⟨_, hz⟩⟩⟩
                    rw [hre]; exact htf
                  · exact res_fs htf hk'
                obtain ⟨_, _, hEr, _⟩ := hCH (restrict (ρ 0) k) hrf
                have hEn1 := hasEval_negCode cantorRealsIn_mem
                  (hasEval_cantor_lift h01 (hCH_mem hrf) hEr).choose_spec.2
                exact ⟨fun ⟨_, _, ⟨_, hC⟩, hp⟩ ↦
                    (evalCodeOn_iff_pointwiseEvalRk hEn1 hz₁).mpr (hC ▸ hp),
                  fun he ↦ ⟨_, negCode_mem (h01 (hCH_mem hrf)), ⟨hrf, rfl⟩,
                    (evalCodeOn_iff_pointwiseEvalRk hEn1 hz₁).mp he⟩⟩)
            (finSeqs_mem_of_mem omega_mem)
        have hres_self : ∀ {t}, t ∈ finSeqs ZFSet.omega.{u} → restrict t (dom t) = t :=
          fun {t} ht ↦ by
          obtain ⟨_, _, htf⟩ := mem_finSeqs.mp ht
          exact ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
            obtain ⟨i, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
            exact pair_mem_restrict.mpr ⟨hz, mem_dom.mpr ⟨y, hz⟩⟩⟩
        have hTbad_stem : F₁.Stem T_bad s₀ := by
          refine ⟨ZFSet.mem_sep.mpr ⟨hs₀, .inl (fun _ h ↦ h)⟩,
            fun t ht ↦ (ZFSet.mem_sep.mp ht).2.elim (Or.inl) (fun h ↦ Or.inr h.1),
            fun t ht hst ↦ ?_⟩
          have htf := (ZFSet.mem_sep.mp ht).1
          have hev_t : evalCodeOn W₁ n (negCode (apply C_H t)) z₁ := by
            rcases (ZFSet.mem_sep.mp ht).2 with hsub | ⟨_, hall⟩
            · have heq : t = s₀ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hz, fun hz ↦ hst hz⟩
              rw [heq]; simpa [h0n] using hev0
            · have hds : dom s₀ ⊆ dom t := fun i hi ↦ let ⟨y, hy⟩ := mem_dom.mp hi
                mem_dom.mpr ⟨y, hst hy⟩
              simpa [hres_self htf] using hall (dom t) (ZFSet.mem_insert _ _) hds
          -- Transfer `Large (F₀.fan t)` of `R_H_neg (snoc t j)` to `F₁.fan t` via `htr0`.
          have hRsn_def : Definable2 W₀ fun j S' ↦ ∀ y ∈ W₀, y ∈ S' ↔
              y ∈ tuples W₀ c.X (zfNat n) ∧ ZFSet.pair (snoc t j) y ∉ apply H' α' := by
            have _ := hH'_m; have _ := hα'_m; have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ htf
            zfdef [def_app, app_mem, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model]
          let R_sn := ZFSet.pairSep (fun j S' ↦
              S' = ZFSet.sep (fun y ↦ ZFSet.pair (snoc t j) y ∉ apply H' α')
                (tuples W₀ c.X (zfNat n)))
            ZFSet.omega.{u} (borel W₀ c.X (zfNat n))
          have hRsn_m : R_sn ∈ W₀ := pairSep_mem (M := W₀)
            (P := fun j S' ↦ S' = ZFSet.sep (fun y ↦ ZFSet.pair (snoc t j) y ∉ apply H' α')
              (tuples W₀ c.X (zfNat n)))
            (hRsn_def.of_iff fun ρ hρ ↦ ⟨fun hh ↦ ZFSet.ext fun y ↦ by
                by_cases hy : y ∈ W₀
                · rw [hh y hy, ZFSet.mem_sep]
                · exact ⟨fun h1 ↦ (hy (TransitiveModel.trans (hρ 1) h1)).elim,
                    fun h2 ↦ (hy (TransitiveModel.trans hT₀_m (ZFSet.mem_sep.mp h2).1)).elim⟩,
              fun h' y _ ↦ by rw [h', ZFSet.mem_sep]⟩)
            omega_mem (borel_mem _ hXW₀ _ hnW₀)
          have hRsn_f : ZFSet.IsFunc ZFSet.omega.{u} (borel W₀ c.X (zfNat n)) R_sn :=
            ⟨Tools.pairSep_subset_prod, fun j hj ↦ ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj,
              (hSl' α' (ZFSet.mem_insert _ _) (snoc t j) (snoc_mem_finSeqs htf hj)).not hXW₀ hnW₀,
              rfl⟩, fun _ h' ↦ (Filling.pair_mem_pairSep.mp h').2.2⟩⟩
          have hRsn_app : ∀ j ∈ ZFSet.omega.{u},
              apply R_sn j = ZFSet.sep (fun y ↦ ZFSet.pair (snoc t j) y ∉ apply H' α')
                (tuples W₀ c.X (zfNat n)) :=
            fun j hj ↦ apply_eq_of_mem (isFunction_of_isFunc hRsn_f)
              (Filling.pair_mem_pairSep.mpr ⟨hj,
                (hSl' α' (ZFSet.mem_insert _ _) (snoc t j) (snoc_mem_finSeqs htf hj)).not hXW₀ hnW₀,
                rfl⟩)
          let C_sn := ZFSet.pairSep (fun j C' ↦ C' = apply C_H_neg (snoc t j))
            ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
          have hCsn_m : C_sn ∈ W₀ := pairSep_mem
            (by have _ := hCHn_m; have _ : t ∈ W₀ := TransitiveModel.trans hfsW₀ htf
                zfdef [def_app, app_mem, CreatureQSet.definable_snoc, CreatureQSet.snoc_mem_model])
            omega_mem (powersetIn_mem hcb_m)
          have hCsn_f : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) C_sn :=
            ⟨Tools.pairSep_subset_prod, fun j hj ↦ ⟨_, Filling.pair_mem_pairSep.mpr ⟨hj,
              apply_mem_codomain hCHn_f (snoc_mem_finSeqs htf hj), rfl⟩,
              fun _ h' ↦ (Filling.pair_mem_pairSep.mp h').2.2⟩⟩
          obtain ⟨At, _, hEt, hAt_eq⟩ := hCH t htf
          have hL1 := htr0 hG₁n hp' t htf R_sn ((mem_funsIn omega_mem (borel_mem _ hXW₀ _ hnW₀)).mpr
              ⟨hRsn_m, hRsn_f⟩)
            (ZFSet.sep (fun y ↦ ZFSet.pair t y ∉ apply H' α') (tuples W₀ c.X (zfNat n)))
            ((hSl' α' (ZFSet.mem_insert _ _) t htf).not hXW₀ hnW₀)
            (fun y hy hyB ↦ by
              obtain ⟨A_o, hAo, hAo_j⟩ := CaptureRank.omitted
                (apply_mem hH'_m
                  (TransitiveModel.trans (insert_mem hα'_m hα'_m) (ZFSet.mem_insert _ _)))
                (TransitiveModel.trans hT₀_m hy) htf (hH'_cl t htf y hy) (ZFSet.mem_sep.mp hyB).2
              exact ⟨A_o, hAo, fun j hj ↦ by
                have hjω := sub_omega (F₀.ultra t htf) hAo hj
                change y ∈ apply R_sn j
                rw [hRsn_app j hjω, ZFSet.mem_sep]
                exact ⟨hy, hAo_j j hj⟩⟩)
            (negCode (apply C_H t)) (negCode_mem (hCH_mem htf))
            ⟨tuples W₀ (cantorRealsIn W₀) (zfNat n) \ At,
              sdiff_mem (tuples_mem _ cantorRealsIn_mem _ hnW₀) (by
                exact TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ hnW₀)
                  (hEt.borel cantorRealsIn_mem hnW₀)),
              hasEval_negCode cantorRealsIn_mem hEt, by
                ext y; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
                have h' : y ∈ At ∩ tuples W₀ c.X (zfNat n) ↔
                    y ∈ ZFSet.sep (fun y ↦ ZFSet.pair t y ∈ apply H' α')
                      (tuples W₀ c.X (zfNat n)) :=
                  by rw [hAt_eq]
                simp only [ZFSet.mem_inter, ZFSet.mem_sep] at h'
                exact ⟨fun ⟨⟨_, hna⟩, hy⟩ ↦ ⟨hy, fun h'' ↦ hna (h'.mpr ⟨hy, h''⟩).1⟩,
                  fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
                    fun h'' ↦ hnn (h'.mp ⟨h'', hy⟩).2⟩, hy⟩⟩⟩
            C_sn ((mem_funsIn omega_mem (powersetIn_mem hcb_m)).mpr ⟨hCsn_m, hCsn_f⟩)
            (fun j hj ↦ by
              have hsn := snoc_mem_finSeqs htf hj
              obtain ⟨Aj, _, hEj, hAj_eq⟩ := hCH (snoc t j) hsn
              refine ⟨tuples W₀ (cantorRealsIn W₀) (zfNat n) \ Aj,
                sdiff_mem (tuples_mem _ cantorRealsIn_mem _ hnW₀) (by
                  exact TransitiveModel.trans (borel_mem _ cantorRealsIn_mem _ hnW₀)
                    (hEj.borel cantorRealsIn_mem hnW₀)),
                by rw [apply_eq_of_mem (isFunction_of_isFunc hCsn_f)
                    (Filling.pair_mem_pairSep.mpr ⟨hj, apply_mem_codomain hCHn_f hsn, rfl⟩),
                    hCHn_app _ hsn]; exact hasEval_negCode cantorRealsIn_mem hEj, by
                  rw [hRsn_app j hj]; ext y
                  have h' : y ∈ Aj ∩ tuples W₀ c.X (zfNat n) ↔
                      y ∈ ZFSet.sep (fun y ↦ ZFSet.pair (snoc t j) y ∈ apply H' α')
                        (tuples W₀ c.X (zfNat n)) := by rw [hAj_eq]
                  simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep] at h' ⊢
                  exact ⟨fun ⟨⟨_, hna⟩, hy⟩ ↦ ⟨hy, fun h'' ↦ hna (h'.mpr ⟨hy, h''⟩).1⟩,
                    fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
                      fun h'' ↦ hnn (h'.mp ⟨h'', hy⟩).2⟩, hy⟩⟩⟩) hev_t
          obtain ⟨A_L, hAL, hAL_j⟩ := hL1
          have hAL' : A_L ∈ F₁.fan t := by rwa [← castSys_fan (genericExtension_normFilter_eq hG₁n)]
          exact CaptureFan.upward (F₁.ultra t htf) hAL'
            (CreatureQSet.lab_mem ((genericExtension_normFilter_eq hG₁n).symm ▸ hTbad_m)
              (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf))
            ZFSet.sep_subset fun j hj ↦ by
              have hjω := sub_omega (F₁.ultra t htf) hAL' hj
              have hsn := snoc_mem_finSeqs htf hjω
              have hj_ev : evalCodeOn W₁ n (apply C_sn j) z₁ := hAL_j j hj
              rw [apply_eq_of_mem (isFunction_of_isFunc hCsn_f)
                (Filling.pair_mem_pairSep.mpr ⟨hjω, apply_mem_codomain hCHn_f hsn, rfl⟩),
                hCHn_app _ hsn] at hj_ev
              refine ZFSet.mem_sep.mpr ⟨hjω, ZFSet.mem_sep.mpr ⟨hsn, .inr ⟨fun z hz ↦
                ZFSet.mem_insert_of_mem _ (hst hz), fun k hk hdk ↦ ?_⟩⟩⟩
              rw [dom_snoc htf hjω] at hk
              rcases ZFSet.mem_insert_iff.mp hk with rfl | hk'
              · rw [← dom_snoc htf hjω, hres_self hsn]; exact hj_ev
              · have hres_eq : restrict (snoc t j) k = restrict t k :=
                  ZFSet.ext fun z ↦ by
                    simp only [mem_restrict, snoc, ZFSet.mem_insert_iff]
                    exact ⟨fun ⟨hz, i, hi, y, e⟩ ↦ ⟨hz.elim (fun e' ↦ by
                        have hi_eq := (ZFSet.pair_inj.mp (e'.symm.trans e)).1
                        rcases ZFSet.mem_insert_iff.mp hk' with rfl | hk''
                        · exact (ZFSet.mem_irrefl i (hi_eq ▸ hi)).elim
                        · exact (ZFSet.mem_irrefl (dom t)
                            (hi_eq ▸ (isOrdinal_omega.mem (finSeqs_dom_mem_omega htf)).isTransitive
                              k hk'' hi)).elim) id, i, hi, y, e⟩,
                      fun ⟨hz, i, hi, y, e⟩ ↦ ⟨.inr hz, i, hi, y, e⟩⟩
                rw [hres_eq]
                rcases (ZFSet.mem_sep.mp ht).2 with hsub | ⟨_, hall⟩
                · have heq : t = s₀ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hz, fun hz ↦ hst hz⟩
                  have hkd : k = dom s₀ := by
                    rw [heq] at hk'
                    rcases ZFSet.mem_insert_iff.mp hk' with rfl | hk''
                    · rfl
                    · exact (ZFSet.mem_irrefl k (hdk hk'')).elim
                  rw [heq, hkd, hres_self hs₀]; simpa [h0n] using hev0
                · exact hall k hk' hdk
        have hTbad_P : T_bad ∈ F₁.poset.P := F₁.mem_poset.mpr
          ⟨⟨(genericExtension_normFilter_eq hG₁n).symm ▸ hTbad_m, ZFSet.sep_subset,
            fun t ht k hk ↦ by
              have htf := (ZFSet.mem_sep.mp ht).1
              have hrt := res_fs htf hk
              refine ZFSet.mem_sep.mpr ⟨hrt, ?_⟩
              rcases (ZFSet.mem_sep.mp ht).2 with hsub | ⟨hst, hall⟩
              · exact .inl fun z hz ↦ hsub (mem_restrict.mp hz).1
              · by_cases hds : dom s₀ ⊆ k
                · have hdom_res : ∀ {j}, j ∈ dom (restrict t k) → j ∈ k := fun hj ↦ by
                    obtain ⟨y, hy⟩ := mem_dom.mp hj; exact (pair_mem_restrict.mp hy).2
                  have hrt_k := restrict_mem_finSeqs htf
                    ((isOrdinal_omega.mem (finSeqs_dom_mem_omega htf)).isTransitive _ hk)
                    (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htf) hk)
                  exact .inr ⟨fun z hz ↦ by
                      obtain ⟨_, _, hfs0⟩ := mem_finSeqs.mp hs₀
                      obtain ⟨i, _, y, _, hz_eq⟩ := ZFSet.mem_prod.mp (hfs0.1 hz)
                      have hz1 : ZFSet.pair i y ∈ s₀ := by rwa [← hz_eq]
                      rw [hz_eq]
                      exact pair_mem_restrict.mpr ⟨hst hz1, hds (mem_dom.mpr ⟨y, hz1⟩)⟩,
                    fun j hj hdj ↦ by
                      have hjk : j ∈ k ∨ j = k := by
                        rcases ZFSet.mem_insert_iff.mp hj with rfl | hj'
                        · have hd_sub_k : dom (restrict t k) ⊆ k := fun _ hx ↦ hdom_res hx
                          have hd_ω := finSeqs_dom_mem_omega hrt_k
                          have hk_ω := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htf) hk
                          rcases (isOrdinal_omega.mem hd_ω).mem_trichotomous
                              (isOrdinal_omega.mem hk_ω) with h1 | h2 | h3
                          · exact .inl h1
                          · exact .inr h2
                          · exact (ZFSet.mem_irrefl k (hd_sub_k h3)).elim
                        · exact .inl (hdom_res hj')
                      have hrr : restrict (restrict t k) j = restrict t j :=
                        ZFSet.ext fun z ↦ by
                          simp only [mem_restrict]
                          exact ⟨fun ⟨⟨h1, _⟩, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, i, hi, y, e⟩ ↦
                            ⟨⟨h1, i, hjk.elim
                              (fun hj'' ↦ (isOrdinal_omega.mem
                                (isOrdinal_omega.isTransitive _
                                  (finSeqs_dom_mem_omega htf) hk)).isTransitive j hj'' hi)
                              (fun ej ↦ ej ▸ hi), y, e⟩, i, hi, y, e⟩⟩
                      rw [hrr]; exact hall j (by
                        rcases hjk with hj'' | rfl
                        · exact ZFSet.mem_insert_of_mem _
                            ((isOrdinal_omega.mem
                              (finSeqs_dom_mem_omega htf)).isTransitive k hk hj'')
                        · exact ZFSet.mem_insert_of_mem _ hk) hdj⟩
                · exact .inl fun z hz ↦ by
                    have hrt_k := restrict_mem_finSeqs htf
                      ((isOrdinal_omega.mem (finSeqs_dom_mem_omega htf)).isTransitive _ hk)
                      (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htf) hk)
                    obtain ⟨_, _, hfrt⟩ := mem_finSeqs.mp hrt_k
                    obtain ⟨i, _, y, _, hz_eq⟩ := ZFSet.mem_prod.mp (hfrt.1 hz)
                    have hz1 : ZFSet.pair i y ∈ restrict t k := by rwa [← hz_eq]
                    have hik : i ∈ k := (pair_mem_restrict.mp hz1).2
                    have hi_ds : i ∈ dom s₀ := by
                      have ⟨j, hj, hjk⟩ : ∃ j ∈ dom s₀, j ∉ k := by
                        by_contra h
                        push Not at h
                        exact hds h
                      have hi_ω := isOrdinal_omega.isTransitive _
                        (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htf) hk) hik
                      have hj_ω := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs₀) hj
                      have hk_ord := isOrdinal_omega.mem
                        (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htf) hk)
                      rcases (isOrdinal_omega.mem hi_ω).mem_trichotomous
                          (isOrdinal_omega.mem hj_ω) with h1 | h2 | h3
                      · exact (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₀)).isTransitive j hj h1
                      · exact h2 ▸ hj
                      · exact (hjk (hk_ord.isTransitive i hik h3)).elim
                    obtain ⟨y0, hy0⟩ := mem_dom.mp hi_ds
                    rw [hz_eq]
                    obtain ⟨_, _, hft_fn⟩ := mem_finSeqs.mp htf
                    exact (isFunction_of_isFunc hft_fn).2
                      i y y0 (mem_restrict.mp hz1).1 (hst hy0) ▸ hy0,
            _, hTbad_stem.laver ZFSet.sep_subset⟩, _, hTbad_stem⟩
        -- Hit `𝒜` with `T_bad` in `W₁`!
        obtain ⟨a, ha, b, u, he, hqa_G1, himp⟩ :=
          fan_generic_hit_max_antichain hδ hres L htest_iff n hG₁n hTbad_P
            ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1 h𝒜max
        have hqa_B' := hqa_B ha he
        have hqa_ev := (hcode_W1 _ hqa_B' G₁ hG₁n hp').mp hqa_G1
        obtain ⟨Aqa, _, hEqa⟩ := hcode_ev _ hqa_B'
        by_cases hδu : δ ∈ dom u
        · have hT1 := hTa_W1 ha he hδu G₁ hG₁n hp'
          obtain ⟨Tc, _, hTc_b, hTc_1⟩ := himp hδu
          obtain ⟨sc, hsc⟩ := (F₁.mem_poset.mp hTc_b.mem_left).2
          have hsc_bad : sc ∈ T_bad := (F₁.le_iff.mp hTc_b).2.2 hsc.1
          have hsc_1 : sc ∈ val (normFilter Pₙ G₁) (apply (X n) (apply u δ)) :=
            (F₁.le_iff.mp hTc_1).2.2 hsc.1
          have hs0_sc : s₀ ⊆ sc := hsc.mono hTc_b hTbad_stem
          have hsa_sc : apply m (Capture.Trace.unpack (apply u δ)).1 ⊆ sc := hsc.mono hTc_1 hT1.2.1
          have hsc_fs : sc ∈ finSeqs ZFSet.omega.{u} := (ZFSet.mem_sep.mp hsc_bad).1
          have hneg_sc : evalCodeOn W₁ n (negCode (apply C_H sc)) z₁ := by
            rcases (ZFSet.mem_sep.mp hsc_bad).2 with hsub | ⟨_, hall⟩
            · have heq : sc = s₀ := ZFSet.ext fun z ↦ ⟨fun hz ↦ hsub hz, fun hz ↦ hs0_sc hz⟩
              rw [heq]; simpa [h0n] using hev0
            · simpa [hres_self hsc_fs] using hall (dom sc) (ZFSet.mem_insert _ _)
                (fun i hi ↦ let ⟨y, hy⟩ := mem_dom.mp hi; mem_dom.mpr ⟨y, hs0_sc hy⟩)
          obtain ⟨qs, hqsB, hqs_m, hqs_ev⟩ := (hT1.2.2 sc hsc_fs).mp hsc_1
          obtain ⟨CPa, hCPa_m, APa, _, hEPa, hAPa_eq⟩ := hPa_sub ha he hδu
          have hev_Pa : evalCodeOn W₁ n CPa z₁ := by
            by_contra hnPa
            have hW₀_eq_ro' : (s.middle.extend (roPoset P₀) (ro_generic_of hG₀).1).carrier = W₀ :=
              (ro_generic_of hG₀).2
            have hcast_np : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                {D : ZFSet.{u}}, V₁ = V₂ → ¬ Positive V₁ c.X (zfNat n) D →
                  ¬ Positive V₂ c.X (zfNat n) D := by rintro _ _ _ _ _ rfl; exact id
            have hcast_ev : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                {C z : ZFSet.{u}}, V₁ = V₂ → evalCodeOn V₁ n C z → evalCodeOn V₂ n C z := by
              rintro _ _ _ _ _ _ rfl; exact id
            have hcast_he : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                {C D : ZFSet.{u}}, V₁ = V₂ → HasEval V₁ c.X (zfNat n) C D →
                  HasEval V₂ c.X (zfNat n) C D := by rintro _ _ _ _ _ _ rfl; exact id
            let hG₁r_0n : IsGeneric (roPoset (S.iters (0 + n)).poset)
                (roFilter (S.iters (0 + n)).poset G₁) :=
              by simpa [h0n] using (ro_generic_of hG₁n).1
            have hnp_pa := hnonpos_g 0 n (roFilter P₀ G₀) (ro_generic_of hG₀).1
              (roFilter (S.iters (0 + n)).poset G₁) hG₁r_0n
              (by simpa [h0n] using (by rw [← hp']; exact projImage_roFilter_eq S n hG₁n))
              (negCode CPa) (tuples W₀ c.X (zfNat n) \ ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)))
              (hW₀_eq_ro'.symm ▸ negCode_mem hCPa_m)
              (hcast_he hW₀_eq_ro'.symm (by
                have htr := hasEval_trace hXW₀ hXsubW₀ (hasEval_negCode cantorRealsIn_mem hEPa)
                have hD_eq : (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ APa) ∩
                    tuples W₀ c.X (zfNat n) =
                    tuples W₀ c.X (zfNat n) \ ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)) :=
                  ZFSet.ext fun y ↦ by
                    have h' : y ∈ APa ∩ tuples W₀ c.X (zfNat n) ↔
                        y ∈ ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)) := by rw [hAPa_eq]
                    simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep] at h' ⊢
                    exact ⟨fun ⟨⟨_, hna⟩, hy⟩ ↦ ⟨hy, fun h'' ↦ hna (h'.mpr h'').1⟩,
                      fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
                        fun hA ↦ hnn (h'.mp ⟨hA, hy⟩)⟩, hy⟩⟩
                exact hD_eq ▸ htr))
              (hcast_np hW₀_eq_ro'.symm (by
                have hD_eq : tuples W₀ c.X (zfNat n) \ ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)) =
                    ZFSet.sep (fun y ↦ ¬ PaR u y) (tuples W₀ c.X (zfNat n)) := ZFSet.ext fun y ↦ by
                  simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
                  exact ⟨fun ⟨hy, hn'⟩ ↦ ⟨hy, fun hP ↦ hn' ⟨hy, hP⟩⟩,
                    fun ⟨hy, hn'⟩ ↦ ⟨hy, fun hP ↦ hn' hP.2⟩⟩
                exact hD_eq ▸ hPa_nonpos a ha b u he hδu))
            have hneg_pa := (evalCodeOn_negCode_lift h01 hCPa_m hEPa hz₁).mpr hnPa
            have hdrop : dropFirst 0 n (val (roFilter (S.iters (0 + n)).poset G₁)
                (iterZName S (0 + n))) = z₁ := by
              simpa [h0n] using dropFirst_zero_eq_fls cantorRealsIn_mem hz₁
            have hEq1 : (s.middle.extend Pₙ hG₁n).carrier =
                (s.middle.extend (roPoset (S.iters (0 + n)).poset) hG₁r_0n).carrier := by
              simpa [h0n] using (ro_generic_of hG₁n).2.symm
            exact hnp_pa (by rw [hdrop]; exact hcast_ev hEq1 hneg_pa)
          obtain ⟨Aqs, _, hEqs⟩ := hcode_ev qs hqsB
          have hEsc := (hCH sc hsc_fs).choose_spec.2.1
          let C_mid := pairInterCode W₀ n (codeOf qs) CPa
          let C_win := pairInterCode W₀ n (codeOf (ZFSet.pair b (restrict u δ))) C_mid
          have hCq_m := hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ hqa_B')
          have hCqs_m := hcode_mem_W₀ qs (TransitiveModel.trans hBM₀ hqsB)
          have he_mid := hasEval_pairInterCode cantorRealsIn_mem hCqs_m hCPa_m hEqs hEPa
          have he_win := hasEval_pairInterCode cantorRealsIn_mem hCq_m
            (pairInterCode_mem_cs n hCqs_m hCPa_m) hEqa he_mid
          have hev_win : evalCodeOn W₁ n C_win z₁ :=
            (evalCodeOn_pairInterCode_lift h01 hCq_m
              (pairInterCode_mem_cs n hCqs_m hCPa_m) hEqa he_mid).mpr
              ⟨hqa_ev, (evalCodeOn_pairInterCode_lift h01 hCqs_m hCPa_m
                hEqs hEPa).mpr ⟨hqs_ev, hev_Pa⟩⟩
          have hev_sc := hcode_sub hG₁n hp'
            (pairInterCode_mem_cs n hCq_m (pairInterCode_mem_cs n hCqs_m hCPa_m))
            (hCH_mem hsc_fs) he_win hEsc
            (fun y hy hmw ↦ by
              obtain ⟨h1, h23⟩ := ZFSet.mem_inter.mp hmw
              obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp h23
              have hpa_y : PaR u y := by
                have : y ∈ APa ∩ tuples W₀ c.X (zfNat n) ↔
                    y ∈ ZFSet.sep (PaR u) (tuples W₀ c.X (zfNat n)) := by
                  rw [hAPa_eq]
                exact (ZFSet.mem_sep.mp (this.mp (ZFSet.mem_inter.mpr ⟨h3, hy⟩))).2
              have hR : R_winR sc y := ⟨a, ha, b, u, he,
                (def_code_eval hEqa hXW₀ hXsubW₀ y hy).mp ((evalCodeOn_iff_of_hasEval hEqa).mpr h1),
                fun _ ↦ ⟨hsa_sc, ⟨qs, hqsB, hqs_m,
                  (def_code_eval hEqs hXW₀ hXsubW₀ y hy).mp
                    ((evalCodeOn_iff_of_hasEval hEqs).mpr h2)⟩,
                  hpa_y⟩⟩
              exact (hH_ev_iff hsc_fs hy).mpr (hH'_cl sc hsc_fs y hy (.inl hR))) hev_win
          exact (evalCodeOn_negCode_lift h01 (hCH_mem hsc_fs) hEsc hz₁).mp hneg_sc hev_sc
        · have hEs0 := (hCH s₀ hs₀).choose_spec.2.1
          have hev_s0 := hcode_sub hG₁n hp'
            (hcode_mem_W₀ _ (TransitiveModel.trans hBM₀ hqa_B')) (hCH_mem hs₀) hEqa hEs0
            (fun y hy h1 ↦ (hH_ev_iff hs₀ hy).mpr (hH'_cl s₀ hs₀ y hy (.inl ⟨a, ha, b, u, he,
              (def_code_eval hEqa hXW₀ hXsubW₀ y hy).mp ((evalCodeOn_iff_of_hasEval hEqa).mpr h1),
              fun h ↦ (hδu h).elim⟩))) hqa_ev
          exact (evalCodeOn_negCode_lift h01 (hCH_mem hs₀) hEs0 hz₁).mp
            (by simpa [h0n] using hev0) hev_s0
    have hEs₀_eq : ZFSet.sep (fun y ↦ ZFSet.pair s₀ y ∉ apply H' α') (tuples W₀ c.X (zfNat n)) =
        (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ As₀) ∩ tuples W₀ c.X (zfNat n) :=
      ZFSet.ext fun y ↦ by
      have h' : y ∈ As₀ ∩ tuples W₀ c.X (zfNat n) ↔
          y ∈ ZFSet.sep (fun y ↦ ZFSet.pair s₀ y ∈ apply H' α') (tuples W₀ c.X (zfNat n)) :=
        by rw [hAs₀_eq]
      simp only [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sdiff] at h' ⊢
      exact ⟨fun ⟨hy, hnn⟩ ↦ ⟨⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hy,
          fun h'' ↦ hnn (h'.mp ⟨h'', hy⟩).2⟩, hy⟩,
        fun ⟨⟨_, hnn⟩, hy⟩ ↦ ⟨hy, fun h'' ↦ hnn (h'.mpr ⟨hy, h''⟩).1⟩⟩
    exact hnp (hEs₀_eq ▸ hpos)
  -- Apply `avoids_nonpos_of_elem_ccc` to `B_bad s₀ ∈ N₀` for EVERY `s₀ ∈ finSeqs ω`.
  have hval_all : ∀ s₀ ∈ finSeqs ZFSet.omega.{u}, Value F₀ E_win s₀ x := fun s₀ hs₀ ↦ by
    let B_bad := ZFSet.sep (fun y ↦ ZFSet.pair s₀ y ∉ apply H' α') (tuples W₀ c.X (zfNat n))
    have hs₀_N₀ := finSeq_mem_elem hθW₀ hθRegW₀ hωθ hEl₀ h0N₀ hωN₀ hs₀
    have hBb_N₀ : B_bad ∈ N₀ := elem_sep_mem_of_HTheta_def hθW₀ hθRegW₀ hωθ hEl₀ hT₀_N₀
      (HThetaFormula.mem (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
        (HThetaTerm.apply hθW₀ hθRegW₀.1 (HThetaTerm.var 2) (HThetaTerm.var 3))).not
      (by have _ := hH'_m; have _ := hα'_m; have _ : s₀ ∈ W₀ := TransitiveModel.trans hfsW₀ hs₀
          zfdef [def_app, app_mem])
      [s₀, H', α'] (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hs₀_N₀
        · exact hH'_N₀
        · exact hα'_N₀) (fun _ _ ↦ by simp)
    obtain ⟨Bn, hBnN, hBnn, hBv⟩ := (mem_genericSubmodel_iff P₀ hG₀.one_mem).mp hBb_N₀
    have hx_not := avoids_nonpos_of_elem_ccc (S.cccs 0) hθM hθReg h1θ hEl
      (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N mp.pow_X_H hXN_c hG₀ hBnN hBnn
      (hBv.symm ▸ hBbad_np s₀ hs₀) hx hxd hxN
    have hxT₀ : x ∈ tuples W₀ c.X (zfNat n) := (mem_tuples hXW₀ hnw).mpr
      ⟨((mem_tuples hXM hnw).mp hx).1, ((mem_tuples hXM hnw).mp hx).2⟩
    have hmem_x : ZFSet.pair s₀ x ∈ apply H' α' := by
      by_contra hno
      exact hx_not (hBv.symm ▸ ZFSet.mem_sep.mpr ⟨hxT₀, hno⟩)
    exact hsound' α' (ZFSet.mem_insert _ _) s₀ hs₀ x hxT₀ hmem_x
  -- `D_x := { T ∈ F₀.poset.P | E_win T x } ∈ W₀` is dense in `F₀.poset`, so `K` hits it!
  let D_x := ZFSet.sep (fun T ↦ E_win T x) F₀.poset.P
  have hDx_m : D_x ∈ W₀ := sep_mem_of_definable
    (by have _ : x ∈ W₀ := hsub_W0 (TransitiveModel.trans (tuples_mem _ hXM _
          (TransitiveModel.trans omega_mem hnw)) hx); zfdef [hE_def])
    F₀.poset.P_mem
  have hDx_d : F₀.poset.IsDense D_x := fun T₀ hT₀ ↦ by
    obtain ⟨s₀, hs₀⟩ := (F₀.mem_poset.mp hT₀).2
    have hs₀_fs := (F₀.mem_poset.mp hT₀).1.2.1 hs₀.1
    obtain ⟨T₁, hT₁, _, hs₁, hd⟩ := hval_all s₀ hs₀_fs
    obtain ⟨hIntP, _⟩ := hs₀.inter hT₀ hs₁ hT₁
    have hInt_le₁ : F₀.poset.Le (T₀ ∩ T₁) T₁ :=
      F₀.le_iff.mpr ⟨hIntP, hT₁, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    have hInt_le₀ : F₀.poset.Le (T₀ ∩ T₁) T₀ :=
      F₀.le_iff.mpr ⟨hIntP, hT₀, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
    obtain ⟨T₂, hT₂, hT₂_le, hE₂⟩ := hd (T₀ ∩ T₁) hIntP hInt_le₁
    exact ⟨T₂, ZFSet.mem_sep.mpr ⟨hT₂, hE₂⟩, hT₂_le.trans hInt_le₀⟩
  have hF0_P_eq : F₀.poset.P = ((L 0).fan.system hG₀n).poset.P := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
        (hV : V₁ = V₂) (f : CaptureFan.System V₁), (castSys hV f).poset.P = f.poset.P := by
      rintro _ _ _ _ rfl _; rfl
    exact aux hW₀_eq_n _
  have hF0_le_iff : ∀ {T₁ T₂}, F₀.poset.Le T₁ T₂ ↔ ((L 0).fan.system hG₀n).poset.Le T₁ T₂ := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
        (hV : V₁ = V₂) (f : CaptureFan.System V₁) {T₁ T₂},
        (castSys hV f).poset.Le T₁ T₂ ↔ f.poset.Le T₁ T₂ := by
      rintro _ _ _ _ rfl _ _ _; rfl
    exact fun {T₁ T₂} ↦ aux hW₀_eq_n ((L 0).fan.system hG₀n)
  obtain ⟨T_hit, hThK, hThD⟩ := hK.meets_dense D_x (hW₀_eq_n.symm ▸ hDx_m)
    (fun T₀ hT₀ ↦ let ⟨T₂, hD, hle⟩ := hDx_d T₀ (hF0_P_eq.symm ▸ hT₀); ⟨T₂, hD, hF0_le_iff.mp hle⟩)
  obtain ⟨_, a, ha𝒜, b, u, he, hqa_ev, himp⟩ := (ZFSet.mem_sep.mp hThD).2
  have hqa_B' := hqa_B ha𝒜 he
  refine ⟨a, ⟨h𝒜max.1.1 (he ▸ ha𝒜), elemSubmodel_countable_subset hθM hθReg hωθ hEl h𝒜N h𝒜cnt ha𝒜,
    b, u, he, (hcode_W0 _ hqa_B').mpr hqa_ev, fun hδu ↦ ?_⟩, ha𝒜⟩
  have hu_p := (ZFSet.pair_mem_prod.mp (h𝒜max.1.1 (he ▸ ha𝒜))).2
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
    (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
  have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl
    (elemSubmodel_pair_proj_mem hθM hθReg hEl
      (he ▸ elemSubmodel_countable_subset hθM hθReg hωθ hEl h𝒜N h𝒜cnt ha𝒜)).2 hδN
  have hT_P := (evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim
    hLift hU0N hXN hEmb0N hemb_appN h0N hG₀ heu heuN hx hxd hxN hGx hbase hext hGx_m).1
  refine hK.upward hThK hT_P (hF0_le_iff.mp (F₀.le_iff.mpr ⟨hF0_P_eq.symm ▸ hK.subset hThK,
    hF0_P_eq.symm ▸ hT_P, fun t ht ↦ ?_⟩))
  have ht_fs := (F₀.mem_poset.mp (hF0_P_eq.symm ▸ hK.subset hThK)).1.2.1 ht
  obtain ⟨q, hqB, hqt, hp⟩ := (himp hδu _ ht).2
  have hxT₀ : x ∈ tuples W₀ c.X (zfNat n) := (mem_tuples hXW₀ hnw).mpr
    ⟨fun z hz ↦ by
      obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (((mem_tuples hXM hnw).mp hx).1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hv⟩, ((mem_tuples hXM hnw).mp hx).2⟩
  exact mem_evalLaverNice.mpr ⟨ht_fs, q,
    (hcode_W0 q hqB).mpr
      ((def_code_eval (hcode_ev q hqB).choose_spec.2 hXW₀ hXsubW₀ x hxT₀).mpr hp),
    hqt⟩

/-- Winning-tree hit for all `n : ℕ` (dispatching `n = 0` to `fan_winning_tree_hit_zero`
and `n > 0` to `fan_winning_tree_hit_pos`). -/
theorem fan_winning_tree_hit
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hres : ∀ k, restrict (S'.books k) δ = restrict (S.books k) δ)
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
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (hδ : δ ∈ s.base.κ)
    (hmN : m ∈ gm.middleSubmodel)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hUN0 : U 0 ∈ gm.middleSubmodel)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ k, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 k).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}} (hK : IsGeneric ((L 0).fan.system (normFilter_generic hG₀)).poset K)
    {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hbase : MatchesBase S n gm.middleSubmodel x G_x)
    (hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier, ∀ p, p ∈ G_x ↔ p ∈ g)
    {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel)
    (h𝒜max : (S'.iters n).poset.IsMaxAntichain 𝒜)
    (h𝒜cnt : IsCountableIn s.middle.carrier 𝒜) :
    ∃ a ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K, a ∈ 𝒜 := by
  cases n with
  | zero =>
    have h𝒜subN : 𝒜 ⊆ gm.middleSubmodel := elemSubmodel_countable_subset
      (s.ground_sub gm.theta_mem) mp.theta_reg_M
      (omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta) mp.elem.2.2 h𝒜N h𝒜cnt
    have hG₀N := elem_generic_inter (s.ground_sub gm.theta_mem) mp.theta_reg_M mp.aleph1_lt_theta
      mp.elem.2.2 (S.cccs 0) (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
    have hGx_eq : G_x = { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } := by
      ext p; constructor
      · intro hp
        have hpP := (hGx.subset p hp).1; have hpN := (hGx.subset p hp).2
        refine ⟨(hext p hpP hpN).mpr ⟨p, hp, ?_⟩, hpN⟩
        rw [S.apply_emb_zero 0 hpP]; exact (S.iters 0).poset.le_refl p hpP
      · rintro ⟨hpG, hpN⟩
        have hpP := hG₀.subset hpG
        obtain ⟨q, hqG, hqp⟩ := (hext p hpP hpN).mp hpG
        rw [S.apply_emb_zero 0 hpP] at hqp
        exact hGx.upward hqG hpP hpN hqp
    rw [hGx_eq]
    exact fan_winning_tree_hit_zero mp hδ hres L htest_iff hXN hG₀ hK h𝒜N h𝒜subN h𝒜max
  | succ k =>
    exact fan_winning_tree_hit_pos mp R hpow_P0 hres L hUn hfam hU_eq hLim hLift hnonpos_g htr
      hTr₀ htest_iff hδ hmN hU0N hUN0 hXN hEmb0N hemb_appN hG₀ hK (Nat.succ_pos k) hx hxd hxN hGx
      hbase hext hGx_m h𝒜N h𝒜max h𝒜cnt

end TopologyByExample.Forcing.CaptureWideModels
