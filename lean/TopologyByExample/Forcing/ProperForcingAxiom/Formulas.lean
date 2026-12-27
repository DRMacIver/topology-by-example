/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Proper posets as a formula

Formulas for posets, finite sequences and generic conditions, and the formula which says that a
poset is proper.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Raw `Δ₀` predicate expressing that `(P, le, one)` is a forcing poset. -/
def IsRawForcingPoset (P le one : ZFSet.{u}) : Prop :=
  one ∈ P ∧ le ⊆ ZFSet.prod P P ∧
  (∀ p ∈ P, ZFSet.pair p p ∈ le) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le) ∧
  (∀ p ∈ P, ZFSet.pair p one ∈ le)

theorem pureDelta0_isRawForcingPoset (pIdx leIdx oneIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsRawForcingPoset (ρ pIdx) (ρ leIdx) (ρ oneIdx)) := by
  have hSubProd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ leIdx ⊆ ZFSet.prod (ρ pIdx) (ρ pIdx)) :=
    (PureDelta0.ball leIdx (PureDelta0.bex_pair 0
      ((PureDelta0.mem 1 (pIdx + 3)).and (PureDelta0.mem 0 (pIdx + 3))))).of_iff fun ρ => by
      constructor
      · intro h pr hpr
        obtain ⟨a, b, rfl, ha, hb⟩ := h pr hpr; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · intro h pr hpr
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h hpr); exact ⟨a, b, rfl, ha, hb⟩
  have hRefl := PureDelta0.ball pIdx (PureDelta0.pair_mem 0 0 (leIdx + 1))
  have hTrans := PureDelta0.ball pIdx (PureDelta0.ball (pIdx + 1) (PureDelta0.ball (pIdx + 2)
    ((PureDelta0.pair_mem 2 1 (leIdx + 3)).imp
      ((PureDelta0.pair_mem 1 0 (leIdx + 3)).imp (PureDelta0.pair_mem 2 0 (leIdx + 3))))))
  have hOne := PureDelta0.ball pIdx (PureDelta0.pair_mem 0 (oneIdx + 1) (leIdx + 1))
  exact ((PureDelta0.mem oneIdx pIdx).and (hSubProd.and (hRefl.and (hTrans.and hOne)))).of_iff
    fun _ => Iff.rfl

/-- Convert raw forcing poset data `(P, le, one)` in `M` to a `ForcingPoset M`. -/
def mkForcingPosetOfRaw {P le one : ZFSet.{u}} (hPM : P ∈ M) (hLeM : le ∈ M) (hOneM : one ∈ M)
    (hRaw : IsRawForcingPoset P le one) : ForcingPoset M where
  P := P
  le := le
  one := one
  P_mem := hPM
  le_mem := hLeM
  one_mem := hOneM
  one_mem_P := hRaw.1
  le_subset := hRaw.2.1
  le_refl := hRaw.2.2.1
  le_trans := fun p q r hpq hqr =>
    let ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hRaw.2.1 hpq)
    let ⟨_, hr⟩ := ZFSet.pair_mem_prod.mp (hRaw.2.1 hqr)
    hRaw.2.2.2.1 p hp q hq r hr hpq hqr
  le_one := hRaw.2.2.2.2

/-- Universe-independent first-order formula expressing `IsRawForcingPoset v_P v_le v_one`. -/
def ZFFormula.isRawForcingPosetF (iP ile ione : ℕ) : ZFFormula :=
  .and (.mem ione iP)
    (.and (ball ile (bex (iP + 1) (bex (iP + 2) (isPair 1 0 2))))
      (.and (ball iP (pairMemF 0 0 (ile + 1)))
        (.and (ball iP (ball (iP + 1) (ball (iP + 2)
            ((pairMemF 2 1 (ile + 3)).imp
              ((pairMemF 1 0 (ile + 3)).imp (pairMemF 2 0 (ile + 3)))))))
          (ball iP (pairMemF 0 (ione + 1) (ile + 1))))))

theorem realize_isRawForcingPosetF {iP ile ione : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ ile ∈ M) (_hOneM : ρ ione ∈ M) :
    Realize M (isRawForcingPosetF iP ile ione) ρ ↔
      IsRawForcingPoset (ρ iP) (ρ ile) (ρ ione) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isRawForcingPosetF, realize_and, realize_and, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT hLeM, realize_ball_of_transitive hT hPM,
    realize_ball_of_transitive hT hPM, realize_ball_of_transitive hT hPM]
  unfold IsRawForcingPoset
  refine and_congr Iff.rfl (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))
  · refine forall_congr' fun pr => imp_congr_right fun hpr => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    constructor
    · rintro ⟨a, ha, h2⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h2
      obtain ⟨b, hb, hp⟩ := h2
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hLeM hpr)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · intro hprod
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hprod
      refine ⟨a, ha, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      refine ⟨b, hb, ?_⟩
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hT hLeM hpr)]
      rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]; rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun r => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
      realize_pairMemF (by simpa using hLeM), realize_pairMemF (by simpa using hLeM)]
    rfl
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]; rfl

/-- Universe-independent first-order formula expressing `v_FS = finSeqs v_A`
(assuming `ρ iw = ZFSet.omega`). -/
def ZFFormula.isFinSeqsF (iw iA iFS : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (iFS + 1)).iff (bex (iw + 1) (isFunc 0 (iA + 2) 1)))

theorem realize_isFinSeqsF {iw iA iFS : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ iw = ZFSet.omega.{u}) (hAM : ρ iA ∈ M) (hFSM : ρ iFS ∈ M) :
    Realize M (isFinSeqsF iw iA iFS) ρ ↔ ρ iFS = finSeqs (ρ iA) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ iw ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isFinSeqsF, realize_all]
  constructor
  · intro h
    ext s; rw [mem_finSeqs]
    constructor
    · intro hs
      have h1 := h s (hT hFSM hs)
      rw [realize_iff, realize_mem] at h1
      have h2 := h1.mp hs
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hwM)] at h2
      obtain ⟨m, hm, hmF⟩ := h2
      rw [realize_isFunc hT (by simpa using hT hwM hm) (by simpa using hAM)
        (by simpa only [envCons_succ, envCons_zero] using hT hFSM hs)] at hmF
      exact ⟨m, hw ▸ hm, hmF⟩
    · rintro ⟨m, hmW, hsF⟩
      have hsM : s ∈ M := hT (finSeqs_mem_of_mem hAM) (mem_finSeqs.mpr ⟨m, hmW, hsF⟩)
      have h1 := h s hsM
      rw [realize_iff, realize_mem] at h1
      refine h1.mpr ?_
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hwM)]
      refine ⟨m, by simpa only [envCons_succ, hw] using hmW, ?_⟩
      rw [realize_isFunc hT (by simpa using hT hwM (by simpa [hw] using hmW)) (by simpa using hAM)
        (by simpa only [envCons_succ, envCons_zero] using hsM)]
      exact hsF
  · intro hEq s hsM
    rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hEq, mem_finSeqs, hw]
    refine exists_congr fun m => and_congr_right fun hm => ?_
    rw [realize_isFunc hT (by simpa using hT TransitiveModel.omega_mem hm) (by simpa using hAM)
      (by simpa only [envCons_succ, envCons_zero] using hsM)]
    rfl

/-- Universe-independent first-order formula expressing `v_u = v_a ∪ v_b`. -/
def ZFFormula.isUnionF (ia ib iu : ℕ) : ZFFormula :=
  .and (ball iu (.or (.mem 0 (ia + 1)) (.mem 0 (ib + 1))))
    (.and (subset ia iu) (subset ib iu))

theorem realize_isUnionF {ia ib iu : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (huM : ρ iu ∈ M) :
    Realize M (isUnionF ia ib iu) ρ ↔ ρ iu = ρ ia ∪ ρ ib := by
  have hT := TransitiveModel.trans (M := M)
  rw [isUnionF, realize_and, realize_and, realize_ball_of_transitive hT huM,
    realize_subset hT haM, realize_subset hT hbM]
  constructor
  · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
    exact ⟨fun hz => by have := h1 z hz; rwa [realize_or, realize_mem, realize_mem] at this,
      fun h => h.elim (fun h => h2 h) (fun h => h3 h)⟩
  · intro hEq; rw [hEq]
    exact ⟨fun z hz => by
        rw [realize_or, realize_mem, realize_mem]; exact ZFSet.mem_union.mp hz,
      fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩

/-- Universe-independent first-order formula expressing `IsNGenericIn M (P, le) N q`. -/
def ZFFormula.isNGenericF (iP ile iN iq : ℕ) : ZFFormula :=
  .and (.mem iq iP)
    (ball iN
      ((ZFFormula.and (subset 0 (iP + 1))
          (ball (iP + 1) (bex 1 (pairMemF 0 1 (ile + 3))))).imp
        (ball (iP + 1)
          ((pairMemF 0 (iq + 2) (ile + 2)).imp
            (bex 1 (ZFFormula.and (.mem 0 (iN + 3))
              (bex (iP + 3) (ZFFormula.and (pairMemF 0 2 (ile + 4))
                (pairMemF 0 1 (ile + 4))))))))))

theorem realize_isNGenericF_iff (poset : ForcingPoset M) {iP ile iN iq : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ ile = poset.le) (hNM : ρ iN ∈ M) :
    Realize M (isNGenericF iP ile iN iq) ρ ↔ IsNGenericIn M poset (ρ iN) (ρ iq) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ ile ∈ M := hLe ▸ poset.le_mem
  rw [isNGenericF, realize_and, realize_mem, realize_ball_of_transitive hT hNM]
  unfold IsNGenericIn IsPredenseBelow
  rw [hP]
  refine and_congr Iff.rfl (forall_congr' fun D => imp_congr_right fun hDN => ?_)
  have hDM := hT hNM hDN
  rw [realize_imp, realize_and, realize_subset hT hDM,
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM),
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
  simp only [envCons_zero, envCons_succ, hP]
  have hDenseIff : (∀ u ∈ poset.P, Realize M (bex 1 (pairMemF 0 1 (ile + 3)))
      (envCons u (envCons D ρ))) ↔ poset.IsDense D := by
    refine forall_congr' fun u => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)]
    refine exists_congr fun d => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]; rfl
  rw [hDenseIff]
  refine ⟨fun h hDSub hDDense r hrq => ?_, fun h ⟨hDSub, hDDense⟩ r _ => ?_⟩
  · have h1 := h ⟨hDSub, hDDense⟩ r hrq.mem_left
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at h1
    simp only [envCons_zero, envCons_succ, hLe] at h1
    have h2 := h1 hrq
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)] at h2
    obtain ⟨a, haD, haN, hw⟩ := h2
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hw
    obtain ⟨w, hwP, hw1, hw2⟩ := hw
    rw [realize_pairMemF (by simpa using hLeM)] at hw1 hw2
    simp only [envCons_zero, envCons_succ, hP, hLe] at hwP hw1 hw2
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haN⟩, w, hwP, hw1, hw2⟩
  · rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    simp only [envCons_zero, envCons_succ, hLe]
    intro hrq'
    obtain ⟨a, haDN, w, hwP, hwr, hwa⟩ := h hDSub hDDense r hrq'
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hDM)]
    refine ⟨a, haD, haN, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨w, by simpa only [envCons_succ, hP] using hwP, ?_, ?_⟩
    · rw [realize_pairMemF (by simpa using hLeM)]; simpa [hLe, ForcingPoset.Le] using hwr
    · rw [realize_pairMemF (by simpa using hLeM)]; simpa [hLe, ForcingPoset.Le] using hwa

/-- Universe-independent first-order formula expressing `IsClubProperWitness` in
`(w, P, le, μ, FSμ, g)`. -/
def ZFFormula.isClubProperWitnessF (iw iP ile iμ iFS ig : ℕ) : ZFFormula :=
  .and (isFunctionF ig)
    (.and (isDomF ig iFS)
      (.and (ball iFS (all ((pairMemF 1 0 (ig + 2)).imp
          (ZFFormula.and (subset 0 (iμ + 2)) (hasInjectionF 0 (iw + 2))))))
        (all ((ZFFormula.and (subset 0 (iμ + 1)) (hasInjectionF 0 (iw + 1))).imp
          ((ball (iFS + 1)
              ((bex (iw + 2) (isFunc 0 2 1)).imp
                (all ((pairMemF 1 0 (ig + 3)).imp (subset 0 2))))).imp
            (ball (iP + 1) ((ZFFormula.mem 0 1).imp
              (bex (iP + 2) (ZFFormula.and (pairMemF 0 1 (ile + 3))
                (isNGenericF (iP + 3) (ile + 3) 2 0))))))))))

theorem realize_isClubProperWitnessF (poset : ForcingPoset M)
    {iw iP ile iμ iFS ig : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ iw = ZFSet.omega.{u}) (hP : ρ iP = poset.P) (hLe : ρ ile = poset.le)
    (hμ : ρ iμ = poset.P ∪ TransitiveModel.powersetIn M poset.P)
    (hFS : ρ iFS = finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P))
    (hgM : ρ ig ∈ M) :
    Realize M (isClubProperWitnessF iw iP ile iμ iFS ig) ρ ↔
      IsClubProperWitness M poset (ρ ig) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ iw ∈ M := hw ▸ TransitiveModel.omega_mem
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ ile ∈ M := hLe ▸ poset.le_mem
  have hμM : ρ iμ ∈ M :=
    hμ ▸ TransitiveModel.union_mem poset.P_mem (TransitiveModel.powersetIn_mem poset.P_mem)
  have hFSM : ρ iFS ∈ M := hFS ▸ finSeqs_mem_of_mem (hμ ▸ hμM)
  rw [isClubProperWitnessF, realize_and, realize_and, realize_and,
    realize_isFunctionF hgM, realize_isDomF hgM hFSM,
    realize_ball_of_transitive hT hFSM, realize_all]
  unfold IsClubProperWitness
  rw [hFS]
  refine and_congr_right fun hgFn => ?_
  rw [eq_comm]
  refine and_congr_right fun hgDom => ?_
  refine and_congr ?_ ?_
  · refine forall_congr' fun s => imp_congr_right fun hs => ?_
    have hsM := hT hFSM (hFS.symm ▸ hs)
    rw [realize_all]
    constructor
    · intro h
      have hpa := pair_apply_mem hgFn (hgDom.symm ▸ hs)
      have hyM : apply (ρ ig) s ∈ M := apply_mem hgM hsM
      have h1 := h (apply (ρ ig) s) hyM
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)] at h1
      simp only [envCons_zero, envCons_succ, hμ, hw] at h1
      exact h1 hpa
    · intro ⟨hSub, hCnt⟩ y hyM
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_and,
        realize_subset hT hyM, realize_hasInjectionF hT hyM (by simpa using hwM)]
      simp only [envCons_zero, envCons_succ, hμ, hw]
      intro hsy
      have hyEq : y = apply (ρ ig) s := (apply_eq_of_mem hgFn hsy).symm
      exact hyEq ▸ ⟨hSub, hCnt⟩
  · refine forall_congr' fun X => imp_congr_right fun hXM => ?_
    rw [realize_imp, realize_and, realize_subset hT hXM,
      realize_hasInjectionF hT hXM (by simpa only [envCons_succ] using hwM),
      realize_imp, realize_ball_of_transitive hT (by simpa only [envCons_succ] using hFSM),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM), and_imp]
    simp only [envCons_zero, envCons_succ, hμ, hw, hFS, hP]
    refine imp_congr_right fun hXSub => imp_congr_right fun _ => ?_
    have hClIff : (∀ s ∈ finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P),
        Realize M
          ((bex (iw + 2) (isFunc 0 2 1)).imp
            (all ((pairMemF 1 0 (ig + 3)).imp (subset 0 2))))
          (envCons s (envCons X ρ))) ↔
        ∀ s ∈ finSeqs X, apply (ρ ig) s ⊆ X := by
      constructor
      · intro h s hsX
        have hsFS : s ∈ finSeqs (poset.P ∪ TransitiveModel.powersetIn M poset.P) := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
            let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
        have hsM := hT hFSM (hFS.symm ▸ hsFS)
        have h1 := h s hsFS
        rw [realize_imp, realize_bex_of_transitive hT (by simpa using hwM), realize_all] at h1
        have hPrem :
            ∃ m ∈ ρ iw, Realize M (isFunc 0 2 1) (envCons m (envCons s (envCons X ρ))) := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          refine ⟨m, hw.symm ▸ hmW, ?_⟩
          rw [realize_isFunc hT (hT hwM (hw.symm ▸ hmW)) hXM hsM]
          exact hsF
        have h2 := h1 hPrem (apply (ρ ig) s) (apply_mem hgM hsM)
        rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hgM),
          realize_subset hT (apply_mem hgM hsM)] at h2
        exact h2 (pair_apply_mem hgFn (hgDom.symm ▸ hsFS))
      · intro h s hsFS
        have hsM := hT hFSM (hFS.symm ▸ hsFS)
        rw [realize_imp, realize_bex_of_transitive hT (by simpa using hwM), realize_all]
        rintro ⟨m, hm, hmF⟩ y hyM
        rw [realize_isFunc hT (hT hwM hm) hXM hsM] at hmF
        have hsX : s ∈ finSeqs X := mem_finSeqs.mpr ⟨m, hw ▸ hm, hmF⟩
        rw [realize_imp, realize_pairMemF (by simpa using hgM), realize_subset hT hyM]
        intro hsy
        have hyEq : y = apply (ρ ig) s := (apply_eq_of_mem hgFn hsy).symm
        exact hyEq ▸ h s hsX
    rw [hClIff]
    refine imp_congr_right fun _ => forall_congr' fun p => imp_congr_right fun hpP => ?_
    rw [realize_imp, realize_mem, realize_bex_of_transitive hT (by simpa using hPM)]
    simp only [envCons_zero, envCons_succ, hP]
    refine imp_congr_right fun _ => exists_congr fun q => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
      realize_isNGenericF_iff poset (by simpa using hP) (by simpa using hLe) (by simpa using hXM)]
    simp only [envCons_zero, envCons_succ, hLe]; rfl

/-- First-order formula expressing that `(v_iP, v_ile, v_ione)` is a proper forcing poset. It does
not depend on the universe `u`. -/
def ZFFormula.isProperPosetF (iP ile ione : ℕ) : ZFFormula :=
  .and (isRawForcingPosetF iP ile ione)
    (.ex (.and (isOmega 0)
      (.ex (.and (isPowersetF (iP + 2) 0)
        (.ex (.and (isUnionF (iP + 3) 1 0)
          (.ex (.and (isFinSeqsF 3 1 0)
            (.ex (isClubProperWitnessF 4 (iP + 5) (ile + 5) 2 1 0))))))))))

theorem realize_isProperPosetF {iP ile ione : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hLeM : ρ ile ∈ M) (hOneM : ρ ione ∈ M) :
    Realize M (isProperPosetF iP ile ione) ρ ↔
      ∃ hRaw : IsRawForcingPoset (ρ iP) (ρ ile) (ρ ione),
        IsProperIn M (mkForcingPosetOfRaw hPM hLeM hOneM hRaw) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isProperPosetF, realize_and, realize_isRawForcingPosetF hPM hLeM hOneM]
  constructor
  · rintro ⟨hRaw, hEx⟩
    refine ⟨hRaw,
      (isProperIn_iff_exists_clubProperWitness (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)).mpr ?_⟩
    rw [realize_ex] at hEx
    obtain ⟨w, hwM, hwOm, hEx⟩ := hEx
    have hwEq : w = ZFSet.omega.{u} := (realize_isOmega_iff hT hwM).mp hwOm
    subst hwEq
    rw [realize_ex] at hEx
    obtain ⟨powP, hpowM, hpowEq, hEx⟩ := hEx
    rw [realize_isPowersetF (by simpa only [envCons_succ] using hPM) hpowM] at hpowEq
    simp only [envCons_zero, envCons_succ] at hpowEq; subst hpowEq
    rw [realize_ex] at hEx
    obtain ⟨μ, hμM, hμEq, hEx⟩ := hEx
    rw [realize_isUnionF (by simpa using hPM) (by simpa using hpowM) hμM] at hμEq
    simp only [envCons_zero, envCons_succ] at hμEq; subst hμEq
    rw [realize_ex] at hEx
    obtain ⟨FSμ, hFSM, hFSEq, hEx⟩ := hEx
    rw [realize_isFinSeqsF (by simp) (by simpa using hμM) hFSM] at hFSEq
    simp only [envCons_zero, envCons_succ] at hFSEq; subst hFSEq
    rw [realize_ex] at hEx
    obtain ⟨g, hgM, hgWit⟩ := hEx
    rw [realize_isClubProperWitnessF (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)
      (by simp) (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw])
      (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw]) hgM] at hgWit
    exact ⟨g, hgM, hgWit⟩
  · rintro ⟨hRaw, hProp⟩
    obtain ⟨g, hgM, hgWit⟩ :=
      (isProperIn_iff_exists_clubProperWitness (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)).mp hProp
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hPowM := TransitiveModel.powersetIn_mem (M := M) hPM
    have hμM := TransitiveModel.union_mem hPM hPowM
    have hFSM := finSeqs_mem_of_mem hμM
    refine ⟨hRaw, ?_⟩
    rw [realize_ex]; refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨TransitiveModel.powersetIn M (ρ iP), hPowM,
      (realize_isPowersetF (by simpa only [envCons_succ] using hPM) hPowM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨ρ iP ∪ TransitiveModel.powersetIn M (ρ iP), hμM,
      (realize_isUnionF (by simpa using hPM) (by simpa using hPowM) hμM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨finSeqs (ρ iP ∪ TransitiveModel.powersetIn M (ρ iP)), hFSM,
      (realize_isFinSeqsF (by simp) (by simpa using hμM) hFSM).mpr rfl, ?_⟩
    rw [realize_ex]; refine ⟨g, hgM, ?_⟩
    exact (realize_isClubProperWitnessF (mkForcingPosetOfRaw hPM hLeM hOneM hRaw)
      (by simp) (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw])
      (by simp [mkForcingPosetOfRaw]) (by simp [mkForcingPosetOfRaw]) hgM).mpr hgWit

end

end TopologyByExample.Forcing
