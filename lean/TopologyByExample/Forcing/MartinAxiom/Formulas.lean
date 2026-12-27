/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Formulas about posets

Formulas for finite sets, splitting sets, forcing posets, dense sets, filters, antichains and
centred sets, with their meaning in a transitive model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

open ZFFormula

section FormulaBlocks

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `IsFiniteIn M v_x` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isFiniteF (w x : ℕ) : ZFFormula :=
  bex w (.ex (.and (isInjectionF 1 (x + 2) 0)
    (ball (x + 2) (bex 2 (pairMemF 0 1 2)))))

theorem realize_isFiniteF {w x : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hx : ρ x ∈ M) :
    Realize M (isFiniteF w x) ρ ↔ IsFiniteIn M (ρ x) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isFiniteF, realize_bex_of_transitive hT hwM, hw, IsFiniteIn]
  constructor
  · rintro ⟨n, hnW, hf⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    rw [realize_ex] at hf
    obtain ⟨f, hfM, hfBody⟩ := hf
    rw [realize_and, realize_isInjectionF hT (by simpa using hT TransitiveModel.omega_mem hnW)
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)] at hfBody
    refine ⟨k, f, hfM, hfBody.1, hfBody.1.1, fun y hy => ?_⟩
    have h1 := hfBody.2 y hy
    rw [realize_bex_of_transitive hT (by simpa using hT TransitiveModel.omega_mem hnW)] at h1
    obtain ⟨i, hi, hp⟩ := h1
    rw [realize_pairMemF (by simpa using hfM)] at hp
    exact ⟨i, hi, hp⟩
  · rintro ⟨k, f, hfM, hfInj, _, hfSurj⟩
    refine ⟨zfNat k, zfNat_mem_omega k, ?_⟩
    rw [realize_ex]
    refine ⟨f, hfM, ?_⟩
    rw [realize_and, realize_isInjectionF hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)]
    refine ⟨hfInj, fun y hy => ?_⟩
    rw [realize_bex_of_transitive hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))]
    obtain ⟨i, hi, hp⟩ := hfSurj y hy
    exact ⟨i, hi, (realize_pairMemF (by simpa using hfM)).mpr hp⟩

/-- `v_S` splits `v_A` (`IsInfiniteSubOmega (v_A ∩ v_S) ∧ IsInfiniteSubOmega (v_A \ v_S)`,
assuming `ρ w = ω` and `ρ A ⊆ ω`). -/
def ZFFormula.splitsF (w S A : ℕ) : ZFFormula :=
  .and
    (ball w (bex (A + 1) (.and (.mem 0 (S + 2)) (.mem 1 0))))
    (ball w (bex (A + 1) (.and (.not (.mem 0 (S + 2))) (.mem 1 0))))

theorem realize_splitsF {w S A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hAM : ρ A ∈ M) (hASub : ρ A ⊆ ZFSet.omega) :
    Realize M (splitsF w S A) ρ ↔
      IsInfiniteSubOmega (ρ A ∩ ρ S) ∧ IsInfiniteSubOmega (ρ A \ ρ S) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [splitsF, realize_and, realize_ball_of_transitive hT hwM, realize_ball_of_transitive hT hwM,
    hw, IsInfiniteSubOmega, IsInfiniteSubOmega]
  have hSub1 : ρ A ∩ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_inter.mp hx).1
  have hSub2 : ρ A \ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_sdiff.mp hx).1
  refine and_congr ?_ ?_
  · constructor
    · intro h
      refine ⟨hSub1, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_inter.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnInt, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnS⟩ := ZFSet.mem_inter.mp hnInt
      exact ⟨n, hnA, by rw [realize_and, realize_mem, realize_mem]; exact ⟨hnS, hNn⟩⟩
  · constructor
    · intro h
      refine ⟨hSub2, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_not, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnDiff, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnNS⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact ⟨n, hnA, by
        rw [realize_and, realize_not, realize_mem, realize_mem]; exact ⟨hnNS, hNn⟩⟩

/-- `HasSFIPIn M v_ℱ` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`). -/
def ZFFormula.hasSFIPF (w pw ℱ : ℕ) : ZFFormula :=
  .and (subset ℱ pw)
    (.and (.not (isEmpty ℱ))
      (all ((ZFFormula.and (subset 0 (ℱ + 1)) (.and (.not (isEmpty 0)) (isFiniteF (w + 1) 0))).imp
        (ball (w + 1) (bex (w + 2) (.and (.mem 1 0) (ball 2 (.mem 1 0))))))))

theorem realize_hasSFIPF {w pw ℱ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hℱM : ρ ℱ ∈ M) :
    Realize M (hasSFIPF w pw ℱ) ρ ↔ HasSFIPIn M (ρ ℱ) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [hasSFIPF, realize_and, realize_and, realize_subset hT hℱM, realize_not,
    realize_isEmpty hT hℱM, realize_all, HasSFIPIn, hpw]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_and, realize_subset hT hFM, realize_not,
    realize_isEmpty hT hFM, realize_isFiniteF (by simpa using hw) hFM,
    realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw]
  refine ⟨fun h hSub hNe hFin N hNW => ?_, fun h ⟨hSub, hNe, hFin⟩ N hNW => ?_⟩
  · have h1 := h ⟨hSub, hNe, hFin⟩ N hNW
    rw [realize_bex_of_transitive hT (by simpa using hwM)] at h1
    simp only [envCons_succ, hw] at h1
    obtain ⟨n, hnW, hn⟩ := h1
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)] at hn
    exact ⟨n, hnW, hn.1, fun X hXF => by simpa using hn.2 X hXF⟩
  · rw [realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    obtain ⟨n, hnW, hNn, hnAll⟩ := h hSub hNe hFin N hNW
    refine ⟨n, hnW, ?_⟩
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)]
    exact ⟨hNn, fun X hXF => by simpa using hnAll X hXF⟩

/-- `(v_P, v_le, v_one)` forms a `ForcingPoset M`. -/
def ZFFormula.isForcingPosetF (P le one : ℕ) : ZFFormula :=
  .and (.mem one P)
    (.and (ball le (bex (P + 1) (bex (P + 2) (isPair 1 0 2))))
      (.and (ball P (pairMemF 0 0 (le + 1)))
        (.and (ball P (ball (P + 1) (ball (P + 2)
          ((ZFFormula.and (pairMemF 2 1 (le + 3)) (pairMemF 1 0 (le + 3))).imp
            (pairMemF 2 0 (le + 3))))))
          (ball P (pairMemF 0 (one + 1) (le + 1))))))

theorem realize_isForcingPosetF {P le one : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isForcingPosetF P le one) ρ ↔
      (ρ one ∈ ρ P ∧ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) ∧
       (∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le) ∧
       (∀ p q r, ZFSet.pair p q ∈ ρ le → ZFSet.pair q r ∈ ρ le → ZFSet.pair p r ∈ ρ le) ∧
       (∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isForcingPosetF, realize_and, realize_and, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT hleM, realize_ball_of_transitive hT hPM,
    realize_ball_of_transitive hT hPM, realize_ball_of_transitive hT hPM]
  have hSubIff : (∀ z ∈ ρ le, Realize M (bex (P + 1) (bex (P + 2) (isPair 1 0 2)))
      (envCons z ρ)) ↔ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM), ZFSet.mem_prod]
    refine exists_congr fun p => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine exists_congr fun q => and_congr_right fun _ => ?_
    rw [realize_isPair hT (by simpa using hT hleM hz)]
    simp only [envCons_zero, envCons_succ]
  have hReflIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 0 (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  have hOneIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 (one + 1) (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  rw [hSubIff, hReflIff, hOneIff]
  refine and_congr_right fun _ => and_congr_right fun hSub => and_congr_right fun _ =>
    and_congr ?_ Iff.rfl
  constructor
  · intro hTr p q r hpq hqr
    have hp := (ZFSet.pair_mem_prod.mp (hSub hpq)).1
    have hq := (ZFSet.pair_mem_prod.mp (hSub hpq)).2
    have hr := (ZFSet.pair_mem_prod.mp (hSub hqr)).2
    have h1 := hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h1
    have h2 := h1 q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h2
    have h3 := h2 r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)] at h3
    exact h3 ⟨hpq, hqr⟩
  · intro hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)]
    rintro ⟨hpq, hqr⟩
    exact hTr p q r hpq hqr

/-- `poset.IsDense v_D`. -/
def ZFFormula.isDenseF (P le D : ℕ) : ZFFormula :=
  ball P (bex (D + 1) (pairMemF 0 1 (le + 2)))

theorem realize_isDenseF {P le D : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hDM : ρ D ∈ M) :
    Realize M (isDenseF P le D) ρ ↔
      ∀ p ∈ ρ P, ∃ q ∈ ρ D, ZFSet.pair q p ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [isDenseF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hDM)]
  refine exists_congr fun q => and_congr_right fun _ => ?_
  rw [realize_pairMemF (by simpa using hleM)]; simp

/-- `v_H` is a filter on `(v_P, v_le, v_one)`. -/
def ZFFormula.isFilterF (P le one H : ℕ) : ZFFormula :=
  .and (subset H P)
    (.and (.mem one H)
      (.and (ball H (ball (P + 1) ((pairMemF 1 0 (le + 2)).imp (.mem 0 (H + 2)))))
        (ball H (ball (H + 1) (bex (H + 2)
          (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isFilterF {P le one H : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hHM : ρ H ∈ M) :
    Realize M (isFilterF P le one H) ρ ↔
      (ρ H ⊆ ρ P ∧ ρ one ∈ ρ H ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ P, ZFSet.pair p q ∈ ρ le → q ∈ ρ H) ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ H, ∃ r ∈ ρ H, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isFilterF, realize_and, realize_and, realize_and, realize_subset hT hHM, realize_mem,
    realize_ball_of_transitive hT hHM, realize_ball_of_transitive hT hHM]
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using hleM), realize_mem]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hHM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM)]; simp

/-- `v_A` is an antichain of `(v_P, v_le)`. -/
def ZFFormula.isAntichainF (P le A : ℕ) : ZFFormula :=
  .and (subset A P)
    (ball A (ball (A + 1) ((ZFFormula.not (.eq 1 0)).imp
      (.not (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isAntichainF {P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (isAntichainF P le A) ρ ↔
      (ρ A ⊆ ρ P ∧ ∀ p ∈ ρ A, ∀ q ∈ ρ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isAntichainF, realize_and, realize_subset hT hAM, realize_ball_of_transitive hT hAM]
  refine and_congr_right fun _ => forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hAM)]
  refine forall_congr' fun q => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_not, realize_eq, realize_not,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun _ => not_congr (exists_congr fun r => and_congr_right fun _ => ?_)
  rw [realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM)]; simp

/-- `(v_P, v_le)` has the countable chain condition (`HasCCC M`). -/
def ZFFormula.isCCCF (w P le : ℕ) : ZFFormula :=
  all ((isAntichainF (P + 1) (le + 1) 0).imp (hasInjectionF 0 (w + 1)))

theorem realize_isCCCF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isCCCF w P le) ρ ↔
      ∀ A ∈ M, (A ⊆ ρ P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) → IsCountableIn M A := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isCCCF, realize_all]
  refine forall_congr' fun A => imp_congr_right fun hAM => ?_
  rw [realize_imp, realize_isAntichainF (by simpa using hPM) (by simpa using hleM) hAM,
    realize_hasInjectionF hT hAM (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]

/-- `v_C` is centred in `(v_P, v_le)` (assuming `ρ w = ω`). -/
def ZFFormula.isCentredF (w P le C : ℕ) : ZFFormula :=
  .and (subset C P)
    (all ((ZFFormula.and (subset 0 (C + 1)) (isFiniteF (w + 1) 0)).imp
      (bex (P + 1) (ball 1 (pairMemF 1 0 (le + 3))))))

theorem realize_isCentredF {w P le C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hCM : ρ C ∈ M) :
    Realize M (isCentredF w P le C) ρ ↔
      (ρ C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ ρ C → IsFiniteIn M F →
        ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCentredF, realize_and, realize_subset hT hCM, realize_all]
  refine and_congr_right fun _ => forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_subset hT hFM,
    realize_isFiniteF (by simpa using hw) hFM,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine ⟨fun h hSub hFin => ?_, fun h ⟨hSub, hFin⟩ => ?_⟩
  · obtain ⟨q, hqP, hq⟩ := h ⟨hSub, hFin⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)] at hq
    refine ⟨q, hqP, fun p hpF => ?_⟩
    have h1 := hq p hpF
    rw [realize_pairMemF (by simpa using hleM)] at h1; exact h1
  · obtain ⟨q, hqP, hq⟩ := h hSub hFin
    refine ⟨q, hqP, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)]
    intro p hpF
    rw [realize_pairMemF (by simpa using hleM)]; exact hq p hpF

/-- `(v_P, v_le)` is `σ`-centred inside `M` (assuming `ρ w = ω`). -/
def ZFFormula.isSigmaCentredF (w P le : ℕ) : ZFFormula :=
  .ex (.and (hasInjectionF 0 (w + 1))
    (.and (ball 0 (isCentredF (w + 2) (P + 2) (le + 2) 0))
      (ball (P + 1) (bex 1 (.mem 1 0)))))

theorem realize_isSigmaCentredF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isSigmaCentredF w P le) ρ ↔
      ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧
        (∀ C ∈ 𝒞, C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
          ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) ∧
        ∀ p ∈ ρ P, ∃ C ∈ 𝒞, p ∈ C := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isSigmaCentredF, realize_ex]
  refine exists_congr fun 𝒞 => and_congr_right fun h𝒞M => ?_
  rw [realize_and, realize_and, realize_hasInjectionF hT h𝒞M (by simpa using hwM),
    realize_ball_of_transitive hT h𝒞M, realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun C => imp_congr_right fun hC => ?_
    rw [realize_isCentredF (by simpa using hw) (by simpa using hPM) (by simpa using hleM)
      (hT h𝒞M hC)]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using h𝒞M)]; simp

end FormulaBlocks

end

end TopologyByExample.Forcing
