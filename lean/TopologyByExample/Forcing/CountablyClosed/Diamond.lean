/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.DiamondNames
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Adding a subset of `ω₁` forces diamond

The generic guesses form a diamond sequence. A descending sequence of conditions decides more and
more of a name, and at its limit the condition can choose the guess.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- The relation used in the recursion belongs to `M`. It relates `(q, α)` to `(q', α')` if
`q' ≤ q`, `α < α'`, `q'` decides which `β < α` are in the set named by `σ`, `q'` forces some `γ`
with `α < γ < α'` into the set named by `τ`, and every `α''` which `ψ` codes in the domain of `q` is
below `α'`. -/
private theorem addOmega1_diamond_goodstep_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ) (hψM : ψ ∈ M) (hσM : σ ∈ M)
      (hτM : τ ∈ M) :
    let poset := addOmega1Poset M κ hκM
    let P1 := ZFSet.prod poset.P (aleph1In M)
    ZFSet.sep (fun z =>
      ∃ q ∈ poset.P, ∃ α ∈ aleph1In M, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M,
        z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧ poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
          ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q → α'' ∈ α'))
      (ZFSet.prod P1 P1) ∈ M := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFMDef := definable3_forcesMem poset
  have hChkDef := definable2_check poset.one_mem
  have hP11 := TransitiveModel.prod_mem h1M h1M
  have h0W1 := TransitiveModel.prod_mem hκM h1M
  -- env inside `∃ q α q' α'`: `0=α', 1=q', 2=α, 3=q, 4=z`
  have hEqZ : DefinablePred M (fun ρ =>
      ∃ p1 ∈ P1, p1 = ZFSet.pair (ρ 3) (ρ 2) ∧ ∃ p2 ∈ P1, p2 = ZFSet.pair (ρ 1) (ρ 0) ∧
        ρ 4 = ZFSet.pair p1 p2) :=
    (DefinablePred.bex_const hTrans hP1M ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
      (DefinablePred.bex_const hTrans hP1M ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
        (Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable))))
  have hDecP : DefinablePred M (fun ρ =>
      ∀ β ∈ ρ 2, ∃ c ∈ M, c = check poset.one β ∧
        (ForcesMem poset (ρ 1) c σ ∨
         ∀ u ∈ poset.P, poset.Le u (ρ 1) → ¬ ForcesMem poset u c σ)) :=
    DefinablePred.ball hTrans 2
      (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hσM).or
         (DefinablePred.ball_const hTrans poset.P_mem
           ((poset.delta0_le 0 4).toDefinable.imp
             ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)))))
  have hGamP : DefinablePred M (fun ρ =>
      ∃ γ ∈ ρ 0, ρ 2 ∈ γ ∧ ∃ c ∈ M, c = check poset.one γ ∧
        ForcesMem poset (ρ 1) c τ) :=
    DefinablePred.bex hTrans 0 ((Delta0Pred.mem hNe 3 0).toDefinable.and
      (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        ((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hτM))))
  have hBndRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=α', 1=q', 2=α, 3=q, 4=z, 5=ω₁, 6=ω₁×ω₁, 7=ψ, 8=κ×ω₁, 9=∅
      ∀ α'' ∈ ρ 5, ∀ β'' ∈ ρ 5, ∀ ξ ∈ ρ 5,
        ∀ ab ∈ ρ 6, ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ρ 7 →
          ∀ zξ ∈ ρ 8, zξ = ZFSet.pair (ρ 9) ξ → zξ ∈ dom (ρ 3) → α'' ∈ ρ 0) :=
    PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9
      ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.pair_mem 0 1 11).imp
        (PureDelta0.ball 12 ((PureDelta0.isPair 14 2 0).imp
          ((PureDelta0.mem_dom 0 8).imp (PureDelta0.mem 4 5)))))))))
  have hBndP : DefinablePred M (fun ρ =>
      ∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
        ∀ ab ∈ ZFSet.prod (aleph1In M) (aleph1In M),
          ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ψ →
            ∀ zξ ∈ ZFSet.prod κ (aleph1In M),
              zξ = ZFSet.pair (∅ : ZFSet.{u}) ξ → zξ ∈ dom (ρ 3) → α'' ∈ ρ 0) := by
    -- Reindex `hBndRaw` so the 5 constant parameters sit at indices 0..4 and `α',q',α,q,z` at 5..9,
    -- then specialize 5 times!
    have hRe := (PureDelta0.toDefinablePred (M := M) hBndRaw).reindex
      (fun | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 8 | 4 => 9
           | 5 => 0 | 6 => 1 | 7 => 2 | 8 => 3 | 9 => 4 | n => n)
    have hS := ((((hRe.spec h1M).spec hP11).spec hψM).spec h0W1).spec h0M
    exact hS.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hD1 : Definable1 M (fun z =>
      ∃ q ∈ poset.P, ∃ α ∈ aleph1In M, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M,
        (∃ p1 ∈ P1, p1 = ZFSet.pair q α ∧ ∃ p2 ∈ P1, p2 = ZFSet.pair q' α' ∧
          z = ZFSet.pair p1 p2) ∧ poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ∃ c ∈ M, c = check poset.one β ∧
          (ForcesMem poset q' c σ ∨
           ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u c σ)) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ∃ c ∈ M, c = check poset.one γ ∧
          ForcesMem poset q' c τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ∀ ab ∈ ZFSet.prod (aleph1In M) (aleph1In M),
            ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ψ →
              ∀ zξ ∈ ZFSet.prod κ (aleph1In M),
                zξ = ZFSet.pair (∅ : ZFSet.{u}) ξ → zξ ∈ dom q → α'' ∈ α')) :=
    DefinablePred.bex_const hTrans poset.P_mem
      (DefinablePred.bex_const hTrans h1M
        (DefinablePred.bex_const hTrans poset.P_mem
          (DefinablePred.bex_const hTrans h1M
            (hEqZ.and ((poset.delta0_le 1 3).toDefinable.and
              ((Delta0Pred.mem hNe 2 0).toDefinable.and
                (hDecP.and (hGamP.and hBndP))))))))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun q => and_congr_right fun hq =>
      exists_congr fun α => and_congr_right fun hα =>
      exists_congr fun q' => and_congr_right fun hq' =>
      exists_congr fun α' => and_congr_right fun hα' =>
      and_congr ⟨fun ⟨_, _, rfl, _, _, rfl, h⟩ => h, fun h =>
        ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl,
          ZFSet.pair q' α', ZFSet.pair_mem_prod.mpr ⟨hq', hα'⟩, rfl, h⟩⟩
      (and_congr Iff.rfl (and_congr Iff.rfl (and_congr
        (forall_congr' fun β => imp_congr_right fun hβα =>
          ⟨fun ⟨_, _, hE, h⟩ => hE ▸ h, fun h =>
            ⟨check poset.one β, check_mem poset.one_mem
              (hTrans h1M (isOrdinal_aleph1In.isTransitive _ hα hβα)), rfl, h⟩⟩)
        (and_congr (exists_congr fun γ => and_congr_right fun hγα' => and_congr_right fun _ =>
          ⟨fun ⟨_, _, hE, h⟩ => hE ▸ h, fun h =>
            ⟨check poset.one γ, check_mem poset.one_mem
              (hTrans h1M (isOrdinal_aleph1In.isTransitive _ hα' hγα')), rfl, h⟩⟩)
          (forall_congr' fun α'' => imp_congr_right fun hα'' =>
           forall_congr' fun β'' => imp_congr_right fun hβ'' =>
           forall_congr' fun ξ => imp_congr_right fun hξ =>
            ⟨fun h h1 h2 => h _ (ZFSet.pair_mem_prod.mpr ⟨hα'', hβ''⟩) rfl h1
              _ (ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩) rfl h2,
             fun h _ _ hE1 h1 _ _ hE2 h2 => h (hE1 ▸ h1) (hE2 ▸ h2)⟩))))))
    (TransitiveModel.prod_mem hP1M hP1M)

/-- In `M` there is a sequence of pairs `(q_n, α_n)` with `q_0 = q₀` such that consecutive pairs are
related by `GoodStep`. The conditions `q_n` are descending and lie below `p₀`. -/
private theorem addOmega1_diamond_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ p₀ q₀ GoodStep : ZFSet.{u}} (hκM : κ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hq₀P : q₀ ∈ (addOmega1Poset M κ hκM).P) (hq₀p₀ : (addOmega1Poset M κ hκM).Le q₀ p₀)
    (hGoodStepM : GoodStep ∈ M)
    (hGoodStepDef : GoodStep = ZFSet.sep (fun z =>
      ∃ q ∈ (addOmega1Poset M κ hκM).P, ∃ α ∈ aleph1In M,
      ∃ q' ∈ (addOmega1Poset M κ hκM).P, ∃ α' ∈ aleph1In M,
        z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧
        (addOmega1Poset M κ hκM).Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one β) σ ∨
          ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q' →
            ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧
          ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one γ) τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q → α'' ∈ α'))
      (ZFSet.prod (ZFSet.prod (addOmega1Poset M κ hκM).P (aleph1In M))
        (ZFSet.prod (addOmega1Poset M κ hκM).P (aleph1In M))))
    (hOneStep : ∀ q ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le q p₀ →
      ∀ α ∈ aleph1In M,
        ∃ q' ∈ (addOmega1Poset M κ hκM).P, ∃ α' ∈ aleph1In M,
          (addOmega1Poset M κ hκM).Le q' q ∧ α ∈ α' ∧
          (∀ β ∈ α, ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one β) σ ∨
            ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q' →
              ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ) ∧
          (∃ γ ∈ α', α ∈ γ ∧
            ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one γ) τ) ∧
          (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M,
            ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ α')) :
    let poset := addOmega1Poset M κ hκM
    ∃ ch ∈ M, ∃ qSeq ∈ M, ∃ αSeq ∈ M,
      ZFSet.IsFunc ZFSet.omega poset.P qSeq ∧
      ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq ∧
      (∀ n ∈ ZFSet.omega, apply ch n = ZFSet.pair (apply qSeq n) (apply αSeq n)) ∧
      apply qSeq ∅ = q₀ ∧
      (∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ ∧
        ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep) ∧
      (∀ n ∈ ZFSet.omega, poset.Le (apply qSeq (insert n n)) (apply qSeq n)) := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  let StepP1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun _ a b =>
    ZFSet.pair a b ∈ GoodStep ∨ ((∀ b' ∈ P1, ZFSet.pair a b' ∉ GoodStep) ∧ b = a)
  have hStepP1Def : Definable3 M StepP1 := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    exact ((Delta0Pred.pair_mem_const hTrans hNe hGoodStepM 1 2).or
      ((Delta0Pred.ball_const hTrans hP1M
        (Delta0Pred.pair_mem_const hTrans hNe hGoodStepM 2 0).not).and
        (Delta0Pred.eq hNe 2 1))).toDefinable
  have hStepP1Ex : ∀ n ∈ ZFSet.omega, ∀ a ∈ P1, ∃ b ∈ P1, StepP1 n a b := by
    intro _ _ a ha
    by_cases hEx : ∃ b ∈ P1, ZFSet.pair a b ∈ GoodStep
    · obtain ⟨b, hb, hab⟩ := hEx; exact ⟨b, hb, Or.inl hab⟩
    · push Not at hEx; exact ⟨a, ha, Or.inr ⟨hEx, rfl⟩⟩
  have h0In1 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨ch, hChFuns, hCh0, hChSuccNat⟩ := exists_omega_chain_of_step hP1M
    (ZFSet.pair_mem_prod.mpr ⟨hq₀P, h0In1⟩) hStepP1Def hStepP1Ex
  obtain ⟨hChM, hChFunc⟩ := (TransitiveModel.mem_funsIn hW hP1M).mp hChFuns
  -- Project `ch` to `qSeq : ω → poset.P` and `αSeq : ω → ω₁`!
  let qSeq := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
      ∃ α ∈ aleph1In M, ZFSet.pair n (ZFSet.pair q α) ∈ ch) (ZFSet.prod ZFSet.omega poset.P)
  let αSeq := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ α ∈ aleph1In M, z = ZFSet.pair n α ∧
      ∃ q ∈ poset.P, ZFSet.pair n (ZFSet.pair q α) ∈ ch) (ZFSet.prod ZFSet.omega (aleph1In M))
  have hqSeqM : qSeq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair n q ∧
          ∃ α ∈ ρ 3, ∃ pr ∈ ρ 4, pr = ZFSet.pair q α ∧ ZFSet.pair n pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, poset.P, aleph1In M, P1, ch]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact poset.P_mem
        · exact h1M
        · exact hP1M
        · exact hChM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        exists_congr fun α => and_congr_right fun hα =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem hW poset.P_mem)
  have hαSeqM : αSeq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ α ∈ ρ 3, ρ 0 = ZFSet.pair n α ∧
          ∃ q ∈ ρ 2, ∃ pr ∈ ρ 4, pr = ZFSet.pair q α ∧ ZFSet.pair n pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, poset.P, aleph1In M, P1, ch]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact poset.P_mem
        · exact h1M
        · exact hP1M
        · exact hChM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun α => and_congr_right fun hα => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem hW h1M)
  have hqSeqFunc : ZFSet.IsFunc ZFSet.omega poset.P qSeq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨pr, hnpr, hu⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hqP⟩, n, hn, q, hqP, rfl,
      α, hα1, hnpr⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, α', _, hnpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (hu _ hnpr')).1
  have hαSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨pr, hnpr, hu⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hα1⟩, n, hn, α, hα1, rfl,
      q, hqP, hnpr⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, q', _, hnpr'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (hu _ hnpr')).2
  have hChPair : ∀ n ∈ ZFSet.omega,
      apply ch n = ZFSet.pair (apply qSeq n) (apply αSeq n) := by
    intro n hn
    obtain ⟨pr, hnpr, _⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hChFunc) hnpr
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hqP⟩, n, hn, q, hqP, rfl, α, hα1, hnpr⟩)
    have h3 := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hα1⟩, n, hn, α, hα1, rfl, q, hqP, hnpr⟩)
    rw [h1, h2, h3]
  have hq0Eq : apply qSeq ∅ = q₀ :=
    (ZFSet.pair_inj.mp ((hChPair ∅ ZFSet.omega_zero).symm.trans hCh0)).1
  -- Inductively, for every `k : ℕ`, `qSeq(k) ≤ p₀` AND `(ch(k), ch(k+1)) ∈ GoodStep`!
  have hChainGood : ∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ ∧
      ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep := by
    have hStepOf : ∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ →
        ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep := by
      intro k hqnp₀
      have hn := zfNat_mem_omega k
      have hqnP := apply_mem_codomain hqSeqFunc hn
      have hαn1 := apply_mem_codomain hαSeqFunc hn
      obtain ⟨q', hq'P, α', hα'1, hq'q, hαlt, hDec, hGam, hBnd⟩ := hOneStep _ hqnP hqnp₀ _ hαn1
      have hExGS : ZFSet.pair (apply ch (zfNat k)) (ZFSet.pair q' α') ∈ GoodStep := by
        rw [hGoodStepDef, hChPair (zfNat k) hn]
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hqnP, hαn1⟩, ZFSet.pair_mem_prod.mpr ⟨hq'P, hα'1⟩⟩,
          apply qSeq (zfNat k), hqnP, apply αSeq (zfNat k), hαn1, q', hq'P, α', hα'1, rfl,
          hq'q, hαlt, hDec, hGam, fun α'' hα'' β'' hβ'' ξ _ hψp hDom => ?_⟩
        have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
        exact hBnd α'' hα'' β'' hβ'' (hξEq.symm ▸ hDom)
      rcases hChSuccNat k with hGS | ⟨hNo, _⟩
      · exact hGS
      · exact (hNo _ (ZFSet.pair_mem_prod.mpr ⟨hq'P, hα'1⟩) hExGS).elim
    intro k; induction k with
    | zero =>
      have h0 : poset.Le (apply qSeq (zfNat.{u} 0)) p₀ := hq0Eq.symm ▸ hq₀p₀
      exact ⟨h0, hStepOf 0 h0⟩
    | succ k ih =>
      obtain ⟨hqkp₀, hGS⟩ := ih
      obtain ⟨_, q, _, α, _, q', _, α', _, hp, hq'q, _⟩ := ZFSet.mem_sep.mp (hGoodStepDef ▸ hGS)
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
      have hSuccLe : poset.Le (apply qSeq (zfNat.{u} (k + 1))) p₀ := poset.le_trans hq'q hqkp₀
      exact ⟨hSuccLe, hStepOf (k + 1) hSuccLe⟩
  -- Unpack `GoodStep` at every `n ∈ ω`!
  have hDesc : ∀ n ∈ ZFSet.omega, poset.Le (apply qSeq (insert n n)) (apply qSeq n) := by
    intro n hn; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨_, _, _, _, _, _, _, _, _, hp, hle,
      _⟩ := ZFSet.mem_sep.mp (hGoodStepDef ▸ (hChainGood k).2)
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [hChPair (zfNat k) hn] at h1; rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
    exact hle
  exact ⟨ch, hChM, qSeq, hqSeqM, αSeq, hαSeqM, hqSeqFunc, hαSeqFunc, hChPair, hq0Eq, hChainGood,
    hDesc⟩

/-- The union `q_ω` of a descending sequence of conditions `q_n` is a condition below all `q_n`, and
the union `α` of a sequence of countable ordinals `α_n` is a countable ordinal which contains all
`α_n`. -/
private theorem addOmega1_diamond_limit_cond {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ q₀ qSeq αSeq : ZFSet.{u}} (hκM : κ ∈ M)
    (hqSeqM : qSeq ∈ M) (hαSeqM : αSeq ∈ M)
    (hqSeqFunc : ZFSet.IsFunc ZFSet.omega (addOmega1Poset M κ hκM).P qSeq)
    (hαSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq)
    (hq0Eq : apply qSeq ∅ = q₀)
    (hDesc : ∀ n ∈ ZFSet.omega,
      (addOmega1Poset M κ hκM).Le (apply qSeq (insert n n)) (apply qSeq n)) :
    let poset := addOmega1Poset M κ hκM
    let q_ω := ZFSet.sUnion (ran qSeq)
    let α := ZFSet.sUnion (ran αSeq)
    q_ω ∈ M ∧ α ∈ M ∧ q_ω ∈ poset.P ∧
      (∀ n ∈ ZFSet.omega, poset.Le q_ω (apply qSeq n)) ∧
      poset.Le q_ω q₀ ∧ α ∈ aleph1In M ∧
      (∀ n ∈ ZFSet.omega, apply αSeq n ⊆ α) := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let q_ω := ZFSet.sUnion (ran qSeq)
  let α := ZFSet.sUnion (ran αSeq)
  have hq_ωM : q_ω ∈ M := TransitiveModel.sUnion_mem (ran_mem hqSeqM)
  have hαM : α ∈ M := TransitiveModel.sUnion_mem (ran_mem hαSeqM)
  -- Show `q_ω ∈ poset.P` and `q_ω ≤ qSeq(n)` for all `n ∈ ω`!
  have hqSeqMono : ∀ m n : ℕ, n ≤ m → apply qSeq (zfNat.{u} n) ⊆ apply qSeq (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn; have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have h1 := ((addOmega1Poset_le_iff hκM).mp (hDesc (zfNat m) (zfNat_mem_omega m))).2.2
        exact fun x hx => h1 (ih n (by omega) hx)
  have hq_ωP : q_ω ∈ poset.P := by
    have hSubProd : q_ω ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
      intro z hz; obtain ⟨qn, hqnR, hzqn⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
      exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).2).2.1 hzqn
    have hFn : IsFunction q_ω := by
      refine ⟨fun z hz => by
        obtain ⟨qn, hqnR, hzqn⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
        exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp
          (hqSeqFunc.1 hnqn)).2).2.2.1.1 z hzqn,
        fun x y₁ y₂ h1 h2 => ?_⟩
      obtain ⟨q1, hq1R, h1'⟩ := ZFSet.mem_sUnion.mp h1; obtain ⟨n1, hn1⟩ := mem_ran.mp hq1R
      obtain ⟨q2, hq2R, h2'⟩ := ZFSet.mem_sUnion.mp h2; obtain ⟨n2, hn2⟩ := mem_ran.mp hq2R
      obtain ⟨k1, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hn1)).1
      obtain ⟨k2, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hn2)).1
      have hq1E := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hn1
      have hq2E := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hn2
      rw [← hq1E] at h1'; rw [← hq2E] at h2'
      let km := max k1 k2
      have hkmP := apply_mem_codomain hqSeqFunc (zfNat_mem_omega km)
      exact ((mem_addOmega1Poset_P hκM).mp hkmP).2.2.1.2 x y₁ y₂
        (hqSeqMono km k1 (Nat.le_max_left _ _) h1') (hqSeqMono km k2 (Nat.le_max_right _ _) h2')
    have hDomCnt : IsCountableIn M (dom q_ω) := by
      -- `dom q_ω ⊆ ⋃ { dom q | q ∈ ran qSeq }`, a countable union of countable sets!
      let Doms := ZFSet.sep (fun d => ∃ q ∈ ran qSeq, (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
        (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)))
      have hDomsM : Doms ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ q ∈ ρ 1, (∀ x ∈ ρ 0, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ ρ 0) :=
          PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
        have hD1 := hRaw.toDefinable1 (M := M) [ran qSeq] (fun z hz => by
          simp only [List.mem_singleton] at hz; exact hz ▸ ran_mem hqSeqM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
          (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM h1M))
      have hDomSub : dom q_ω ⊆ ZFSet.sUnion Doms := fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp hx
        obtain ⟨qn, hqnR, hxyqn⟩ := ZFSet.mem_sUnion.mp hxy
        obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
        have hqnP := (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).2
        have hqnM := TransitiveModel.trans poset.P_mem hqnP
        have hqnSub := ((mem_addOmega1Poset_P hκM).mp hqnP).2.1
        have hDomIn : dom qn ∈ Doms := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM h1M)).mpr
            ⟨dom_mem hqnM, fun a ha =>
              let ⟨b, hab⟩ := mem_dom.mp ha; (ZFSet.pair_mem_prod.mp (hqnSub hab)).1⟩,
            qn, hqnR, fun _ h => h, fun _ h => h⟩
        exact ZFSet.mem_sUnion.mpr ⟨dom qn, hDomIn, mem_dom.mpr ⟨y, hxyqn⟩⟩
      have hDomsCnt : IsCountableIn M Doms := by
        let surj := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ d ∈ Doms, z = ZFSet.pair n d ∧
            ∃ q ∈ ran qSeq, ZFSet.pair n q ∈ qSeq ∧ (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
          (ZFSet.prod ZFSet.omega Doms)
        have hSurjM : surj ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ n ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair n d ∧
                ∃ q ∈ ρ 3, ZFSet.pair n q ∈ ρ 4 ∧ (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
                ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
                  (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
          have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, Doms, ran qSeq, qSeq] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact hW
            · exact hDomsM
            · exact ran_mem hqSeqM
            · exact hqSeqM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ])
            (TransitiveModel.prod_mem hW hDomsM)
        refine hasInjectionIn_of_hasSurjectionIn hDomsM hW ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
          fun n hn => ?_⟩,
          fun d hd => ?_⟩
        · have hqnP := apply_mem_codomain hqSeqFunc hn
          have hqnPair :=
            pair_apply_mem (isFunction_of_isFunc hqSeqFunc) ((dom_eq_of_isFunc hqSeqFunc).symm ▸ hn)
          have hqnR : apply qSeq n ∈ ran qSeq := mem_ran.mpr ⟨n, hqnPair⟩
          have hqnM := TransitiveModel.trans poset.P_mem hqnP
          have hqnSub := ((mem_addOmega1Poset_P hκM).mp hqnP).2.1
          have hdIn : dom (apply qSeq n) ∈ Doms := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM h1M)).mpr
              ⟨dom_mem hqnM, fun a ha =>
                let ⟨b, hab⟩ := mem_dom.mp ha; (ZFSet.pair_mem_prod.mp (hqnSub hab)).1⟩,
              apply qSeq n, hqnR, fun _ h => h, fun _ h => h⟩
          refine ⟨dom (apply qSeq n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hdIn⟩,
            n, hn, dom (apply qSeq n), hdIn, rfl, apply qSeq n, hqnR, hqnPair, fun _ h => h,
              fun _ h => h⟩,
            fun d' hd' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, q', _, hnq', h1, h2⟩ := ZFSet.mem_sep.mp hd'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hqE : q' = apply qSeq n := (isFunction_of_isFunc hqSeqFunc).2 n q' _ hnq' hqnPair
          subst hqE; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
        · obtain ⟨_, q, hqR, h1, h2⟩ := ZFSet.mem_sep.mp hd
          obtain ⟨n, hnq⟩ := mem_ran.mp hqR
          have hnW := (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnq)).1
          exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hd⟩, n, hnW, d, hd, rfl,
            q, hqR, hnq, h1, h2⟩⟩
      exact isCountableIn_of_subset (dom_mem hq_ωM) (TransitiveModel.sUnion_mem hDomsM) hDomSub
        (isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => by
          obtain ⟨_, q, hqR, h1, h2⟩ := ZFSet.mem_sep.mp hd
          obtain ⟨n, hnq⟩ := mem_ran.mp hqR
          have hdEq : d = dom q := ZFSet.ext fun x => ⟨h1 x, h2 x⟩
          rw [hdEq]
          exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnq)).2).2.2.2)
    exact (mem_addOmega1Poset_P hκM).mpr ⟨hq_ωM, hSubProd, hFn, hDomCnt⟩
  have hq_ωLe : ∀ n ∈ ZFSet.omega, poset.Le q_ω (apply qSeq n) := fun n hn =>
    (addOmega1Poset_le_iff hκM).mpr ⟨hq_ωP, apply_mem_codomain hqSeqFunc hn, fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply qSeq n, mem_ran.mpr ⟨n,
        pair_apply_mem (isFunction_of_isFunc hqSeqFunc)
        ((dom_eq_of_isFunc hqSeqFunc).symm ▸ hn)⟩, hz⟩⟩
  have hq_ωLe0 : poset.Le q_ω q₀ := hq0Eq ▸ hq_ωLe ∅ ZFSet.omega_zero
  -- Show `α ∈ aleph1In M` and `α ≠ ∅`!
  have hαSub1 : α ⊆ aleph1In M := fun β hβ => by
    obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
    exact isOrdinal_aleph1In.isTransitive _ (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).2 hβαn
  have hα1 : α ∈ aleph1In M := by
    have hRanCnt : IsCountableIn M (ran αSeq) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hαSeqM) hW
        ⟨αSeq, hαSeqM, ⟨fun z hz => let ⟨n, hn, a, _, hE⟩ := ZFSet.mem_prod.mp (hαSeqFunc.1 hz)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hE ▸ hz⟩⟩, hαSeqFunc.2⟩,
         fun a ha => let ⟨n, hna⟩ := mem_ran.mp ha; ⟨n,
           (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hna)).1, hna⟩⟩
        (hasInjectionIn_refl hW)
    have hαOrd : ZFSet.IsOrdinal α :=
      ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
        ⟨fun β hβ γ hγ => by
          obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβ
          obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
          exact ZFSet.mem_sUnion.mpr ⟨αn, hαnR,
            (isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp
              (hαSeqFunc.1 hnαn)).2).isTransitive _ hβαn hγ⟩,
         fun β hβ => isOrdinal_aleph1In.mem (hαSub1 hβ)⟩
    have hαCnt : IsCountableIn M α :=
      isCountableIn_sUnion_of_isCountableIn (ran_mem hαSeqM) hRanCnt fun αn hαnR => by
        obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
        exact hasInjectionIn_of_mem_cardSuccIn hW (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M))
      with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hW (by
        change HasInjectionIn M (aleph1In M) ZFSet.omega
        rw [← heq]; exact hαCnt)).elim
    · exact (not_hasInjectionIn_cardSuccIn hW (isCountableIn_of_subset h1M hαM
        (hαOrd.isTransitive _ hgt) hαCnt)).elim
  have hαSeqSub : ∀ n ∈ ZFSet.omega, apply αSeq n ⊆ α := fun n hn β hβ =>
    ZFSet.mem_sUnion.mpr ⟨apply αSeq n, mem_ran.mpr ⟨n,
      pair_apply_mem (isFunction_of_isFunc hαSeqFunc)
      ((dom_eq_of_isFunc hαSeqFunc).symm ▸ hn)⟩, hβ⟩
  exact ⟨hq_ωM, hαM, hq_ωP, hq_ωLe, hq_ωLe0, hα1, hαSeqSub⟩

/-- Suppose that `q_ω` forces `α` into the set named by `τ`, decides which `β < α` are in the set
named by `σ`, and says nothing about the guess at `α`. Then some `r ≤ q₀` forces `α` into the set
named by `τ` and makes the guess at `α` equal to the part below `α` of the set named by `σ`. -/
private theorem addOmega1_diamond_extend_y {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ q₀ q_ω α : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M) (hσM : σ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hq_ωM : q_ω ∈ M) (hαM : α ∈ M) (hq_ωP : q_ω ∈ (addOmega1Poset M κ hκM).P)
    (hq_ωLe0 : (addOmega1Poset M κ hκM).Le q_ω q₀) (hα1 : α ∈ aleph1In M)
    (hq_ωTau : ForcesMem (addOmega1Poset M κ hκM) q_ω (check (addOmega1Poset M κ hκM).one α) τ)
    (hq_ωDec : ∀ β ∈ α,
      ForcesMem (addOmega1Poset M κ hκM) q_ω (check (addOmega1Poset M κ hκM).one β) σ ∨
      ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q_ω →
        ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ)
    (hNotDom : ∀ β ∈ α, ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)) ∉ dom q_ω) :
    let poset := addOmega1Poset M κ hκM
    ∃ r ∈ ZFSet.sep (fun r => ∃ α ∈ aleph1In M,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
      poset.P, poset.Le r q₀ := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1NatM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let Y := ZFSet.sep (fun β => ForcesMem poset q_ω (check poset.one β) σ) α
  have hYM : Y ∈ M := by
    have hTrans := TransitiveModel.trans (M := M)
    have hFMDef := definable3_forcesMem poset
    have hChkDef := definable2_check poset.one_mem
    have hq_ωM' : q_ω ∈ M := hq_ωM
    have hD1 : Definable1 M (fun β =>
        ∃ c ∈ M, c = check poset.one β ∧ ForcesMem poset q_ω c σ) :=
      DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (((hFMDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec hq_ωM').spec hσM))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ hρ => by
      exact ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF,
        fun hF => ⟨check poset.one (ρ 0), check_mem poset.one_mem (hρ 0), rfl, hF⟩⟩) hαM
  let extY := ZFSet.sep (fun z => ∃ β ∈ α, ∃ ξ ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
      ((β ∈ Y ∧ z = ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1)) ∨
       (β ∉ Y ∧ z = ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}))))
    (ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2))
  have hExtYM : extY ∈ M := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ ab ∈ ρ 3, ab = ZFSet.pair (ρ 1) β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
          ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧
            ((β ∈ ρ 7 ∧ ρ 0 = ZFSet.pair zξ (ρ 8)) ∨ (β ∉ ρ 7 ∧ ρ 0 = ZFSet.pair zξ (ρ 6)))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 4 2 0).and
        ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.bex 8 ((PureDelta0.isPair 10 2 0).and
          (((PureDelta0.mem 3 11).and (PureDelta0.isPair 0 12 4)).or
           ((PureDelta0.mem 3 11).not.and (PureDelta0.isPair 0 10 4)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [α, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M), ψ,
       ZFSet.prod κ (aleph1In M), ∅, Y, zfNat.{u} 1] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact hYM
        · exact h1NatM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun β => and_congr_right fun hβ =>
        exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE1, h1, _, _, hE2, h2⟩ =>
          ⟨hE1 ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ =>
          ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
            rfl, h1, ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩)
      (TransitiveModel.prod_mem h0W1 h2M)
  have hExtYP : extY ∈ poset.P := by
    refine (mem_addOmega1Poset_P hκM).mpr ⟨hExtYM, ZFSet.sep_subset, ⟨fun z hz => by
      obtain ⟨_, _, _, _, _, _, ⟨_, h⟩ | ⟨_, h⟩⟩ := ZFSet.mem_sep.mp hz
      · exact ⟨_, _, h⟩
      · exact ⟨_, _, h⟩, fun x y₁ y₂ h1 h2 => ?_⟩, ?_⟩
    · obtain ⟨_, β₁, hβ₁, ξ₁, hξ₁, hψ₁, hO1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, β₂, hβ₂, ξ₂, hξ₂, hψ₂, hO2⟩ := ZFSet.mem_sep.mp h2
      have hξEq : ξ₁ = ξ₂ := by
        rcases hO1 with ⟨_, hE1⟩ | ⟨_, hE1⟩ <;> rcases hO2 with ⟨_, hE2⟩ | ⟨_, hE2⟩ <;>
          exact (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp hE1).1.symm.trans
            (ZFSet.pair_inj.mp hE2).1)).2
      have hβEq : β₁ = β₂ := (ZFSet.pair_inj.mp (hψInj.2 _
        (ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ₁⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ₂⟩) ξ₂ hξ₂
        (hξEq ▸ hψ₁) hψ₂)).2
      subst hβEq
      rcases hO1 with ⟨hY1, hE1⟩ | ⟨hY1, hE1⟩ <;> rcases hO2 with ⟨hY2, hE2⟩ | ⟨hY2, hE2⟩
      · exact (ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm
      · exact (hY2 hY1).elim
      · exact (hY1 hY2).elim
      · exact (ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm
    · -- `dom extY` is surjected onto by `α` (countable)!
      let sMap := ZFSet.sep (fun z => ∃ β ∈ α, ∃ x ∈ dom extY, z = ZFSet.pair β x ∧
          ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧ x = ZFSet.pair (∅ : ZFSet.{u}) ξ)
        (ZFSet.prod α (dom extY))
      have hsMapM : sMap ∈ M := by
        have hP11 := TransitiveModel.prod_mem h1M h1M
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ β ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair β x ∧
              ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair (ρ 1) β ∧ ZFSet.pair ab ξ ∈ ρ 5 ∧
                x = ZFSet.pair (ρ 6) ξ) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 5 3 0).and
              ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.isPair 10 1 2)))))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [α, dom extY, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M), ψ, ∅]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
            · exact hαM
            · exact dom_mem hExtYM
            · exact h1M
            · exact hP11
            · exact hψM
            · exact h0M)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun β => and_congr_right fun hβ =>
            exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun _ =>
            ⟨fun ⟨_, _, hE, h1, h2⟩ => ⟨hE ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
              ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1,
                isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
                rfl, h1, h2⟩⟩) (TransitiveModel.prod_mem hαM (dom_mem hExtYM))
      have hSurj : HasSurjectionIn M α (dom extY) := by
        refine ⟨sMap, hsMapM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun x hx => ?_⟩
        · have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
          have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
            ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
          have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
          have hxIn : ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)) ∈ dom extY := by
            have h0In2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
              ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
            have h1In2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := ZFSet.mem_insert _ _
            by_cases hβY : β ∈ Y
            · exact mem_dom.mpr ⟨zfNat 1, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h1In2⟩,
                  β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp, Or.inl ⟨hβY, rfl⟩⟩⟩
            · exact mem_dom.mpr ⟨∅, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h0In2⟩,
                  β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp, Or.inr ⟨hβY, rfl⟩⟩⟩
          refine ⟨ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)), ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hxIn⟩, β, hβ, ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)),
              hxIn, rfl, apply ψ (ZFSet.pair α β), hξ1, hψp, rfl⟩, fun x' hx' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ξ', _, hψ', rfl⟩ := ZFSet.mem_sep.mp hx'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [(isFunction_of_isFunc hψInj.1).2 _ ξ' _ hψ' hψp]
        · obtain ⟨b, hb⟩ := mem_dom.mp hx
          obtain ⟨_, β, hβ, ξ, hξ, hψp, ⟨_, hE⟩ | ⟨_, hE⟩⟩ := ZFSet.mem_sep.mp hb <;>
            exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩, β, hβ, x, hx, rfl,
              ξ, hξ, hψp, (ZFSet.pair_inj.mp hE).1⟩⟩
      exact isCountableIn_of_hasSurjectionIn (dom_mem hExtYM) hαM hSurj
        (hasInjectionIn_of_mem_cardSuccIn hW hα1)
  have hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ q_ω → ZFSet.pair x y₂ ∈ extY → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨_, β, hβ, ξ, _, hψp, ⟨_, hE⟩ | ⟨_, hE⟩⟩ := ZFSet.mem_sep.mp h2
    · have hxE := (ZFSet.pair_inj.mp hE).1
      have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
      exact (hNotDom β hβ (hξEq ▸ hxE ▸ mem_dom.mpr ⟨y₁, h1⟩)).elim
    · have hxE := (ZFSet.pair_inj.mp hE).1
      have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
      exact (hNotDom β hβ (hξEq ▸ hxE ▸ mem_dom.mpr ⟨y₁, h1⟩)).elim
  obtain ⟨r, hrP, hrq_ω, hrExtY⟩ := addOmega1Poset_union_compat hκM hq_ωP hExtYP hAgree
  refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, α, hα1, hq_ωTau.mono hrq_ω, fun β hβ => ?_⟩,
    poset.le_trans hrq_ω hq_ωLe0⟩
  have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
  have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
    ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
  have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
  have hExtSub := ((addOmega1Poset_le_iff hκM).mp hrExtY).2.2
  have h0In2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  have h1In2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := ZFSet.mem_insert _ _
  rcases hq_ωDec β hβ with hPos | hNeg
  · refine Or.inl ⟨hPos.mono hrq_ω, hExtSub (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h1In2⟩,
        β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp,
        Or.inl ⟨ZFSet.mem_sep.mpr ⟨hβ, hPos⟩, rfl⟩⟩)⟩
  · refine Or.inr ⟨fun u huP hur => hNeg u huP (poset.le_trans hur hrq_ω),
      hExtSub (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h0In2⟩,
        β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp,
        Or.inr ⟨fun hY => hNeg q_ω hq_ωP (poset.le_refl _ hq_ωP) (ZFSet.mem_sep.mp hY).2, rfl⟩⟩)⟩

/-- If `p₀` forces `τ` to name an unbounded subset of `ω₁`, then for every condition `q ≤ p₀` and
`α ∈ ω₁` some pair `(q', α')` is related to `(q, α)` as in `addOmega1_diamond_goodstep_mem`. -/
private theorem addOmega1_diamond_onestep (M : CTM.{u}) {κ ψ σ τ p₀ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M.carrier) (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (addOmega1Poset M.carrier κ hκM).P τ)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) ψ)
    (hp₀P : p₀ ∈ (addOmega1Poset M.carrier κ hκM).P)
    (hClubUnb : ∀ H : Set ZFSet.{u}, IsGeneric (addOmega1Poset M.carrier κ hκM) H → p₀ ∈ H →
      val H τ ⊆ aleph1In M.carrier ∧ ∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∀ q ∈ poset.P, poset.Le q p₀ → ∀ α ∈ aleph1In M.carrier,
      ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M.carrier, poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
          ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
        (∀ α'' ∈ aleph1In M.carrier, ∀ β'' ∈ aleph1In M.carrier,
          ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ α') := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  dsimp only
  intro q hqP hqp₀ α hα1
  obtain ⟨q₁, hq₁P, hq₁q, hDec₁⟩ := addOmega1_decide_below M hκM hσM hqP hα1
  obtain ⟨H, hH, hq₁H⟩ := exists_generic M poset hq₁P
  have hp₀H := hH.upward hq₁H hp₀P (poset.le_trans hq₁q hqp₀)
  obtain ⟨γ, hγτ, hαγ⟩ := (hClubUnb H hH hp₀H).2 α hα1
  have hγ1 : γ ∈ aleph1In M.carrier := (hClubUnb H hH hp₀H).1 hγτ
  obtain ⟨t, htH, htF⟩ := (truth_mem hH (check_mem poset.one_mem (TransitiveModel.trans h1M hγ1))
    hτM (isName_check poset.one_mem_P γ) hτName).mp (by rwa [val_check hH.one_mem])
  obtain ⟨q', hq'H, hq'q₁, hq't⟩ := hH.directed hq₁H htH
  have hq'P : q' ∈ poset.P := hH.subset hq'H
  obtain ⟨μ, hμ1, hμU⟩ := addOmega1_diamond_dom_bound hκM h0κ hψM hψInj hqP
  let m := γ ∪ μ
  have hm1 : m ∈ aleph1In M.carrier := by
    dsimp only [m]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · have : γ ∪ μ = μ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim (fun hz =>
          (isOrdinal_aleph1In.mem hμ1).isTransitive _ hlt hz) id, Or.inr⟩
      rw [this]; exact hμ1
    · have : γ ∪ μ = γ := ZFSet.ext fun z => by rw [ZFSet.mem_union, ← heq]; exact ⟨fun h =>
        h.elim id id, Or.inl⟩
      rw [this]; exact hγ1
    · have : γ ∪ μ = γ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id (fun hz =>
          (isOrdinal_aleph1In.mem hγ1).isTransitive _ hgt hz), Or.inl⟩
      rw [this]; exact hγ1
  have hα'1 : insert m m ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 m hm1
  have hγIn : γ ∈ insert m m := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hlt))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union, ← heq]; exact ⟨Or.inl, fun h => h.elim id id⟩))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨Or.inl, fun h => h.elim id
          (fun hz => (isOrdinal_aleph1In.mem hγ1).isTransitive _ hgt hz)⟩))
  have hμIn : μ ∈ insert m m := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨Or.inr, fun h => h.elim
          (fun hz => (isOrdinal_aleph1In.mem hμ1).isTransitive _ hlt hz) id⟩))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union, heq]; exact ⟨Or.inr, fun h => h.elim id id⟩))
    · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hgt))
  refine ⟨q', hq'P, insert m m, hα'1, poset.le_trans hq'q₁ hq₁q,
    (isOrdinal_aleph1In.mem hα'1).isTransitive _ hγIn hαγ, fun β hβ => ?_,
    ⟨γ, hγIn, hαγ, htF.mono hq't⟩, fun α'' hα''1 β'' hβ''1 hDom =>
      (isOrdinal_aleph1In.mem hα'1).isTransitive _ hμIn (hμU α'' hα''1 β'' hβ''1 hDom)⟩
  rcases hDec₁ β hβ with hPos | hNeg
  · exact Or.inl (hPos.mono hq'q₁)
  · exact Or.inr fun u huP huq' => hNeg u huP (poset.le_trans huq' hq'q₁)

/-- `Add(ω₁, κ)` forces Jensen's `♢` for any CTM `M` and any `κ ∈ M` with `∅ ∈ κ`. -/
theorem addOmega1Poset_forces_diamondIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    DiamondIn (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1NatM : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- Fix an injection `ψ : ω₁^M × ω₁^M ↪ ω₁^M` in `M`.
  obtain ⟨ψ, hψM, hψInj⟩ := hasInjectionIn_card_prod_self (M := M.carrier)
    h1M isCardinalIn_aleph1In omega_subset_aleph1In
  -- Define the `♢`-sequence `D : ω₁ → 𝒫^{MG}(ω₁)` in `MG` via coordinate `0 ∈ κ`:
  -- `D(α) = { β ∈ α | ∃ p ∈ G, ((0, ψ(α, β)), 1) ∈ p }`.
  obtain ⟨D, hDMG, hDFunc, hDMem⟩ := addOmega1_diamond_seq M hκM h0κ hG hψM hψInj
  refine ⟨D, hDMG, hDFunc, fun α hα β hβ => ((hDMem α (h1Eq ▸ hα) β).mp hβ).1, fun A hAMG => ?_⟩
  refine ⟨ZFSet.sep_subset, fun C hCMG hCClub => ?_⟩
  obtain ⟨hAM, _⟩ := (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mp hAMG
  obtain ⟨σ, hσM, hσName, hAeq⟩ := hAM
  obtain ⟨τ, hτM, hτName, hCeq⟩ := hCMG
  -- Formula `φClub` with env `[ω₁, τ]` saying `IsClubIn` for `τ`:
  obtain ⟨φClub, ρC, hρCM, hρCN, hRealC⟩ := addOmega1_diamond_club_formula M hκM hτM hτName
  have hRealCG : Realize MG φClub (val G ∘ ρC) :=
    (hRealC G hG).mpr ⟨hCeq ▸ h1Eq ▸ hCClub.1, hCeq ▸ h1Eq ▸ hCClub.2.1, hCeq ▸ h1Eq ▸ hCClub.2.2⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φClub hρCM hρCN).mp hRealCG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  -- Show `D_hit := { r ∈ poset.P | ∃ α ∈ ω₁, ForcesMem r (check α) τ ∧ ∀ β ∈ α, ... }` is dense
  -- below `p₀`!
  let D_hit := ZFSet.sep (fun r => ∃ α ∈ aleph1In M.carrier,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
    poset.P
  have hDHitM : D_hit ∈ M.carrier := addOmega1_diamond_dhit_mem hκM h0κ hψM hσM hτM hψInj
  have hDHitDense : poset.IsDenseBelow p₀ D_hit := by
    intro q₀ hq₀P hq₀p₀
    have hOneStep := addOmega1_diamond_onestep M hκM h0κ hψM hσM hτM hτName hψInj hp₀P
      (fun H hH hp₀H => let hC := (hRealC H hH).mp ((truth_lemma hH φClub hρCM hρCN).mpr ⟨p₀, hp₀H,
        hp₀F⟩)
        ⟨hC.1, hC.2.1⟩)
    let P1 := ZFSet.prod poset.P (aleph1In M.carrier)
    let GoodStep := ZFSet.sep (fun z =>
        ∃ q ∈ poset.P, ∃ α ∈ aleph1In M.carrier, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M.carrier,
          z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧ poset.Le q' q ∧ α ∈ α' ∧
          (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
            ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
          (∀ α'' ∈ aleph1In M.carrier, ∀ β'' ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
            ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q →
              α'' ∈ α'))
      (ZFSet.prod P1 P1)
    have hGoodStepM : GoodStep ∈ M.carrier := addOmega1_diamond_goodstep_mem hκM h0κ hψM hσM hτM
    obtain ⟨ch, _, qSeq, hqSeqM, αSeq, hαSeqM, hqSeqFunc, hαSeqFunc, hChPair, hq0Eq, hChainGood,
      hDesc⟩ := addOmega1_diamond_chain hκM hψInj hq₀P hq₀p₀ hGoodStepM rfl hOneStep
    let q_ω := ZFSet.sUnion (ran qSeq)
    let α := ZFSet.sUnion (ran αSeq)
    obtain ⟨hq_ωM, hαM, hq_ωP, hq_ωLe, hq_ωLe0, hα1, hαSeqSub⟩ :=
      addOmega1_diamond_limit_cond hκM hqSeqM hαSeqM hqSeqFunc hαSeqFunc hq0Eq hDesc
    -- Prove `q_ω ⊩ check α ∈ τ` (since for every generic `H ∋ q_ω`, `τ^H ∩ α` is cofinal in `α` and
    -- `α ≠ ∅`)!
    have hq_ωTau : ForcesMem poset q_ω (check poset.one α) τ := by
      refine ⟨hq_ωP, fun t htP htq_ω => ?_⟩
      obtain ⟨H, hH, htH⟩ := exists_generic M poset htP
      have hq_ωH := hH.upward htH hq_ωP htq_ω
      have hp₀H := hH.upward hq_ωH hp₀P (poset.le_trans hq_ωLe0 hq₀p₀)
      have hClubH := (hRealC H hH).mp ((truth_lemma hH φClub hρCM hρCN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      have hαNe : α ≠ ∅ := by
        obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, hαlt, _⟩ := ZFSet.mem_sep.mp (hChainGood 0).2
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
        rw [hChPair (zfNat 0) ZFSet.omega_zero] at h1; rw [hChPair (zfNat 1)
          (zfNat_mem_omega 1)] at h2
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h2
        intro hE; exact ZFSet.notMem_empty (apply αSeq (zfNat 0)) (hE ▸ hαSeqSub (zfNat 1)
          (zfNat_mem_omega 1) hαlt)
      have hCof : ∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α := by
        intro β hβα
        obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβα
        obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).1
        have hαnEq := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc) hnαn
        obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, _, ⟨γ, hγα1, hαkγ, hγF⟩, _⟩ :=
          ZFSet.mem_sep.mp (hChainGood k).2
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
        rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
        rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        have hq1H := hH.upward hq_ωH (apply_mem_codomain hqSeqFunc (zfNat_mem_omega (k + 1)))
          (hq_ωLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1)))
        have hγ1 : γ ∈ aleph1In M.carrier :=
          isOrdinal_aleph1In.isTransitive _ (apply_mem_codomain hαSeqFunc (zfNat_mem_omega
            (k + 1))) hγα1
        have hγVal : γ ∈ val H τ := by
          rw [← val_check hH.one_mem (x := γ)]
          exact (truth_mem hH (check_mem poset.one_mem (TransitiveModel.trans h1M hγ1)) hτM
            (isName_check poset.one_mem_P γ) hτName).mpr ⟨_, hq1H, hγF⟩
        exact ⟨γ, hγVal, (isOrdinal_aleph1In.mem hγ1).isTransitive _ hαkγ (hαnEq ▸ hβαn),
          hαSeqSub (zfNat (k + 1)) (zfNat_mem_omega (k + 1)) hγα1⟩
      have hαVal : α ∈ val H τ := hClubH.2.2 α hα1 hαNe hCof
      obtain ⟨w, hwH, hwF⟩ := (truth_mem hH (check_mem poset.one_mem hαM) hτM
        (isName_check poset.one_mem_P α) hτName).mp (by rwa [val_check hH.one_mem])
      obtain ⟨u, huH, hut, huw⟩ := hH.directed htH hwH
      exact (hwF.2 u (hH.subset huH) huw) |> fun ⟨r, hrP, hru, ρ, s, hρs, hsP, hrs, hrEq⟩ =>
        ⟨r, hrP, poset.le_trans hru hut, ρ, s, hρs, hsP, hrs, hrEq⟩
    -- Prove `q_ω` ALREADY decides `σ` below `α`, and `(0, ψ(α, β)) ∉ dom q_ω` for all `β ∈ α`!
    have hq_ωDec : ∀ β ∈ α, ForcesMem poset q_ω (check poset.one β) σ ∨
        ∀ u ∈ poset.P, poset.Le u q_ω → ¬ ForcesMem poset u (check poset.one β) σ := by
      intro β hβα
      obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβα
      obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).1
      have hαnEq := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc) hnαn
      obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, hDec, _, _⟩ := ZFSet.mem_sep.mp (hChainGood k).2
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      have hLe := hq_ωLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1))
      rcases hDec β (hαnEq ▸ hβαn) with hPos | hNeg
      · exact Or.inl (hPos.mono hLe)
      · exact Or.inr fun u huP huq => hNeg u huP (poset.le_trans huq hLe)
    have hNotDom : ∀ β ∈ α, ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)) ∉ dom q_ω := by
      intro β hβα hInDom
      obtain ⟨b, hb⟩ := mem_dom.mp hInDom
      obtain ⟨qn, hqnR, hbqn⟩ := ZFSet.mem_sUnion.mp hb
      obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).1
      have hqnEq := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hnqn
      obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, _, _, hBnd⟩ := ZFSet.mem_sep.mp (hChainGood k).2
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      have hβ1 : β ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hα1 hβα
      have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
        ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
      have hαIn := hBnd α hα1 β hβ1 (apply ψ (ZFSet.pair α β))
        (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2 hψp (hqnEq ▸ mem_dom.mpr ⟨b, hbqn⟩)
      exact ZFSet.mem_irrefl α (hαSeqSub (zfNat (k + 1)) (zfNat_mem_omega (k + 1)) hαIn)
    -- Form the extension `extY = { ((0, ψ(α, β)), if q_ω ⊩ β ∈ σ then 1 else 0) | β ∈ α } ∈
    -- poset.P`!
    exact addOmega1_diamond_extend_y hκM h0κ hψM hσM hψInj hq_ωM hαM hq_ωP hq_ωLe0 hα1
      hq_ωTau hq_ωDec hNotDom
  -- Meet `D_hit` below `p₀ ∈ G` to get `α ∈ C` with `apply D α = A ∩ α`!
  obtain ⟨r, hrG, hrHit, _⟩ := hG.meets_denseBelow hp₀G hDHitM hDHitDense
  obtain ⟨_, α, hα1, hrTau, hrAll⟩ := ZFSet.mem_sep.mp hrHit
  have hαM : α ∈ M.carrier := TransitiveModel.trans h1M hα1
  have hαC : α ∈ C := by
    rw [← hCeq, ← val_check hG.one_mem (x := α)]
    exact (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P α) hτName).mpr ⟨r, hrG, hrTau⟩
  refine ⟨α, ZFSet.mem_sep.mpr ⟨h1Eq.symm ▸ hα1, ZFSet.ext fun β => ?_⟩, hαC⟩
  rw [hDMem α hα1 β, ZFSet.mem_inter]
  constructor
  · rintro ⟨hβα, hGU⟩
    refine ⟨?_, hβα⟩
    rcases hrAll β hβα with ⟨hPos, _⟩ | ⟨hNeg, h0r⟩
    · rw [← hAeq, ← val_check hG.one_mem (x := β)]
      exact (truth_mem hG (check_mem poset.one_mem (TransitiveModel.trans hαM hβα)) hσM
        (isName_check poset.one_mem_P β) hσName).mpr ⟨r, hrG, hPos⟩
    -- `((0, ψ(α, β)), 1) ∈ p ∈ G` and `((0, ψ(α, β)), 0) ∈ r ∈ G` contradict compatibility of `G`!
    · obtain ⟨p, hpG, h1p⟩ := ZFSet.mem_sUnion.mp hGU
      obtain ⟨w, hwG, hwp, hwr⟩ := hG.directed ((mem_genericSet hG.subset).mp hpG) hrG
      have hwFn := ((mem_addOmega1Poset_P hκM).mp (hG.subset hwG)).2.2.1
      have h10 := hwFn.2 _ (zfNat 1) ∅
        (((addOmega1Poset_le_iff hκM).mp hwp).2.2 h1p)
        (((addOmega1Poset_le_iff hκM).mp hwr).2.2 h0r)
      have h0In1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
      rw [h10] at h0In1
      exact (ZFSet.notMem_empty ∅ h0In1).elim
  · rintro ⟨hβA, hβα⟩
    refine ⟨hβα, ?_⟩
    rcases hrAll β hβα with ⟨_, h1r⟩ | ⟨hNeg, _⟩
    · exact ZFSet.mem_sUnion.mpr ⟨r, (mem_genericSet hG.subset).mpr hrG, h1r⟩
    · have hValMem : val G (check poset.one β) ∈ val G σ := by
        rw [val_check hG.one_mem, hAeq]; exact hβA
      obtain ⟨p, hpG,
        hpF⟩ := (truth_mem hG (check_mem poset.one_mem (TransitiveModel.trans hαM hβα))
        hσM (isName_check poset.one_mem_P β) hσName).mp hValMem
      obtain ⟨u, huG, hup, hur⟩ := hG.directed hpG hrG
      exact (hNeg u (hG.subset huG) hur (hpF.mono hup)).elim

end

end TopologyByExample.Forcing
