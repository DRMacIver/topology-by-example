/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Axiom A implies proper

A poset which satisfies Axiom A is proper. For a dense set in the submodel we take a maximal
antichain inside it. The fusion of a sequence of conditions is compatible with only countably many
members of this antichain, and these lie in the submodel.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section AxiomAImpliesProper

/-- `PureFormula` characterizing `IsAxiomAWitnessIn M poset leSeq` over `H(θ)^M`
(indices: `0=leSeq, 1=P, 2=le, 3=ω`). -/
private theorem exists_formula_isAxiomAWitness :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {leSeq : ZFSet.{u}}, leSeq ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = leSeq → ρ 1 = poset.P → ρ 2 = poset.le → ρ 3 = ZFSet.omega.{u} →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ IsAxiomAWitnessIn M poset leSeq) := by
  -- Helper: `ρ a ∈ apply (ρ f) (ρ k)` via `∃ R ∈ ran (ρ f), pair (ρ k) R ∈ ρ f ∧ ρ a ∈ R`.
  -- 1. `IsFunction (ρ 0) ∧ dom (ρ 0) = ρ 3`
  have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ k ∈ dom (ρ 0), k ∈ ρ 3) ∧ (∀ k ∈ ρ 3, k ∈ dom (ρ 0))) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4)).and (PureDelta0.ball 3 (PureDelta0.mem_dom 0 1))
  -- 2. For all `n ∈ ω`, `R = apply leSeq n` and `R' = apply leSeq (insert n n)` satisfy preorder,
  --    refining `le`, and `R' ⊆ R`:
  have hOrder : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 3, ∀ R ∈ ran (ρ 0), ZFSet.pair n R ∈ ρ 0 →
        (∀ pr ∈ R, ∃ p q, pr = ZFSet.pair p q ∧ p ∈ ρ 1 ∧ q ∈ ρ 1) ∧
        (∀ p ∈ ρ 1, ZFSet.pair p p ∈ R) ∧
        (∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ∀ r ∈ ρ 1,
          ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) ∧
        (∀ p q, ZFSet.pair p q ∈ R → ZFSet.pair p q ∈ ρ 2) ∧
        (∀ sn ∈ ρ 3, sn = insert n n → ∀ R' ∈ ran (ρ 0), ZFSet.pair sn R' ∈ ρ 0 → R' ⊆ R)) :=
    PureDelta0.ball 3 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0
          ((PureDelta0.mem 1 6).and (PureDelta0.mem 0 6)))).and
       ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 1)).and
        ((PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5
          ((PureDelta0.pair_mem 2 1 3).imp
            ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))).and
         ((PureDelta0.ball_pair_mem 0 (PureDelta0.pair_mem 1 0 6)).and
          (PureDelta0.ball 5 ((PureDelta0.isSucc 2 0).imp
            (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
              (PureDelta0.subset 0 2)))))))))))
  -- 3. Fusion: `∀ s ∈ T, IsFunc ω P s → (∀ n ∈ ω, ...) → ∃ q ∈ P, ∀ n ∈ ω, ...`
  have hFusionBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=s, 1=leSeq, 2=P, 3=le, 4=ω`
      ZFSet.IsFunc (ρ 4) (ρ 2) (ρ 0) →
      (∀ n ∈ ρ 4, ∀ sn ∈ ρ 4, sn = insert n n →
        ∀ a ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 →
        ∀ b ∈ ρ 2, ZFSet.pair sn b ∈ ρ 0 →
        ∀ R ∈ ran (ρ 1), ZFSet.pair n R ∈ ρ 1 → ZFSet.pair b a ∈ R) →
      ∃ q ∈ ρ 2, ∀ n ∈ ρ 4, ∀ a ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 →
        ∀ R ∈ ran (ρ 1), ZFSet.pair n R ∈ ρ 1 → ZFSet.pair q a ∈ R) :=
    (PureDelta0.isFunc 4 2 0).imp
      ((PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.isSucc 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 3).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp
            (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 4 0 6).imp
              (PureDelta0.pair_mem 1 2 0)))))))))).imp
       (PureDelta0.bex 2 (PureDelta0.ball 5 (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
         (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 2 0 5).imp
           (PureDelta0.pair_mem 3 1 0))))))))
  -- 4. Countable compatibility:
  -- `∀ A ∈ T, IsAntichain(P, le, A) → ∀ p ∈ P, ∀ n ∈ ω, ∃ q ∈ P, (q,p) ∈ apply leSeq n ∧
  --   ∃ B ∈ T, (∀ a ∈ A, a ∈ B ↔ Compat q a) ∧ B ⊆ A ∧ ∃ f ∈ T, IsInjection B ω f`
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hInj (bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ bIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc bIdx wIdx fIdx).and
      (PureDelta0.ball bIdx (PureDelta0.ball (bIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  -- Inside `all` (`0=A, 1=leSeq, 2=P, 3=le, 4=ω`),
  -- `ball 2` (`0=p, 1=A, 2=leSeq, 3=P, 4=le, 5=ω`),
  -- `ball 5` (`0=n, 1=p, 2=A, 3=leSeq, 4=P, 5=le, 6=ω`),
  -- `bex 4` (`0=q, 1=n, 2=p, 3=A, 4=leSeq, 5=P, 6=le, 7=ω`),
  -- `ex` (`0=B, 1=q, 2=n, 3=p, 4=A, 5=leSeq, 6=P, 7=le, 8=ω`),
  -- `ex` (`0=f, 1=B, 2=q, 3=n, 4=p, 5=A, 6=leSeq, 7=P, 8=le, 9=ω`)
  have hAnti : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 2 ∧ ∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
        ¬ ∃ w ∈ ρ 2, ZFSet.pair w u ∈ ρ 3 ∧ ZFSet.pair w v ∈ ρ 3) :=
    (PureDelta0.subset 0 2).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 4 5).not)))
  have hBSpec : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 4 ∧ ∀ a ∈ ρ 4, a ∈ ρ 0 ↔
        ∃ w ∈ ρ 6, ZFSet.pair w (ρ 1) ∈ ρ 7 ∧ ZFSet.pair w a ∈ ρ 7) :=
    (PureDelta0.subset 0 4).and
      (PureDelta0.ball 4 ((PureDelta0.mem 0 1).iff (hCompat 2 0 7 8)))
  have hCountCompat : PureFormula (fun T ρ =>
      ∀ A ∈ T, (A ⊆ ρ 1 ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v →
        ¬ ∃ w ∈ ρ 1, ZFSet.pair w u ∈ ρ 2 ∧ ZFSet.pair w v ∈ ρ 2) →
      ∀ p ∈ ρ 1, ∀ n ∈ ρ 3, ∃ q ∈ ρ 1,
        (∃ R ∈ ran (ρ 0), ZFSet.pair n R ∈ ρ 0 ∧ ZFSet.pair q p ∈ R) ∧
        ∃ B ∈ T, (B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔
            ∃ w ∈ ρ 1, ZFSet.pair w q ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
          ∃ f ∈ T, IsInjection B (ρ 3) f) :=
    PureFormula.all (hAnti.toPureFormula.imp
      (PureFormula.ball 2 (PureFormula.ball 5 (PureFormula.bex 4
        ((PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
            (PureDelta0.pair_mem 1 3 0))).toPureFormula.and
          (PureFormula.ex (hBSpec.toPureFormula.and (hInj 1 9 0).toPureFormula.ex)))))))
  have hFull := ((pureDelta0_isFunction 0).and (hDomEq.and hOrder)).toPureFormula.and
    ((PureFormula.all hFusionBody.toPureFormula).and hCountCompat)
  obtain ⟨φ, hφ⟩ := hFull
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH hLeH {leSeq} hleSeqH ρ h0 h1 h2 h3 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [envCons_zero, envCons_succ, h0, h1, h2, h3, Set.mem_ofPred_eq]
  -- Helper: any subset of `poset.P` in `M`, any `s : ω → poset.P` in `M`, and any `f : B ↪ ω`
  -- (`B ⊆ poset.P`) in `M` automatically belongs to `H(θ)^M`!
  have hSubH : ∀ A ∈ M, A ⊆ poset.P → A ∈ heredCardLtIn M θ := fun A hAM hAP =>
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hAM hPH hAP
  have hSeqH : ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s → s ∈ heredCardLtIn M θ :=
    fun s hsM hsF => subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hWH hPH) hsF.1
  have hCntAbs : ∀ B ∈ heredCardLtIn M θ,
      (∃ f ∈ heredCardLtIn M θ, IsInjection B ZFSet.omega.{u} f) ↔ IsCountableIn M B :=
    fun B hBH =>
      ⟨fun ⟨f, hfH, hf⟩ => ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hf⟩,
       fun ⟨f, hfM, hf⟩ => ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
         (prod_mem_heredCardLtIn hθM hθReg hWθ hBH hWH) hf.1.1, hf⟩⟩
  unfold IsAxiomAWitnessIn
  constructor
  · rintro ⟨⟨hFn, ⟨hDom1, hDom2⟩, hOrd⟩, hFus, hCC⟩
    have hDom : dom leSeq = ZFSet.omega.{u} := ZFSet.ext fun k => ⟨hDom1 k, hDom2 k⟩
    refine ⟨hFn, hDom, fun n hn => ?_, fun s hsM hsF hDesc => ?_, fun p hp n hn A hAM hAAnti => ?_⟩
    · have hnp : ZFSet.pair n (apply leSeq n) ∈ leSeq := pair_apply_mem hFn (hDom ▸ hn)
      obtain ⟨hSub, hRefl, hTr, hRef, hMon⟩ := hOrd n hn _ (mem_ran.mpr ⟨n, hnp⟩) hnp
      have hsn : ZFSet.pair (insert n n) (apply leSeq (insert n n)) ∈ leSeq :=
        pair_apply_mem hFn (hDom ▸ ZFSet.omega_succ hn)
      refine ⟨fun pr hpr => ?_, hRefl, fun a b c hab hbc => ?_, hRef, fun a b hab =>
          hMon (insert n n) (ZFSet.omega_succ hn) rfl _ (mem_ran.mpr ⟨_, hsn⟩) hsn hab⟩
      · obtain ⟨a, b, rfl, ha, hb⟩ := hSub pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨u, v, hp1, haP, hbP⟩ := hSub _ hab
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨u', v', hp2, _, hcP⟩ := hSub _ hbc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact hTr a haP b hbP c hcP hab hbc
    · obtain ⟨q, hqP, hqAll⟩ := hFus s (hSeqH s hsM hsF) hsF fun n hn sn _ hEq a _ hna b _ hsnb
          R _ hnR => by
        subst hEq
        have haEq : a = apply s n := (apply_eq_of_mem (isFunction_of_isFunc hsF) hna).symm
        have hbEq : b = apply s (insert n n) :=
          (apply_eq_of_mem (isFunction_of_isFunc hsF) hsnb).symm
        have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
        subst haEq; subst hbEq; subst hREq; exact hDesc n hn
      refine ⟨q, hqP, fun n hn => ?_⟩
      exact hqAll n hn (apply s n) (apply_mem_codomain hsF hn)
        (pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hn))
        (apply leSeq n) (mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩)
        (pair_apply_mem hFn (hDom ▸ hn))
    · obtain ⟨q, hqP, ⟨R, _, hnR, hqp⟩, B, hBH, ⟨hBA, hBiff⟩, hf⟩ :=
        hCC A (hSubH A hAM hAAnti.1) hAAnti p hp n hn
      have hBEq : B = ZFSet.sep (fun a => poset.Compat q a) A := by
        ext a; rw [ZFSet.mem_sep]
        exact ⟨fun haB => ⟨hBA haB, (hBiff a (hBA haB)).mp haB⟩,
          fun ⟨haA, hC⟩ => (hBiff a haA).mpr hC⟩
      have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      exact ⟨q, hqP, hREq ▸ hqp, hBEq ▸ (hCntAbs B hBH).mp hf⟩
  · rintro ⟨hFn, hDom, hOrd, hFus, hCC⟩
    refine ⟨⟨hFn, ⟨fun k hk => hDom ▸ hk, fun k hk => hDom.symm ▸ hk⟩, fun n hn R _ hnR => ?_⟩,
      fun s hsH hsF hDesc => ?_, fun A hAH hAAnti p hp n hn => ?_⟩
    · have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      subst hREq
      obtain ⟨hSub, hRefl, hTr, hRef, hMon⟩ := hOrd n hn
      refine ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := ZFSet.mem_prod.mp (hSub hpr);
          ⟨a, b, hEq, ha, hb⟩, hRefl, fun a _ b _ c _ => hTr a b c, hRef,
        fun sn _ hEq R' _ hsnR' => ?_⟩
      subst hEq
      have hR'Eq : R' = apply leSeq (insert n n) := (apply_eq_of_mem hFn hsnR').symm
      subst hR'Eq
      intro pr hpr
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((hOrd _ (ZFSet.omega_succ hn)).1 hpr)
      exact hMon a b hpr
    · have hsM := ((mem_heredCardLtIn hθM hθReg.1).mp hsH).1
      obtain ⟨q, hqP, hqAll⟩ := hFus s hsM hsF fun n hn => by
        exact hDesc n hn (insert n n) (ZFSet.omega_succ hn) rfl
          (apply s n) (apply_mem_codomain hsF hn)
          (pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hn))
          (apply s (insert n n)) (apply_mem_codomain hsF (ZFSet.omega_succ hn))
          (pair_apply_mem (isFunction_of_isFunc hsF)
            ((dom_eq_of_isFunc hsF).symm ▸ ZFSet.omega_succ hn))
          (apply leSeq n) (mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩)
          (pair_apply_mem hFn (hDom ▸ hn))
      refine ⟨q, hqP, fun n hn a _ hna R _ hnR => ?_⟩
      have haEq : a = apply s n := (apply_eq_of_mem (isFunction_of_isFunc hsF) hna).symm
      have hREq : R = apply leSeq n := (apply_eq_of_mem hFn hnR).symm
      subst haEq; subst hREq; exact hqAll n hn
    · have hAM := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
      obtain ⟨q, hqP, hqp, hBCnt⟩ := hCC p hp n hn A hAM hAAnti
      let B := ZFSet.sep (fun a => poset.Compat q a) A
      have hBM : B ∈ M := by
        have hqM := TransitiveModel.trans poset.P_mem hqP
        have hP : Definable1 M (fun a => poset.Compat q a) :=
          ((poset.delta0_compat 0 1).spec hqM).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      have hBH : B ∈ heredCardLtIn M θ :=
        hSubH B hBM (fun a ha => hAAnti.1 (ZFSet.mem_sep.mp ha).1)
      exact ⟨q, hqP, ⟨apply leSeq n, mem_ran.mpr ⟨n, pair_apply_mem hFn (hDom ▸ hn)⟩,
          pair_apply_mem hFn (hDom ▸ hn), hqp⟩,
        B, hBH, ⟨ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA⟩,
        (hCntAbs B hBH).mpr hBCnt⟩

/-- Given an Axiom A witness `leSeq ∈ N`, an antichain `A ∈ N` and `p ∈ P ∩ N`, there exists `q ∈ N`
with `q ≤_n p` such that `{a ∈ A | poset.Compat q a}` is countable in `M`. -/
private theorem axiomA_step_witness_in_N {θ N : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    {leSeq : ZFSet.{u}} (hleSeqN : leSeq ∈ N) (hWit : IsAxiomAWitnessIn M poset leSeq)
    {p A n : ZFSet.{u}} (hpP : p ∈ poset.P) (hpN : p ∈ N)
    (hAN : A ∈ N) (hAAnti : poset.IsAntichain A) (hnW : n ∈ ZFSet.omega.{u}) :
    ∃ q ∈ poset.P, q ∈ N ∧ ZFSet.pair q p ∈ apply leSeq n ∧
      IsCountableIn M (ZFSet.sep (fun a => poset.Compat q a) A) := by
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl ⟨poset.P, hPN⟩
  have hnN : n ∈ N := elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨poset.P, hPN⟩ hnW
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  -- Build a `PureFormula` in `(q, P, le, leSeq, p, n, A, ω)`:
  -- `q ∈ P ∧ (∃ R ∈ ran leSeq, (n,R) ∈ leSeq ∧ (q,p) ∈ R) ∧
  --  ∃ B ∈ T, (B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ Compat q a) ∧ ∃ f ∈ T, IsInjection B ω f`
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  have hInj (bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ bIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc bIdx wIdx fIdx).and
      (PureDelta0.ball bIdx (PureDelta0.ball (bIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  -- `0=q, 1=P, 2=le, 3=leSeq, 4=p, 5=n, 6=A, 7=ω`
  -- inside `ex B` (`0=B, 1=q, 2=P, 3=le, 4=leSeq, 5=p, 6=n, 7=A, 8=ω`)
  have hBSpec : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 7 ∧ ∀ a ∈ ρ 7, a ∈ ρ 0 ↔
        ∃ w ∈ ρ 2, ZFSet.pair w (ρ 1) ∈ ρ 3 ∧ ZFSet.pair w a ∈ ρ 3) :=
    (PureDelta0.subset 0 7).and (PureDelta0.ball 7 ((PureDelta0.mem 0 1).iff (hCompat 2 0 3 4)))
  have hPF : PureFormula (fun T ρ =>
      ρ 0 ∈ ρ 1 ∧
      (∃ R ∈ ran (ρ 3), ZFSet.pair (ρ 5) R ∈ ρ 3 ∧ ZFSet.pair (ρ 0) (ρ 4) ∈ R) ∧
      ∃ B ∈ T, (B ⊆ ρ 6 ∧ ∀ a ∈ ρ 6, a ∈ B ↔
          ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2) ∧
        ∃ f ∈ T, IsInjection B (ρ 7) f) :=
    (PureDelta0.mem 0 1).toPureFormula.and
      ((PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 6 0 4).and
          (PureDelta0.pair_mem 1 5 0))).toPureFormula.and
        (PureFormula.ex (hBSpec.toPureFormula.and (hInj 1 9 0).toPureFormula.ex)))
  obtain ⟨φ, hφ⟩ := hPF
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => leSeq | 3 => p | 4 => n | 5 => A | _ => ZFSet.omega.{u}
  have hρN : ∀ i, ρ i ∈ N := fun i => by rcases i with _ | _ | _ | _ | _ | _ | _ <;> assumption
  obtain ⟨q₀, hq₀P, hq₀p, hB₀Cnt⟩ := hWit.2.2.2.2 p hpP n hnW A hAM hAAnti
  have hq₀H : q₀ ∈ heredCardLtIn M θ := hHTrans _ (hEl.1 hPN) hq₀P
  let B₀ := ZFSet.sep (fun a => poset.Compat q₀ a) A
  have hB₀M : B₀ ∈ M := by
    have hP : Definable1 M (fun a => poset.Compat q₀ a) :=
      ((poset.delta0_compat 0 1).spec (TransitiveModel.trans poset.P_mem hq₀P)).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hAM
  have hB₀H : B₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hB₀M (hEl.1 hPN)
      (fun a ha => hAAnti.1 (ZFSet.mem_sep.mp ha).1)
  obtain ⟨f₀, hf₀M, hf₀Inj⟩ := hB₀Cnt
  have hf₀H : f₀ ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hf₀M
      (prod_mem_heredCardLtIn hθM hθReg hWθ hB₀H (omega_mem_heredCardLtIn hθM hθReg.1 hWθ))
      hf₀Inj.1.1
  have hExH : ∃ q ∈ heredCardLtIn M θ, Realize { z | z ∈ heredCardLtIn M θ } φ (envCons q ρ) := by
    refine ⟨q₀, hq₀H, (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _
      (fun i => by cases i <;> [exact hq₀H; exact hEl.1 (hρN _)])).mpr ?_⟩
    simp only [envCons_zero, envCons_succ, ρ]
    exact ⟨hq₀P, ⟨apply leSeq n, mem_ran.mpr ⟨n, pair_apply_mem hWit.1 (hWit.2.1 ▸ hnW)⟩,
        pair_apply_mem hWit.1 (hWit.2.1 ▸ hnW), hq₀p⟩,
      B₀, hB₀H, ⟨ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA⟩,
      f₀, hf₀H, hf₀Inj⟩
  obtain ⟨q, hqN, hqReal⟩ := elemSubmodel_witness hEl hρN hExH
  have hqSpec := (hφ _ (fun _ _ hu hv => hHTrans _ hu hv) _
    (fun i => by cases i <;> [exact hEl.1 hqN; exact hEl.1 (hρN _)])).mp hqReal
  simp only [envCons_zero, envCons_succ, ρ] at hqSpec
  obtain ⟨hqP, ⟨R, _, hnR, hqp⟩, B, _, ⟨hBA, hBiff⟩, f, hfH, hfInj⟩ := hqSpec
  have hREq : R = apply leSeq n := (apply_eq_of_mem hWit.1 hnR).symm
  have hBEq : B = ZFSet.sep (fun a => poset.Compat q a) A := by
    ext a; rw [ZFSet.mem_sep]
    exact ⟨fun haB => ⟨hBA haB, (hBiff a (hBA haB)).mp haB⟩,
      fun ⟨haA, hC⟩ => (hBiff a haA).mpr hC⟩
  exact ⟨q, hqP, hqN, hREq ▸ hqp, hBEq ▸ ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hfInj⟩⟩

/-- Definability of the single-step Axiom A goodness predicate inside `M`:
`q ∈ N ∧ (q, prev) ∈ apply leSeq k ∧ ∃ A ∈ N, IsMaxAntichain A ∧ A ⊆ D ∧
 IsCountableIn M {a ∈ A | Compat q a}`. -/
private theorem definable_axiomAGood (poset : ForcingPoset M)
    {N leSeq : ZFSet.{u}} (hNM : N ∈ M) (hleSeqM : leSeq ∈ M) :
    DefinablePred M (fun ρ =>
      -- `0=q, 1=k, 2=prev, 3=D`
      ρ 0 ∈ N ∧ (∃ R ∈ ran leSeq, ZFSet.pair (ρ 1) R ∈ leSeq ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ R) ∧
      ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ ρ 3 ∧
        ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ poset.Compat (ρ 0) a) ∧ IsCountableIn M B) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hCompat (a b pIdx leIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ρ pIdx, ZFSet.pair w (ρ a) ∈ ρ leIdx ∧ ZFSet.pair w (ρ b) ∈ ρ leIdx) :=
    PureDelta0.bex pIdx
      ((PureDelta0.pair_mem 0 (a + 1) (leIdx + 1)).and (PureDelta0.pair_mem 0 (b + 1) (leIdx + 1)))
  -- `0=A, 1=q, 2=k, 3=prev, 4=D, 5=P, 6=le`
  have hMaxRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 5 ∧
      (∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
        ¬ ∃ w ∈ ρ 5, ZFSet.pair w u ∈ ρ 6 ∧ ZFSet.pair w v ∈ ρ 6) ∧
      (∀ u ∈ ρ 5, ∃ a ∈ ρ 0, ∃ w ∈ ρ 5, ZFSet.pair w u ∈ ρ 6 ∧ ZFSet.pair w a ∈ ρ 6) ∧
      ρ 0 ⊆ ρ 4) :=
    (PureDelta0.subset 0 5).and
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (hCompat 1 0 7 8).not))).and
       ((PureDelta0.ball 5 (PureDelta0.bex 1 (hCompat 1 0 7 8))).and
        (PureDelta0.subset 0 4)))
  have hMaxDef : DefinablePred M (fun ρ => poset.IsMaxAntichain (ρ 0) ∧ ρ 0 ⊆ ρ 4) := by
    have hD := (hMaxRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | 5 => 5 | _ => 6)
    have h5 : DefinablePred M (fun ρ =>
        poset.IsMaxAntichain (ρ 0) ∧ ρ 0 ⊆ ρ 4) := by
      -- Specialize `5=poset.P, 6=poset.le` via `DefinablePred.spec`!
      have h1 := (hMaxRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 0 | _ => 6)
      have h2 := h1.spec poset.P_mem
      have h3 := (h2.reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 0)).spec poset.le_mem
      exact h3.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.IsMaxAntichain,
          ForcingPoset.IsAntichain, ForcingPoset.Incompat, ForcingPoset.Compat, ForcingPoset.Le,
          and_assoc]
    exact h5
  -- `0=B, 1=A, 2=q, 3=k, 4=prev, 5=D`
  have hBSpec : DefinablePred M (fun ρ =>
      ρ 0 ⊆ ρ 1 ∧ (∀ a ∈ ρ 1, a ∈ ρ 0 ↔ poset.Compat (ρ 2) a) ∧ IsCountableIn M (ρ 0)) :=
    ((Delta0Pred.subset hTrans TransitiveModel.nonempty 0 1).toDefinable).and
      (((Delta0Pred.ball hTrans 1
          ((Delta0Pred.mem TransitiveModel.nonempty 0 1).iff
            (poset.delta0_compat 3 0))).toDefinable).and
        (definable1_isCountableIn (M := M)))
  have hStep : DefinablePred M (fun ρ =>
      ∃ R ∈ ran leSeq, ZFSet.pair (ρ 1) R ∈ leSeq ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ R) :=
    (Delta0Pred.bex_const hTrans (ran_mem hleSeqM)
      ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hleSeqM 2 0).and
        (Delta0Pred.pair_mem hTrans TransitiveModel.nonempty 1 3 0))).toDefinable
  exact ((Delta0Pred.mem_const hNM 0).toDefinable.and
    (hStep.and (DefinablePred.bex_const hTrans hNM
      (hMaxDef.and (DefinablePred.ex hBSpec))))).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, and_assoc]

private theorem axiomA_reflect_witness_in_N {θ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) (hAxA : IsAxiomAIn M poset)
    {N : ZFSet.{u}} (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N) :
    ∃ leSeq ∈ N, IsAxiomAWitnessIn M poset leSeq := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl.2.2 ⟨poset.P, hPN⟩
  obtain ⟨leSeq₀, hleSeq₀M, hWit₀⟩ := hAxA
  have hleSeq₀H : leSeq₀ ∈ heredCardLtIn M θ := by
    have hPP : ZFSet.prod poset.P poset.P ∈ heredCardLtIn M θ :=
      prod_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hPN) (hEl.2.2.1 hPN)
    have hSubH : leSeq₀ ⊆ heredCardLtIn M θ := fun pr hpr => by
      obtain ⟨k, R, rfl⟩ := hWit₀.1.1 pr hpr
      have hkW : k ∈ ZFSet.omega.{u} := hWit₀.2.1 ▸ mem_dom.mpr ⟨R, hpr⟩
      have hRM : R ∈ M := hTrans (ran_mem hleSeq₀M) (mem_ran.mpr ⟨k, hpr⟩)
      have hREq : R = apply leSeq₀ k := (apply_eq_of_mem hWit₀.1 hpr).symm
      exact pair_mem_heredCardLtIn hθM hθReg hWθ
        (hHTrans _ (omega_mem_heredCardLtIn hθM hθReg.1 hWθ) hkW)
        (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hRM hPP (hREq ▸ (hWit₀.2.2.1 k hkW).1))
    have hCnt : IsCountableIn M leSeq₀ := by
      have hSurj : HasSurjectionIn M ZFSet.omega.{u} leSeq₀ := by
        let g := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ R ∈ ran leSeq₀,
            ZFSet.pair k R ∈ leSeq₀ ∧ pr = ZFSet.pair k (ZFSet.pair k R))
          (ZFSet.prod ZFSet.omega.{u} leSeq₀)
        have hgM : g ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ k ∈ ρ 1, ∃ R ∈ ran (ρ 2), ZFSet.pair k R ∈ ρ 2 ∧
                ∃ a b, ρ 0 = ZFSet.pair a b ∧ a = k ∧ b = ZFSet.pair k R) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 2 ((PureDelta0.eq 1 3).and (PureDelta0.isPair 3 2 0)))))
          have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, leSeq₀] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            refine exists_congr fun k => and_congr_right fun _ =>
              exists_congr fun R => and_congr_right fun _ => and_congr_right fun _ =>
              ⟨fun ⟨a, b, h0, h1, h2⟩ => by rw [h1, h2] at h0; exact h0,
               fun h0 => ⟨k, ZFSet.pair k R, h0, rfl, rfl⟩⟩)
            (TransitiveModel.prod_mem hW hleSeq₀M)
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun pr hpr => ?_⟩
        · have hkp := pair_apply_mem hWit₀.1 (hWit₀.2.1 ▸ hk)
          refine ⟨ZFSet.pair k (apply leSeq₀ k), ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hkp⟩, k, hk, apply leSeq₀ k,
              mem_ran.mpr ⟨k, hkp⟩, hkp, rfl⟩, fun y hy => ?_⟩
          obtain ⟨_, k', _, R', _, hk'R', hp⟩ := ZFSet.mem_sep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [hWit₀.1.2 k R' (apply leSeq₀ k) hk'R' hkp]
        · obtain ⟨k, R, rfl⟩ := hWit₀.1.1 pr hpr
          have hkW : k ∈ ZFSet.omega.{u} := hWit₀.2.1 ▸ mem_dom.mpr ⟨R, hpr⟩
          exact ⟨k, hkW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hpr⟩,
            k, hkW, R, mem_ran.mpr ⟨k, hpr⟩, hpr, rfl⟩⟩
      exact hasInjectionIn_of_hasSurjectionIn hleSeq₀M hW hSurj
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hleSeq₀M hSubH ⟨ZFSet.omega.{u}, hWθ, hCnt⟩
  obtain ⟨φAxA, hφAxA⟩ := exists_formula_isAxiomAWitness (M := M)
  let ρAx : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => ZFSet.omega.{u}
  have hρAxN : ∀ i, ρAx i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
  have hExLeSeq : ∃ ls ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φAxA (envCons ls ρAx) :=
    ⟨leSeq₀, hleSeq₀H, (hφAxA hθM hθReg hWθ poset (hEl.2.2.1 hPN) (hEl.2.2.1 hLeN) hleSeq₀H _
      rfl rfl rfl rfl fun i => by
        cases i <;> [exact hleSeq₀H; exact hEl.2.2.1 (hρAxN _)]).mpr hWit₀⟩
  obtain ⟨leSeq, hleSeqN, hleSeqReal⟩ := elemSubmodel_witness hEl.2.2 hρAxN hExLeSeq
  exact ⟨leSeq, hleSeqN,
    (hφAxA hθM hθReg hWθ poset (hEl.2.2.1 hPN) (hEl.2.2.1 hLeN) (hEl.2.2.1 hleSeqN) _
      rfl rfl rfl rfl fun i => by
        cases i <;> [exact hEl.2.2.1 hleSeqN; exact hEl.2.2.1 (hρAxN _)]).mp hleSeqReal⟩

private def AxiomAGood (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (N leSeq q k prev D : ZFSet.{u}) : Prop :=
  q ∈ N ∧ (∃ R ∈ ran leSeq, ZFSet.pair k R ∈ leSeq ∧ ZFSet.pair q prev ∈ R) ∧
  ∃ A ∈ N, poset.IsMaxAntichain A ∧ A ⊆ D ∧
    ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ poset.Compat q a) ∧ IsCountableIn M B

private theorem definable_axiomAStep (poset : ForcingPoset M)
    {N leSeq enumD p γ e : ZFSet.{u}}
    (hNM : N ∈ M) (hleSeqM : leSeq ∈ M) (hEnumM : enumD ∈ M)
    (hpM : p ∈ M) (hγM : γ ∈ M) (heM : e ∈ M) :
    DefinablePred M (fun ρ =>
      (ρ 1 = ∅ ∧ ρ 0 = p) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ prev ∈ ran (ρ 2), ZFSet.pair k prev ∈ ρ 2 ∧
        ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
        AxiomAGood M poset N leSeq (ρ 0) k prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 0) ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ AxiomAGood M poset N leSeq q' k prev D)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hGoodDef := definable_axiomAGood poset hNM hleSeqM
  have hBase : DefinablePred M (fun ρ => ρ 1 = ∅ ∧ ρ 0 = p) :=
    ((Delta0Pred.isEmpty hTrans TransitiveModel.nonempty 1).and
      ((Delta0Pred.eq TransitiveModel.nonempty 1 0).spec hpM)).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hRanPrev : DefinablePred M (fun ρ =>
      ∃ prev ∈ ran (ρ 3), ZFSet.pair (ρ 0) prev ∈ ρ 3 ∧
      ∃ D ∈ ran enumD, ZFSet.pair (ρ 0) D ∈ enumD ∧
        AxiomAGood M poset N leSeq (ρ 1) (ρ 0) prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 1) ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ AxiomAGood M poset N leSeq q' (ρ 0) prev D) :=
    (DefinablePred.bex hTrans 3
      (DefinablePred.bex hTrans 0
        (DefinablePred.bex hTrans 0
          ((Delta0Pred.pair_mem hTrans TransitiveModel.nonempty 3 0 6).toDefinable.and
            (DefinablePred.bex_const hTrans (ran_mem hEnumM)
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                  hEnumM 4 0).toDefinable.and
                ((hGoodDef.reindex (fun | 0 => 5 | 1 => 4 | 2 => 1 | _ => 0)).and
                  (DefinablePred.bex_const hTrans hγM
                    ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                        heM 0 6).toDefinable.and
                      (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans poset.P_mem
                        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                            heM 1 0).toDefinable.imp
                          (hGoodDef.reindex
                            (fun | 0 => 0 | 1 => 7 | 2 => 4 | _ => 3)).not)))))))))))).of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨pr, _, u, _, prev, _, hkp, rest⟩
          exact ⟨prev, mem_ran.mpr ⟨ρ 0, hkp⟩, hkp, rest⟩
        · rintro ⟨prev, _, hkp, rest⟩
          exact ⟨ZFSet.pair (ρ 0) prev, hkp, {ρ 0, prev}, ZFSet.mem_pair.mpr (Or.inr rfl),
            prev, ZFSet.mem_pair.mpr (Or.inr rfl), hkp, rest⟩
  have hSucc := DefinablePred.bex hTrans 1
    ((Delta0Pred.isSucc hTrans TransitiveModel.nonempty 0 2).toDefinable.and hRanPrev)
  exact hBase.or hSucc

private theorem axiomA_build_fusion_seq {θ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (h1θ : aleph1In M ∈ θ)
    (poset : ForcingPoset M) {N leSeq 𝒟 enumD p : ZFSet.{u}}
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    (hleSeqN : leSeq ∈ N) (hWit : IsAxiomAWitnessIn M poset leSeq)
    (h𝒟Eq : 𝒟 = ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N)
    (hEnumM : enumD ∈ M) (hEnumSurj : IsSurjection ZFSet.omega.{u} 𝒟 enumD)
    (hpP : p ∈ poset.P) (hpN : p ∈ N) :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} poset.P s ∧
      apply s (zfNat.{u} 0) = p ∧
      ∀ m : ℕ, AxiomAGood M poset N leSeq (apply s (zfNat.{u} (m + 1))) (zfNat.{u} m)
        (apply s (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hpM : p ∈ M := hTrans poset.P_mem hpP
  have hleSeqM : leSeq ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hleSeqN)).1
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let Good := AxiomAGood M poset N leSeq
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun q =>
      (n = ∅ ∧ q = p) ∨
      (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
        ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
        Good q k prev D ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → ¬ Good q' k prev D)) poset.P
  have hStepPred := definable_axiomAStep poset hEl.1 hleSeqM hEnumM hpM hγM heM
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    have hD1 : Definable1 M (fun q =>
        (n = ∅ ∧ q = p) ∨
        (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
          ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧ Good q k prev D ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
            ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → ¬ Good q' k prev D)) :=
      (((hStepPred.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hn).reindex
        (fun | 0 => 1 | _ => 0)).spec hr |>.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have h1 :=
      (DefinablePred.ball hTrans 2
        ((Delta0Pred.mem_const poset.P_mem 0).toDefinable.and
          (hStepPred.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).and
      (DefinablePred.ball_const hTrans poset.P_mem
        ((hStepPred.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).imp
          (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable))
    refine h1.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨ha, hb⟩; ext q; rw [ZFSet.mem_sep]; exact ⟨ha q, fun ⟨h1, h2⟩ => hb q h1 h2⟩
    · intro h; rw [h]; exact ⟨fun q hq => ZFSet.mem_sep.mp hq,
        fun q hq1 hq2 => ZFSet.mem_sep.mpr ⟨hq1, hq2⟩⟩
  let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sUnion (G n r)
  have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr =>
    TransitiveModel.sUnion_mem (hGM n hn r hr)
  have hHDef : Definable3 M (fun n r y => y = H n r) := by
    have hEx : DefinablePred M (fun ρ =>
        ∃ s ∈ M, s = G (ρ 0) (ρ 1) ∧ ρ 2 = ZFSet.sUnion s) :=
      DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
        (PureDelta0.isSUnion 0 3).toDefinablePred)
    exact hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨s, _, hs, hy⟩ => by dsimp only [H]; rw [hy, hs],
       fun hy => ⟨G (ρ 0) (ρ 1), hGM _ (hρ 0) _ (hρ 1), rfl, hy⟩⟩
  let s := wfRecGraph H ZFSet.omega.{u}
  have hsM : s ∈ M := wfRecGraph_mem hHM hHDef hW
  have hStage : ∀ k : ℕ,
      wfRec H (zfNat.{u} k) ∈ poset.P ∧ wfRec H (zfNat.{u} k) ∈ N ∧
      (k = 0 → wfRec H (zfNat.{u} 0) = p) ∧
      (∀ m : ℕ, k = m + 1 →
        Good (wfRec H (zfNat.{u} (m + 1))) (zfNat.{u} m)
          (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m))) := by
    intro k; induction k with
    | zero =>
      have hG0 : G (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0)) = {p} := by
        ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
        exact ⟨fun ⟨_, h⟩ => by
            rcases h with ⟨_, hq⟩ | ⟨k, hk, _⟩
            · exact hq
            · exact (ZFSet.notMem_empty _ hk).elim,
          fun hq => ⟨hq ▸ hpP, Or.inl ⟨trivial, hq⟩⟩⟩
      have h0 : wfRec H (zfNat.{u} 0) = p := by
        rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} 0) _) = p
        rw [hG0, ZFSet.sUnion_singleton]
      exact ⟨h0.symm ▸ hpP, h0.symm ▸ hpN, fun _ => h0, fun _ h => by omega⟩
    | succ m ih =>
      obtain ⟨hmP, hmN, _, _⟩ := ih
      have hDmIn : apply enumD (zfNat.{u} m) ∈ 𝒟 :=
        apply_mem_codomain hEnumSurj.1 (zfNat_mem_omega m)
      obtain ⟨hDmN, hDmSub, hDmDense⟩ := ZFSet.mem_sep.mp (h𝒟Eq ▸ hDmIn)
      obtain ⟨A₀, hA₀N, hA₀Max, hA₀SubD⟩ :=
        elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 poset hPN hLeN hDmN hDmSub hDmDense
      obtain ⟨q₁, hq₁P, hq₁N, hq₁Le, hB₁Cnt⟩ :=
        axiomA_step_witness_in_N hθM hθReg h1θ poset hEl.2.2 hPN hLeN hleSeqN hWit
          hmP hmN hA₀N hA₀Max.1 (zfNat_mem_omega m)
      have hB₁M : ZFSet.sep (fun a => poset.Compat q₁ a) A₀ ∈ M := by
        have hP : Definable1 M (fun a => poset.Compat q₁ a) :=
          ((poset.delta0_compat 0 1).spec (hTrans poset.P_mem hq₁P)).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hA₀N)).1
      have hGood1 : Good q₁ (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) :=
        ⟨hq₁N, ⟨apply leSeq (zfNat m),
            mem_ran.mpr ⟨zfNat m, pair_apply_mem hWit.1 (hWit.2.1 ▸ zfNat_mem_omega m)⟩,
            pair_apply_mem hWit.1 (hWit.2.1 ▸ zfNat_mem_omega m), hq₁Le⟩,
          A₀, hA₀N, hA₀Max, hA₀SubD, ZFSet.sep (fun a => poset.Compat q₁ a) A₀, hB₁M,
          ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA, hB₁Cnt⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀q₁⟩ := heSurj q₁ hq₁P
      let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧
          Good q (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) }
      obtain ⟨ξ, hξγ, hξrk, q₀, hq₀P, hξq₀, hq₀Good⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, q₁, hq₁P, hξ₀q₁, hGood1⟩
      have hMin : ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
          ¬ Good q' (zfNat.{u} m) (wfRec H (zfNat.{u} m)) (apply enumD (zfNat.{u} m)) :=
        fun η hη q' hq' hηq' hG' =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, q', hq', hηq', hG'⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
      have hGsucc : G (zfNat.{u} (m + 1)) (wfRecGraph H (zfNat.{u} (m + 1))) = {q₀} := by
        ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton]
        have hne0 : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
          ZFSet.notMem_empty (zfNat m) (h ▸ ZFSet.mem_insert _ _)
        have hDpair : ZFSet.pair (zfNat.{u} m) (apply enumD (zfNat.{u} m)) ∈ enumD :=
          pair_apply_mem (isFunction_of_isFunc hEnumSurj.1)
            ((dom_eq_of_isFunc hEnumSurj.1).symm ▸ zfNat_mem_omega m)
        constructor
        · rintro ⟨hqP, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, D, _, hkD, hqG,
              ξ', hξ'γ, hξ'q, hMin'⟩⟩
          · exact (hne0 h0).elim
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (m + 1)))
            have hjm : j = m := Nat.succ.inj (zfNat_injective hkeq.symm)
            subst j
            obtain ⟨k', _, hpk⟩ := mem_wfRecGraph.mp hkp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpk
            have hDeq : D = apply enumD (zfNat.{u} m) :=
              (isFunction_of_isFunc hEnumSurj.1).2 _ D _ hkD hDpair
            subst hDeq
            have hξEq : ξ' = ξ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
                hlt | heq | hgt
              · exact (hMin ξ' hlt q hqP hξ'q hqG).elim
              · exact heq
              · exact (hMin' ξ hgt q₀ hq₀P hξq₀ hq₀Good).elim
            subst hξEq
            exact (isFunction_of_isFunc heFunc).2 ξ' q q₀ hξ'q hξq₀
        · rintro rfl
          exact ⟨hq₀P, Or.inr ⟨zfNat m, ZFSet.mem_insert _ _, rfl, wfRec H (zfNat m),
            mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩,
            apply enumD (zfNat m), mem_ran.mpr ⟨zfNat m, hDpair⟩, hDpair,
            hq₀Good, ξ, hξγ, hξq₀, hMin⟩⟩
      have hEq : wfRec H (zfNat.{u} (m + 1)) = q₀ := by
        rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} (m + 1)) _) = q₀
        rw [hGsucc, ZFSet.sUnion_singleton]
      refine ⟨hEq.symm ▸ hq₀P, hEq.symm ▸ hq₀Good.1, fun h => by omega, fun m' hm' => ?_⟩
      have hmm : m' = m := Nat.succ.inj hm'.symm
      subst hmm; exact hEq.symm ▸ hq₀Good
  have hsFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P s := by
    refine ⟨fun pr hpr => ?_, fun k hk => ?_⟩
    · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hpr
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
      exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hStage m).1⟩
    · refine ⟨wfRec H k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
      obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rfl
  have hsApp : ∀ m : ℕ, apply s (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
    apply_eq_of_mem (isFunction_of_isFunc hsFunc)
      (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
  exact ⟨s, hsM, hsFunc, by rw [hsApp 0]; exact (hStage 0).2.2.1 rfl,
    fun m => by rw [hsApp (m + 1), hsApp m]; exact (hStage (m + 1)).2.2.2 m rfl⟩

/-- Every Axiom A forcing poset in `M` is proper. -/
theorem isProperIn_of_isAxiomA (poset : ForcingPoset M) (hAxA : IsAxiomAIn M poset) :
    IsProperIn M poset := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro θ hθM hθReg h1θ _ N hEl hPN hLeN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨leSeq, hleSeqN, hWit⟩ :=
    axiomA_reflect_witness_in_N hθM hθReg h1θ poset hAxA hEl hPN hLeN
  let 𝒟 := ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ ρ 0, ZFSet.pair d u ∈ ρ 2) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact poset.P_mem; exact poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.IsDense, ForcingPoset.Le]) hEl.1
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with h𝒟0 | ⟨D₀, hD₀𝒟⟩
  · refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense => ?_⟩
    exfalso; exact ZFSet.notMem_empty D (h𝒟0 ▸ ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
  · have h𝒟Cnt : IsCountableIn M 𝒟 :=
      isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1
    obtain ⟨enumD, hEnumM, hEnumSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟M hW hD₀𝒟 h𝒟Cnt
    obtain ⟨s, hsM, hsFunc, hs0, hsStep⟩ :=
      axiomA_build_fusion_seq hθM hθReg h1θ poset hEl hPN hLeN hleSeqN hWit
        rfl hEnumM hEnumSurj hpP hpN
    obtain ⟨q, hqP, hqFus⟩ := hWit.2.2.2.1 s hsM hsFunc fun n hn => by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨R, _, hmR, hLe⟩ := (hsStep m).2.1
      have hREq : R = apply leSeq (zfNat m) := (apply_eq_of_mem hWit.1 hmR).symm
      exact hREq ▸ hLe
    have hqLeP : poset.Le q p := by
      have h0 := (hWit.2.2.1 (zfNat 0) (zfNat_mem_omega 0)).2.2.2.1 _ _
        (hqFus (zfNat 0) (zfNat_mem_omega 0))
      rwa [hs0] at h0
    refine ⟨q, hqP, hqLeP, hqP, fun D hDN hDSub hDense r hrq => ?_⟩
    obtain ⟨k, hkW, hkD⟩ := hEnumSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
    have hDeq : D = apply enumD (zfNat.{u} m) :=
      (apply_eq_of_mem (isFunction_of_isFunc hEnumSurj.1) hkD).symm
    obtain ⟨hqm1N, _, A, hAN, hAMax, hASubD, B, hBM, hBA, hBiff, hBCnt⟩ := hsStep m
    have hBN : B ∈ N := by
      have hBH : B ∈ heredCardLtIn M θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hBM (hEl.2.2.1 hPN)
          (fun a ha => hAMax.1.1 (hBA ha))
      have hCompatP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ w ∈ ρ 2, ZFSet.pair w (ρ 1) ∈ ρ 3 ∧ ZFSet.pair w (ρ 0) ∈ ρ 3) :=
        PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.pair_mem 0 1 4))
      obtain ⟨φC, _, hφC⟩ := hCompatP
      let ρC : ℕ → ZFSet.{u} := fun | 0 => apply s (zfNat (m + 1)) | 1 => poset.P | _ => poset.le
      have hρCN : ∀ i, ρC i ∈ N := fun i => by rcases i with _ | _ | _ <;> assumption
      refine elemSubmodel_sep_mem hEl.2.2 hHTrans (φ := φC) hρCN hAN hBH hBA fun a haA => ?_
      rw [hBiff a haA, hφC { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _
        (fun i => by rcases i with _ | _ | _ | _ <;>
          [exact hHTrans _ (hEl.2.2.1 hAN) haA; exact hEl.2.2.1 hqm1N;
           exact hEl.2.2.1 hPN; exact hEl.2.2.1 hLeN])]
      rfl
    have hBSubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hBN hBCnt
    obtain ⟨a, haA, w, hwP, hwr, hwa⟩ := hAMax.2 r hrq.mem_left
    have hqLem1 : poset.Le q (apply s (zfNat.{u} (m + 1))) :=
      (hWit.2.2.1 (zfNat (m + 1)) (zfNat_mem_omega (m + 1))).2.2.2.1 _ _
        (hqFus (zfNat (m + 1)) (zfNat_mem_omega (m + 1)))
    have haB : a ∈ B := (hBiff a haA).mpr ⟨w, hwP, (hwr.trans hrq).trans hqLem1, hwa⟩
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hDeq.symm ▸ hASubD haA, hBSubN haB⟩, w, hwP, hwr, hwa⟩

end AxiomAImpliesProper

end TopologyByExample.Forcing
