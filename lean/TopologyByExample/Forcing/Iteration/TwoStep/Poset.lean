/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# The two-step iteration

A name for a poset in the extension by a first poset gives the two-step iteration. A generic
filter of it consists of a generic filter of the first poset and one of the second.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TwoStepProper

/-- Names `qP`, `qLe`, `qOne` for a forcing poset in the extension by `P`, together with a set
`B ∈ M` of `P`-names such that every name forced by `r ∈ P` into `qP` is forced by `r` to be equal
to a member of `B`. -/
structure ForcedPosetData (M : CTM.{u}) (P : ForcingPoset M.carrier) where
  /-- Ambient set in `M` of `P`-names covering all forced elements of `qP`. -/
  B : ZFSet.{u}
  /-- `P`-name for the carrier set of the second-stage forcing poset. -/
  qP : ZFSet.{u}
  /-- `P`-name for the preorder relation of the second-stage forcing poset. -/
  qLe : ZFSet.{u}
  /-- `P`-name for the top element of the second-stage forcing poset. -/
  qOne : ZFSet.{u}
  B_mem : B ∈ M.carrier
  Q_P_mem : qP ∈ M.carrier
  Q_le_mem : qLe ∈ M.carrier
  Q_one_mem : qOne ∈ M.carrier
  B_names : ∀ τ ∈ B, IsName P.P τ
  Q_P_name : IsName P.P qP
  Q_le_name : IsName P.P qLe
  Q_one_name : IsName P.P qOne
  Q_one_mem_B : qOne ∈ B
  evalPoset : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G),
    ∃ Q : ForcingPoset (M.extend P hG).carrier,
      Q.P = val G qP ∧ Q.le = val G qLe ∧ Q.one = val G qOne
  B_full : ∀ r ∈ P.P, ∀ σ ∈ M.carrier, IsName P.P σ →
    ForcesMem P r σ qP → ∃ τ ∈ B, ForcesEq P r τ σ

/-- Evaluate the forced poset `Q` in `M[G]`. -/
def ForcedPosetData.eval {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ForcingPoset (M.extend P hG).carrier :=
  (Q.evalPoset hG).choose

theorem ForcedPosetData.eval_P {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : (Q.eval hG).P = val G Q.qP :=
  (Q.evalPoset hG).choose_spec.1

theorem ForcedPosetData.eval_le {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : (Q.eval hG).le = val G Q.qLe :=
  (Q.evalPoset hG).choose_spec.2.1

theorem ForcedPosetData.eval_one {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (Q : ForcedPosetData M P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    (Q.eval hG).one = val G Q.qOne :=
  (Q.evalPoset hG).choose_spec.2.2

/-- Underlying set of conditions of the two-step iteration `P * Q`. -/
def twoStepP (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ ForcesMem P p τ Q.qP)
    (ZFSet.prod P.P Q.B)

theorem twoStepP_mem (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    twoStepP M P Q ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hFM := definable3_forcesMem P
  have hFMQ : Definable2 M.carrier (fun p τ => ForcesMem P p τ Q.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hP : Definable1 M.carrier (fun pr =>
      ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧ ForcesMem P p τ Q.qP) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hFMQ.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem P.P_mem Q.B_mem)

theorem mem_twoStepP {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p τ : ZFSet.{u}} :
    ZFSet.pair p τ ∈ twoStepP M P Q ↔ p ∈ P.P ∧ τ ∈ Q.B ∧ ForcesMem P p τ Q.qP := by
  unfold twoStepP
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hτ⟩, p', _, τ', _, hpEq, hF⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq; exact ⟨hp, hτ, hF⟩
  · rintro ⟨hp, hτ, hF⟩
    exact ⟨⟨hp, hτ⟩, p, hp, τ, hτ, rfl, hF⟩

/-- Ordering on the two-step iteration `P * Q`. -/
def twoStepLe (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p' ∈ P.P, ∃ τ' ∈ Q.B, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∧
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe)
    (ZFSet.prod (twoStepP M P Q) (twoStepP M P Q))

theorem twoStepLe_mem (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    twoStepLe M P Q ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h2PM := twoStepP_mem M P Q
  have hOp := definable3_opairName (M := M.carrier) P.one_mem
  have hFM := definable3_forcesMem P
  have hFMle : Definable2 M.carrier (fun p op => ForcesMem P p op Q.qLe) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Q.Q_le_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hLeQ : Definable3 M.carrier (fun p' τ' τ =>
      ForcesMem P p' (opairName P.one τ' τ) Q.qLe) := by
    have hEx : DefinablePred M.carrier (fun ρ =>
        ∃ op ∈ M.carrier, op = opairName P.one (ρ 1) (ρ 2) ∧ ForcesMem P (ρ 0) op Q.qLe) :=
      DefinablePred.ex ((hOp.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
        (hFMle.reindex (fun | 0 => 1 | _ => 0)))
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨op, _, hop, hF⟩ => by dsimp only; rw [← hop]; exact hF,
       fun hF => ⟨opairName P.one (ρ 1) (ρ 2), opairName_mem P.one_mem (hρ 1) (hρ 2), rfl, hF⟩⟩
  -- `0=pr`, `bex P (p')` (+1), `bex B (τ')` (+2), `bex P (p)` (+3), `bex B (τ)` (+4):
  -- at `τ`: `0=τ, 1=p, 2=τ', 3=p', 4=pr`
  have hPair2 : DefinablePred M.carrier (fun ρ =>
      ρ 4 = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 2)) (ZFSet.pair (ρ 1) (ρ 0)) ∧
      ZFSet.pair (ρ 3) (ρ 2) ∈ twoStepP M P Q ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ twoStepP M P Q) :=
    (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
        ((Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable.and
          ((Delta0Pred.mem_const h2PM 1).toDefinable.and
            (Delta0Pred.mem_const h2PM 0).toDefinable)))))).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨u, _, rfl, v, _, rfl, hp, hu, hv⟩; exact ⟨hp, hu, hv⟩
      · rintro ⟨hp, hu, hv⟩
        exact ⟨ZFSet.pair (ρ 3) (ρ 2), TransitiveModel.pair_mem (hρ 3) (hρ 2), rfl,
          ZFSet.pair (ρ 1) (ρ 0), TransitiveModel.pair_mem (hρ 1) (hρ 0), rfl, hp, hu, hv⟩
  have hP : Definable1 M.carrier (fun pr => ∃ p' ∈ P.P, ∃ τ' ∈ Q.B, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∧
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        (hPair2.and ((P.delta0_le 3 1).toDefinable.and
          (hLeQ.reindex (fun | 0 => 3 | 1 => 2 | _ => 0)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem h2PM h2PM)

/-- Two-Step Forcing Iteration `twoStepPoset M P Q` (`P * Q̇`) as a `ForcingPoset M.carrier`. -/
def twoStepPoset (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    ForcingPoset M.carrier where
  P := twoStepP M P Q
  le := twoStepLe M P Q
  one := ZFSet.pair P.one Q.qOne
  P_mem := twoStepP_mem M P Q
  le_mem := twoStepLe_mem M P Q
  one_mem := have : TransitiveModel M.carrier := M.model
    TransitiveModel.pair_mem P.one_mem Q.Q_one_mem
  one_mem_P := by
    have : TransitiveModel M.carrier := M.model
    refine mem_twoStepP.mpr ⟨P.one_mem_P, Q.Q_one_mem_B, ?_⟩
    rw [forcesMem_iff_forall_generic M P P.one_mem_P Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
    intro G hG _
    rw [← Q.eval_one hG, ← Q.eval_P hG]
    exact (Q.eval hG).one_mem_P
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨p, hpP, τ, hτB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx)
    have hτM := TransitiveModel.trans Q.B_mem hτB
    have hMem := (mem_twoStepP.mp hx).2.2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
      p, hpP, τ, hτB, p, hpP, τ, hτB, rfl, hx, hx, P.le_refl p hpP, ?_⟩
    rw [forcesMem_iff_forall_generic M P hpP
      (opairName_mem P.one_mem hτM hτM) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ hτB)) Q.Q_le_name]
    intro G hG hpG
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    have hτValP : val G τ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
    exact (Q.eval hG).le_refl _ hτValP
  le_trans := fun x y z hxy hyz => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨_, p₁, hp₁P, τ₁, hτ₁B, p₂, hp₂P, τ₂, hτ₂B, hp12, hxP, hyP, h12, hQ12⟩ :=
      ZFSet.mem_sep.mp hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp12
    obtain ⟨_, p₂', _, τ₂', _, p₃, hp₃P, τ₃, hτ₃B, hp23, _, hzP, h23, hQ23⟩ :=
      ZFSet.mem_sep.mp hyz
    obtain ⟨hEq2, rfl⟩ := ZFSet.pair_inj.mp hp23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxP, hzP⟩,
      p₁, hp₁P, τ₁, hτ₁B, p₃, hp₃P, τ₃, hτ₃B, rfl, hxP, hzP, h12.trans h23, ?_⟩
    have hτ₁M := TransitiveModel.trans Q.B_mem hτ₁B
    have hτ₂M := TransitiveModel.trans Q.B_mem hτ₂B
    have hτ₃M := TransitiveModel.trans Q.B_mem hτ₃B
    rw [forcesMem_iff_forall_generic M P hp₁P
      (opairName_mem P.one_mem hτ₁M hτ₃M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₃ hτ₃B)) Q.Q_le_name]
    intro G hG hp₁G
    have hp₂G : p₂ ∈ G := hG.upward hp₁G hp₂P h12
    have h12G : (Q.eval hG).Le (val G τ₁) (val G τ₂) := by
      change ZFSet.pair (val G τ₁) (val G τ₂) ∈ (Q.eval hG).le
      rw [Q.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mpr
        ⟨p₁, hp₁G, hQ12⟩
    have h23G : (Q.eval hG).Le (val G τ₂) (val G τ₃) := by
      change ZFSet.pair (val G τ₂) (val G τ₃) ∈ (Q.eval hG).le
      rw [Q.eval_le hG, ← val_opairName hG.one_mem]
      exact (truth_mem hG (opairName_mem P.one_mem hτ₂M hτ₃M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ₂ hτ₂B) (Q.B_names τ₃ hτ₃B)) Q.Q_le_name).mpr
        ⟨p₂, hp₂G, hQ23⟩
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact h12G.trans h23G
  le_one := fun x hx => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨p, hpP, τ, hτB, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hx)
    have hτM := TransitiveModel.trans Q.B_mem hτB
    have hMem := (mem_twoStepP.mp hx).2.2
    have h1P : ZFSet.pair P.one Q.qOne ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨P.one_mem_P, Q.Q_one_mem_B, ?_⟩
      rw [forcesMem_iff_forall_generic M P P.one_mem_P Q.Q_one_mem Q.Q_P_mem
        Q.Q_one_name Q.Q_P_name]
      intro G hG _; rw [← Q.eval_one hG, ← Q.eval_P hG]; exact (Q.eval hG).one_mem_P
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h1P⟩,
      p, hpP, τ, hτB, P.one, P.one_mem_P, Q.qOne, Q.Q_one_mem_B, rfl, hx, h1P,
      P.le_one p hpP, ?_⟩
    rw [forcesMem_iff_forall_generic M P hpP
      (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
    intro G hG hpG
    rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
    have hτValP : val G τ ∈ (Q.eval hG).P := by
      rw [Q.eval_P hG]
      exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
    exact (Q.eval hG).le_one _ hτValP

theorem twoStepPoset_le_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p' τ' p τ : ZFSet.{u}} :
    (twoStepPoset M P Q).Le (ZFSet.pair p' τ') (ZFSet.pair p τ) ↔
      ZFSet.pair p' τ' ∈ twoStepP M P Q ∧ ZFSet.pair p τ ∈ twoStepP M P Q ∧
      P.Le p' p ∧ ForcesMem P p' (opairName P.one τ' τ) Q.qLe := by
  change ZFSet.pair (ZFSet.pair p' τ') (ZFSet.pair p τ) ∈ twoStepLe M P Q ↔ _
  unfold twoStepLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨h1, h2⟩, _, _, _, _, _, _, _, _, hpEq, _, _, hle, hQ⟩
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hpEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨h1, h2, hle, hQ⟩
  · rintro ⟨h1, h2, hle, hQ⟩
    obtain ⟨hp'P, hτ'B, _⟩ := mem_twoStepP.mp h1
    obtain ⟨hpP, hτB, _⟩ := mem_twoStepP.mp h2
    exact ⟨⟨h1, h2⟩, p', hp'P, τ', hτ'B, p, hpP, τ, hτB, rfl, h1, h2, hle, hQ⟩

/-- `(p, Q.qOne) ∈ twoStepP M P Q` for every `p ∈ P.P`. -/
theorem pair_one_mem_twoStepP {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
    {p : ZFSet.{u}} (hp : p ∈ P.P) : ZFSet.pair p Q.qOne ∈ twoStepP M P Q := by
  have : TransitiveModel M.carrier := M.model
  refine mem_twoStepP.mpr ⟨hp, Q.Q_one_mem_B, ?_⟩
  rw [forcesMem_iff_forall_generic M P hp Q.Q_one_mem Q.Q_P_mem Q.Q_one_name Q.Q_P_name]
  intro G hG _; rw [← Q.eval_one hG, ← Q.eval_P hG]; exact (Q.eval hG).one_mem_P

/-- Complete embedding `p ↦ (p, Q_one)` of `P` into `twoStepPoset M P Q`. -/
def twoStepFstEmbedding (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) :
    CompleteEmbedding P (twoStepPoset M P Q) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let fn := ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne))
    (ZFSet.prod P.P (twoStepP M P Q))
  have hFnM : fn ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun pr =>
        ∃ p ∈ P.P, ∃ u ∈ M.carrier, u = ZFSet.pair p Q.qOne ∧ pr = ZFSet.pair p u) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.ex
        (((Delta0Pred.isPair hTrans hNe 2 0 1).spec Q.Q_one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M.carrier (fun pr =>
        ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne)) :=
      hP.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun hp =>
        ⟨fun ⟨u, _, hu, hpEq⟩ => hu ▸ hpEq,
         fun hpEq => ⟨ZFSet.pair p Q.qOne,
           TransitiveModel.pair_mem (hTrans P.P_mem hp) Q.Q_one_mem, rfl, hpEq⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem P.P_mem (twoStepP_mem M P Q))
  have hIsFunc : ZFSet.IsFunc P.P (twoStepP M P Q) fn := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    refine ⟨ZFSet.pair p Q.qOne, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, hpEq⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq; rfl
  have hApp : ∀ p ∈ P.P, apply fn p = ZFSet.pair p Q.qOne := fun p hp =>
    apply_eq_of_mem (isFunction_of_isFunc hIsFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩)
  exact
    { fn := fn
      fn_mem := hFnM
      isFunc := hIsFunc
      map_one := hApp P.one P.one_mem_P
      mono := fun p₁ hp₁ p₂ hp₂ h12 => by
        rw [hApp p₁ hp₁, hApp p₂ hp₂, twoStepPoset_le_iff]
        refine ⟨pair_one_mem_twoStepP hp₁, pair_one_mem_twoStepP hp₂, h12, ?_⟩
        rw [forcesMem_iff_forall_generic M P hp₁
          (opairName_mem P.one_mem Q.Q_one_mem Q.Q_one_mem) Q.Q_le_mem
          (isName_opairName P.one_mem_P Q.Q_one_name Q.Q_one_name) Q.Q_le_name]
        intro G hG _
        rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
        exact (Q.eval hG).le_refl _ (Q.eval hG).one_mem_P
      incompat := fun p₁ hp₁ p₂ hp₂ hInc ⟨w, hwP, hw1, hw2⟩ => by
        rw [hApp p₁ hp₁] at hw1; rw [hApp p₂ hp₂] at hw2
        obtain ⟨r, hrP, τ, hτB, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hwP))
        exact hInc ⟨r, hrP, (twoStepPoset_le_iff.mp hw1).2.2.1, (twoStepPoset_le_iff.mp hw2).2.2.1⟩
      reduction := fun x hx => by
        obtain ⟨p, hpP, τ, hτB, rfl⟩ :=
          ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hx))
        refine ⟨p, hpP, fun q hqP hqp => ?_⟩
        rw [hApp q hqP]
        have hqτ : ZFSet.pair q τ ∈ twoStepP M P Q :=
          mem_twoStepP.mpr ⟨hqP, hτB, (mem_twoStepP.mp hx).2.2.mono hqp⟩
        have hτM := hTrans Q.B_mem hτB
        refine ⟨ZFSet.pair q τ, hqτ, twoStepPoset_le_iff.mpr
          ⟨hqτ, pair_one_mem_twoStepP hqP, P.le_refl q hqP, ?_⟩,
          twoStepPoset_le_iff.mpr ⟨hqτ, hx, hqp, ?_⟩⟩
        · rw [forcesMem_iff_forall_generic M P hqP
            (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
            (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
          intro G hG hqG
          rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
          have hτP : val G τ ∈ (Q.eval hG).P := by
            rw [Q.eval_P hG]
            exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
              ⟨q, hqG, (mem_twoStepP.mp hqτ).2.2⟩
          exact (Q.eval hG).le_one _ hτP
        · rw [forcesMem_iff_forall_generic M P hqP
            (opairName_mem P.one_mem hτM hτM) Q.Q_le_mem
            (isName_opairName P.one_mem_P (Q.B_names τ hτB) (Q.B_names τ hτB)) Q.Q_le_name]
          intro G hG hqG
          rw [val_opairName hG.one_mem, ← Q.eval_le hG]
          have hτP : val G τ ∈ (Q.eval hG).P := by
            rw [Q.eval_P hG]
            exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
              ⟨q, hqG, (mem_twoStepP.mp hqτ).2.2⟩
          exact (Q.eval hG).le_refl _ hτP }

/-- `apply (twoStepFstEmbedding M P Q).fn p = ZFSet.pair p Q.qOne` for `p ∈ P.P`. -/
theorem twoStepFstEmbedding_apply {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {Q : ForcedPosetData M P} {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (twoStepFstEmbedding M P Q).fn p = ZFSet.pair p Q.qOne := by
  have hmem : ZFSet.pair p (ZFSet.pair p Q.qOne) ∈ (twoStepFstEmbedding M P Q).fn := by
    change ZFSet.pair p (ZFSet.pair p Q.qOne) ∈
      ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.qOne))
        (ZFSet.prod P.P (twoStepP M P Q))
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, pair_one_mem_twoStepP hp⟩, p, hp, rfl⟩
  exact apply_eq_of_mem (isFunction_of_isFunc (twoStepFstEmbedding M P Q).isFunc) hmem

/-- If `H` is generic for `twoStepPoset M P Q` over `M`, then `G₁ = preimage (twoStepFstEmbedding
M P Q) H` is `P`-generic over `M`, and `G₂ = { val G₁ τ | ∃ p ∈ G₁, (p, τ) ∈ H }` is `(Q.eval
hG₁)`-generic over `M[G₁]`. -/
theorem twoStep_generic_split (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
    {H : Set ZFSet.{u}} (hH : IsGeneric (twoStepPoset M P Q) H) :
    let G₁ := (twoStepFstEmbedding M P Q).preimage H
    ∃ (hG₁ : IsGeneric P G₁),
      IsGeneric (Q.eval hG₁) { y | ∃ p ∈ G₁, ∃ τ, ZFSet.pair p τ ∈ H ∧ val G₁ τ = y } := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let G₁ := (twoStepFstEmbedding M P Q).preimage H
  have hG₁ : IsGeneric P G₁ := (twoStepFstEmbedding M P Q).preimage_isGeneric hH
  have hFstMem : ∀ {p τ : ZFSet.{u}}, ZFSet.pair p τ ∈ H → p ∈ G₁ := fun {p τ} hpτH => by
    have hpτP : ZFSet.pair p τ ∈ twoStepP M P Q := hH.subset hpτH
    obtain ⟨hpP, hτB, hMem⟩ := mem_twoStepP.mp hpτP
    have hτM := hTrans Q.B_mem hτB
    have hLe : (twoStepPoset M P Q).Le (ZFSet.pair p τ) (ZFSet.pair p Q.qOne) := by
      refine twoStepPoset_le_iff.mpr ⟨hpτP, pair_one_mem_twoStepP hpP, P.le_refl p hpP, ?_⟩
      rw [forcesMem_iff_forall_generic M P hpP
        (opairName_mem P.one_mem hτM Q.Q_one_mem) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names τ hτB) Q.Q_one_name) Q.Q_le_name]
      intro G hG hpG
      rw [val_opairName hG.one_mem, ← Q.eval_le hG, ← Q.eval_one hG]
      have hτP : val G τ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτM Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr ⟨p, hpG, hMem⟩
      exact (Q.eval hG).le_one _ hτP
    exact ⟨hpP, (twoStepFstEmbedding_apply hpP).symm ▸
      hH.upward hpτH (pair_one_mem_twoStepP hpP) hLe⟩
  refine ⟨hG₁, ?_⟩
  let G₂ : Set ZFSet.{u} := { y | ∃ p ∈ G₁, ∃ τ, ZFSet.pair p τ ∈ H ∧ val G₁ τ = y }
  have hSub : G₂ ⊆ (Q.eval hG₁).P := by
    rintro y ⟨p, hpG₁, τ, hpτH, rfl⟩
    obtain ⟨_, hτB, hMem⟩ := mem_twoStepP.mp (hH.subset hpτH)
    rw [Q.eval_P hG₁]
    exact (truth_mem hG₁ (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG₁, hMem⟩
  have hOne : (Q.eval hG₁).one ∈ G₂ :=
    ⟨P.one, hG₁.one_mem, Q.qOne, hH.one_mem, (Q.eval_one hG₁).symm⟩
  have hUp : ∀ x y, x ∈ G₂ → y ∈ (Q.eval hG₁).P → (Q.eval hG₁).Le x y → y ∈ G₂ := by
    rintro x y ⟨p₁, hp₁G₁, τ₁, hp₁τ₁H, rfl⟩ hyP hxy
    have hτ₁B := (mem_twoStepP.mp (hH.subset hp₁τ₁H)).2.1
    have hτ₁M := hTrans Q.B_mem hτ₁B
    have hyMG : y ∈ (M.extend P hG₁).carrier :=
      (M.extend P hG₁).model.trans (Q.eval hG₁).P_mem hyP
    obtain ⟨σ, hσM, hσName, hσVal⟩ := hyMG
    have hValMem : val G₁ σ ∈ val G₁ Q.qP := by rw [← Q.eval_P hG₁, hσVal]; exact hyP
    obtain ⟨p₂, hp₂G₁, hp₂Mem⟩ := (truth_mem hG₁ hσM Q.Q_P_mem hσName Q.Q_P_name).mp hValMem
    obtain ⟨τ₂, hτ₂B, hp₂Eq⟩ := Q.B_full p₂ (hG₁.subset hp₂G₁) σ hσM hσName hp₂Mem
    have hτ₂M := hTrans Q.B_mem hτ₂B
    have hτ₂Val : val G₁ τ₂ = y :=
      ((truth_eq hG₁ hτ₂M hσM (Q.B_names τ₂ hτ₂B) hσName).mpr ⟨p₂, hp₂G₁, hp₂Eq⟩).trans hσVal
    have hValLe : val G₁ (opairName P.one τ₁ τ₂) ∈ val G₁ Q.qLe := by
      rw [val_opairName hG₁.one_mem, hτ₂Val, ← Q.eval_le hG₁]; exact hxy
    obtain ⟨p₃, hp₃G₁, hp₃Le⟩ := (truth_mem hG₁ (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mp hValLe
    obtain ⟨p₄, hp₄G₁, _, hp₄2⟩ := hG₁.directed hp₁G₁ hp₂G₁
    obtain ⟨p, hpG₁, hp4, hp3⟩ := hG₁.directed hp₄G₁ hp₃G₁
    obtain ⟨w, hwH, hwA, hwB⟩ := hH.directed hp₁τ₁H
      (twoStepFstEmbedding_apply (hG₁.subset hpG₁) ▸ hpG₁.2)
    obtain ⟨r, hrP, σw, hσwB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hH.subset hwH))
    have hrp : P.Le r p := (twoStepPoset_le_iff.mp hwB).2.2.1
    have hrτ₂ : ZFSet.pair r τ₂ ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hrP, hτ₂B, ?_⟩
      rw [forcesMem_iff_forall_generic M P hrP hτ₂M Q.Q_P_mem (Q.B_names τ₂ hτ₂B) Q.Q_P_name]
      intro G hG hrG
      have hp₂G : p₂ ∈ G := hG.upward hrG (hG₁.subset hp₂G₁) ((hrp.trans hp4).trans hp₄2)
      rw [(truth_eq hG hτ₂M hσM (Q.B_names τ₂ hτ₂B) hσName).mpr ⟨p₂, hp₂G, hp₂Eq⟩]
      exact (truth_mem hG hσM Q.Q_P_mem hσName Q.Q_P_name).mpr ⟨p₂, hp₂G, hp₂Mem⟩
    have hwLe : (twoStepPoset M P Q).Le (ZFSet.pair r σw) (ZFSet.pair r τ₂) := by
      refine twoStepPoset_le_iff.mpr ⟨hH.subset hwH, hrτ₂, P.le_refl r hrP, ?_⟩
      have hσwM := hTrans Q.B_mem hσwB
      rw [forcesMem_iff_forall_generic M P hrP (opairName_mem P.one_mem hσwM hτ₂M) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names σw hσwB) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name]
      intro G hG hrG
      have h1G : (Q.eval hG).Le (val G σw) (val G τ₁) := by
        change ZFSet.pair (val G σw) (val G τ₁) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem hσwM hτ₁M) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names σw hσwB) (Q.B_names τ₁ hτ₁B)) Q.Q_le_name).mpr
          ⟨r, hrG, (twoStepPoset_le_iff.mp hwA).2.2.2⟩
      have h2G : (Q.eval hG).Le (val G τ₁) (val G τ₂) := by
        change ZFSet.pair (val G τ₁) (val G τ₂) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem hτ₁M hτ₂M) Q.Q_le_mem
          (isName_opairName P.one_mem_P (Q.B_names τ₁ hτ₁B) (Q.B_names τ₂ hτ₂B)) Q.Q_le_name).mpr
          ⟨p₃, hG.upward hrG (hG₁.subset hp₃G₁) (hrp.trans hp3), hp₃Le⟩
      rw [val_opairName hG.one_mem, ← Q.eval_le hG]; exact h1G.trans h2G
    exact ⟨r, hFstMem (hH.upward hwH hrτ₂ hwLe), τ₂, hH.upward hwH hrτ₂ hwLe, hτ₂Val⟩
  have hDir : ∀ x y, x ∈ G₂ → y ∈ G₂ →
      ∃ z ∈ G₂, (Q.eval hG₁).Le z x ∧ (Q.eval hG₁).Le z y := by
    rintro x y ⟨p₁, _, τ₁, h1H, rfl⟩ ⟨p₂, _, τ₂, h2H, rfl⟩
    obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed h1H h2H
    obtain ⟨r, hrP, σ, hσB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show w ∈ twoStepP M P Q from hH.subset hwH))
    have hrG₁ := hFstMem hwH
    have hτ₁B := (mem_twoStepP.mp (hH.subset h1H)).2.1
    have hτ₂B := (mem_twoStepP.mp (hH.subset h2H)).2.1
    refine ⟨val G₁ σ, ⟨r, hrG₁, σ, hwH, rfl⟩, ?_, ?_⟩
    · change ZFSet.pair (val G₁ σ) (val G₁ τ₁) ∈ (Q.eval hG₁).le
      rw [Q.eval_le hG₁, ← val_opairName hG₁.one_mem]
      exact (truth_mem hG₁ (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₁B))
        Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₁ hτ₁B))
        Q.Q_le_name).mpr ⟨r, hrG₁, (twoStepPoset_le_iff.mp hw1).2.2.2⟩
    · change ZFSet.pair (val G₁ σ) (val G₁ τ₂) ∈ (Q.eval hG₁).le
      rw [Q.eval_le hG₁, ← val_opairName hG₁.one_mem]
      exact (truth_mem hG₁ (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₂B))
        Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₂ hτ₂B))
        Q.Q_le_name).mpr ⟨r, hrG₁, (twoStepPoset_le_iff.mp hw2).2.2.2⟩
  refine ⟨⟨hSub, hOne, @hUp, @hDir⟩, fun D hDMG hDDense => ?_⟩
  obtain ⟨Ddot, hDdotM, hDdotName, hDdotVal⟩ := hDMG
  have hDenseP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ u ∈ ρ 0, ∃ d ∈ ρ 2, ZFSet.pair d u ∈ ρ 1) :=
    PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3))
  obtain ⟨φDense, _, hφDense⟩ := hDenseP
  let ρD : ℕ → ZFSet.{u} := fun | 0 => Q.qP | 1 => Q.qLe | _ => Ddot
  have hρDM : ∀ i, ρD i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ <;> [exact Q.Q_P_mem; exact Q.Q_le_mem; exact hDdotM]
  have hρDN : ∀ i, IsName P.P (ρD i) := fun i => by
    rcases i with _ | _ | _ <;> [exact Q.Q_P_name; exact Q.Q_le_name; exact hDdotName]
  have hRealD : Realize (M.extend P hG₁).carrier φDense (val G₁ ∘ ρD) := by
    rw [hφDense (M.extend P hG₁).carrier (M.extend P hG₁).model.trans (val G₁ ∘ ρD)
      (fun i => ⟨ρD i, hρDM i, hρDN i, rfl⟩)]
    simp only [Function.comp_apply, ρD]
    intro u hu
    rw [← Q.eval_P hG₁] at hu
    obtain ⟨d, hdD, hdu⟩ := hDDense u hu
    exact ⟨d, hDdotVal.symm ▸ hdD, (Q.eval_le hG₁).symm ▸ hdu⟩
  obtain ⟨p₀, hp₀G₁, hp₀F⟩ := (truth_lemma hG₁ φDense hρDM hρDN).mp hRealD
  let E := ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
      ForcesMem P p τ Ddot) (twoStepP M P Q)
  have hEM : E ∈ M.carrier := by
    have hFM := definable3_forcesMem P
    have hFMD : Definable2 M.carrier (fun p τ => ForcesMem P p τ Ddot) :=
      ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hDdotM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ForcesMem P p τ Ddot) :=
      (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (hFMD.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (twoStepP_mem M P Q)
  have hEDense : (twoStepPoset M P Q).IsDenseBelow (ZFSet.pair p₀ Q.qOne) E := by
    intro x hxP hxLe
    obtain ⟨p, hpP, τ, hτB, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.sep_subset (show x ∈ twoStepP M P Q from hxP))
    have hpp₀ : P.Le p p₀ := (twoStepPoset_le_iff.mp hxLe).2.2.1
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hpP
    have hp₀K : p₀ ∈ K := hK.upward hpK (hG₁.subset hp₀G₁) hpp₀
    have hDenseK : (Q.eval hK).IsDense (val K Ddot) := by
      have hRK := (truth_lemma hK φDense hρDM hρDN).mpr ⟨p₀, hp₀K, hp₀F⟩
      rw [hφDense (genericExtension M.carrier P.P K) (M.extend P hK).model.trans (val K ∘ ρD)
        (fun i => ⟨ρD i, hρDM i, hρDN i, rfl⟩)] at hRK
      simp only [Function.comp_apply, ρD] at hRK
      intro u hu
      obtain ⟨d, hdD, hdu⟩ := hRK u (Q.eval_P hK ▸ hu)
      exact ⟨d, hdD, by change ZFSet.pair d u ∈ (Q.eval hK).le; rw [Q.eval_le hK]; exact hdu⟩
    have hτK : val K τ ∈ (Q.eval hK).P := by
      rw [Q.eval_P hK]
      exact (truth_mem hK (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
        ⟨p, hpK, (mem_twoStepP.mp hxP).2.2⟩
    obtain ⟨d, hdD, hdLe⟩ := hDenseK (val K τ) hτK
    have hdMK : d ∈ (M.extend P hK).carrier :=
      (M.extend P hK).model.trans ⟨Ddot, hDdotM, hDdotName, rfl⟩ hdD
    obtain ⟨σ, hσM, hσName, hσVal⟩ := hdMK
    have hσMem : val K σ ∈ val K Q.qP := by
      rw [← Q.eval_P hK, hσVal]; exact hdLe.mem_left
    obtain ⟨r₁, hr₁K, hr₁Mem⟩ := (truth_mem hK hσM Q.Q_P_mem hσName Q.Q_P_name).mp hσMem
    obtain ⟨τ', hτ'B, hr₁Eq⟩ := Q.B_full r₁ (hK.subset hr₁K) σ hσM hσName hr₁Mem
    have hτ'M := hTrans Q.B_mem hτ'B
    have hτ'Val : val K τ' = d :=
      ((truth_eq hK hτ'M hσM (Q.B_names τ' hτ'B) hσName).mpr ⟨r₁, hr₁K, hr₁Eq⟩).trans hσVal
    obtain ⟨r₂, hr₂K, hr₂D⟩ :=
      (truth_mem hK hτ'M hDdotM (Q.B_names τ' hτ'B) hDdotName).mp (hτ'Val ▸ hdD)
    have hLeVal : val K (opairName P.one τ' τ) ∈ val K Q.qLe := by
      rw [val_opairName hK.one_mem, hτ'Val, ← Q.eval_le hK]; exact hdLe
    obtain ⟨r₃, hr₃K, hr₃Le⟩ := (truth_mem hK (opairName_mem P.one_mem hτ'M (hTrans Q.B_mem hτB))
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mp hLeVal
    obtain ⟨r₄, hr₄K, hr₄p, hr₄1⟩ := hK.directed hpK hr₁K
    obtain ⟨r₅, hr₅K, hr₅4, hr₅2⟩ := hK.directed hr₄K hr₂K
    obtain ⟨r, hrK, hr5, hr3⟩ := hK.directed hr₅K hr₃K
    have hrP := hK.subset hrK
    have hrτ'P : ZFSet.pair r τ' ∈ twoStepP M P Q := by
      refine mem_twoStepP.mpr ⟨hrP, hτ'B, ?_⟩
      rw [forcesMem_iff_forall_generic M P hrP hτ'M Q.Q_P_mem (Q.B_names τ' hτ'B) Q.Q_P_name]
      intro G hG hrG
      have hr₁G : r₁ ∈ G := hG.upward hrG (hK.subset hr₁K) ((hr5.trans hr₅4).trans hr₄1)
      rw [(truth_eq hG hτ'M hσM (Q.B_names τ' hτ'B) hσName).mpr ⟨r₁, hr₁G, hr₁Eq⟩]
      exact (truth_mem hG hσM Q.Q_P_mem hσName Q.Q_P_name).mpr ⟨r₁, hr₁G, hr₁Mem⟩
    exact ⟨ZFSet.pair r τ', ZFSet.mem_sep.mpr ⟨hrτ'P, r, hrP, τ', hτ'B, rfl,
        hr₂D.mono (hr5.trans hr₅2)⟩,
      twoStepPoset_le_iff.mpr ⟨hrτ'P, hxP, (hr5.trans hr₅4).trans hr₄p, hr₃Le.mono hr3⟩⟩
  have hp₀1H : ZFSet.pair p₀ Q.qOne ∈ H := twoStepFstEmbedding_apply (hG₁.subset hp₀G₁) ▸ hp₀G₁.2
  obtain ⟨w, hwH, hwE, _⟩ := hH.meets_denseBelow hp₀1H hEM hEDense
  obtain ⟨_, p, hpP, τ, hτB, rfl, hpD⟩ := ZFSet.mem_sep.mp hwE
  have hpG₁ := hFstMem hwH
  refine ⟨val G₁ τ, ⟨p, hpG₁, τ, hwH, rfl⟩, ?_⟩
  rw [← hDdotVal]
  exact (truth_mem hG₁ (hTrans Q.B_mem hτB) hDdotM (Q.B_names τ hτB) hDdotName).mpr ⟨p, hpG₁, hpD⟩

end TwoStepProper

end TopologyByExample.Forcing
