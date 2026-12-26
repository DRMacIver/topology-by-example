/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Formulas for reals, towers, clubs and trees

Formulas which express eventual domination, almost inclusion, towers, clubs in `ω₁`, ladders and
binary Souslin trees in a transitive model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `v_W = omegaFunsIn M` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isOmegaFunsF (w W : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (W + 1)).iff (isFunc (w + 1) (w + 1) 0))

theorem realize_isOmegaFunsF {w W : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hW : ρ W ∈ M) :
    Realize M (isOmegaFunsF w W) ρ ↔ ρ W = omegaFunsIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isOmegaFunsF, realize_all]
  constructor
  · intro hall; ext f; rw [mem_omegaFunsIn]; constructor
    · intro hf
      have hfM := hT hW hf
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM] at h
      exact ⟨hfM, hw ▸ h.mp hf⟩
    · rintro ⟨hfM, hfF⟩
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM] at h
      exact h.mpr (by simpa [hw] using hfF)
  · intro heq f hfM
    rw [realize_iff, realize_mem,
      realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM]
    simp only [envCons_zero, envCons_succ, hw, heq, mem_omegaFunsIn]
    exact ⟨And.right, fun h => ⟨hfM, h⟩⟩

/-- `EventuallyLe v_f v_g` (assuming `ρ w = ω` and `f, g : ω → ω`). -/
def ZFFormula.eventuallyLeF (w f g : ℕ) : ZFFormula :=
  bex w (ball (w + 1) ((subset 1 0).imp
    (ball (w + 2) ((pairMemF 1 0 (f + 3)).imp
      (ball (w + 3) ((pairMemF 2 0 (g + 4)).imp (subset 1 0)))))))

theorem realize_eventuallyLeF {w f g : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hfM : ρ f ∈ M) (hgM : ρ g ∈ M)
    (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ρ f))
    (hgF : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ρ g)) :
    Realize M (eventuallyLeF w f g) ρ ↔ EventuallyLe (ρ f) (ρ g) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [eventuallyLeF, realize_bex_of_transitive hT hwM, EventuallyLe, hw]
  refine exists_congr fun N => and_congr_right fun hNW => ?_
  rw [realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_succ, hw]
  refine forall_congr' fun n => imp_congr_right fun hnW => ?_
  rw [realize_imp, realize_subset hT (by simpa using hT TransitiveModel.omega_mem hNW),
    realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_succ, hw]
  refine imp_congr_right fun _ => ?_
  have hfn := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hnW)
  have hgn := pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hnW)
  have hfaW : apply (ρ f) n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfF.1 hfn)).2
  have hgbW : apply (ρ g) n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgF.1 hgn)).2
  constructor
  · intro h
    have h1 := h (apply (ρ f) n) hfaW
    rw [realize_imp, realize_pairMemF (by simpa using hfM),
      realize_ball_of_transitive hT (by simpa using hwM)] at h1
    simp only [envCons_succ, hw] at h1
    have h2 := h1 hfn (apply (ρ g) n) hgbW
    rw [realize_imp, realize_pairMemF (by simpa using hgM),
      realize_subset hT (by simpa using hT TransitiveModel.omega_mem hfaW)] at h2
    exact h2 hgn
  · intro hsub a ha
    rw [realize_imp, realize_pairMemF (by simpa using hfM),
      realize_ball_of_transitive hT (by simpa using hwM)]
    intro hna b hb
    rw [realize_imp, realize_pairMemF (by simpa using hgM),
      realize_subset hT (by simpa using hT TransitiveModel.omega_mem ha)]
    intro hnb
    have hae : a = apply (ρ f) n := (apply_eq_of_mem (isFunction_of_isFunc hfF) hna).symm
    have hbe : b = apply (ρ g) n := (apply_eq_of_mem (isFunction_of_isFunc hgF) hnb).symm
    exact hae ▸ hbe ▸ hsub

/-- `IsInfiniteSubOmega v_a` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isInfSubOmegaF (w a : ℕ) : ZFFormula :=
  .and (subset a w) (ball w (bex (a + 1) (.mem 1 0)))

theorem realize_isInfSubOmegaF {w a : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (ha : ρ a ∈ M) :
    Realize M (isInfSubOmegaF w a) ρ ↔ IsInfiniteSubOmega (ρ a) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isInfSubOmegaF, realize_and, realize_subset hT ha, realize_ball_of_transitive hT hwM,
    IsInfiniteSubOmega, hw]
  refine and_congr_right fun _ => forall_congr' fun N => imp_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using ha)]
  simp only [realize_mem, envCons_zero, envCons_succ]

/-- `AlmostSubset v_a v_b` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.almostSubsetF (w a b : ℕ) : ZFFormula :=
  bex w (ball (a + 1) ((ZFFormula.mem 1 0).imp (.mem 0 (b + 2))))

theorem realize_almostSubsetF {w a b : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (ha : ρ a ∈ M) :
    Realize M (almostSubsetF w a b) ρ ↔ AlmostSubset (ρ a) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [almostSubsetF, realize_bex_of_transitive hT hwM, AlmostSubset, hw]
  refine exists_congr fun N => and_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using ha)]
  simp only [realize_imp, realize_mem, envCons_zero, envCons_succ]

/-- `IsTowerIn M v_κ v_T` (assuming `ρ w = ω` and `ρ pw = powersetIn M ω`). -/
def ZFFormula.isTowerF (w pw κ T : ℕ) : ZFFormula :=
  .and (isOrdinal κ)
    (.and (isFunc κ pw T)
      (.and (ball κ (ball (pw + 1) ((pairMemF 1 0 (T + 2)).imp (isInfSubOmegaF (w + 2) 0))))
        (.and
          (ball κ (ball (κ + 1) ((ZFFormula.mem 1 0).imp
            (ball (pw + 2) ((pairMemF 2 0 (T + 3)).imp
              (ball (pw + 3) ((pairMemF 2 0 (T + 4)).imp
                (.and (almostSubsetF (w + 4) 0 1) (.not (almostSubsetF (w + 4) 1 0))))))))))
          (ball pw ((isInfSubOmegaF (w + 1) 0).imp
            (bex (κ + 1) (ball (pw + 2) ((pairMemF 1 0 (T + 3)).imp
              (.not (almostSubsetF (w + 3) 2 0))))))))))

theorem realize_isTowerF {w pw κ T : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hκM : ρ κ ∈ M) (hTM : ρ T ∈ M) :
    Realize M (isTowerF w pw κ T) ρ ↔ IsTowerIn M (ρ κ) (ρ T) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  rw [isTowerF, realize_and, realize_and, realize_and, realize_and,
    realize_isOrdinal hT hκM, realize_isFunc hT hκM hpwM hTM, IsTowerIn, hpw]
  refine and_congr_right fun _ => and_congr_right fun hTF => ?_
  have hAppMem : ∀ α ∈ ρ κ, apply (ρ T) α ∈ TransitiveModel.powersetIn M ZFSet.omega := fun α hα =>
    (ZFSet.pair_mem_prod.mp (hTF.1 (pair_apply_mem (isFunction_of_isFunc hTF)
      ((dom_eq_of_isFunc hTF).symm ▸ hα)))).2
  have hAppPair : ∀ α ∈ ρ κ, ZFSet.pair α (apply (ρ T) α) ∈ ρ T := fun α hα =>
    pair_apply_mem (isFunction_of_isFunc hTF) ((dom_eq_of_isFunc hTF).symm ▸ hα)
  refine and_congr ?_ (and_congr ?_ ?_)
  · rw [realize_ball_of_transitive hT hκM]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem α hα))] at h1
      exact h1 (hAppPair α hα)
    · intro hInf a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ ha))]
      intro hαa
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      exact hae ▸ hInf
  · rw [realize_ball_of_transitive hT hκM]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hκM)]
    refine forall_congr' fun β => imp_congr_right fun hβ => ?_
    rw [realize_imp, realize_mem, realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    refine imp_congr_right fun _ => ?_
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_ball_of_transitive hT (by simpa using hpwM)] at h1
      simp only [envCons_succ, hpw] at h1
      have h2 := h1 (hAppPair α hα) (apply (ρ T) β) (hAppMem β hβ)
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem β hβ)),
        realize_almostSubsetF (by simpa using hw)
          (by simpa using hT hpwM (hpw ▸ hAppMem α hα))] at h2
      exact h2 (hAppPair β hβ)
    · intro hDec a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_ball_of_transitive hT (by simpa using hpwM)]
      intro hαa b hb
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (hT hpwM hb),
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ ha))]
      intro hβb
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      have hbe : b = apply (ρ T) β := (apply_eq_of_mem (isFunction_of_isFunc hTF) hβb).symm
      exact hae ▸ hbe ▸ hDec
  · rw [realize_ball_of_transitive hT hpwM, hpw]
    refine forall_congr' fun S => imp_congr_right fun hS => ?_
    rw [realize_imp, realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hS)),
      realize_bex_of_transitive hT (by simpa using hκM)]
    refine imp_congr_right fun _ => exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hS))] at h1
      exact h1 (hAppPair α hα)
    · intro hNot a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hS))]
      intro hαa
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      exact hae ▸ hNot

/-- `IsClubIn M v_C` (assuming `ρ w1 = aleph1In M`). -/
def ZFFormula.isClubF (w1 C : ℕ) : ZFFormula :=
  .and (subset C w1)
    (.and (ball w1 (bex (C + 1) (.mem 1 0)))
      (ball w1 ((ZFFormula.not (isEmpty 0)).imp
        ((ball 0 (bex (C + 2) (.and (.mem 1 0) (.mem 0 2)))).imp (.mem 0 (C + 1))))))

theorem realize_isClubF {w1 C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw1 : ρ w1 = aleph1In M) (hCM : ρ C ∈ M) :
    Realize M (isClubF w1 C) ρ ↔ IsClubIn M (ρ C) := by
  have hT := TransitiveModel.trans (M := M)
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [isClubF, realize_and, realize_and, realize_subset hT hCM,
    realize_ball_of_transitive hT hw1M, realize_ball_of_transitive hT hw1M, IsClubIn, hw1]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun α => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hCM)]
    simp only [realize_mem, envCons_zero, envCons_succ]
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_imp, realize_not, realize_isEmpty hT (hT aleph1In_mem hα),
      realize_imp, realize_ball_of_transitive hT (hT aleph1In_mem hα), realize_mem]
    refine imp_congr_right fun _ => imp_congr ?_ Iff.rfl
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hCM)]
    simp only [realize_and, realize_mem, envCons_zero, envCons_succ]

/-- `IsLimitOrdinal v_α`. -/
def ZFFormula.isLimitOrdF (α : ℕ) : ZFFormula :=
  .and (isOrdinal α) (.and (.not (isEmpty α)) (ball α (bex (α + 1) (isSucc 1 0))))

theorem realize_isLimitOrdF {α : ℕ} {ρ : ℕ → ZFSet.{u}} (hα : ρ α ∈ M) :
    Realize M (isLimitOrdF α) ρ ↔ IsLimitOrdinal (ρ α) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isLimitOrdF, realize_and, realize_and, realize_isOrdinal hT hα,
    realize_not, realize_isEmpty hT hα, realize_ball_of_transitive hT hα, IsLimitOrdinal]
  refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun β =>
    imp_congr_right fun hβ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hα)]
  constructor
  · rintro ⟨γ, hγα, hγ⟩
    rw [realize_isSucc hT (by simpa using hT hα hβ) (hT hα hγα)] at hγ
    exact hγ ▸ hγα
  · intro hS
    exact ⟨insert β β, hS, (realize_isSucc hT (by simpa using hT hα hβ) (hT hα hS)).mpr rfl⟩

/-- `IsLadder v_α v_L` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isLadderF (w α L : ℕ) : ZFFormula :=
  .and (isLimitOrdF α)
    (.and (isFunc w α L)
      (.and (ball w (ball (w + 1) ((isSucc 1 0).imp
        (ball (α + 2) ((pairMemF 2 0 (L + 3)).imp
          (ball (α + 3) ((pairMemF 2 0 (L + 4)).imp (.mem 1 0))))))))
        (ball α (bex (w + 1) (bex (α + 2) (.and (pairMemF 1 0 (L + 3)) (.mem 2 0)))))))

theorem realize_isLadderF {w α L : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hαM : ρ α ∈ M) (hLM : ρ L ∈ M) :
    Realize M (isLadderF w α L) ρ ↔ IsLadder (ρ α) (ρ L) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isLadderF, realize_and, realize_and, realize_and,
    realize_isLimitOrdF hαM, realize_isFunc hT hwM hαM hLM, IsLadder, hw]
  refine and_congr_right fun _ => and_congr_right fun hLF => ?_
  have hAppMem : ∀ n ∈ ZFSet.omega, apply (ρ L) n ∈ ρ α := fun n hn =>
    (ZFSet.pair_mem_prod.mp (hLF.1 (pair_apply_mem (isFunction_of_isFunc hLF)
      ((dom_eq_of_isFunc hLF).symm ▸ hn)))).2
  have hAppPair : ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply (ρ L) n) ∈ ρ L := fun n hn =>
    pair_apply_mem (isFunction_of_isFunc hLF) ((dom_eq_of_isFunc hLF).symm ▸ hn)
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hwM, hw]
    refine forall_congr' fun n => imp_congr_right fun hn => ?_
    rw [realize_ball_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    constructor
    · intro h
      have h1 := h (insert n n) (ZFSet.omega_succ hn)
      rw [realize_imp,
        realize_isSucc hT (x := 1) (y := 0) (by simpa using hT TransitiveModel.omega_mem hn)
          (hT TransitiveModel.omega_mem (ZFSet.omega_succ hn))] at h1
      have h2 := h1 rfl
      rw [realize_ball_of_transitive hT (by simpa using hαM)] at h2
      have h3 := h2 (apply (ρ L) n) (hAppMem n hn)
      rw [realize_imp, realize_pairMemF (by simpa using hLM),
        realize_ball_of_transitive hT (by simpa using hαM)] at h3
      have h4 := h3 (hAppPair n hn) (apply (ρ L) (insert n n)) (hAppMem _ (ZFSet.omega_succ hn))
      rw [realize_imp, realize_pairMemF (by simpa using hLM), realize_mem] at h4
      exact h4 (hAppPair _ (ZFSet.omega_succ hn))
    · intro hInc m hm
      rw [realize_imp, realize_isSucc hT (by simpa using hT TransitiveModel.omega_mem hn)
        (hT TransitiveModel.omega_mem hm)]
      intro hmn
      rw [realize_ball_of_transitive hT (by simpa using hαM)]
      intro x _
      rw [realize_imp, realize_pairMemF (by simpa using hLM),
        realize_ball_of_transitive hT (by simpa using hαM)]
      intro hnx y _
      rw [realize_imp, realize_pairMemF (by simpa using hLM), realize_mem]
      intro hmy
      have hx : x = apply (ρ L) n := (apply_eq_of_mem (isFunction_of_isFunc hLF) hnx).symm
      have hy : y = apply (ρ L) (insert n n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hLF) (hmn ▸ hmy)).symm
      exact hx ▸ hy ▸ hInc
  · rw [realize_ball_of_transitive hT hαM]
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    refine exists_congr fun n => and_congr_right fun hn => ?_
    rw [realize_bex_of_transitive hT (by simpa using hαM)]
    constructor
    · rintro ⟨x, _, hx⟩
      rw [realize_and, realize_pairMemF (by simpa using hLM), realize_mem] at hx
      exact (apply_eq_of_mem (isFunction_of_isFunc hLF) hx.1).symm ▸ hx.2
    · intro hβ
      exact ⟨apply (ρ L) n, hAppMem n hn, by
        rw [realize_and, realize_pairMemF (by simpa using hLM), realize_mem]
        exact ⟨hAppPair n hn, hβ⟩⟩

/-- `v_t = zfNat 2`. -/
def ZFFormula.isTwoF (t : ℕ) : ZFFormula :=
  .ex (.and (isEmpty 0) (.ex (.and (isSucc 1 0) (isSucc 0 (t + 2)))))

theorem realize_isTwoF {t : ℕ} {ρ : ℕ → ZFSet.{u}} (ht : ρ t ∈ M) :
    Realize M (isTwoF t) ρ ↔ ρ t = zfNat.{u} 2 := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTwoF, realize_ex]
  constructor
  · rintro ⟨z, hzM, hz0, o, hoM, ho1, ht2⟩
    rw [realize_isEmpty hT hzM] at hz0
    rw [realize_isSucc hT (by simpa using hzM) hoM] at ho1
    rw [realize_isSucc hT hoM (by simpa using ht)] at ht2
    simp only [envCons_zero, envCons_succ] at hz0 ho1 ht2
    rw [ht2, ho1, hz0]; rfl
  · intro heq
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have h1M : insert (∅ : ZFSet.{u}) ∅ ∈ M := TransitiveModel.insert_mem h0M h0M
    refine ⟨∅, h0M, (realize_isEmpty hT h0M).mpr rfl,
      insert ∅ ∅, h1M, (realize_isSucc hT (by simpa using h0M) h1M).mpr rfl, ?_⟩
    rw [realize_isSucc hT h1M (by simpa using ht)]
    simpa only [insert_empty_eq, envCons_succ, envCons_zero, zfNat] using heq

/-- `IsBinarySouslinTreeIn M v_T` (assuming `ρ w = ω`, `ρ w1 = ω₁^M`, `ρ two = zfNat 2`). -/
def ZFFormula.isBinarySouslinTreeF (w w1 two T : ℕ) : ZFFormula :=
  .and (ball T (bex (w1 + 1) (isFunc 0 (two + 2) 1)))
    (.and (.not (isEmpty T))
      (.and (ball T (ball (w1 + 1) ((memDomF 0 1).imp
          (bex (T + 2) (.and
            (ball 0 (.and (.mem 0 3) (bex 2 (bex (two + 5) (isPair 1 0 2)))))
            (ball 2 ((bex 2 (bex (two + 5) (isPair 1 0 2))).imp (.mem 0 1))))))))
        (.and (ball T (ball (two + 1) (bex (w1 + 2) (.and
            (.and (ball 0 (memDomF 0 3)) (ball (w1 + 3) ((memDomF 0 3).imp (.mem 0 1))))
            (bex (T + 3) (.and (pairMemF 1 2 0) (.and (subset 3 0)
              (ball 0 ((isPair 2 3 0).or (.mem 0 4))))))))))
          (.and (ball T (ball (w1 + 1) ((ball (w1 + 2) ((memDomF 0 2).imp (.mem 0 1))).imp
              (bex (T + 2) (.and (ball 1 (memDomF 0 1))
                (.and (ball (w1 + 3) ((memDomF 0 1).imp (.mem 0 2))) (subset 2 0)))))))
            (all ((subset 0 (T + 1)).imp
              ((ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp (.not (subset 1 0))))).imp
                (hasInjectionF 0 (w + 1)))))))))

theorem realize_isBinarySouslinTreeF {w w1 two T : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (htwo : ρ two = zfNat.{u} 2)
    (hTM : ρ T ∈ M) :
    Realize M (isBinarySouslinTreeF w w1 two T) ρ ↔ IsBinarySouslinTreeIn M (ρ T) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  have h2M : ρ two ∈ M := htwo ▸ hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  rw [isBinarySouslinTreeF, realize_and, realize_and, realize_and, realize_and, realize_and,
    realize_ball_of_transitive hT hTM, realize_not, realize_isEmpty hT hTM,
    IsBinarySouslinTreeIn]
  have hC1 : (∀ t ∈ ρ T, Realize M (bex (w1 + 1) (isFunc 0 (two + 2) 1)) (envCons t ρ)) ↔
      ∀ t ∈ ρ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t := by
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_isFunc hT (hT aleph1In_mem hα) (by simpa using h2M) (by simpa using hT hTM ht)]
    simp only [envCons_zero, envCons_succ, htwo]
  rw [hC1]
  refine and_congr_right fun hNodes => and_congr_right fun _ =>
    and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · -- Clause 3: initial segments
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    have hDomSub : dom t ⊆ aleph1In M := fun β hβ =>
      isOrdinal_aleph1In.isTransitive _ hα1 ((dom_eq_of_isFunc htF) ▸ hβ)
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · intro h β hβt
      have h1 := h β (hDomSub hβt)
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)] at h1
      obtain ⟨s, hsT, hs⟩ := h1 hβt
      rw [realize_and, realize_ball_of_transitive hT (hT hTM hsT),
        realize_ball_of_transitive hT (by simpa using hT hTM ht)] at hs
      have hEq : s = ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t := by
        ext p; rw [ZFSet.mem_sep]; constructor
        · intro hps
          have hp := hs.1 p hps
          rw [realize_and, realize_mem,
            realize_bex_of_transitive hT (by simpa using hT aleph1In_mem (hDomSub hβt))] at hp
          refine ⟨hp.1, ?_⟩
          obtain ⟨γ, hγβ, hγ⟩ := hp.2
          rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
          obtain ⟨b, hb, hpair⟩ := hγ
          rw [realize_isPair hT (by simpa using hT (hT hTM hsT) hps)] at hpair
          exact ⟨γ, hγβ, b, htwo ▸ hb, hpair⟩
        · rintro ⟨hpt, γ, hγβ, b, hb, hpeq⟩
          have hp := hs.2 p hpt
          rw [realize_imp,
            realize_bex_of_transitive hT (by simpa using hT aleph1In_mem (hDomSub hβt)),
            realize_mem] at hp
          refine hp ⟨γ, hγβ, ?_⟩
          rw [realize_bex_of_transitive hT (by simpa using h2M)]
          simp only [envCons_succ, htwo]
          exact ⟨b, hb,
            (realize_isPair hT (by simpa using hT (hT hTM ht) hpt)).mpr hpeq⟩
      exact hEq ▸ hsT
    · intro h β hβ1
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)]
      intro hβt
      refine ⟨_, h β hβt, ?_⟩
      have hsM := hT hTM (h β hβt)
      rw [realize_and, realize_ball_of_transitive hT hsM,
        realize_ball_of_transitive hT (by simpa using hT hTM ht)]
      refine ⟨fun p hp => ?_, fun p hpt => ?_⟩
      · simp only [envCons_zero] at hp
        obtain ⟨hpt, γ, hγβ, b, hb, hpeq⟩ := ZFSet.mem_sep.mp hp
        rw [realize_and, realize_mem,
          realize_bex_of_transitive hT (by simpa using hT aleph1In_mem hβ1)]
        refine ⟨hpt, γ, hγβ, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)]
        simp only [envCons_succ, htwo]
        exact ⟨b, hb, (realize_isPair hT (by simpa using hT hsM hp)).mpr hpeq⟩
      · rw [realize_imp,
          realize_bex_of_transitive hT (by simpa using hT aleph1In_mem hβ1), realize_mem]
        rintro ⟨γ, hγβ, hγ⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
        simp only [envCons_succ, htwo] at hγ
        obtain ⟨b, hb, hpair⟩ := hγ
        rw [realize_isPair hT (by simpa using hT (hT hTM ht) hpt)] at hpair
        simp only [envCons_zero, envCons_succ]
        exact ZFSet.mem_sep.mpr ⟨hpt, γ, hγβ, b, hb, hpair⟩
  · -- Clause 4: binary splitting
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    have hDomEq : dom t = α := dom_eq_of_isFunc htF
    rw [realize_ball_of_transitive hT (by simpa using h2M)]
    simp only [envCons_succ, htwo]
    refine forall_congr' fun b => imp_congr_right fun hb => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · rintro ⟨d, hd1, hdSpec, hsEx⟩
      rw [realize_and, realize_ball_of_transitive hT (hT aleph1In_mem hd1),
        realize_ball_of_transitive hT (by simpa using hw1M)] at hdSpec
      simp only [envCons_succ, hw1] at hdSpec
      have hdEq : d = dom t := by
        ext x; constructor
        · intro hx
          have h := hdSpec.1 x hx
          rwa [realize_memDomF (by simpa using hT hTM ht)] at h
        · intro hx
          have hx1 : x ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα1 (hDomEq ▸ hx)
          have h := hdSpec.2 x hx1
          rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h
          exact h hx
      rw [realize_bex_of_transitive hT (by simpa using hTM)] at hsEx
      obtain ⟨s, hsT, hps, hts, hsub⟩ := hsEx
      rw [realize_pairMemF (hT hTM hsT)] at hps
      rw [realize_subset hT (by simpa using hT hTM ht)] at hts
      rw [realize_ball_of_transitive hT (hT hTM hsT)] at hsub
      have hsEq : s = insert (ZFSet.pair (dom t) b) t := by
        ext p; rw [ZFSet.mem_insert_iff]; constructor
        · intro hp
          have h := hsub p hp
          rw [realize_or, realize_isPair hT (hT (hT hTM hsT) hp), realize_mem] at h
          exact hdEq ▸ h
        · rintro (rfl | hpt)
          · exact hdEq ▸ hps
          · exact hts hpt
      exact hsEq ▸ hsT
    · intro hIns
      refine ⟨dom t, hDomEq ▸ hα1, ?_, ?_⟩
      · rw [realize_and, realize_ball_of_transitive hT (hT aleph1In_mem (hDomEq ▸ hα1)),
          realize_ball_of_transitive hT (by simpa using hw1M)]
        refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM ht)).mpr hx, fun x _ => ?_⟩
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]
        exact id
      · rw [realize_bex_of_transitive hT (by simpa using hTM)]
        refine ⟨insert (ZFSet.pair (dom t) b) t, hIns, ?_⟩
        have hsM := hT hTM hIns
        rw [realize_and, realize_and, realize_pairMemF hsM,
          realize_subset hT (by simpa using hT hTM ht), realize_ball_of_transitive hT hsM]
        refine ⟨ZFSet.mem_insert _ _, fun _ h => ZFSet.mem_insert_of_mem _ h, fun p hp => ?_⟩
        rw [realize_or, realize_isPair hT (hT hsM hp), realize_mem]
        exact ZFSet.mem_insert_iff.mp hp
  · -- Clause 5: normality
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine forall_congr' fun β => imp_congr_right fun hβ1 => ?_
    rw [realize_imp, realize_ball_of_transitive hT (by simpa using hw1M),
      realize_bex_of_transitive hT (by simpa using hTM)]
    have hPrem : (∀ x ∈ ρ w1, Realize M ((memDomF 0 2).imp (.mem 0 1))
        (envCons x (envCons β (envCons t ρ)))) ↔ dom t ⊆ β := by
      rw [hw1]; constructor
      · intro h x hx
        have hx1 := isOrdinal_aleph1In.isTransitive _ hα1 ((dom_eq_of_isFunc htF) ▸ hx)
        have h1 := h x hx1
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h1
        exact h1 hx
      · intro hsub x _
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]
        exact fun hx => hsub hx
    refine imp_congr hPrem (exists_congr fun s => and_congr_right fun hsT => ?_)
    obtain ⟨γ, hγ1, hsF⟩ := hNodes s hsT
    rw [realize_and, realize_and,
      realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hβ1),
      realize_ball_of_transitive hT (by simpa using hw1M),
      realize_subset hT (by simpa using hT hTM ht), ← and_assoc]
    simp only [envCons_zero, envCons_succ, hw1]
    refine and_congr ?_ Iff.rfl
    constructor
    · rintro ⟨h1, h2⟩; ext x; constructor
      · intro hx
        have hx1 := isOrdinal_aleph1In.isTransitive _ hγ1 ((dom_eq_of_isFunc hsF) ▸ hx)
        have h := h2 x hx1
        rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem] at h
        exact h hx
      · intro hx
        have h := h1 x hx
        rwa [realize_memDomF (by simpa using hT hTM hsT)] at h
    · intro hEq
      refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM hsT)).mpr (hEq.symm ▸ hx),
        fun x _ => ?_⟩
      rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem]
      exact fun hx => hEq ▸ hx
  · -- Clause 6: no uncountable antichain
    rw [realize_all]
    refine forall_congr' fun A => imp_congr_right fun hAM => ?_
    rw [realize_imp, realize_subset hT hAM, realize_imp, realize_ball_of_transitive hT hAM,
      realize_hasInjectionF hT hAM (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hw]
    refine imp_congr_right fun _ => imp_congr ?_ Iff.rfl
    refine forall_congr' fun s => imp_congr_right fun hs => ?_
    rw [realize_ball_of_transitive hT (by simpa using hAM)]
    refine forall_congr' fun t => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq, realize_not,
      realize_subset hT (by simpa using hT hAM hs)]
    simp only [envCons_succ, envCons_zero, ne_eq]

end TopologyByExample.Forcing
