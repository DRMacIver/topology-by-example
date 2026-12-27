/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.Basic

/-!
# The recursion for countable support iterations

An iteration is specified by definable operations which give at each stage names for the next poset.
Its conditions are functions with countable support. The set of conditions and its order are defined
together by recursion on the length.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section CSIteration

/-- Specification for a countable-support (CS) forcing iteration of length `κ` over `M : CTM`.
At each stage `β ∈ κ`, given the preceding forcing poset `(P_β, le_β)` (with top element `∅`),
`spec` supplies definable operations `(stageB, stageQP, stageQle, stageQone)` forming a
`ForcedPosetData M P_β`. -/
structure CSIterSpec (M : CTM.{u}) (κ : ZFSet.{u}) where
  κ_mem : κ ∈ M.carrier
  κ_ord : ZFSet.IsOrdinal κ
  /-- Stage ambient name-pool operation `β, P_β, le_β ↦ B_β`. -/
  stageB : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset carrier-name operation `β, P_β, le_β ↦ Q_P`. -/
  stageQP : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset order-name operation `β, P_β, le_β ↦ Q_le`. -/
  stageQle : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- Stage forced poset top-element-name operation `β, P_β, le_β ↦ Q_one`. -/
  stageQone : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  stageB_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageB β P le ∈ M.carrier
  stageQP_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQP β P le ∈ M.carrier
  stageQle_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQle β P le ∈ M.carrier
  stageQone_mem : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier →
    stageQone β P le ∈ M.carrier
  stageB_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageB (ρ 0) (ρ 1) (ρ 2))
  stageQP_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageQP (ρ 0) (ρ 1) (ρ 2))
  stageQle_def : DefinablePred M.carrier (fun ρ => ρ 3 = stageQle (ρ 0) (ρ 1) (ρ 2))
  stage_forced : ∀ (β : ZFSet.{u}), β ∈ κ → ∀ (P : ForcingPoset M.carrier), P.one = ∅ →
    ∃ Q : ForcedPosetData M P,
      Q.B = stageB β P.P P.le ∧ Q.qP = stageQP β P.P P.le ∧
      Q.qLe = stageQle β P.P P.le ∧ Q.qOne = stageQone β P.P P.le

/-- Existence of the ambient coordinate universe
`⋃ { spec.stageB β Pβ leβ | β ∈ α, (β, (Pβ, leβ)) ∈ r }` inside `M.carrier`. -/
theorem exists_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    ∃ U ∈ M.carrier, ∀ x, x ∈ U ↔
      IsFunction r ∧ ∃ β ∈ α, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        x ∈ spec.stageB β Pβ leβ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let Φ (β B : ZFSet.{u}) : Prop :=
    (IsFunction r ∧ ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
      ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧ B = spec.stageB β Pβ leβ) ∨
    (¬ (IsFunction r ∧ ∃ pr ∈ ran r, ZFSet.pair β pr ∈ r ∧ ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) ∧
      B = ∅)
  have hΦDef : Definable2 M.carrier Φ := by
    have hFnR : DefinablePred M.carrier (fun _ : ℕ → ZFSet.{u} => IsFunction r) :=
      ((Delta0Pred.isFunction hTrans hNe 0).spec hrM).toDefinable
    have hP1 : DefinablePred M.carrier (fun ρ =>
        ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ∃ pr ∈ M.carrier, pr = ZFSet.pair Pβ leβ ∧ ZFSet.pair (ρ 0) pr ∈ r ∧
          ρ 1 = spec.stageB (ρ 0) Pβ leβ) :=
      DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
          ((Delta0Pred.pair_mem_const hTrans hNe hrM 3 0).toDefinable.and
            (spec.stageB_def.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 4))))))
    have hP1' : Definable2 M.carrier (fun β B =>
        IsFunction r ∧ ∃ Pβ ∈ M.carrier, ∃ leβ ∈ M.carrier,
          ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧ B = spec.stageB β Pβ leβ) :=
      (hFnR.and hP1).of_iff fun ρ _ => and_congr_right fun _ =>
        exists_congr fun Pβ => and_congr_right fun hP => exists_congr fun leβ =>
          and_congr_right fun hLe =>
          ⟨fun ⟨pr, _, hpEq, h1, h2⟩ => ⟨hpEq ▸ h1, h2⟩,
           fun ⟨h1, h2⟩ => ⟨ZFSet.pair Pβ leβ, TransitiveModel.pair_mem hP hLe, rfl, h1, h2⟩⟩
    have hHasPair : DefinablePred M.carrier (fun ρ =>
        ∃ pr ∈ ran r, ZFSet.pair (ρ 0) pr ∈ r ∧ ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) :=
      (DefinablePred.bex_const hTrans (ran_mem hrM)
        ((Delta0Pred.pair_mem_const hTrans hNe hrM 1 0).toDefinable.and
          (DefinablePred.bex_pair_ 0 (Delta0Pred.eq hNe 0 0).toDefinable))).of_iff fun _ _ =>
        exists_congr fun _ => and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a, b, h, _⟩ => ⟨a, b, h⟩, fun ⟨a, b, h⟩ => ⟨a, b, h, rfl⟩⟩
    have hP2 : Definable2 M.carrier (fun β B =>
        ¬ (IsFunction r ∧ ∃ pr ∈ ran r, ZFSet.pair β pr ∈ r ∧
          ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ) ∧ B = ∅) :=
      (((hFnR.and hHasPair).not).and
        (PureDelta0.isEmpty 1).toPureFormula.toDefinablePred).of_iff fun _ _ => Iff.rfl
    exact (hP1'.or hP2).of_iff fun _ _ => Iff.rfl
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hΦDef hαM fun β hβ => by
    have hβM := hTrans hαM hβ
    by_cases h : IsFunction r ∧ ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r
    · obtain ⟨hrFn, Pβ, leβ, hMem⟩ := h
      have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem hrM) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM : Pβ ∈ M.carrier :=
        hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
      have hLeM : leβ ∈ M.carrier :=
        hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine ⟨spec.stageB β Pβ leβ, ⟨spec.stageB_mem β Pβ leβ hβM hPM hLeM,
        Or.inl ⟨hrFn, Pβ, hPM, leβ, hLeM, hMem, rfl⟩⟩, fun B ⟨_, hB⟩ => ?_⟩
      rcases hB with ⟨_, P', _, le', _, hMem', rfl⟩ | ⟨hNo, _⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 β _ _ hMem' hMem); rfl
      · exact (hNo ⟨hrFn, _, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl⟩).elim
    · refine ⟨∅, ⟨TransitiveModel.empty_mem M.carrier, Or.inr ⟨fun hYes => h ?_, rfl⟩⟩,
        fun B ⟨_, hB⟩ => ?_⟩
      · obtain ⟨hrFn, pr, _, hMem, Pβ, leβ, rfl⟩ := hYes; exact ⟨hrFn, Pβ, leβ, hMem⟩
      · rcases hB with ⟨hrFn, Pβ, _, leβ, _, hMem, _⟩ | ⟨_, rfl⟩
        · exact (h ⟨hrFn, Pβ, leβ, hMem⟩).elim
        · rfl
  refine ⟨ZFSet.sUnion S, TransitiveModel.sUnion_mem hSM, fun x => ?_⟩
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨B, hBS, hxB⟩
    obtain ⟨_, β, hβα, ⟨hrFn, Pβ, _, leβ, _, hMem, rfl⟩ | ⟨_, rfl⟩⟩ := (hSMem B).mp hBS
    · exact ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    · exact (ZFSet.notMem_empty x hxB).elim
  · rintro ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    have hβM := hTrans hαM hβα
    have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem hrM) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    exact ⟨spec.stageB β Pβ leβ, (hSMem _).mpr ⟨spec.stageB_mem β Pβ leβ hβM hPM hLeM,
      β, hβα, Or.inl ⟨hrFn, Pβ, hPM, leβ, hLeM, hMem, rfl⟩⟩, hxB⟩

/-- Ambient coordinate universe at stage `α` given recursion table `r`:
`⋃ { spec.stageB β Pβ leβ | β ∈ α, (β, (Pβ, leβ)) ∈ r }` (when `α, r ∈ M.carrier`). -/
def csIterStepU (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  open Classical in
  if h : α ∈ M.carrier ∧ r ∈ M.carrier then
    Classical.choose (exists_csIterStepU spec h.1 h.2)
  else ∅

theorem csIterStepU_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepU M spec α r ∈ M.carrier := by
  classical
  unfold csIterStepU
  simp only [hαM, hrM, and_self, ↓reduceDIte]
  exact (Classical.choose_spec (exists_csIterStepU spec hαM hrM)).1

theorem mem_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r x : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    x ∈ csIterStepU M spec α r ↔
      IsFunction r ∧ ∃ β ∈ α, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        x ∈ spec.stageB β Pβ leβ := by
  classical
  unfold csIterStepU
  simp only [hαM, hrM, and_self, ↓reduceDIte]
  exact (Classical.choose_spec (exists_csIterStepU spec hαM hrM)).2 x

theorem definable3_csIterStepU {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r u => u = csIterStepU M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFwd : DefinablePred M.carrier (fun ρ =>
      ∀ x ∈ ρ 2, IsFunction (ρ 1) ∧ ∃ β ∈ ρ 0, ∃ pr ∈ ran (ρ 1), ZFSet.pair β pr ∈ ρ 1 ∧
        ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ ∧ ∃ B ∈ M.carrier, B = spec.stageB β Pβ leβ ∧ x ∈ B) :=
    (DefinablePred.ball hTrans 2 ((Delta0Pred.isFunction hTrans hNe 2).toDefinable.and
      (DefinablePred.bex hTrans 1 (DefinablePred.bex_ran_ 3
        ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
          (DefinablePred.bex_pair_ 0 (DefinablePred.ex
            ((spec.stageB_def.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | _ => 0)).and
              (Delta0Pred.mem hNe 5 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBwd : DefinablePred M.carrier (fun ρ =>
      IsFunction (ρ 1) → ∀ β ∈ ρ 0, ∀ pr ∈ ran (ρ 1), ZFSet.pair β pr ∈ ρ 1 →
        ∀ Pβ leβ, pr = ZFSet.pair Pβ leβ → ∀ B ∈ M.carrier, B = spec.stageB β Pβ leβ →
          ∀ x ∈ B, x ∈ ρ 2) :=
    ((Delta0Pred.isFunction hTrans hNe 1).toDefinable.imp
      (DefinablePred.ball hTrans 0 (DefinablePred.ball_ran_ 2
        ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.imp
          (DefinablePred.ball_pair_ 0 (DefinablePred.all
            ((spec.stageB_def.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | _ => 0)).imp
              (DefinablePred.ball hTrans 0 (Delta0Pred.mem hNe 0 8).toDefinable)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hFwd.and hBwd).of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext x; rw [mem_csIterStepU spec (hρ 0) (hρ 1)]
    constructor
    · intro hx
      obtain ⟨hrFn, β, hβα, pr, _, hMem, Pβ, leβ, rfl, B, _, rfl, hxB⟩ := h1 x hx
      exact ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
    · rintro ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩
      have hβM := hTrans (hρ 0) hβα
      have hprM := hTrans (ran_mem (hρ 1)) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact h2 hrFn β hβα _ (mem_ran.mpr ⟨β, hMem⟩) hMem Pβ leβ rfl
        (spec.stageB β Pβ leβ) (spec.stageB_mem β Pβ leβ hβM hPM hLeM) rfl x hxB
  · intro heq; rw [heq]
    refine ⟨fun x hx => ?_, fun hrFn β hβα pr _ hMem Pβ leβ hpr B _ hB x hx => ?_⟩
    · obtain ⟨hrFn, β, hβα, Pβ, leβ, hMem, hxB⟩ := (mem_csIterStepU spec (hρ 0) (hρ 1)).mp hx
      have hβM := hTrans (hρ 0) hβα
      have hprM := hTrans (ran_mem (hρ 1)) (mem_ran.mpr ⟨β, hMem⟩)
      have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨hrFn, β, hβα, _, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl,
        spec.stageB β Pβ leβ, spec.stageB_mem β Pβ leβ hβM hPM hLeM, rfl, hxB⟩
    · subst hpr; subst hB
      exact (mem_csIterStepU spec (hρ 0) (hρ 1)).mpr ⟨hrFn, β, hβα, Pβ, leβ, hMem, hx⟩

/-- One step of the CS iteration construction (condition set `P_α`). -/
def csIterStepP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  letI : TransitiveModel M.carrier := M.model
  ZFSet.sep (fun p =>
    ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
      apply p β ∈ spec.stageB β Pβ leβ ∧
      UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ))
    (cntPartialFunsIn M.carrier α (csIterStepU M spec α r))

/-- One step of the CS iteration construction (ordering `le_α`). -/
def csIterStepLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  let Pα := csIterStepP M spec α r
  ZFSet.sep (fun pr => ∃ p' p, pr = ZFSet.pair p' p ∧ dom p ⊆ dom p' ∧
    ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
      UniformForcesMem M.carrier Pβ leβ (restrict p' β)
        (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ))
    (ZFSet.prod Pα Pα)

/-- Combined recursion step returning `pair P_α le_α`. -/
def csIterStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α r : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pair (csIterStepP M spec α r) (csIterStepLe M spec α r)

/-- `PureDelta0` characterization of `q = restrict p β` (`0=q, 1=p, 2=β`). -/
theorem pureDelta0_isRestrict (qIdx pIdx βIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ qIdx = restrict (ρ pIdx) (ρ βIdx)) := by
  have h1 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ qIdx, z ∈ ρ pIdx ∧ ∃ γ v, z = ZFSet.pair γ v ∧ γ ∈ ρ βIdx) :=
    PureDelta0.ball qIdx ((PureDelta0.mem 0 (pIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (βIdx + 3))))
  have h2 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ pIdx, ∀ γ v, z = ZFSet.pair γ v → γ ∈ ρ βIdx → z ∈ ρ qIdx) :=
    PureDelta0.ball pIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (βIdx + 3)).imp (PureDelta0.mem 2 (qIdx + 3))))
  refine (h1.and h2).of_iff fun ρ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext z; rw [mem_restrict]
    exact ⟨fun hz => let ⟨hp, γ, v, heq, hγ⟩ := hf z hz; ⟨hp, γ, hγ, v, heq⟩,
      fun ⟨hp, γ, hγ, v, heq⟩ => hb z hp γ v heq hγ⟩
  · intro heq; rw [heq]
    exact ⟨fun z hz => let ⟨hp, γ, hγ, v, heq'⟩ := mem_restrict.mp hz; ⟨hp, γ, v, heq', hγ⟩,
      fun z hp γ v heq' hγ => mem_restrict.mpr ⟨hp, γ, hγ, v, heq'⟩⟩

/-- Definability of `p ∈ csIterStepP M spec α r` (vars: `0=p, 1=α, 2=r`). -/
private theorem definable_csIterStepP_cond {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    DefinablePred M.carrier (fun ρ =>
      IsFunction (ρ 0) ∧
      ∀ β ∈ dom (ρ 0), ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 2 ∧
        apply (ρ 0) β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict (ρ 0) β) (apply (ρ 0) β)
          (spec.stageQP β Pβ leβ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hRestr : DefinablePred M.carrier (fun ρ => ρ 0 = restrict (ρ 8) (ρ 7)) :=
    (pureDelta0_isRestrict 0 8 7).toPureFormula.toDefinablePred
  have hBody : DefinablePred M.carrier (fun ρ =>
      ∀ β ∈ dom (ρ 0), ∃ pr ∈ ran (ρ 2), ZFSet.pair β pr ∈ ρ 2 ∧
        ∃ Pβ leβ, pr = ZFSet.pair Pβ leβ ∧
        ∃ v ∈ ran (ρ 0), ZFSet.pair β v ∈ ρ 0 ∧
        ∃ B ∈ M.carrier, B = spec.stageB β Pβ leβ ∧ v ∈ B ∧
        ∃ QP ∈ M.carrier, QP = spec.stageQP β Pβ leβ ∧
        ∃ p' ∈ M.carrier, p' = restrict (ρ 0) β ∧
          UniformForcesMem M.carrier Pβ leβ p' v QP) :=
    (DefinablePred.ball_dom_ 0 (DefinablePred.bex_ran_ 3
      ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
        (DefinablePred.bex_pair_ 0 (DefinablePred.bex_ran_ 4
          ((Delta0Pred.pair_mem hTrans hNe 4 0 5).toDefinable.and
            (DefinablePred.ex
              ((spec.stageB_def.reindex (fun | 0 => 5 | 1 => 3 | 2 => 2 | _ => 0)).and
                ((Delta0Pred.mem hNe 1 0).toDefinable.and
                  (DefinablePred.ex
                    ((spec.stageQP_def.reindex (fun | 0 => 6 | 1 => 4 | 2 => 3 | _ => 0)).and
                      (DefinablePred.ex
                        (hRestr.and (definable5_uniformForcesMem.reindex
                          (fun | 0 => 5 | 1 => 4 | 2 => 0 | 3 => 3 | _ => 1))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and hBody).of_iff fun ρ hρ =>
    and_congr_right fun hFn => forall_congr' fun β => imp_congr_right fun hβ => ?_
  have hβM : β ∈ M.carrier := hTrans (dom_mem (hρ 0)) hβ
  constructor
  · rintro ⟨pr, _, hMem, Pβ, leβ, rfl, v, _, hβv, B, _, rfl, hvB, QP, _, rfl, p', _, rfl, hUFM⟩
    have hvEq : apply (ρ 0) β = v := apply_eq_of_mem hFn hβv
    exact ⟨Pβ, leβ, hMem, hvEq.symm ▸ hvB, hvEq.symm ▸ hUFM⟩
  · rintro ⟨Pβ, leβ, hMem, hvB, hUFM⟩
    have hprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem (hρ 2)) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hβv : ZFSet.pair β (apply (ρ 0) β) ∈ ρ 0 := pair_apply_mem hFn hβ
    exact ⟨_, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl, apply (ρ 0) β, mem_ran.mpr ⟨β, hβv⟩, hβv,
      spec.stageB β Pβ leβ, spec.stageB_mem β Pβ leβ hβM hPM hLeM, rfl, hvB,
      spec.stageQP β Pβ leβ, spec.stageQP_mem β Pβ leβ hβM hPM hLeM, rfl,
      restrict (ρ 0) β, restrict_mem (hρ 0) hβM, rfl, hUFM⟩

/-- Definability of the ordering condition `(p', p) ∈ csIterStepLe M spec α r`
(vars: `0=pr, 1=α, 2=r`). -/
private theorem definable_csIterStepLe_cond {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    DefinablePred M.carrier (fun ρ =>
      ∃ p' p, ρ 0 = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 2 ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hOp0 := definable3_opairName (M := M.carrier) (TransitiveModel.empty_mem M.carrier)
  have hRestr : DefinablePred M.carrier (fun ρ => ρ 0 = restrict (ρ 10) (ρ 8)) :=
    (pureDelta0_isRestrict 0 10 8).toPureFormula.toDefinablePred
  have hDomSub : DefinablePred M.carrier (fun ρ => dom (ρ 0) ⊆ dom (ρ 1)) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).toPureFormula.toDefinablePred
  have hInner : DefinablePred M.carrier (fun ρ =>
      ∀ β ∈ dom (ρ 0), ∃ qpr ∈ ran (ρ 4), ZFSet.pair β qpr ∈ ρ 4 ∧
        ∃ Pβ leβ, qpr = ZFSet.pair Pβ leβ ∧
        ∃ v' ∈ ran (ρ 1), ZFSet.pair β v' ∈ ρ 1 ∧
        ∃ v ∈ ran (ρ 0), ZFSet.pair β v ∈ ρ 0 ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle β Pβ leβ ∧
        ∃ op ∈ M.carrier, op = opairName ∅ v' v ∧
        ∃ p0 ∈ M.carrier, p0 = restrict (ρ 1) β ∧
          UniformForcesMem M.carrier Pβ leβ p0 op Qle) :=
    (DefinablePred.ball_dom_ 0 (DefinablePred.bex_ran_ 5
      ((Delta0Pred.pair_mem hTrans hNe 1 0 6).toDefinable.and
        (DefinablePred.bex_pair_ 0 (DefinablePred.bex_ran_ 5
          ((Delta0Pred.pair_mem hTrans hNe 4 0 6).toDefinable.and
            (DefinablePred.bex_ran_ 5
              ((Delta0Pred.pair_mem hTrans hNe 5 0 6).toDefinable.and
                (DefinablePred.ex
                  ((spec.stageQle_def.reindex (fun | 0 => 6 | 1 => 4 | 2 => 3 | _ => 0)).and
                    (DefinablePred.ex
                      ((hOp0.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)).and
                        (DefinablePred.ex
                          (hRestr.and (definable5_uniformForcesMem.reindex
                            (fun | 0 => 6 | 1 => 5 | 2 => 0 | 3 => 1 | _ => 2)))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (DefinablePred.bex_pair_ 0
    ((Delta0Pred.isFunction hTrans hNe 1).toDefinable.and
      ((Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
        (hDomSub.and hInner)))).of_iff fun ρ hρ => ?_
  refine exists_congr fun p' => exists_congr fun p => and_congr_right fun hpr =>
    and_congr_right fun hp'Fn => and_congr_right fun hpFn => and_congr_right fun hSub =>
    forall_congr' fun β => imp_congr_right fun hβ => ?_
  have hp'M : p' ∈ M.carrier :=
    hTrans (hTrans (hpr ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hpM : p ∈ M.carrier :=
    hTrans (hTrans (hpr ▸ hρ 0) (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))
  have hβM : β ∈ M.carrier := hTrans (dom_mem hpM) hβ
  constructor
  · rintro ⟨_, _, hMem, Pβ, leβ, rfl, v', _, hβv', v, _, hβv, Qle, _, rfl, op, _, rfl,
      p0, _, rfl, hUFM⟩
    rw [← apply_eq_of_mem hp'Fn hβv', ← apply_eq_of_mem hpFn hβv] at hUFM
    exact ⟨Pβ, leβ, hMem, hUFM⟩
  · rintro ⟨Pβ, leβ, hMem, hUFM⟩
    have hqprM : ZFSet.pair Pβ leβ ∈ M.carrier := hTrans (ran_mem (hρ 2)) (mem_ran.mpr ⟨β, hMem⟩)
    have hPM := hTrans (hTrans hqprM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hLeM := hTrans (hTrans hqprM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    have hβv' : ZFSet.pair β (apply p' β) ∈ p' := pair_apply_mem hp'Fn (hSub hβ)
    have hβv : ZFSet.pair β (apply p β) ∈ p := pair_apply_mem hpFn hβ
    have hv'M := hTrans (ran_mem hp'M) (mem_ran.mpr ⟨β, hβv'⟩)
    have hvM := hTrans (ran_mem hpM) (mem_ran.mpr ⟨β, hβv⟩)
    exact ⟨_, mem_ran.mpr ⟨β, hMem⟩, hMem, Pβ, leβ, rfl, apply p' β, mem_ran.mpr ⟨β, hβv'⟩, hβv',
      apply p β, mem_ran.mpr ⟨β, hβv⟩, hβv,
      spec.stageQle β Pβ leβ, spec.stageQle_mem β Pβ leβ hβM hPM hLeM, rfl,
      opairName ∅ (apply p' β) (apply p β),
      opairName_mem (TransitiveModel.empty_mem M.carrier) hv'M hvM, rfl,
      restrict p' β, restrict_mem hp'M hβM, rfl, hUFM⟩

theorem csIterStepP_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepP M spec α r ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hUM := csIterStepU_mem spec hαM hrM
  have hCond : Definable1 M.carrier (fun p => IsFunction p ∧
      ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        apply p β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ)) :=
    (((definable_csIterStepP_cond spec).reindex
      (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hαM |>.spec hrM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEq : csIterStepP M spec α r = ZFSet.sep (fun p => IsFunction p ∧
      ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
        apply p β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β) (spec.stageQP β Pβ leβ))
      (cntPartialFunsIn M.carrier α (csIterStepU M spec α r)) := by
    ext p; simp only [csIterStepP, ZFSet.mem_sep]
    exact and_congr_right fun hp =>
      ⟨fun h => ⟨((mem_cntPartialFunsIn hαM hUM).mp hp).2.2.1, h⟩, fun h => h.2⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable hCond (cntPartialFunsIn_mem hαM hUM)

theorem csIterStepLe_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStepLe M spec α r ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hPM := csIterStepP_mem spec hαM hrM
  have hUM := csIterStepU_mem spec hαM hrM
  have hCond : Definable1 M.carrier (fun pr =>
      ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) :=
    (((definable_csIterStepLe_cond spec).reindex
      (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hαM |>.spec hrM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEq : csIterStepLe M spec α r = ZFSet.sep (fun pr =>
      ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
        ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ r ∧
          UniformForcesMem M.carrier Pβ leβ (restrict p' β)
            (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ))
      (ZFSet.prod (csIterStepP M spec α r) (csIterStepP M spec α r)) := by
    ext pr; simp only [csIterStepLe, ZFSet.mem_sep]
    refine and_congr_right fun hpr => ?_
    obtain ⟨p', hp', p, hp, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hp'Fn := ((mem_cntPartialFunsIn hαM hUM).mp (ZFSet.sep_subset hp')).2.2.1
    have hpFn := ((mem_cntPartialFunsIn hαM hUM).mp (ZFSet.sep_subset hp)).2.2.1
    constructor
    · rintro ⟨_, _, hEq', hSub, hAll⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      exact ⟨p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    · rintro ⟨_, _, hEq', _, _, hSub, hAll⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      exact ⟨p', p, rfl, hSub, hAll⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable hCond (TransitiveModel.prod_mem hPM hPM)

theorem csIterStep_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α r : ZFSet.{u}} (hαM : α ∈ M.carrier) (hrM : r ∈ M.carrier) :
    csIterStep M spec α r ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  TransitiveModel.pair_mem (csIterStepP_mem spec hαM hrM) (csIterStepLe_mem spec hαM hrM)

private theorem definable3_csIterStepP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r P => P = csIterStepP M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  -- Helper: `p ⊆ a × U ∧ IsCountableIn M (dom p)` (`0=p, 1=U, 2=α, 3=r, 4=P`)
  have hSubProd : DefinablePred M.carrier (fun ρ => ρ 0 ⊆ ZFSet.prod (ρ 2) (ρ 1)) :=
    (PureDelta0.ball 0 (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 5).and (PureDelta0.mem 0 4)))).toPureFormula.toDefinablePred.of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h z hz => let ⟨a, b, hab, ha, hb⟩ := h z hz
            hab ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          fun h z hz => let ⟨a, ha, b, hb, hab⟩ := ZFSet.mem_prod.mp (h hz); ⟨a, b, hab, ha, hb⟩⟩
  have hDomCnt : DefinablePred M.carrier (fun ρ => IsCountableIn M.carrier (dom (ρ 0))) :=
    (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
      (definable1_isCountableIn (M := M.carrier)))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, hd, h⟩ => hd ▸ h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  have hCondP := (definable_csIterStepP_cond spec).reindex (fun | 0 => 0 | 1 => 2 | _ => 3)
  have hMemPred : DefinablePred M.carrier (fun ρ =>
      ρ 0 ⊆ ZFSet.prod (ρ 2) (ρ 1) ∧ IsCountableIn M.carrier (dom (ρ 0)) ∧
      IsFunction (ρ 0) ∧ ∀ β ∈ dom (ρ 0), ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
        apply (ρ 0) β ∈ spec.stageB β Pβ leβ ∧
        UniformForcesMem M.carrier Pβ leβ (restrict (ρ 0) β) (apply (ρ 0) β)
          (spec.stageQP β Pβ leβ)) :=
    (hSubProd.and (hDomCnt.and hCondP)).of_iff fun _ _ => Iff.rfl
  -- `0=U, 1=α, 2=r, 3=P`
  have hEx : DefinablePred M.carrier (fun ρ =>
      ∃ U ∈ M.carrier, U = csIterStepU M spec (ρ 0) (ρ 1) ∧
        (∀ p ∈ ρ 2, p ⊆ ZFSet.prod (ρ 0) U ∧ IsCountableIn M.carrier (dom p) ∧
          IsFunction p ∧ ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
            apply p β ∈ spec.stageB β Pβ leβ ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β)
              (spec.stageQP β Pβ leβ)) ∧
        (∀ p ∈ M.carrier, (p ⊆ ZFSet.prod (ρ 0) U ∧ IsCountableIn M.carrier (dom p) ∧
          IsFunction p ∧ ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
            apply p β ∈ spec.stageB β Pβ leβ ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p β) (apply p β)
              (spec.stageQP β Pβ leβ)) → p ∈ ρ 2)) :=
    (DefinablePred.ex (((definable3_csIterStepU spec).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      ((DefinablePred.ball hTrans 3 hMemPred).and
        (DefinablePred.all (hMemPred.imp (Delta0Pred.mem hNe 0 4).toDefinable))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  have hUM := csIterStepU_mem spec (hρ 0) (hρ 1)
  constructor
  · rintro ⟨U, _, rfl, h1, h2⟩
    ext p; simp only [csIterStepP, ZFSet.mem_sep, mem_cntPartialFunsIn (hρ 0) hUM]
    constructor
    · intro hp
      obtain ⟨hSub, hCnt, hFn, hAll⟩ := h1 p hp
      exact ⟨⟨hTrans (hρ 2) hp, hSub, hFn, hCnt⟩, hAll⟩
    · rintro ⟨⟨hpM, hSub, hFn, hCnt⟩, hAll⟩
      exact h2 p hpM ⟨hSub, hCnt, hFn, hAll⟩
  · intro heq; rw [heq]
    refine ⟨csIterStepU M spec (ρ 0) (ρ 1), hUM, rfl, fun p hp => ?_, fun p hpM hpC => ?_⟩
    · obtain ⟨hpCnt, hAll⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨_, hSub, hFn, hCnt⟩ := (mem_cntPartialFunsIn (hρ 0) hUM).mp hpCnt
      exact ⟨hSub, hCnt, hFn, hAll⟩
    · obtain ⟨hSub, hCnt, hFn, hAll⟩ := hpC
      exact ZFSet.mem_sep.mpr ⟨(mem_cntPartialFunsIn (hρ 0) hUM).mpr ⟨hpM, hSub, hFn, hCnt⟩, hAll⟩

theorem definable3_csIterStep {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    Definable3 M.carrier (fun α r y => y = csIterStep M spec α r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  -- `0=L, 1=P, 2=α, 3=r, 4=y`
  have hCondLe := (definable_csIterStepLe_cond spec).reindex (fun | 0 => 0 | 1 => 3 | _ => 4)
  have hL1 : DefinablePred M.carrier (fun ρ =>
      ∀ pr ∈ ρ 0, (∃ p' ∈ ρ 1, ∃ p ∈ ρ 1, pr = ZFSet.pair p' p) ∧
        ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
          ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p' β)
              (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) :=
    (DefinablePred.ball hTrans 0
      ((DefinablePred.bex hTrans 2 (DefinablePred.bex hTrans 3
        (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable)).and hCondLe)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- `0=pr, 1=p, 2=p', 3=L, 4=P, 5=α, 6=r, 7=y`
  have hCondLe2 := (definable_csIterStepLe_cond spec).reindex (fun | 0 => 0 | 1 => 5 | _ => 6)
  have hL2 : DefinablePred M.carrier (fun ρ =>
      ∀ p' ∈ ρ 1, ∀ p ∈ ρ 1, ∀ pr ∈ M.carrier, pr = ZFSet.pair p' p →
        (∃ p'₁ p₁, pr = ZFSet.pair p'₁ p₁ ∧ IsFunction p'₁ ∧ IsFunction p₁ ∧ dom p₁ ⊆ dom p'₁ ∧
          ∀ β ∈ dom p₁, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 3 ∧
            UniformForcesMem M.carrier Pβ leβ (restrict p'₁ β)
              (opairName ∅ (apply p'₁ β) (apply p₁ β)) (spec.stageQle β Pβ leβ)) →
        pr ∈ ρ 0) :=
    (DefinablePred.ball hTrans 1 (DefinablePred.ball hTrans 2 (DefinablePred.all
      ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.imp
        (hCondLe2.imp (Delta0Pred.mem hNe 0 3).toDefinable))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M.carrier (fun ρ =>
      ∃ P ∈ M.carrier, ∃ L ∈ M.carrier, ρ 2 = ZFSet.pair P L ∧
        P = csIterStepP M spec (ρ 0) (ρ 1) ∧
        (∀ pr ∈ L, (∃ p' ∈ P, ∃ p ∈ P, pr = ZFSet.pair p' p) ∧
          ∃ p' p, pr = ZFSet.pair p' p ∧ IsFunction p' ∧ IsFunction p ∧ dom p ⊆ dom p' ∧
            ∀ β ∈ dom p, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
              UniformForcesMem M.carrier Pβ leβ (restrict p' β)
                (opairName ∅ (apply p' β) (apply p β)) (spec.stageQle β Pβ leβ)) ∧
        (∀ p' ∈ P, ∀ p ∈ P, ∀ pr ∈ M.carrier, pr = ZFSet.pair p' p →
          (∃ p'₁ p₁, pr = ZFSet.pair p'₁ p₁ ∧ IsFunction p'₁ ∧ IsFunction p₁ ∧ dom p₁ ⊆ dom p'₁ ∧
            ∀ β ∈ dom p₁, ∃ Pβ leβ, ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ ρ 1 ∧
              UniformForcesMem M.carrier Pβ leβ (restrict p'₁ β)
                (opairName ∅ (apply p'₁ β) (apply p₁ β)) (spec.stageQle β Pβ leβ)) →
          pr ∈ L)) :=
    (DefinablePred.ex (DefinablePred.ex
      ((Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable.and
        (((definable3_csIterStepP spec).reindex (fun | 0 => 2 | 1 => 3 | _ => 1)).and
          (hL1.and hL2))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ => ?_
  have hPM := csIterStepP_mem spec (hρ 0) (hρ 1)
  have hLM := csIterStepLe_mem spec (hρ 0) (hρ 1)
  have hUM := csIterStepU_mem spec (hρ 0) (hρ 1)
  constructor
  · rintro ⟨P, _, L, _, hy, rfl, h1, h2⟩
    have hLEq : L = csIterStepLe M spec (ρ 0) (ρ 1) := by
      ext pr; simp only [csIterStepLe, ZFSet.mem_sep]
      constructor
      · intro hpr
        obtain ⟨⟨p', hp', p, hp, rfl⟩, _, _, hEq, _, _, hSub, hAll⟩ := h1 pr hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hp⟩, p', p, rfl, hSub, hAll⟩
      · rintro ⟨hProd, p', p, rfl, hSub, hAll⟩
        obtain ⟨hp', hp⟩ := ZFSet.pair_mem_prod.mp hProd
        have hp'Fn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
          (ZFSet.sep_subset (show p' ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp'))).2.2.1
        have hpFn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
          (ZFSet.sep_subset (show p ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp))).2.2.1
        exact h2 p' hp' p hp _ (TransitiveModel.pair_mem (hTrans hPM hp') (hTrans hPM hp)) rfl
          ⟨p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    rw [hy, hLEq]; rfl
  · intro hy
    refine ⟨csIterStepP M spec (ρ 0) (ρ 1), hPM, csIterStepLe M spec (ρ 0) (ρ 1), hLM, hy, rfl,
      fun pr hpr => ?_, fun p' hp' p hp pr _ hEqP hC => ?_⟩
    · unfold csIterStepLe at hpr
      obtain ⟨hProd, p', p, rfl, hSub, hAll⟩ := ZFSet.mem_sep.mp hpr
      obtain ⟨hp', hp⟩ := ZFSet.pair_mem_prod.mp hProd
      have hp'Fn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
        (ZFSet.sep_subset (show p' ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp'))).2.2.1
      have hpFn := ((mem_cntPartialFunsIn (hρ 0) hUM).mp
        (ZFSet.sep_subset (show p ∈ csIterStepP M spec (ρ 0) (ρ 1) from hp))).2.2.1
      exact ⟨⟨p', hp', p, hp, rfl⟩, p', p, rfl, hp'Fn, hpFn, hSub, hAll⟩
    · subst hEqP
      obtain ⟨_, _, hEq, _, _, hSub, hAll⟩ := hC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      unfold csIterStepLe
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hp⟩, p', p, rfl, hSub, hAll⟩

/-- The function `α ↦ (P_α, le_α)` for `α ∈ insert κ κ` (i.e. `α ≤ κ`). -/
def csIterGraph (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : ZFSet.{u} :=
  wfRecGraph (csIterStep M spec) (insert κ κ)

theorem csIterGraph_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    csIterGraph M spec ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  wfRecGraph_mem (fun _ hα _ hr => csIterStep_mem spec hα hr) (definable3_csIterStep spec)
    (TransitiveModel.insert_mem spec.κ_mem spec.κ_mem)

/-- The condition set `P_α` at stage `α` of the CS iteration. -/
def csIterP (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) : ZFSet.{u} :=
  csIterStepP M spec α (wfRecGraph (csIterStep M spec) α)

/-- The ordering `le_α` at stage `α` of the CS iteration. -/
def csIterLe (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) : ZFSet.{u} :=
  csIterStepLe M spec α (wfRecGraph (csIterStep M spec) α)

theorem wfRec_csIterStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (α : ZFSet.{u}) :
    wfRec (csIterStep M spec) α = ZFSet.pair (csIterP M spec α) (csIterLe M spec α) := by
  rw [wfRec_eq]; rfl

theorem pair_mem_wfRecGraph_csIter {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α β Pβ leβ : ZFSet.{u}} :
    ZFSet.pair β (ZFSet.pair Pβ leβ) ∈ wfRecGraph (csIterStep M spec) α ↔
      β ∈ α ∧ Pβ = csIterP M spec β ∧ leβ = csIterLe M spec β := by
  rw [mem_wfRecGraph]
  constructor
  · rintro ⟨β', hβ', hp⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp hp
    rw [wfRec_csIterStep] at h2
    obtain ⟨hP, hLe⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hβ', hP, hLe⟩
  · rintro ⟨hβ, rfl, rfl⟩
    exact ⟨β, hβ, by rw [wfRec_csIterStep]⟩

theorem csIterP_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : csIterP M spec α ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  csIterStepP_mem spec hαM
    (wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM)

theorem csIterLe_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : csIterLe M spec α ∈ M.carrier :=
  have : TransitiveModel M.carrier := M.model
  csIterStepLe_mem spec hαM
    (wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM)

/-- Characterization of `p ∈ csIterP M spec α` using `UniformForcesMem`. -/
theorem mem_csIterP_raw {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    p ∈ csIterP M spec α ↔
      p ∈ M.carrier ∧ IsFunction p ∧ dom p ⊆ α ∧ IsCountableIn M.carrier (dom p) ∧
      ∀ β ∈ dom p,
        apply p β ∈ spec.stageB β (csIterP M spec β) (csIterLe M spec β) ∧
        UniformForcesMem M.carrier (csIterP M spec β) (csIterLe M spec β)
          (restrict p β) (apply p β) (spec.stageQP β (csIterP M spec β) (csIterLe M spec β)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hrM : wfRecGraph (csIterStep M spec) α ∈ M.carrier :=
    wfRecGraph_mem (fun _ hx _ hr => csIterStep_mem spec hx hr) (definable3_csIterStep spec) hαM
  have hUM := csIterStepU_mem spec hαM hrM
  have hrFn : IsFunction (wfRecGraph (csIterStep M spec) α) :=
    ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec (csIterStep M spec) y, hy⟩,
     fun _ _ _ h1 h2 => by
       obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact congrArg (wfRec (csIterStep M spec)) hEq⟩
  unfold csIterP csIterStepP
  rw [ZFSet.mem_sep, mem_cntPartialFunsIn hαM hUM]
  constructor
  · rintro ⟨⟨hpM, hpSub, hpFn, hpCnt⟩, hAll⟩
    have hDomSub : dom p ⊆ α := fun β hβ => by
      obtain ⟨v, hβv⟩ := mem_dom.mp hβ; exact (ZFSet.pair_mem_prod.mp (hpSub hβv)).1
    refine ⟨hpM, hpFn, hDomSub, hpCnt, fun β hβ => ?_⟩
    obtain ⟨Pβ, leβ, hMem, hB, hUFM⟩ := hAll β hβ
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hMem
    exact ⟨hB, hUFM⟩
  · rintro ⟨hpM, hpFn, hDomSub, hpCnt, hAll⟩
    have hpSub : p ⊆ ZFSet.prod α (csIterStepU M spec α (wfRecGraph (csIterStep M spec) α)) := by
      intro z hz
      obtain ⟨β, v, rfl⟩ := hpFn.1 z hz
      have hβd : β ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hveq : apply p β = v := apply_eq_of_mem hpFn hz
      refine ZFSet.pair_mem_prod.mpr ⟨hDomSub hβd, (mem_csIterStepU spec hαM hrM).mpr
        ⟨hrFn, β, hDomSub hβd, csIterP M spec β, csIterLe M spec β,
          (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβd, rfl, rfl⟩,
          hveq ▸ (hAll β hβd).1⟩⟩
    exact ⟨⟨hpM, hpSub, hpFn, hpCnt⟩, fun β hβ =>
      ⟨csIterP M spec β, csIterLe M spec β,
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβ, rfl, rfl⟩, hAll β hβ⟩⟩

/-- Characterization of `(p', p) ∈ csIterLe M spec α` using `UniformForcesMem`. -/
theorem mem_csIterLe_raw {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α p' p : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    ZFSet.pair p' p ∈ csIterLe M spec α ↔
      p' ∈ csIterP M spec α ∧ p ∈ csIterP M spec α ∧ dom p ⊆ dom p' ∧
      ∀ β ∈ dom p,
        UniformForcesMem M.carrier (csIterP M spec β) (csIterLe M spec β) (restrict p' β)
          (opairName ∅ (apply p' β) (apply p β))
          (spec.stageQle β (csIterP M spec β) (csIterLe M spec β)) := by
  unfold csIterLe csIterStepLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp', hp⟩, _, _, hEq, hSub, hAll⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨hp', hp, hSub, fun β hβ => ?_⟩
    obtain ⟨Pβ, leβ, hMem, hUFM⟩ := hAll β hβ
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hMem
    exact hUFM
  · rintro ⟨hp', hp, hSub, hAll⟩
    have hDomSub := ((mem_csIterP_raw spec hαM).mp hp).2.2.1
    exact ⟨⟨hp', hp⟩, p', p, rfl, hSub, fun β hβ =>
      ⟨csIterP M spec β, csIterLe M spec β,
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hDomSub hβ, rfl, rfl⟩, hAll β hβ⟩⟩

theorem empty_mem_csIterP {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) : (∅ : ZFSet.{u}) ∈ csIterP M spec α := by
  have : TransitiveModel M.carrier := M.model
  rw [mem_csIterP_raw spec hαM]
  have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
      exists_const]
  refine ⟨TransitiveModel.empty_mem M.carrier,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
    by rw [hDom0]; exact fun _ h => (ZFSet.notMem_empty _ h).elim,
    by rw [hDom0]; exact isCountableIn_empty,
    fun _ h => (ZFSet.notMem_empty _ (hDom0 ▸ h)).elim⟩

theorem csIterP_mono {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβM : β ∈ M.carrier) (hαM : α ∈ M.carrier) (hβα : β ⊆ α) :
    csIterP M spec β ⊆ csIterP M spec α := fun p hp => by
  obtain ⟨hpM, hpFn, hDom, hCnt, hAll⟩ := (mem_csIterP_raw spec hβM).mp hp
  exact (mem_csIterP_raw spec hαM).mpr ⟨hpM, hpFn, fun γ hγ => hβα (hDom hγ), hCnt, hAll⟩

theorem csIterP_restrict_mem {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α p : ZFSet.{u}} (hβOrd : ZFSet.IsOrdinal β) (hβM : β ∈ M.carrier) (hαM : α ∈ M.carrier)
    (hp : p ∈ csIterP M spec α) : restrict p β ∈ csIterP M spec β := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨hpM, hpFn, _, hCnt, hAll⟩ := (mem_csIterP_raw spec hαM).mp hp
  have hRM := restrict_mem hpM hβM
  have hRFn : IsFunction (restrict p β) :=
    ⟨fun z hz => hpFn.1 z (mem_restrict.mp hz).1,
     fun x y₁ y₂ h1 h2 => hpFn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomSub : dom (restrict p β) ⊆ β := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨_, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
    exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'β
  have hDomSubP : dom (restrict p β) ⊆ dom p := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
  refine (mem_csIterP_raw spec hβM).mpr ⟨hRM, hRFn, hDomSub,
    isCountableIn_of_subset (dom_mem hRM) (dom_mem hpM) hDomSubP hCnt, fun γ hγ => ?_⟩
  have hγβ : γ ∈ β := hDomSub hγ
  have hγSub : γ ⊆ β := hβOrd.isTransitive γ hγβ
  have hAppEq : apply (restrict p β) γ = apply p γ :=
    apply_eq_of_mem hpFn (mem_restrict.mp (pair_apply_mem hRFn hγ)).1 |>.symm
  rw [restrict_restrict_of_subset hγSub, hAppEq]
  exact hAll γ (hDomSubP hγ)

/-- For every stage `α ≤ κ` the order `csIterLe M spec α` is reflexive on `csIterP M spec α` and
transitive. -/
theorem csIter_isPreorder_all {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) :
    ∀ α ∈ insert κ κ,
      (∀ p ∈ csIterP M spec α, ZFSet.pair p p ∈ csIterLe M spec α) ∧
      (∀ p₁ p₂ p₃, ZFSet.pair p₁ p₂ ∈ csIterLe M spec α →
        ZFSet.pair p₂ p₃ ∈ csIterLe M spec α → ZFSet.pair p₁ p₃ ∈ csIterLe M spec α) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert κ κ →
      (∀ p ∈ csIterP M spec γ, ZFSet.pair p p ∈ csIterLe M spec γ) ∧
      (∀ p₁ p₂ p₃, ZFSet.pair p₁ p₂ ∈ csIterLe M spec γ →
        ZFSet.pair p₂ p₃ ∈ csIterLe M spec γ → ZFSet.pair p₁ p₃ ∈ csIterLe M spec γ))
    α (fun α ih hα => ?_) hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact spec.κ_mem
    · exact hTrans spec.κ_mem hακ
  have hαSub : α ⊆ κ := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
    · exact fun _ h => h
    · exact spec.κ_ord.isTransitive α hακ
  -- For any `β ∈ α`, we have `P_β : ForcingPoset M.carrier` by IH!
  let mkPoset : ∀ {β}, β ∈ α → ForcingPoset M.carrier := fun {β} hβα =>
    let hβκ : β ∈ κ := hαSub hβα
    let hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let ⟨hReflβ, hTransβ⟩ := ih β hβα (ZFSet.mem_insert_of_mem _ hβκ)
    { P := csIterP M spec β
      le := csIterLe M spec β
      one := ∅
      P_mem := csIterP_mem spec hβM
      le_mem := csIterLe_mem spec hβM
      one_mem := TransitiveModel.empty_mem M.carrier
      one_mem_P := empty_mem_csIterP spec hβM
      le_subset := by unfold csIterLe csIterStepLe; exact ZFSet.sep_subset
      le_refl := hReflβ
      le_trans := fun _ _ _ => hTransβ _ _ _
      le_one := fun p hp => (mem_csIterLe_raw spec hβM).mpr
        ⟨hp, empty_mem_csIterP spec hβM, fun z hz => by
          obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim,
         fun z hz => by obtain ⟨v, hzv⟩ := mem_dom.mp hz; exact (ZFSet.notMem_empty _ hzv).elim⟩ }
  constructor
  · intro p hp
    obtain ⟨hpM, hpFn, hDomSub, _, hAll⟩ := (mem_csIterP_raw spec hαM).mp hp
    refine (mem_csIterLe_raw spec hαM).mpr ⟨hp, hp, fun _ h => h, fun β hβ => ?_⟩
    have hβα : β ∈ α := hDomSub hβ
    have hβκ : β ∈ κ := hαSub hβα
    have hβOrd : ZFSet.IsOrdinal β := spec.κ_ord.mem hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := mkPoset hβα
    obtain ⟨Qβ, hQB, hQQP, hQQle, _⟩ := spec.stage_forced β hβκ Pβ rfl
    have hrPβ : restrict p β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp
    have hrM : restrict p β ∈ M.carrier := hTrans Pβ.P_mem hrPβ
    have hvB : apply p β ∈ Qβ.B := hQB ▸ (hAll β hβ).1
    have hvM : apply p β ∈ M.carrier := hTrans Qβ.B_mem hvB
    have hMemF : ForcesMem Pβ (restrict p β) (apply p β) Qβ.qP := by
      rw [hQQP]
      exact (uniformForcesMem_iff_forcesMem Pβ hrM hvM
        (spec.stageQP_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll β hβ).2
    rw [← hQQle]
    refine (uniformForcesMem_iff_forcesMem Pβ hrM
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hvM hvM) Qβ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pβ hrPβ
      (opairName_mem Pβ.one_mem hvM hvM) Qβ.Q_le_mem
      (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hvB) (Qβ.B_names _ hvB)) Qβ.Q_le_name]
    intro G hG hrG
    rw [val_opairName hG.one_mem, ← Qβ.eval_le hG]
    exact (Qβ.eval hG).le_refl _ (by
      rw [Qβ.eval_P hG]
      exact (truth_mem hG hvM Qβ.Q_P_mem (Qβ.B_names _ hvB) Qβ.Q_P_name).mpr ⟨_, hrG, hMemF⟩)
  · intro p₁ p₂ p₃ h12 h23
    obtain ⟨hp₁, hp₂, hSub12, hAll12⟩ := (mem_csIterLe_raw spec hαM).mp h12
    obtain ⟨_, hp₃, hSub23, hAll23⟩ := (mem_csIterLe_raw spec hαM).mp h23
    have hp₁Spec := (mem_csIterP_raw spec hαM).mp hp₁
    have hp₂Spec := (mem_csIterP_raw spec hαM).mp hp₂
    have hp₃Spec := (mem_csIterP_raw spec hαM).mp hp₃
    refine (mem_csIterLe_raw spec hαM).mpr
      ⟨hp₁, hp₃, fun β hβ => hSub12 (hSub23 hβ), fun β hβ => ?_⟩
    have hβα : β ∈ α := hp₃Spec.2.2.1 hβ
    have hβκ : β ∈ κ := hαSub hβα
    have hβOrd : ZFSet.IsOrdinal β := spec.κ_ord.mem hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    let Pβ := mkPoset hβα
    obtain ⟨Qβ, hQB, _, hQQle, _⟩ := spec.stage_forced β hβκ Pβ rfl
    have hr₁ : restrict p₁ β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp₁
    have hr₂ : restrict p₂ β ∈ Pβ.P := csIterP_restrict_mem spec hβOrd hβM hαM hp₂
    -- `restrict p₁ β ≤_β restrict p₂ β`:
    have hr12 : Pβ.Le (restrict p₁ β) (restrict p₂ β) := by
      refine (mem_csIterLe_raw spec hβM).mpr ⟨hr₁, hr₂, fun γ hγ => ?_, fun γ hγ => ?_⟩
      · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
        obtain ⟨hγv2, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hγ1 : γ ∈ dom p₁ := hSub12 (mem_dom.mpr ⟨v, hγv2⟩)
        exact mem_dom.mpr ⟨apply p₁ γ, mem_restrict.mpr
          ⟨pair_apply_mem hp₁Spec.2.1 hγ1, γ, hγ'β, apply p₁ γ, rfl⟩⟩
      · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
        obtain ⟨hγv2, γ', hγ'β, v', hEq⟩ := mem_restrict.mp hγv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        have hγd2 : γ ∈ dom p₂ := mem_dom.mpr ⟨v, hγv2⟩
        have hγd1 : γ ∈ dom p₁ := hSub12 hγd2
        have hγSub : γ ⊆ β := hβOrd.isTransitive γ hγ'β
        have ha1 : apply (restrict p₁ β) γ = apply p₁ γ :=
          apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr₁).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hp₁Spec.2.1 hγd1, γ, hγ'β, apply p₁ γ, rfl⟩)
        have ha2 : apply (restrict p₂ β) γ = apply p₂ γ :=
          apply_eq_of_mem ((mem_csIterP_raw spec hβM).mp hr₂).2.1
            (mem_restrict.mpr ⟨pair_apply_mem hp₂Spec.2.1 hγd2, γ, hγ'β, apply p₂ γ, rfl⟩)
        rw [restrict_restrict_of_subset hγSub, ha1, ha2]
        exact hAll12 γ hγd2
    have hv₁B : apply p₁ β ∈ Qβ.B := hQB ▸ (hp₁Spec.2.2.2.2 β (hSub12 (hSub23 hβ))).1
    have hv₂B : apply p₂ β ∈ Qβ.B := hQB ▸ (hp₂Spec.2.2.2.2 β (hSub23 hβ)).1
    have hv₃B : apply p₃ β ∈ Qβ.B := hQB ▸ (hp₃Spec.2.2.2.2 β hβ).1
    have hv₁M := hTrans Qβ.B_mem hv₁B
    have hv₂M := hTrans Qβ.B_mem hv₂B
    have hv₃M := hTrans Qβ.B_mem hv₃B
    have hr₁M := hTrans Pβ.P_mem hr₁
    have hr₂M := hTrans Pβ.P_mem hr₂
    have hF12 : ForcesMem Pβ (restrict p₁ β) (opairName ∅ (apply p₁ β) (apply p₂ β)) Qβ.qLe := by
      rw [hQQle]
      exact (uniformForcesMem_iff_forcesMem Pβ hr₁M
        (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₁M hv₂M)
        (spec.stageQle_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll12 β (hSub23 hβ))
    have hF23 : ForcesMem Pβ (restrict p₂ β) (opairName ∅ (apply p₂ β) (apply p₃ β)) Qβ.qLe := by
      rw [hQQle]
      exact (uniformForcesMem_iff_forcesMem Pβ hr₂M
        (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₂M hv₃M)
        (spec.stageQle_mem β Pβ.P Pβ.le hβM Pβ.P_mem Pβ.le_mem)).mp (hAll23 β hβ)
    rw [← hQQle]
    refine (uniformForcesMem_iff_forcesMem Pβ hr₁M
      (opairName_mem (TransitiveModel.empty_mem M.carrier) hv₁M hv₃M) Qβ.Q_le_mem).mpr ?_
    rw [forcesMem_iff_forall_generic M Pβ hr₁
      (opairName_mem Pβ.one_mem hv₁M hv₃M) Qβ.Q_le_mem
      (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₁B) (Qβ.B_names _ hv₃B)) Qβ.Q_le_name]
    intro G hG hr₁G
    have hr₂G : restrict p₂ β ∈ G := hG.upward hr₁G hr₂ hr12
    have hG12 : (Qβ.eval hG).Le (val G (apply p₁ β)) (val G (apply p₂ β)) := by
      change ZFSet.pair (val G (apply p₁ β)) (val G (apply p₂ β)) ∈ (Qβ.eval hG).le
      rw [Qβ.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem Pβ.one_mem hv₁M hv₂M) Qβ.Q_le_mem
        (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₁B) (Qβ.B_names _ hv₂B)) Qβ.Q_le_name).mpr
        ⟨_, hr₁G, hF12⟩
    have hG23 : (Qβ.eval hG).Le (val G (apply p₂ β)) (val G (apply p₃ β)) := by
      change ZFSet.pair (val G (apply p₂ β)) (val G (apply p₃ β)) ∈ (Qβ.eval hG).le
      rw [Qβ.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem Pβ.one_mem hv₂M hv₃M) Qβ.Q_le_mem
        (isName_opairName Pβ.one_mem_P (Qβ.B_names _ hv₂B) (Qβ.B_names _ hv₃B)) Qβ.Q_le_name).mpr
        ⟨_, hr₂G, hF23⟩
    rw [val_opairName hG.one_mem, ← Qβ.eval_le hG]
    exact hG12.trans hG23

end CSIteration

end TopologyByExample.Forcing
