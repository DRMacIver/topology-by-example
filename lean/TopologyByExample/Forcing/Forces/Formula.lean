/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Basic
public import TopologyByExample.Forcing.Model.Rank
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The forcing relation as a formula

For each formula `φ` the formula `ZFFormula.forcesF φ` says that a condition forces `φ`. It depends
only on `φ`, and not on the model or the poset, which is given by the first two variables.

* `ZFFormula.isNameF`: the formula for names.
* `ZFFormula.forcesEqF`, `ZFFormula.forcesMemF`: the formulas for the atomic cases.
* `realize_forcesF`: the forcing relation is given by `ZFFormula.forcesF`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- First-order formula expressing `IsName (ρ iP) (ρ iτ)`. -/
def ZFFormula.isNameF (iP iτ : ℕ) : ZFFormula :=
  ex (ZFFormula.and (ZFFormula.mem (iτ + 1) 0)
    (ball 0 (ball 0 (bex 2 (bex (iP + 4) (isPair 1 0 2))))))

theorem realize_isNameF {M : Set ZFSet.{u}} [TransitiveModel M]
    {iP iτ : ℕ} {ρ : ℕ → ZFSet.{u}} (hPM : ρ iP ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.isNameF iP iτ) ρ ↔ IsName (ρ iP) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isNameF
  rw [realize_ex]
  constructor
  · rintro ⟨T, hTM, hτT, hCl⟩
    have hAll : ∀ x ∈ T, IsName (ρ iP) x := by
      intro x hxT
      induction hr : x.rank using WellFoundedLT.induction generalizing x with
      | ind α ih =>
        rw [isName_iff]
        intro z hzx
        have hxM := hT hTM hxT
        have hzM := hT hxM hzx
        rw [realize_ball_of_transitive hT hTM] at hCl
        have h1 := hCl x hxT
        rw [realize_ball_of_transitive hT hxM] at h1
        have h2 := h1 z hzx
        rw [realize_bex_of_transitive hT (by simpa using hTM)] at h2
        obtain ⟨σ, hσT, h3⟩ := h2
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h3
        obtain ⟨p, hpP, hEq⟩ := h3
        rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)] at hEq
        simp only [envCons_zero, envCons_succ] at hEq
        refine ⟨σ, p, hEq, hpP, ih σ.rank ?_ σ hσT rfl⟩
        rw [← hr]
        exact (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl)).trans
          ((ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (Or.inl rfl))).trans
            (ZFSet.rank_lt_of_mem (hEq ▸ hzx)))
    exact hAll (ρ iτ) hτT
  · intro hName
    have hTcM : tc {ρ iτ} ∈ M := tc_mem (TransitiveModel.singleton_mem hτM)
    let T := ZFSet.sep (fun x => IsName (ρ iP) x) (tc {ρ iτ})
    have hTM : T ∈ M := TransitiveModel.sep_mem_of_definable (definable1_isName hPM) hTcM
    refine ⟨T, hTM, ZFSet.mem_sep.mpr ⟨subset_tc _ (ZFSet.mem_singleton.mpr rfl), hName⟩, ?_⟩
    rw [realize_ball_of_transitive hT hTM]
    intro x hxT
    have hxM := hT hTM hxT
    obtain ⟨hxTc, hxName⟩ := ZFSet.mem_sep.mp hxT
    rw [realize_ball_of_transitive hT hxM]
    intro z hzx
    have hzM := hT hxM hzx
    obtain ⟨σ, p, rfl, hpP, hσName⟩ := (isName_iff.mp hxName) z hzx
    have hσTc : σ ∈ tc {ρ iτ} :=
      (isTransitive_tc {ρ iτ}).mem_trans (ZFSet.mem_singleton.mpr rfl)
        ((isTransitive_tc {ρ iτ}).mem_trans (ZFSet.mem_pair.mpr (Or.inl rfl))
          ((isTransitive_tc {ρ iτ}).mem_trans hzx hxTc))
    have hσT : σ ∈ T := ZFSet.mem_sep.mpr ⟨hσTc, hσName⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hTM)]
    refine ⟨σ, hσT, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨p, hpP, ?_⟩
    rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hzM)]
    rfl

/-- One symmetric half of `ForcesEqStep` as a universe-independent `ZFFormula`. -/
def ZFFormula.forcesEqHalfF (iP iLe iF iA iB iDa iDb ip : ℕ) (swap : Bool) : ZFFormula :=
  ball iDa (ball (iP + 1)
    ((pairMemF 1 0 (iA + 2)).imp
      (ball (iP + 2)
        ((pairMemF 0 (ip + 3) (iLe + 3)).imp
          ((pairMemF 0 1 (iLe + 3)).imp
            (bex (iP + 3)
              (ZFFormula.and (pairMemF 0 1 (iLe + 4))
                (bex (iDb + 4) (bex (iP + 5)
                  (ZFFormula.and (pairMemF 1 0 (iB + 6))
                    (ZFFormula.and (pairMemF 2 0 (iLe + 6))
                      (ex (ZFFormula.and (if swap then isPair 2 6 0 else isPair 6 2 0)
                        (ex (ZFFormula.and (pairMemF 1 0 (iF + 8))
                          (ZFFormula.mem 4 0))))))))))))))))

private theorem realize_forcesEqHalfF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe iF iA iB iDa iDb ip : ℕ} {swap : Bool}
    {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le) (hFM : ρ iF ∈ M)
    (hAM : ρ iA ∈ M) (hBM : ρ iB ∈ M)
    (hDa : ρ iDa = dom (ρ iA)) (hDb : ρ iDb = dom (ρ iB))
    (hFnF : IsFunction (ρ iF)) (hDomF : ∀ π ∈ dom (ρ iA), ∀ η ∈ dom (ρ iB),
      (if swap then ZFSet.pair η π else ZFSet.pair π η) ∈ dom (ρ iF)) :
    Realize M (ZFFormula.forcesEqHalfF iP iLe iF iA iB iDa iDb ip swap) ρ ↔
      ∀ π ∈ dom (ρ iA), ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ iA →
        ∀ q ∈ poset.P, poset.Le q (ρ ip) → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ dom (ρ iB), ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ iB ∧ poset.Le r t ∧
            r ∈ apply (ρ iF) (if swap then ZFSet.pair η π else ZFSet.pair π η) := by
  have hT := TransitiveModel.trans (M := M)
  have hDaM : ρ iDa ∈ M := hDa ▸ dom_mem hAM
  have hDbM : ρ iDb ∈ M := hDb ▸ dom_mem hBM
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ iLe ∈ M := hLe ▸ poset.le_mem
  unfold ZFFormula.forcesEqHalfF
  rw [realize_ball_of_transitive hT hDaM]
  refine forall_congr' fun π => by
    rw [hDa]; refine imp_congr_right fun hπ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine forall_congr' fun s => by
      simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM)]
      refine imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      refine forall_congr' fun q => by
        simp only [envCons_succ, hP]; refine imp_congr_right fun _ => ?_
        rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM),
          realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
        simp only [envCons_zero, envCons_succ, hLe]
        refine imp_congr_right fun _ => imp_congr_right fun _ => ?_
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
        refine exists_congr fun r => by
          simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
          rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
          simp only [envCons_zero, envCons_succ, hLe]
          refine and_congr_right fun _ => ?_
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hDbM)]
          refine exists_congr fun η => by
            simp only [envCons_succ, hDb]; refine and_congr_right fun hη => ?_
            rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
            refine exists_congr fun t => by
              simp only [envCons_succ, hP]; refine and_congr_right fun _ => ?_
              rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hBM),
                realize_and, realize_pairMemF (by simpa only [envCons_succ] using hLeM), realize_ex]
              simp only [envCons_zero, envCons_succ, hLe]
              refine and_congr_right fun _ => and_congr_right fun _ => ?_
              have hπM : π ∈ M := hT hDaM (hDa.symm ▸ hπ)
              have hηM : η ∈ M := hT hDbM (hDb.symm ▸ hη)
              have hcEqM : (if swap then ZFSet.pair η π else ZFSet.pair π η) ∈ M := by
                cases swap <;> exact TransitiveModel.pair_mem ‹_› ‹_›
              constructor
              · rintro ⟨c, hcM, hcP, w, hwM, hcw, hrw⟩
                have hcEq : c = (if swap then ZFSet.pair η π else ZFSet.pair π η) := by
                  cases swap
                  · exact (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mp hcP
                  · exact (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mp hcP
                rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)] at hcw
                simp only [envCons_zero, envCons_succ, hcEq] at hcw hrw
                rw [← apply_eq_of_mem hFnF hcw] at hrw
                exact hrw
              · intro hrApp
                let c := if swap then ZFSet.pair η π else ZFSet.pair π η
                refine ⟨c, hcEqM, ?_, apply (ρ iF) c, apply_mem hFM hcEqM, ?_, hrApp⟩
                · cases swap
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                  · exact (realize_isPair hT (by simpa [c] using hcEqM)).mpr rfl
                · rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)]
                  exact pair_apply_mem hFnF (hDomF π hπ η hη)

/-- First-order formula expressing `ForcesEqStep`. -/
def ZFFormula.forcesEqStepF (iP iLe iF iA iB iDa iDb ip : ℕ) : ZFFormula :=
  ZFFormula.and (ZFFormula.mem ip iP)
    (ZFFormula.and (forcesEqHalfF iP iLe iF iA iB iDa iDb ip false)
      (forcesEqHalfF iP iLe iF iB iA iDb iDa ip true))

/-- First-order formula expressing `IsForcesEqApprox`. -/
def ZFFormula.isForcesEqApproxF (iP iLe iF : ℕ) : ZFFormula :=
  ZFFormula.and (isFunctionF iF)
    (ex (ZFFormula.and (isDomF (iF + 1) 0)
      (ZFFormula.and (ball 0 (ex (ex (isPair 1 0 2))))
        (all (all ((pairMemF 1 0 2).imp
          (ex (ZFFormula.and (isDomF 2 0)
            (ex (ZFFormula.and (isDomF 2 0)
              (ex (ZFFormula.and (isPair 4 3 0)
                (ex (ZFFormula.and (pairMemF 1 0 (iF + 7))
                  (ZFFormula.and (ball 3 (ball 3 (pairMemF 1 0 8)))
                    (all ((ZFFormula.mem 0 1).iff
                      (forcesEqStepF (iP + 8) (iLe + 8) (iF + 8) 6 5 4 3 0))))))))))))))))))

theorem realize_isForcesEqApproxF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe iF : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le) (hFM : ρ iF ∈ M) :
    Realize M (ZFFormula.isForcesEqApproxF iP iLe iF) ρ ↔ IsForcesEqApprox poset (ρ iF) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isForcesEqApproxF IsForcesEqApprox
  rw [realize_and, realize_isFunctionF hFM, realize_ex]
  refine and_congr_right fun hFnF => ?_
  constructor
  · rintro ⟨dF, hdFM, hdF, hPairs, hAll⟩
    rw [realize_isDomF (by simpa only [envCons_succ] using hFM) hdFM, eq_comm] at hdF
    simp only [envCons_zero, envCons_succ] at hdF
    subst hdF
    refine ⟨fun z hz => ?_, fun a b hab => ?_⟩
    · rw [realize_ball_of_transitive hT hdFM] at hPairs
      obtain ⟨a, _, b, _, hEq⟩ := hPairs z hz
      exact ⟨a, b, (realize_isPair hT (by simpa using hT hdFM hz)).mp hEq⟩
    · have haM : a ∈ M := hT (hT (hT hdFM hab) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbM : b ∈ M := hT (hT (hT hdFM hab) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_all] at hAll
      have h1 := hAll a haM
      rw [realize_all] at h1
      have h2 := h1 b hbM
      rw [realize_imp, realize_pairMemF (by simpa using hdFM)] at h2
      obtain ⟨da, hdaM, hda, db, hdbM, hdb, c, hcM, hc, w, hwM, hcw, hCl, hStep⟩ := h2 hab
      rw [realize_isDomF (by simpa using haM) hdaM, eq_comm] at hda
      rw [realize_isDomF (by simpa using hbM) hdbM, eq_comm] at hdb
      simp only [envCons_zero, envCons_succ] at hda hdb
      rw [realize_isPair hT (by simpa only [envCons_zero] using hcM)] at hc
      rw [realize_pairMemF (by simpa only [envCons_succ] using hFM)] at hcw
      have hwEq : w = apply (ρ iF) (ZFSet.pair a b) := by
        simp only [envCons_zero, envCons_succ] at hc hcw
        subst hc; exact (apply_eq_of_mem hFnF hcw).symm
      have hClosed : ∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom (ρ iF) := by
        rw [realize_ball_of_transitive hT (by simpa using hdaM)] at hCl
        intro π hπ η hη
        have hCl1 := hCl π (hda.symm ▸ hπ)
        rw [realize_ball_of_transitive hT (by simpa using hdbM)] at hCl1
        exact (realize_pairMemF (by simpa using hdFM)).mp (hCl1 η (hdb.symm ▸ hη))
      refine ⟨hClosed, fun p => ?_⟩
      by_cases hpM : p ∈ M
      · rw [realize_all] at hStep
        have hpS := hStep p hpM
        rw [realize_iff] at hpS
        have hpS' : p ∈ w ↔ Realize M
            (ZFFormula.forcesEqStepF (iP + 8) (iLe + 8) (iF + 8) 6 5 4 3 0)
            (envCons p (envCons w (envCons c (envCons db (envCons da
              (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))) := hpS
        rw [← hwEq, hpS']
        unfold ZFFormula.forcesEqStepF ForcesEqStep
        set ρ' := envCons p (envCons w (envCons c (envCons db (envCons da
          (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))
        rw [realize_and, realize_and,
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 6) (iB := 5) (iDa := 4) (iDb := 3) (ip := 0) (swap := false) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using haM) (by simpa [ρ'] using hbM) (by simpa [ρ'] using hda.symm)
            (by simpa [ρ'] using hdb.symm) hFnF (fun π hπ η hη => hClosed π hπ η hη),
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 5) (iB := 6) (iDa := 3) (iDb := 4) (ip := 0) (swap := true) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using hbM) (by simpa [ρ'] using haM) (by simpa [ρ'] using hdb.symm)
            (by simpa [ρ'] using hda.symm) hFnF (fun η hη π hπ => hClosed π hπ η hη)]
        simp [ρ', hP]
      · exact ⟨fun h => (hpM (hT hwM (hwEq ▸ h))).elim,
          fun h => (hpM (hT poset.P_mem h.1)).elim⟩
  · rintro ⟨hPairs, hDom⟩
    have hdFM : dom (ρ iF) ∈ M := dom_mem hFM
    refine ⟨dom (ρ iF), hdFM, (realize_isDomF (by simpa using hFM) hdFM).mpr rfl, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT hdFM]
      intro z hz
      obtain ⟨a, b, rfl⟩ := hPairs z hz
      have haM : a ∈ M := hT (hT (hT hdFM hz) (ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
      have hbM : b ∈ M := hT (hT (hT hdFM hz) (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨a, haM, b, hbM, (realize_isPair hT (by simpa using hT hdFM hz)).mpr rfl⟩
    · rw [realize_all]; intro a haM
      rw [realize_all]; intro b hbM
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hdFM)]
      intro hab
      obtain ⟨hCl, hStep⟩ := hDom a b hab
      have hdaM : dom a ∈ M := dom_mem haM
      have hdbM : dom b ∈ M := dom_mem hbM
      have hcM : ZFSet.pair a b ∈ M := TransitiveModel.pair_mem haM hbM
      have hwM : apply (ρ iF) (ZFSet.pair a b) ∈ M := apply_mem hFM hcM
      refine ⟨dom a, hdaM, (realize_isDomF (by simpa using haM) hdaM).mpr rfl,
        dom b, hdbM, (realize_isDomF (by simpa using hbM) hdbM).mpr rfl,
        ZFSet.pair a b, hcM, (realize_isPair hT (by simpa only [envCons_zero] using hcM)).mpr rfl,
        apply (ρ iF) (ZFSet.pair a b), hwM,
        (realize_pairMemF (by simpa using hFM)).mpr (pair_apply_mem hFnF hab), ?_, ?_⟩
      · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdaM)]
        intro π hπ
        rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdbM)]
        intro η hη
        exact (realize_pairMemF (by simpa using hdFM)).mpr (hCl π hπ η hη)
      · rw [realize_all]; intro p _
        rw [realize_iff]
        unfold ZFFormula.forcesEqStepF
        set ρ' := envCons p (envCons (apply (ρ iF) (ZFSet.pair a b)) (envCons (ZFSet.pair a b)
          (envCons (dom b) (envCons (dom a) (envCons b (envCons a (envCons (dom (ρ iF)) ρ)))))))
        rw [realize_and, realize_and,
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 6) (iB := 5) (iDa := 4) (iDb := 3) (ip := 0) (swap := false) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using haM) (by simpa [ρ'] using hbM) (by simp [ρ']) (by simp [ρ']) hFnF
            (fun π hπ η hη => hCl π hπ η hη),
          realize_forcesEqHalfF poset (iP := iP + 8) (iLe := iLe + 8) (iF := iF + 8)
            (iA := 5) (iB := 6) (iDa := 3) (iDb := 4) (ip := 0) (swap := true) (ρ := ρ')
            (by simpa [ρ'] using hP) (by simpa [ρ'] using hLe) (by simpa [ρ'] using hFM)
            (by simpa [ρ'] using hbM) (by simpa [ρ'] using haM) (by simp [ρ']) (by simp [ρ']) hFnF
            (fun η hη π hπ => hCl π hπ η hη)]
        simpa [ρ', hP, ForcesEqStep] using hStep p

/-- First-order formula expressing `ForcesEq`. -/
def ZFFormula.forcesEqF (iP iLe ip iσ iτ : ℕ) : ZFFormula :=
  ex (ZFFormula.and (isForcesEqApproxF (iP + 1) (iLe + 1) 0)
    (ex (ZFFormula.and (isPair (iσ + 2) (iτ + 2) 0)
      (ex (ZFFormula.and (pairMemF 1 0 2) (ZFFormula.mem (ip + 3) 0))))))

theorem realize_forcesEqF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe ip iσ iτ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le)
    (hσM : ρ iσ ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.forcesEqF iP iLe ip iσ iτ) ρ ↔
      ForcesEq poset (ρ ip) (ρ iσ) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.forcesEqF
  rw [realize_ex]
  constructor
  · rintro ⟨F, hFM, hAp, c, hcM, hc, w, _, hcw, hpw⟩
    have hAp' := (realize_isForcesEqApproxF poset (by simpa only [envCons_succ] using hP)
      (by simpa only [envCons_succ] using hLe) hFM).mp hAp
    have hcEq : c = ZFSet.pair (ρ iσ) (ρ iτ) := (realize_isPair hT (by simpa using hcM)).mp hc
    rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hFM)] at hcw
    simp only [Realize, envCons_zero, envCons_succ, hcEq] at hcw hpw
    have hdom : ZFSet.pair (ρ iσ) (ρ iτ) ∈ dom F := mem_dom.mpr ⟨w, hcw⟩
    rw [← apply_eq_of_mem hAp'.1 hcw] at hpw
    exact (hAp'.mem_apply_iff hdom).mp hpw
  · intro hfeq
    obtain ⟨F, hFM, hF, hdom⟩ := exists_forcesEqApprox_mem poset hσM hτM
    have hcM := TransitiveModel.pair_mem hσM hτM
    refine ⟨F, hFM,
      (realize_isForcesEqApproxF poset (by simpa using hP) (by simpa using hLe) hFM).mpr hF,
      ZFSet.pair (ρ iσ) (ρ iτ), hcM, (realize_isPair hT (by simpa using hcM)).mpr rfl,
      apply F (ZFSet.pair (ρ iσ) (ρ iτ)), apply_mem hFM hcM,
      (realize_pairMemF (by simpa using hFM)).mpr (pair_apply_mem hF.1 hdom),
      (hF.mem_apply_iff hdom).mpr hfeq⟩

/-- First-order formula expressing `ForcesMem`. -/
def ZFFormula.forcesMemF (iP iLe ip iσ iτ : ℕ) : ZFFormula :=
  ZFFormula.and (ZFFormula.mem ip iP)
    (ex (ZFFormula.and (isDomF (iτ + 1) 0)
      (ball (iP + 1) ((pairMemF 0 (ip + 2) (iLe + 2)).imp
        (bex (iP + 2) (ZFFormula.and (pairMemF 0 1 (iLe + 3))
          (bex 2 (bex (iP + 4) (ZFFormula.and (pairMemF 1 0 (iτ + 5))
            (ZFFormula.and (pairMemF 2 0 (iLe + 5))
              (forcesEqF (iP + 5) (iLe + 5) 2 (iσ + 5) 1)))))))))))

theorem realize_forcesMemF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {iP iLe ip iσ iτ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hP : ρ iP = poset.P) (hLe : ρ iLe = poset.le)
    (hσM : ρ iσ ∈ M) (hτM : ρ iτ ∈ M) :
    Realize M (ZFFormula.forcesMemF iP iLe ip iσ iτ) ρ ↔
      ForcesMem poset (ρ ip) (ρ iσ) (ρ iτ) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hP ▸ poset.P_mem
  have hLeM : ρ iLe ∈ M := hLe ▸ poset.le_mem
  unfold ZFFormula.forcesMemF ForcesMem
  rw [realize_and, realize_ex]
  simp only [Realize, hP]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨dτ, hdτM, hdτ, hall⟩
    rw [realize_isDomF (by simpa only [envCons_succ] using hτM) hdτM, eq_comm] at hdτ
    simp only [envCons_zero, envCons_succ] at hdτ
    subst hdτ
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hall
    intro q hq hqp
    have h1 := hall q (by simpa only [envCons_succ, hP] using hq)
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at h1
    have h2 := h1 (by simpa only [envCons_succ, hLe, envCons_zero, ForcingPoset.Le] using hqp)
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h2
    obtain ⟨r, hr, hrq, h3⟩ := h2
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at hrq
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdτM)] at h3
    obtain ⟨η, hη, h4⟩ := h3
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)] at h4
    obtain ⟨t, ht, hηt, hrt, hEq⟩ := h4
    rw [realize_pairMemF (by simpa only [envCons_succ] using hτM)] at hηt
    rw [realize_pairMemF (by simpa only [envCons_succ] using hLeM)] at hrt
    rw [realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa only [envCons_succ] using hσM) (hT hdτM hη)] at hEq
    exact ⟨r, by simpa [hP] using hr, by simpa [ForcingPoset.Le, hLe] using hrq, η, t, hηt,
      by simpa [hP] using ht, by simpa [ForcingPoset.Le, hLe] using hrt, hEq⟩
  · intro hall
    have hdτM : dom (ρ iτ) ∈ M := dom_mem hτM
    refine ⟨dom (ρ iτ), hdτM, (realize_isDomF (by simpa using hτM) hdτM).mpr rfl, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro q hq
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hLeM)]
    intro hqp
    obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hEq⟩ :=
      hall q (by simpa [hP] using hq) (by simpa [ForcingPoset.Le, hLe] using hqp)
    have hη : η ∈ dom (ρ iτ) := mem_dom.mpr ⟨t, hηt⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨r, by simpa only [envCons_succ, hP] using hr,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrq), ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hdτM)]
    refine ⟨η, hη, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    refine ⟨t, by simpa [hP] using ht, (realize_pairMemF (by simpa using hτM)).mpr hηt,
      (realize_pairMemF (by simpa using hLeM)).mpr (by simpa [ForcingPoset.Le, hLe] using hrt), ?_⟩
    exact (realize_forcesEqF poset (by simpa using hP) (by simpa using hLe)
      (by simpa only [envCons_succ] using hσM) (hT hdτM hη)).mpr hEq

/-- Universe-independent first-order forcing formula `forcesF φ`:
with `ρ 0 = P`, `ρ 1 = le`, `ρ 2 = p`, `ρ (n + 3) = σ_n`, expresses `Forces poset φ p σ`. -/
def ZFFormula.forcesF : ZFFormula → ZFFormula
  | .mem i j => forcesMemF 0 1 2 (i + 3) (j + 3)
  | .eq i j => forcesEqF 0 1 2 (i + 3) (j + 3)
  | .not φ => ZFFormula.and (ZFFormula.mem 2 0)
      (ball 0 ((pairMemF 0 3 2).imp
        ((forcesF φ).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4)).not))
  | .and φ ψ => ZFFormula.and (forcesF φ) (forcesF ψ)
  | .ex φ => ZFFormula.and (ZFFormula.mem 2 0)
      (ball 0 ((pairMemF 0 3 2).imp
        (bex 1 (ZFFormula.and (pairMemF 0 1 3)
          (ex (ZFFormula.and (isNameF 3 0)
            ((forcesF φ).reindex
              (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6))))))))

theorem realize_forcesF {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (φ : ZFFormula) {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Realize M (ZFFormula.forcesF φ) (envCons poset.P (envCons poset.le (envCons p ρ))) ↔
      Forces poset φ p ρ := by
  have hT := TransitiveModel.trans (M := M)
  induction φ generalizing p ρ with
  | mem i j =>
    exact realize_forcesMemF poset rfl rfl (hρ i) (hρ j)
  | eq i j =>
    exact realize_forcesEqF poset rfl rfl (hρ i) (hρ j)
  | not φ ih =>
    unfold ZFFormula.forcesF Forces ForcesOver
    rw [realize_and, realize_ball_of_transitive hT poset.P_mem]
    refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem), realize_not, realize_reindex]
    refine imp_congr_right fun _ => not_congr ?_
    have hEnv : envCons q (envCons poset.P (envCons poset.le (envCons p ρ))) ∘
        (fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4) =
        envCons poset.P (envCons poset.le (envCons q ρ)) := by
      funext n; rcases n with _ | _ | _ | n <;> rfl
    rw [hEnv]
    exact ih hρ
  | and φ ψ ih₁ ih₂ =>
    unfold ZFFormula.forcesF Forces ForcesOver
    rw [realize_and]
    exact and_congr (ih₁ hρ) (ih₂ hρ)
  | ex φ ih =>
    unfold ZFFormula.forcesF Forces ForcesOver
    rw [realize_and, realize_ball_of_transitive hT poset.P_mem]
    refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using poset.le_mem)]
    refine imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using poset.P_mem)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using poset.le_mem), realize_ex]
    refine and_congr_right fun _ => exists_congr fun τ => and_congr_right fun hτM => ?_
    rw [realize_and, realize_isNameF (by simpa using poset.P_mem) hτM, realize_reindex]
    refine and_congr_right fun _ => ?_
    have hEnv :
        envCons τ (envCons r (envCons q (envCons poset.P (envCons poset.le (envCons p ρ))))) ∘
        (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6) =
        envCons poset.P (envCons poset.le (envCons r (envCons τ ρ))) := by
      funext n; rcases n with _ | _ | _ | _ | n <;> rfl
    rw [hEnv]
    exact ih (fun i => by cases i <;> [exact hτM; exact hρ _])

end TopologyByExample.Forcing
