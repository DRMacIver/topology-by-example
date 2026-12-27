/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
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
# One step below a limit stage

At a limit stage we construct a sequence of generic conditions and names by recursion along a
cofinal sequence of earlier stages. This file has the relation between consecutive terms, the
existence of a next term, and the existence of the sequence.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- The relation between consecutive terms `(r, p)` and `(r', p')` of the recursion at a limit stage
`α`. With `β₀ = β_seq(k)`, `β₁ = β_seq(k + 1)` and `D = D_seq(k)` it says that `r'` is an
`(N, P_{β₁})`-generic condition with restriction `r` to `β₀` which lies below `p` on `[β₀, β₁)`.
Also `p' ∈ N` is a `P_{β₁}`-name which `r'` forces to be a condition of `P_α` with restriction to
`β₁` in the generic filter, to lie in `D` and to extend `p`. -/
def CSIterLimitStep (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (α N β_seq D_seq k st st' : ZFSet.{u}) : Prop :=
  ∃ r p r' p', st = ZFSet.pair r p ∧ st' = ZFSet.pair r' p' ∧
  ∃ β₀ ∈ α, ZFSet.pair k β₀ ∈ β_seq ∧
  ∃ β₁ ∈ α, ZFSet.pair (insert k k) β₁ ∈ β_seq ∧
  ∃ D ∈ N, ZFSet.pair k D ∈ D_seq ∧
  ∃ pr₀ ∈ ran (csIterGraph M spec), ZFSet.pair β₀ pr₀ ∈ csIterGraph M spec ∧
  ∃ P₀ le₀, pr₀ = ZFSet.pair P₀ le₀ ∧
  ∃ pr₁ ∈ ran (csIterGraph M spec), ZFSet.pair β₁ pr₁ ∈ csIterGraph M spec ∧
  ∃ P₁ le₁, pr₁ = ZFSet.pair P₁ le₁ ∧
  r' ∈ P₁ ∧ restrict r' β₀ = r ∧ p' ∈ N ∧ IsName P₁ p' ∧
  -- (1) `(N, P₁)`-generic:
  (∀ E ∈ N, (E ⊆ P₁ ∧ ∀ x ∈ P₁, ∃ y ∈ E, ZFSet.pair y x ∈ le₁) →
    ∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
      ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ P₁, ZFSet.pair v w ∈ le₁ ∧ ZFSet.pair v a ∈ le₁) ∧
  -- (2) `CSIterForcesMemP` (uniform):
  (∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
    ∃ u ∈ P₁, ZFSet.pair u w ∈ le₁ ∧ ∃ s ∈ csIterP M spec α,
      ZFSet.pair u (restrict s β₁) ∈ le₁ ∧
      UniformForcesEq M.carrier P₁ le₁ u p' (check ∅ s)) ∧
  -- (3) `CSIterCoordLe` for `β₀ → β₁` (uniform):
  (∀ s ∈ csIterP M spec α, ∀ w ∈ P₀, ZFSet.pair w r ∈ le₀ →
    UniformForcesEq M.carrier P₀ le₀ w p (check ∅ s) →
    ∀ γ ∈ β₁, γ ∉ β₀ → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
      ∃ vr ∈ ran r', ZFSet.pair γ vr ∈ r' ∧
        ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
        ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
        ∀ u ∈ Pγ, ZFSet.pair u (restrict r' γ) ∈ leγ →
          ZFSet.pair (restrict u β₀) w ∈ le₀ →
          UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) ∧
  -- (4) `CSIterForcesDenseLe` for `β₀ → β₁` (uniform):
  (∀ w ∈ P₁, ZFSet.pair w r' ∈ le₁ →
    ∃ u ∈ P₁, ZFSet.pair u w ∈ le₁ ∧ ∃ s₁ ∈ D, ∃ s₂ ∈ csIterP M spec α,
      ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
      UniformForcesEq M.carrier P₁ le₁ u p' (check ∅ s₁) ∧
      UniformForcesEq M.carrier P₀ le₀ (restrict u β₀) p (check ∅ s₂))

private theorem definable_ufeq_check {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => UniformForcesEq M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (check ∅ (ρ 4))) := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hCk0 := definable2_check (M := M) h0M
  have hUFEq := definable5_uniformForcesEq (M := M)
  exact (DefinablePred.ex ((hCk0.reindex (fun | 0 => 5 | _ => 0)).and
    (hUFEq.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0)))).of_iff fun ρ hρ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF, fun hF => ⟨check ∅ (ρ 4), check_mem h0M (hρ 4), rfl, hF⟩⟩

theorem definable_le_restrict {M : Set ZFSet.{u}} [TransitiveModel M] :
    DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (restrict (ρ 1) (ρ 2)) ∈ ρ 3) :=
  (DefinablePred.ex ((pureDelta0_isRestrict 0 2 3).toDefinablePred.and
    (PureDelta0.pair_mem 1 0 4).toDefinablePred)).of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
      fun hLe => ⟨restrict (ρ 1) (ρ 2), restrict_mem (hρ 1) (hρ 2), rfl, hLe⟩⟩

private theorem definable_csIterStep_c1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {N : ZFSet.{u}} (hNM : N ∈ M) :
    DefinablePred M (fun ρ =>
      ∀ E ∈ N, (E ⊆ ρ 0 ∧ ∀ x ∈ ρ 0, ∃ y ∈ E, ZFSet.pair y x ∈ ρ 1) →
        ∀ w ∈ ρ 0, ZFSet.pair w (ρ 2) ∈ ρ 1 →
          ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ ρ 0, ZFSet.pair v w ∈ ρ 1 ∧ ZFSet.pair v a ∈ ρ 1) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNG := pureDelta0_isNGeneric.toDefinablePred (M := M)
  have hS := ((hNG.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | _ => 3)).spec hNM)
  -- `hS` is `ρ 2 ∈ ρ 0 ∧ (the exact ∀ E ∈ N ... clause)`. Drop the `ρ 2 ∈ ρ 0` conjunct directly:
  have hSub := DefinablePred.ball_const hTrans hNM
    (((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
      (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))).toDefinablePred.imp
      (DefinablePred.ball hTrans 1 ((PureDelta0.pair_mem 0 4 3).toDefinablePred.imp
        (DefinablePred.bex hTrans 1 (((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hNM).and
          (DefinablePred.bex hTrans 3 ((PureDelta0.pair_mem 0 2 5).and
            (PureDelta0.pair_mem 0 1 5)).toDefinablePred))))))
  exact hSub.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]; rfl

private theorem definable_csIterStep_c2 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ w ∈ ρ 0, ZFSet.pair w (ρ 3) ∈ ρ 1 →
        ∃ u ∈ ρ 0, ZFSet.pair u w ∈ ρ 1 ∧ ∃ s ∈ csIterP M spec α,
          ZFSet.pair u (restrict s (ρ 2)) ∈ ρ 1 ∧
          UniformForcesEq M.carrier (ρ 0) (ρ 1) u (ρ 4) (check ∅ s)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPαM := csIterP_mem spec hαM
  -- `0=P₁, 1=le₁, 2=β₁, 3=r', 4=p'`
  -- `ball 0 (w)`: `0=w, 1=P₁, 2=le₁, 3=β₁, 4=r', 5=p'`
  -- `bex 1 (u)`: `0=u, 1=w, 2=P₁, 3=le₁, 4=β₁, 5=r', 6=p'`
  -- `bex_const Pα (s)`: `0=s, 1=u, 2=w, 3=P₁, 4=le₁, 5=β₁, 6=r', 7=p'`
  exact (DefinablePred.ball hTrans 0 ((PureDelta0.pair_mem 0 4 2).toDefinablePred.imp
    (DefinablePred.bex hTrans 1 ((PureDelta0.pair_mem 0 1 3).toDefinablePred.and
      (DefinablePred.bex_const hTrans hPαM
        ((definable_le_restrict.reindex (fun | 0 => 1 | 1 => 0 | 2 => 5 | _ => 4)).and
          (definable_ufeq_check.reindex
            (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 7 | _ => 0)))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

private theorem definable_csIterStep_c3 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ s ∈ csIterP M spec α, ∀ w ∈ ρ 0, ZFSet.pair w (ρ 4) ∈ ρ 1 →
        UniformForcesEq M.carrier (ρ 0) (ρ 1) w (ρ 5) (check ∅ s) →
        ∀ γ ∈ ρ 3, γ ∉ ρ 2 → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
          ∃ vr ∈ ran (ρ 6), ZFSet.pair γ vr ∈ ρ 6 ∧
            ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
            ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
            ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
            ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 6) γ) ∈ leγ →
              ZFSet.pair (restrict u (ρ 2)) w ∈ ρ 1 →
              UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hPαM := csIterP_mem spec hαM
  have hGM := csIterGraph_mem spec
  have hOp0 := definable3_opairName (M := M.carrier) h0M
  have hUFMem := definable5_uniformForcesMem (M := M.carrier)
  -- `0=Pγ, 1=leγ, 2=u, 3=vr, 4=vs, 5=Qle`: `UniformForcesMem M Pγ leγ u (opairName ∅ vr vs) Qle`
  have hUFMOp : DefinablePred M.carrier (fun ρ =>
      UniformForcesMem M.carrier (ρ 0) (ρ 1) (ρ 2) (opairName ∅ (ρ 3) (ρ 4)) (ρ 5)) :=
    (DefinablePred.ex ((hOp0.reindex (fun | 0 => 4 | 1 => 5 | _ => 0)).and
      (hUFMem.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | _ => 6)))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨op, _, hop, hF⟩ => hop ▸ hF,
        fun hF => ⟨opairName ∅ (ρ 3) (ρ 4), opairName_mem h0M (hρ 3) (hρ 4), rfl, hF⟩⟩
  have hRestrLe : DefinablePred M.carrier
      (fun ρ => ZFSet.pair (restrict (ρ 0) (ρ 1)) (ρ 2) ∈ ρ 3) :=
    (DefinablePred.ex ((pureDelta0_isRestrict 0 1 2).toDefinablePred.and
      (PureDelta0.pair_mem 0 3 4).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨r, _, hr, hLe⟩ => hr ▸ hLe,
        fun hLe => ⟨restrict (ρ 0) (ρ 1), restrict_mem (hρ 0) (hρ 1), rfl, hLe⟩⟩
  -- `0=Qle, 1=leγ, 2=Pγ, 3=prγ, 4=vr, 5=vs, 6=γ, 7=w, 8=s, 9=P₀, ..., 15=r'`
  have hInner : DefinablePred M.carrier (fun ρ =>
      ρ 0 = spec.stageQle (ρ 6) (ρ 2) (ρ 1) ∧
      ∀ u ∈ ρ 2, ZFSet.pair u (restrict (ρ 15) (ρ 6)) ∈ ρ 1 →
        ZFSet.pair (restrict u (ρ 11)) (ρ 7) ∈ ρ 10 →
        UniformForcesMem M.carrier (ρ 2) (ρ 1) u (opairName ∅ (ρ 4) (ρ 5)) (ρ 0)) :=
    ((spec.stageQle_def.reindex (fun | 0 => 6 | 1 => 2 | 2 => 1 | _ => 0)).and
      (DefinablePred.ball hTrans 2
        ((definable_le_restrict.reindex (fun | 0 => 0 | 1 => 16 | 2 => 7 | _ => 2)).imp
          ((hRestrLe.reindex (fun | 0 => 0 | 1 => 12 | 2 => 8 | _ => 11)).imp
            (hUFMOp.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | 3 => 5 | 4 => 6 | _ => 1)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Outer quantifiers from `0=P₀, 1=le₀, 2=β₀, 3=β₁, 4=r, 5=p, 6=r'`:
  -- `ball_const Pα (s)` -> `ball 1 (w)` -> `ball 5 (γ)` -> `ball_ran 2 (vs)` ->
  -- `bex_ran 10 (vr)` -> `bex_ran_const G (prγ)` -> `bex_pair_ 0 (Pγ, leγ)` -> `ex (Qle)`
  have hGraphMem : DefinablePred M.carrier (fun ρ =>
      ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair (ρ 2) prγ ∈ csIterGraph M spec ∧
        ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
        ∃ Qle ∈ M.carrier, Qle = spec.stageQle (ρ 2) Pγ leγ ∧
          ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 11) (ρ 2)) ∈ leγ →
            ZFSet.pair (restrict u (ρ 7)) (ρ 3) ∈ ρ 6 →
            UniformForcesMem M.carrier Pγ leγ u (opairName ∅ (ρ 0) (ρ 1)) Qle) := by
    have hRanG : ran (csIterGraph M spec) ∈ M.carrier := ran_mem hGM
    exact (DefinablePred.bex_const hTrans hRanG
      (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 3 0).toDefinable).and
        (DefinablePred.bex_pair_ 0 (DefinablePred.ex hInner)))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  exact (DefinablePred.ball_const hTrans hPαM (DefinablePred.ball hTrans 1
    ((PureDelta0.pair_mem 0 6 3).toDefinablePred.imp
      ((definable_ufeq_check.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 7 | _ => 1)).imp
        (DefinablePred.ball hTrans 5 ((PureDelta0.mem 0 5).toDefinablePred.not.imp
          (DefinablePred.ball_ran_ 2 ((PureDelta0.pair_mem 1 0 3).toDefinablePred.imp
            (DefinablePred.bex_ran_ 10
              ((PureDelta0.pair_mem 2 0 11).toDefinablePred.and hGraphMem)))))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

private theorem definable_csIterStep_c4 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ =>
      ∀ w ∈ ρ 3, ZFSet.pair w (ρ 6) ∈ ρ 4 →
        ∃ u ∈ ρ 3, ZFSet.pair u w ∈ ρ 4 ∧ ∃ s₁ ∈ ρ 5, ∃ s₂ ∈ csIterP M spec α,
          ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
          UniformForcesEq M.carrier (ρ 3) (ρ 4) u (ρ 8) (check ∅ s₁) ∧
          UniformForcesEq M.carrier (ρ 0) (ρ 1) (restrict u (ρ 2)) (ρ 7) (check ∅ s₂)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hPαM := csIterP_mem spec hαM; have hLeαM := csIterLe_mem spec hαM
  -- `0=P₀, 1=le₀, 2=β₀, 3=u, 4=p, 5=s₂`: `UFEq M P₀ le₀ (restrict u β₀) p (check ∅ s₂)`
  have hUF_R : DefinablePred M.carrier (fun ρ =>
      UniformForcesEq M.carrier (ρ 0) (ρ 1) (restrict (ρ 3) (ρ 2)) (ρ 4) (check ∅ (ρ 5))) :=
    (DefinablePred.ex ((pureDelta0_isRestrict 0 4 3).toDefinablePred.and
      (definable_ufeq_check.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 5 | _ => 6)))).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨u₀, _, hu₀, hF⟩ => hu₀ ▸ hF,
          fun hF => ⟨restrict (ρ 3) (ρ 2), restrict_mem (hρ 3) (hρ 2), rfl, hF⟩⟩
  -- `0=P₀, 1=le₀, 2=β₀, 3=P₁, 4=le₁, 5=D, 6=r', 7=p, 8=p'`
  -- `ball 3 (w)`: `0=w, 1=P₀, 2=le₀, 3=β₀, 4=P₁, 5=le₁, 6=D, 7=r', 8=p, 9=p'`
  -- `bex 4 (u)`: `0=u, 1=w, 2=P₀, 3=le₀, 4=β₀, 5=P₁, 6=le₁, 7=D, 8=r', 9=p, 10=p'`
  -- `bex 7 (s₁)`: `0=s₁, 1=u, 2=w, 3=P₀, 4=le₀, 5=β₀, 6=P₁, 7=le₁, 8=D, 9=r', 10=p, 11=p'`
  -- `bex_const Pα (s₂)`: `0=s₂, 1=s₁, 2=u, 3=w, 4=P₀, ..., 12=p'`
  exact (DefinablePred.ball hTrans 3 ((PureDelta0.pair_mem 0 7 5).toDefinablePred.imp
    (DefinablePred.bex hTrans 4 ((PureDelta0.pair_mem 0 1 6).toDefinablePred.and
      (DefinablePred.bex hTrans 7 (DefinablePred.bex_const hTrans hPαM
        (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hLeαM 1 0).toDefinable).and
          ((definable_ufeq_check.reindex (fun | 0 => 7 | 1 => 8 | 2 => 2 | 3 => 12 | _ => 1)).and
            (hUF_R.reindex
              (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 2 | 4 => 11 | _ => 0)))))))))).of_iff
    fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]

theorem definable3_csIterLimitStep {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq : ZFSet.{u}} (hαM : α ∈ M.carrier) (hNM : N ∈ M.carrier)
    (hβsM : β_seq ∈ M.carrier) (hDsM : D_seq ∈ M.carrier) :
    Definable3 M.carrier (CSIterLimitStep M spec α N β_seq D_seq) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hGM := csIterGraph_mem spec
  have hRanGM : ran (csIterGraph M spec) ∈ M.carrier := ran_mem hGM
  -- Inner level: `0=le₁, 1=P₁, 2=pr₁, 3=le₀, 4=P₀, 5=pr₀, 6=D, 7=β₁, 8=β₀, 9=p', 10=r', 11=p, 12=r`
  have hBody : DefinablePred M.carrier (fun ρ =>
      ρ 10 ∈ ρ 1 ∧ restrict (ρ 10) (ρ 8) = ρ 12 ∧ ρ 9 ∈ N ∧ IsName (ρ 1) (ρ 9) ∧
      (∀ E ∈ N, (E ⊆ ρ 1 ∧ ∀ x ∈ ρ 1, ∃ y ∈ E, ZFSet.pair y x ∈ ρ 0) →
        ∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
          ∃ a ∈ E, a ∈ N ∧ ∃ v ∈ ρ 1, ZFSet.pair v w ∈ ρ 0 ∧ ZFSet.pair v a ∈ ρ 0) ∧
      (∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
        ∃ u ∈ ρ 1, ZFSet.pair u w ∈ ρ 0 ∧ ∃ s ∈ csIterP M spec α,
          ZFSet.pair u (restrict s (ρ 7)) ∈ ρ 0 ∧
          UniformForcesEq M.carrier (ρ 1) (ρ 0) u (ρ 9) (check ∅ s)) ∧
      (∀ s ∈ csIterP M spec α, ∀ w ∈ ρ 4, ZFSet.pair w (ρ 12) ∈ ρ 3 →
        UniformForcesEq M.carrier (ρ 4) (ρ 3) w (ρ 11) (check ∅ s) →
        ∀ γ ∈ ρ 7, γ ∉ ρ 8 → ∀ vs ∈ ran s, ZFSet.pair γ vs ∈ s →
          ∃ vr ∈ ran (ρ 10), ZFSet.pair γ vr ∈ ρ 10 ∧
            ∃ prγ ∈ ran (csIterGraph M spec), ZFSet.pair γ prγ ∈ csIterGraph M spec ∧
            ∃ Pγ leγ, prγ = ZFSet.pair Pγ leγ ∧
            ∃ Qle ∈ M.carrier, Qle = spec.stageQle γ Pγ leγ ∧
            ∀ u ∈ Pγ, ZFSet.pair u (restrict (ρ 10) γ) ∈ leγ →
              ZFSet.pair (restrict u (ρ 8)) w ∈ ρ 3 →
              UniformForcesMem M.carrier Pγ leγ u (opairName ∅ vr vs) Qle) ∧
      (∀ w ∈ ρ 1, ZFSet.pair w (ρ 10) ∈ ρ 0 →
        ∃ u ∈ ρ 1, ZFSet.pair u w ∈ ρ 0 ∧ ∃ s₁ ∈ ρ 6, ∃ s₂ ∈ csIterP M spec α,
          ZFSet.pair s₁ s₂ ∈ csIterLe M spec α ∧
          UniformForcesEq M.carrier (ρ 1) (ρ 0) u (ρ 9) (check ∅ s₁) ∧
          UniformForcesEq M.carrier (ρ 4) (ρ 3) (restrict u (ρ 8)) (ρ 11) (check ∅ s₂))) :=
    ((PureDelta0.mem 10 1).toDefinablePred.and
      ((pureDelta0_isRestrict 12 10 8).toDefinablePred.and
        (((DefinablePred.mem TransitiveModel.nonempty 10 0).spec hNM).and
          ((definable2_isName.reindex (fun | 0 => 1 | _ => 9)).and
            ((definable_csIterStep_c1 hNM |>.reindex (fun | 0 => 1 | 1 => 0 | _ => 10)).and
              ((definable_csIterStep_c2 spec hαM |>.reindex
                  (fun | 0 => 1 | 1 => 0 | 2 => 7 | 3 => 10 | _ => 9)).and
                ((definable_csIterStep_c3 spec hαM |>.reindex
                    (fun | 0 => 4 | 1 => 3 | 2 => 8 | 3 => 7 | 4 => 12 | 5 => 11 | _ => 10)).and
                  (definable_csIterStep_c4 spec hαM |>.reindex
                    (fun | 0 => 4 | 1 => 3 | 2 => 8 | 3 => 1 | 4 => 0 | 5 => 6 | 6 => 10
                         | 7 => 11 | _ => 9)))))))))
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
  have hInsPair : DefinablePred M.carrier
      (fun ρ => ZFSet.pair (insert (ρ 1) (ρ 1)) (ρ 0) ∈ β_seq) := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = insert (ρ 1) (ρ 1)) :=
      ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
        ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    exact (DefinablePred.ex ((hIsSucc.reindex (fun | 0 => 0 | _ => 2)).toDefinablePred.and
      (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hβsM 0 1).toDefinable)).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨k', _, hk', hp⟩ => hk' ▸ hp,
          fun hp => ⟨insert (ρ 1) (ρ 1), TransitiveModel.insert_mem (hρ 1) (hρ 1), rfl, hp⟩⟩
  -- Unpack outer quantifiers from `0=k, 1=st, 2=st'`:
  -- `bex_pair_ 1` (`0=p, 1=r, 2=k, 3=st, 4=st'`)
  -- `bex_pair_ 4` (`0=p', 1=r', 2=p, 3=r, 4=k, 5=st, 6=st'`)
  -- `bex_const α (β₀)` (`0=β₀, 1=p', 2=r', 3=p, 4=r, 5=k, 6=st, 7=st'`)
  -- `bex_const α (β₁)` (`0=β₁, 1=β₀, 2=p', 3=r', 4=p, 5=r, 6=k, 7=st, 8=st'`)
  -- `bex_const N (D)` (`0=D, 1=β₁, 2=β₀, 3=p', 4=r', 5=p, 6=r, 7=k, 8=st, 9=st'`)
  -- `bex_const ranG (pr₀)` -> `bex_pair_ 0` -> `bex_const ranG (pr₁)` -> `bex_pair_ 0` -> `hBody`
  exact (DefinablePred.bex_pair_ 1 (DefinablePred.bex_pair_ 4
    (DefinablePred.bex_const hTrans hαM
      (((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hβsM 5 0).toDefinable).and
        (DefinablePred.bex_const hTrans hαM
          ((hInsPair.reindex (fun | 0 => 0 | _ => 6)).and
            (DefinablePred.bex_const hTrans hNM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hDsM 7 0).toDefinable.and
                (DefinablePred.bex_const hTrans hRanGM
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 3 0).toDefinable
                    |>.and (DefinablePred.bex_pair_ 0
                      (DefinablePred.bex_const hTrans hRanGM
                        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hGM 5 0)
                          |>.toDefinable.and (DefinablePred.bex_pair_ 0 hBody)))))))))))))).of_iff
    fun _ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ, CSIterLimitStep]
    exact ⟨fun ⟨r, p, h1, r', p', h2, hRest⟩ => ⟨r, p, r', p', h1, h2, hRest⟩,
      fun ⟨r, p, r', p', h1, h2, hRest⟩ => ⟨r, p, h1, r', p', h2, hRest⟩⟩

/-- Builds an `ω`-sequence `seq ∈ M` in `P_α × N` starting at `(q, p_dot)` via `wfRec` +
`TransitiveModel.choice`, whenever step 0 and every reachable step have a `CSIterLimitStep`
successor. -/
theorem csIter_limit_build_seq {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq q p_dot : ZFSet.{u}} (hαM : α ∈ M.carrier) (hNM : N ∈ M.carrier)
    (hβsM : β_seq ∈ M.carrier) (hDsM : D_seq ∈ M.carrier)
    (hqP : q ∈ csIterP M spec α) (hpN : p_dot ∈ N)
    (hStep0 : ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} 0) (ZFSet.pair q p_dot) z)
    (hStepSucc : ∀ (j : ℕ) (st₀ st : ZFSet.{u}),
      st ∈ ZFSet.prod (csIterP M spec α) N →
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) st₀ st →
      ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
        CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} (j + 1)) st z) :
    ∃ seq ∈ M.carrier, ZFSet.IsFunc ZFSet.omega.{u} (ZFSet.prod (csIterP M spec α) N) seq ∧
      apply seq (zfNat.{u} 0) = ZFSet.pair q p_dot ∧
      ∀ m : ℕ, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m)
        (apply seq (zfNat.{u} m)) (apply seq (zfNat.{u} (m + 1))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let B := ZFSet.prod (csIterP M spec α) N
  have hBM : B ∈ M.carrier := TransitiveModel.prod_mem (csIterP_mem spec hαM) hNM
  have hInitB : ZFSet.pair q p_dot ∈ B := ZFSet.pair_mem_prod.mpr ⟨hqP, hpN⟩
  have hInitM : ZFSet.pair q p_dot ∈ M.carrier := hTrans hBM hInitB
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
  have hStepDef := definable3_csIterLimitStep spec hαM hNM hβsM hDsM
  let Ψ (n rec st' : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ st' = ZFSet.pair q p_dot) ∨
    (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran rec, ZFSet.pair k prev ∈ rec ∧
      CSIterLimitStep M spec α N β_seq D_seq k prev st' ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ st' ∈ e ∧
        ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
          ¬ CSIterLimitStep M spec α N β_seq D_seq k prev z)
  have hΨDef : Definable3 M.carrier Ψ := by
    have hIsSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 1 = insert (ρ 0) (ρ 0)) :=
      ((PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 1).and (PureDelta0.ball 0 (PureDelta0.mem 0 2)))).of_iff fun _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
          rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩,
          fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    have hD1 : Definable3 M.carrier (fun n _ st' => n = ∅ ∧ st' = ZFSet.pair q p_dot) :=
      (((PureDelta0.ball 0 (PureDelta0.mem 0 0)).of_iff fun ρ => by
          simp only [envCons_zero]
          exact ⟨fun h => ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_irrefl z (h z hz)).elim,
            fun hz => (ZFSet.notMem_empty z hz).elim⟩,
            fun h z hz => (ZFSet.notMem_empty z (h ▸ hz)).elim⟩).toDefinablePred.and
        ((DefinablePred.eq TransitiveModel.nonempty 3 0).spec hInitM)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hD2 : Definable3 M.carrier (fun n rec st' =>
        ∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran rec, ZFSet.pair k prev ∈ rec ∧
          CSIterLimitStep M spec α N β_seq D_seq k prev st' ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ st' ∈ e ∧
            ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
              ¬ CSIterLimitStep M spec α N β_seq D_seq k prev z) :=
      (DefinablePred.bex hTrans 0 ((hIsSucc.toDefinablePred).and
        (DefinablePred.bex_ran_ 2 ((PureDelta0.pair_mem 1 0 3).toDefinablePred.and
          ((hStepDef.reindex (fun | 0 => 1 | 1 => 0 | _ => 4)).and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 5).toDefinable.and
                (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hBM
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 1 0).toDefinable
                    |>.imp (hStepDef.reindex (fun | 0 => 4 | 1 => 3 | _ => 0)).not)))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (hD1.or hD2).of_iff fun _ _ => Iff.rfl
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n rec => ZFSet.sUnion (ZFSet.sep (Ψ n rec) B)
  have hGM : ∀ n ∈ M.carrier, ∀ rec ∈ M.carrier, ZFSet.sep (Ψ n rec) B ∈ M.carrier :=
    fun n hn rec hr => TransitiveModel.sep_mem_of_definable
      (((hΨDef.spec hn).spec hr).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hBM
  have hHM : ∀ n ∈ M.carrier, ∀ rec ∈ M.carrier, H n rec ∈ M.carrier := fun n hn rec hr =>
    TransitiveModel.sUnion_mem (hGM n hn rec hr)
  have hHDef : Definable3 M.carrier (fun n rec z => z = H n rec) := by
    have hGDef : Definable3 M.carrier (fun n rec s => s = ZFSet.sep (Ψ n rec) B) :=
      ((DefinablePred.ball hTrans 2
        (((DefinablePred.mem TransitiveModel.nonempty 1 0).spec hBM).and
          (hΨDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)))).and
        (DefinablePred.ball_const hTrans hBM
          ((hΨDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).imp
            (PureDelta0.mem 0 3).toDefinablePred))).of_iff fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => by
            rw [ZFSet.mem_sep]; exact ⟨h1 x, fun ⟨hxB, hxΨ⟩ => h2 x hxB hxΨ⟩,
          fun h => h ▸ ⟨fun x hx => ZFSet.mem_sep.mp hx,
            fun x hxB hxΨ => ZFSet.mem_sep.mpr ⟨hxB, hxΨ⟩⟩⟩
    exact (DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (PureDelta0.isSUnion 0 3).toDefinablePred)).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, H]
      exact ⟨fun ⟨s, _, hs, hz⟩ => by rw [hz, hs], fun hz => ⟨_, hGM _ (hρ 0) _ (hρ 1), rfl, hz⟩⟩
  let seq := wfRecGraph H ZFSet.omega.{u}
  have hSeqM : seq ∈ M.carrier := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ m : ℕ, wfRec H (zfNat.{u} m) ∈ B ∧
      (m = 0 → wfRec H (zfNat.{u} 0) = ZFSet.pair q p_dot) ∧
      (∀ j : ℕ, m = j + 1 → CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j)
        (wfRec H (zfNat.{u} j)) (wfRec H (zfNat.{u} (j + 1)))) := by
    intro m; induction m with
    | zero =>
      have h0 : wfRec H (zfNat.{u} 0) = ZFSet.pair q p_dot := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ B) = ZFSet.pair q p_dot
        have hSep : ZFSet.sep (Ψ (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0))) B =
            {ZFSet.pair q p_dot} := by
          ext z; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, Ψ, zfNat]
          exact ⟨fun ⟨_, h⟩ => h.elim (fun h1 => h1.2)
              (fun ⟨k, hk, _⟩ => (ZFSet.notMem_empty k hk).elim),
            fun h => ⟨h ▸ hInitB, Or.inl ⟨trivial, h⟩⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ hInitB, fun _ => h0, fun _ h => by omega⟩
    | succ j ih =>
      obtain ⟨hjB, hj0, hjSucc⟩ := ih
      have hExNext : ∃ z ∈ B, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j)
          (wfRec H (zfNat.{u} j)) z := by
        rcases j with _ | i
        · rw [hj0 rfl]; exact hStep0
        · exact hStepSucc i _ _ hjB (hjSucc i rfl)
      obtain ⟨z₀, hz₀B, hz₀St⟩ := hExNext
      obtain ⟨ξ₀, hξ₀γ, hξ₀z₀⟩ := heSurj z₀ hz₀B
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ z ∈ B, ZFSet.pair ξ z ∈ e ∧
          CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) (wfRec H (zfNat.{u} j)) z }
      obtain ⟨ξ, hξγ, hξrk, z₁, hz₁B, hξz₁, hz₁St⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, z₀, hz₀B, hξ₀z₀, hz₀St⟩
      have hMin : ∀ η ∈ ξ, ∀ z ∈ B, ZFSet.pair η z ∈ e →
          ¬ CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) (wfRec H (zfNat.{u} j)) z :=
        fun η hη z hzB hηz hSt => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, z, hzB, hηz, hSt⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      have hEqS : wfRec H (zfNat.{u} (j + 1)) = z₁ := by
        rw [wfRec_eq]; change ZFSet.sUnion (ZFSet.sep _ B) = z₁
        have hne0 : zfNat.{u} (j + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat j) (h ▸ ZFSet.mem_insert _ _)
        have hPairR : ZFSet.pair (zfNat.{u} j) (wfRec H (zfNat.{u} j)) ∈
            wfRecGraph H (zfNat.{u} (j + 1)) :=
          mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩
        have hSep : ZFSet.sep (Ψ (zfNat.{u} (j + 1)) (wfRecGraph H (zfNat.{u} (j + 1)))) B =
            {z₁} := by
          ext z; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, Ψ]
          constructor
          · rintro ⟨hzB, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, hSt, ξ', hξ'γ, hξ'z, hMin'⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (j + 1)))
              have hij : i = j := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst hij
              have hPrevEq : prev = wfRec H (zfNat.{u} i) := by
                obtain ⟨k', _, hEq⟩ := mem_wfRecGraph.mp hkp
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
              rw [hPrevEq] at hSt hMin'
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ'γ) with
                hLt | rfl | hGt
              · exact (hMin' ξ hLt z₁ hz₁B hξz₁ hz₁St).elim
              · exact (isFunction_of_isFunc heFunc).2 ξ z z₁ hξ'z hξz₁
              · exact (hMin ξ' hGt z hzB hξ'z hSt).elim
          · rintro rfl
            exact ⟨hz₁B, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, _,
              mem_ran.mpr ⟨_, hPairR⟩, hPairR, hz₁St, ξ, hξγ, hξz₁, hMin⟩⟩
        rw [hSep, ZFSet.sUnion_singleton]
      exact ⟨hEqS.symm ▸ hz₁B, fun h => by omega,
        fun j' h => by obtain rfl : j' = j := (Nat.succ.inj h).symm; exact hEqS.symm ▸ hz₁St⟩
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} B seq := by
    refine ⟨fun z hz => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (hStage m).1⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨wfRec H (zfNat.{u} m), mem_wfRecGraph.mpr ⟨zfNat m, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hSeqApp : ∀ m : ℕ, apply seq (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  exact ⟨seq, hSeqM, hSeqFunc, (hSeqApp 0).trans ((hStage 0).2.1 rfl),
    fun m => by rw [hSeqApp m, hSeqApp (m + 1)]; exact (hStage (m + 1)).2.2 m rfl⟩

/-- Let `r₀` be `(N, P_{β₀})`-generic for `β₀ = β_seq(m)`, and let `p₀ ∈ N` be a `P_{β₀}`-name which
`r₀` forces to be a condition of `P_α` with restriction to `β₀` in the generic filter. If the
extension property holds at the stage `β_seq(m + 1)`, then `(r₀, p₀)` has a successor for
`CSIterLimitStep` at `m`. -/
theorem csIter_limit_step_exists {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq D_seq r₀ p₀ : ZFSet.{u}} {m : ℕ}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (h1θ : aleph1In M.carrier ∈ θ)
    (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hDFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (ZFSet.sep (fun D => D ⊆ csIterP M spec α ∧ (csIterPoset M spec hα).IsDense D) N) D_seq)
    (hIH1 : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2)))
    (hr₀P : r₀ ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hr₀Gen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))) N r₀)
    (hp₀N : p₀ ∈ N)
    (hp₀Name : IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P p₀)
    (hFM₀ : CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r₀ p₀) :
    ∃ z ∈ ZFSet.prod (csIterP M spec α) N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m) (ZFSet.pair r₀ p₀) z := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  let β₀ := apply β_seq (zfNat.{u} m)
  let β₁ := apply β_seq (zfNat.{u} (m + 1))
  let D := apply D_seq (zfNat.{u} m)
  have hβ₀I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  have hβ₁I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
  have hDI := ZFSet.mem_sep.mp (apply_mem_codomain hDFunc (zfNat_mem_omega m))
  have hβ₀κ : β₀ ∈ κ := csIter_subset_kappa spec hα hβ₀I.2
  have hβ₁κ : β₁ ∈ κ := csIter_subset_kappa spec hα hβ₁I.2
  have hβ₀In : β₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₀κ
  have hβ₁In : β₁ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₁κ
  have hαOrd := csIter_isOrdinal spec hα
  have hβ₀α : β₀ ⊆ α := hαOrd.isTransitive β₀ hβ₀I.2
  have hβ₁α : β₁ ⊆ α := hαOrd.isTransitive β₁ hβ₁I.2
  have hβ₀β₁ : β₀ ⊆ β₁ := (hαOrd.mem hβ₁I.2).isTransitive β₀ hβInc
  have hβ₀M := csIter_mem_M spec hβ₀In; have hβ₁M := csIter_mem_M spec hβ₁In
  have hαM := csIter_mem_M spec hα
  let P₀ := csIterPoset M spec hβ₀In; let P₁ := csIterPoset M spec hβ₁In
  let Pα := csIterPoset M spec hα
  obtain ⟨hP₁N, hLe₁N, hPow₁H⟩ :=
    csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN hβ₁In hβ₁α hβ₁I.1
  -- 1. Build `p₀' ∈ N` evaluating to `restrict (val G p₀) β₁`, apply IH to `β₁`!
  obtain ⟨p₀', hp₀'N, hp₀'Name, hp₀'Val⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ hα
    hPowαH hEl hPαN hLeαN hβ₀In hβ₀α hβ₀I.1 hβ₁I.1 hp₀N hp₀Name
  have hFM' : CSIterForcesMemP M spec hβ₀In hβ₁In r₀ p₀' := fun G hG hr₀G => by
    obtain ⟨hvP, hvR⟩ := hFM₀ G hG hr₀G
    rw [hp₀'Val G hG hvP, restrict_restrict_of_subset hβ₀β₁]
    exact ⟨csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hvP, hvR⟩
  obtain ⟨r₁, hr₁P, hr₁R, hr₁Gen, hr₁CL⟩ := hIH1 hθM hθReg h1θ hPow₁H hEl hP₁N hLe₁N hβ₀In hβ₀β₁
    hβ₀I.1 hr₀P hr₀Gen hp₀'N hp₀'Name hFM'
  -- 2. `r₁` forces `restrict (val (G' ∩ P₀) p₀) β₁ ∈ G'` via `csIter_forces_mem_G_of_coord_le`!
  have hr₁Force : ∀ (G' : Set ZFSet.{u}), IsGeneric P₁ G' → r₁ ∈ G' →
      let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
      val Gβ p₀ ∈ Pα.P ∧ restrict (val Gβ p₀) β₁ ∈ G' := by
    intro G' hG' hr₁G'
    let Gβ := { p | p ∈ P₀.P ∧ p ∈ G' }
    have hGβ : IsGeneric P₀ Gβ := csIter_generic_restrict spec hβ₀In hβ₁In hβ₀β₁ hG'
    have hr₀Gβ : r₀ ∈ Gβ := ⟨hr₀P, hr₁R ▸ hG'.upward hr₁G'
      (csIterP_mono spec hβ₀M hβ₁M hβ₀β₁
        (csIterP_restrict_mem spec (hαOrd.mem hβ₀I.2) hβ₀M hβ₁M hr₁P))
      (csIter_le_restrict_self spec hβ₀In hβ₁In hβ₀β₁ hr₁P)⟩
    have hvP := (hFM₀ Gβ hGβ hr₀Gβ).1
    have hv'G := csIter_forces_mem_G_of_coord_le spec hβ₀In hβ₁In hβ₀β₁ hr₁P
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1 hp₀'Name
      (hr₁R.symm ▸ hFM') hr₁CL hG' hr₁G'
    rw [hp₀'Val Gβ hGβ hvP] at hv'G; exact ⟨hvP, hv'G⟩
  -- 3. Build `p₁ ∈ N` via `csIter_dense_extension_name_in_submodel`!
  obtain ⟨p₁, hp₁N, hp₁Name, hp₁Spec⟩ := csIter_dense_extension_name_in_submodel spec hθM hθReg hWθ
    hα hPowαH hEl hPαN hLeαN hβ₀In hβ₁In hβ₀β₁ hβ₁α hβ₀I.1 hβ₁I.1 hDI.1 hDI.2.1 hDI.2.2
    hp₀N hp₀Name hr₁Force
  have hFM₁ : CSIterForcesMemP M spec hβ₁In hα r₁ p₁ := fun G' hG' hr₁G' =>
    ⟨hDI.2.1 (hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.2⟩
  have hFD : CSIterForcesDenseLe M spec hβ₀In hβ₁In hα D r₁ p₀ p₁ := fun G' hG' hr₁G' =>
    ⟨(hp₁Spec G' hG' hr₁G').1, (hp₁Spec G' hG' hr₁G').2.1⟩
  have hp₀M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀N)).1
  have hp₁M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₁N)).1
  have hp₀'M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hp₀'N)).1
  have hDM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hDI.1)).1
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  -- 4. Package into `CSIterLimitStep`!
  have hGraph0 : ZFSet.pair β₀ (ZFSet.pair P₀.P P₀.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₀In, rfl, rfl⟩
  have hGraph1 : ZFSet.pair β₁ (ZFSet.pair P₁.P P₁.le) ∈ csIterGraph M spec :=
    (pair_mem_wfRecGraph_csIter spec).mpr ⟨hβ₁In, rfl, rfl⟩
  refine ⟨ZFSet.pair r₁ p₁, ZFSet.pair_mem_prod.mpr ⟨csIterP_mono spec hβ₁M hαM hβ₁α hr₁P, hp₁N⟩,
    r₀, p₀, r₁, p₁, rfl, rfl,
    β₀, hβ₀I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega m),
    β₁, hβ₁I.2, pair_apply_mem (isFunction_of_isFunc hβFunc)
      ((dom_eq_of_isFunc hβFunc).symm ▸ zfNat_mem_omega (m + 1)),
    D, hDI.1, pair_apply_mem (isFunction_of_isFunc hDFunc)
      ((dom_eq_of_isFunc hDFunc).symm ▸ zfNat_mem_omega m),
    _, mem_ran.mpr ⟨β₀, hGraph0⟩, hGraph0, P₀.P, P₀.le, rfl,
    _, mem_ran.mpr ⟨β₁, hGraph1⟩, hGraph1, P₁.P, P₁.le, rfl,
    hr₁P, hr₁R, hp₁N, hp₁Name, ?_, ?_, ?_, ?_⟩
  · intro E hEN ⟨hESub, hEDense⟩ w hwP hwr₁
    obtain ⟨a, haInt, v, hvP, hvw, hva⟩ := hr₁Gen.2 E hEN hESub hEDense w hwr₁
    obtain ⟨haE, haN⟩ := ZFSet.mem_inter.mp haInt
    exact ⟨a, haE, haN, v, hvP, hvw, hva⟩
  · exact (csIterForcesMemP_iff_uniform spec hβ₁In hα hr₁P hp₁M hp₁Name).mp hFM₁
  · intro s hsP w hwP hwr₀ hUw γ hγβ₁ hγβ₀ vs hvsRan hγvs
    have hγOrd := (hαOrd.mem hβ₁I.2).mem hγβ₁
    have hγκ : γ ∈ κ := csIter_subset_kappa spec hβ₁In hγβ₁
    have hRestrP : restrict s β₁ ∈ P₁.P := csIterP_restrict_mem spec (hαOrd.mem hβ₁I.2) hβ₁M hαM hsP
    have hwEq : ForcesEq P₀ w p₀ (check ∅ s) :=
      (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀M
        (check_mem h0M (hTrans Pα.P_mem hsP))).mp hUw
    have hwEq' : ForcesEq P₀ w p₀' (check ∅ (restrict s β₁)) := by
      rw [forcesEq_iff_forall_generic M P₀ hwP hp₀'M (check_mem h0M (hTrans P₁.P_mem hRestrP))
        hp₀'Name (isName_check P₀.one_mem_P _)]
      intro G hG hwG
      have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
      have hsVal : val G p₀ = s :=
        ((truth_eq hG hp₀M (check_mem h0M (hTrans Pα.P_mem hsP)) hp₀Name
          (isName_check P₀.one_mem_P s)).mpr ⟨w, hwG, hwEq⟩).trans (val_check h0G s)
      rw [hp₀'Val G hG (hsVal.symm ▸ hsP), hsVal, val_check h0G]
    have hUw' := (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwP) hp₀'M
      (check_mem h0M (hTrans P₁.P_mem hRestrP))).mpr hwEq'
    have hγvsR : ZFSet.pair γ vs ∈ restrict s β₁ := mem_restrict.mpr ⟨hγvs, γ, hγβ₁, vs, rfl⟩
    have hU3 := (csIterCoordLe_iff_uniform spec hβ₀In hβ₁In hβ₀β₁ hr₁P hp₀'M hp₀'Name
      (hr₁R.symm ▸ hFM')).mp hr₁CL
    obtain ⟨vr, hvrRan, hγvr, hForU⟩ := hU3 (restrict s β₁) hRestrP w hwP (hr₁R.symm ▸ hwr₀) hUw'
      γ hγβ₁ hγβ₀ vs (mem_ran.mpr ⟨γ, hγvsR⟩) hγvsR
    have hGraphγ : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ) (csIterLe M spec γ)) ∈
        csIterGraph M spec :=
      (pair_mem_wfRecGraph_csIter spec).mpr ⟨ZFSet.mem_insert_of_mem κ hγκ, rfl, rfl⟩
    exact ⟨vr, hvrRan, hγvr, _, mem_ran.mpr ⟨γ, hGraphγ⟩, hGraphγ,
      csIterP M spec γ, csIterLe M spec γ, rfl,
      (csIterStageQ M spec hγκ).qLe, (csIterStageQ M spec hγκ).Q_le_mem,
      csIterStageQ_Qle spec hγκ, hForU⟩
  · exact (csIterForcesDenseLe_iff_uniform spec hβ₀In hβ₁In hα hβ₀β₁ hDM hr₁P hp₀M hp₀Name
      hp₁M hp₁Name (hr₁R.symm ▸ hFM₀)).mp hFD

/-- What `CSIterLimitStep` at `m` says about generic filters: the new condition is
`(N, P_{β₁})`-generic, it forces the new name to be a condition of `P_α` with restriction to `β₁` in
the generic filter (`CSIterForcesMemP`), to lie in the dense set and to extend the old name
(`CSIterForcesDenseLe`), and it lies below the old name on `[β₀, β₁)`. -/
theorem csIter_limit_unpack_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq D_seq r₀ p₀ r₁ p₁ : ZFSet.{u}} {m : ℕ}
    (hα : α ∈ insert κ κ) (hNM : N ∈ M.carrier)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hDFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (ZFSet.sep (fun D => D ⊆ csIterP M spec α ∧ (csIterPoset M spec hα).IsDense D) N) D_seq)
    (hp₀M : p₀ ∈ M.carrier)
    (hp₀Name : IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P p₀)
    (hFM₀ : CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r₀ p₀)
    (hSt : CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} m)
      (ZFSet.pair r₀ p₀) (ZFSet.pair r₁ p₁)) :
    let β₀ := apply β_seq (zfNat.{u} m)
    let β₁ := apply β_seq (zfNat.{u} (m + 1))
    let hβ₀In := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
    let hβ₁In := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2)
    r₁ ∈ (csIterPoset M spec hβ₁In).P ∧ restrict r₁ β₀ = r₀ ∧
    p₁ ∈ N ∧ IsName (csIterPoset M spec hβ₁In).P p₁ ∧
    IsNGenericIn M.carrier (csIterPoset M spec hβ₁In) N r₁ ∧
    CSIterForcesMemP M spec hβ₁In hα r₁ p₁ ∧
    CSIterForcesDenseLe M spec hβ₀In hβ₁In hα (apply D_seq (zfNat.{u} m)) r₁ p₀ p₁ ∧
    (∀ (γ : ZFSet.{u}) (hγβ₁ : γ ∈ β₁), γ ∉ β₀ →
      let hγκ := csIter_subset_kappa spec hβ₁In hγβ₁
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict r₁ γ ∈ K →
        let K₀ := { p | p ∈ (csIterPoset M spec hβ₀In).P ∧ p ∈ K }
        γ ∈ dom (val K₀ p₀) →
          γ ∈ dom r₁ ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply r₁ γ)) (val K (apply (val K₀ p₀) γ))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let β₀ := apply β_seq (zfNat.{u} m); let β₁ := apply β_seq (zfNat.{u} (m + 1))
  let D := apply D_seq (zfNat.{u} m)
  have hβ₀I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  have hβ₁I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
  have hDI := ZFSet.mem_sep.mp (apply_mem_codomain hDFunc (zfNat_mem_omega m))
  have hβ₀κ := csIter_subset_kappa spec hα hβ₀I.2
  have hβ₁κ := csIter_subset_kappa spec hα hβ₁I.2
  have hβ₀In : β₀ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₀κ
  have hβ₁In : β₁ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hβ₁κ
  have hαOrd := csIter_isOrdinal spec hα
  have hβ₀β₁ : β₀ ⊆ β₁ := (hαOrd.mem hβ₁I.2).isTransitive β₀ hβInc
  let P₀ := csIterPoset M spec hβ₀In; let P₁ := csIterPoset M spec hβ₁In
  let Pα := csIterPoset M spec hα
  obtain ⟨r0', p0', r1', p1', hE0, hE1, β₀', _, hβ₀'P, β₁', _, hβ₁'P, D', _, hD'P,
    pr₀, _, hGr0, P₀', le₀', rfl, pr₁, _, hGr1, P₁', le₁', rfl,
    hr₁P, hr₁R, hp₁N, hp₁Name, hC1, hC2, hC3, hC4⟩ := hSt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE0
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
  have hβ₀Eq : β₀' = β₀ := (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ₀'P).symm
  have hβ₁Eq : β₁' = β₁ := (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ₁'P).symm
  have hDEq : D' = D := (apply_eq_of_mem (isFunction_of_isFunc hDFunc) hD'P).symm
  subst hβ₀Eq; subst hβ₁Eq; subst hDEq
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr0
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr1
  have hr₁Gen : IsNGenericIn M.carrier P₁ N r₁ := ⟨hr₁P, fun E hEN hESub hEDense w hwr₁ => by
    obtain ⟨a, haE, haN, v, hvP, hvw, hva⟩ := hC1 E hEN ⟨hESub, hEDense⟩ w hwr₁.mem_left hwr₁
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haE, haN⟩, v, hvP, hvw, hva⟩⟩
  have hFM₁ : CSIterForcesMemP M spec hβ₁In hα r₁ p₁ :=
    (csIterForcesMemP_iff_uniform spec hβ₁In hα hr₁P (hTrans hNM hp₁N) hp₁Name).mpr hC2
  have hFD : CSIterForcesDenseLe M spec hβ₀In hβ₁In hα D r₁ p₀ p₁ :=
    (csIterForcesDenseLe_iff_uniform spec hβ₀In hβ₁In hα hβ₀β₁ (hTrans hNM hDI.1) hr₁P hp₀M hp₀Name
      (hTrans hNM hp₁N) hp₁Name (hr₁R.symm ▸ hFM₀)).mpr hC4
  refine ⟨hr₁P, hr₁R, hp₁N, hp₁Name, hr₁Gen, hFM₁, hFD, fun γ hγβ₁ hγβ₀ => ?_⟩
  dsimp only; intro K hK hr₁γK hγd
  have hγκ := csIter_subset_kappa spec hβ₁In hγβ₁
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ
  have hβ₀Ord := hαOrd.mem hβ₀I.2
  have hβ₀M := csIter_mem_M spec hβ₀In; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  have hβ₀Subγ : β₀ ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hβ₀Ord hγOrd with h | rfl | h
    · exact hγOrd.isTransitive β₀ h
    · exact fun _ hx => hx
    · exact (hγβ₀ h).elim
  let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
  let K₀ := { p | p ∈ P₀.P ∧ p ∈ K }
  have hK₀ : IsGeneric P₀ K₀ := csIter_generic_restrict spec hβ₀In hγIn hβ₀Subγ hK
  have hr₀K₀ : r₀ ∈ K₀ := by
    have hRestr0 : restrict (restrict r₁ γ) β₀ = r₀ := by
      rw [restrict_restrict_of_subset hβ₀Subγ, hr₁R]
    exact ⟨hr₁R ▸ csIterP_restrict_mem spec hβ₀Ord hβ₀M (csIter_mem_M spec hβ₁In) hr₁P,
      hRestr0 ▸ hK.upward hr₁γK (csIterP_mono spec hβ₀M hγM hβ₀Subγ
        (csIterP_restrict_mem spec hβ₀Ord hβ₀M hγM (hK.subset hr₁γK)))
        (csIter_le_restrict_self spec hβ₀In hγIn hβ₀Subγ (hK.subset hr₁γK))⟩
  have hsP := (hFM₀ K₀ hK₀ hr₀K₀).1
  let s := val K₀ p₀; have hsS := (mem_csIterP spec hα).mp hsP
  have h0K₀ : (∅ : ZFSet.{u}) ∈ K₀ := hK₀.one_mem
  obtain ⟨w₁, hw₁K₀, hw₁Eq⟩ := (truth_eq hK₀ hp₀M (check_mem h0M (hTrans Pα.P_mem hsP)) hp₀Name
    (isName_check P₀.one_mem_P s)).mp (val_check h0K₀ s).symm
  obtain ⟨w, hwK₀, hwr₀, hw1⟩ := hK₀.directed hr₀K₀ hw₁K₀
  have hUw := (uniformForcesEq_iff_forcesEq P₀ (hTrans P₀.P_mem hwK₀.1) hp₀M
    (check_mem h0M (hTrans Pα.P_mem hsP))).mpr (hw₁Eq.mono hw1)
  have hPairS := pair_apply_mem hsS.2.1 hγd
  obtain ⟨vr, _, hγvr, prγ, _, hGrγ, Pγ', leγ', rfl, Qle, _, hQleEq, hForU⟩ :=
    hC3 s hsP w hwK₀.1 hwr₀ hUw γ hγβ₁ hγβ₀ (apply s γ) (mem_ran.mpr ⟨γ, hPairS⟩) hPairS
  obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGrγ
  have hQleEq' : Qle = Qγ.qLe := hQleEq.trans (csIterStageQ_Qle spec hγκ).symm
  subst hQleEq'
  have hγr₁ : γ ∈ dom r₁ := mem_dom.mpr ⟨vr, hγvr⟩
  have hr₁S := (mem_csIterP spec hβ₁In).mp hr₁P
  have hAppR₁ : apply r₁ γ = vr := apply_eq_of_mem hr₁S.2.1 hγvr
  obtain ⟨u, huK, hur₁, huw⟩ := hK.directed hr₁γK hwK₀.2
  have huβ₀w : P₀.Le (restrict u β₀) w := by
    have hRestrW : restrict w β₀ = w := by
      have hwS := (mem_csIterP spec hβ₀In).mp hwK₀.1
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, valδ, rfl⟩ := hwS.2.1.1 z hz
        exact ⟨hz, δ, hwS.2.2.1 (mem_dom.mpr ⟨valδ, hz⟩), valδ, rfl⟩⟩
    rw [← hRestrW]; exact csIter_le_restrict spec hβ₀In hγIn huw
  have hvrB : vr ∈ Qγ.B := hAppR₁ ▸ (hr₁S.2.2.2.2 γ hγβ₁ hγr₁).1
  have hvsB : apply s γ ∈ Qγ.B := (hsS.2.2.2.2 γ (hαOrd.isTransitive β₁ hβ₁I.2 hγβ₁) hγd).1
  have huFM : ForcesMem Pγ u (opairName ∅ vr (apply s γ)) Qγ.qLe :=
    (uniformForcesMem_iff_forcesMem Pγ (hTrans Pγ.P_mem (hK.subset huK))
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB)) Qγ.Q_le_mem).mp
      (hForU u (hK.subset huK) hur₁ huβ₀w)
  refine ⟨hγr₁, ?_⟩
  rw [hAppR₁]; change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
  rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
  exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hvrB) (hTrans Qγ.B_mem hvsB))
    Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hvrB) (Qγ.B_names _ hvsB))
    Qγ.Q_le_name).mpr ⟨u, huK, huFM⟩

end ShelahPreservation

end TopologyByExample.Forcing
