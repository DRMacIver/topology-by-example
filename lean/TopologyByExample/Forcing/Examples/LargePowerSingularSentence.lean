/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularPredicate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A closed sentence for the high-splitting family

The formula quantifies over the two coding relations, the set of
branches indexed by ℵ_ω and the level ordinals below ω₁. Tuple families
are sets of functions from a finite ordinal to the branch index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}

/-- Each level admits thresholds only below some natural number. -/
def boundedF (w H C : ℕ) : ZFFormula :=
  ball H (bex (w + 1) (ball (w + 2) ((pairMemF 2 0 (C + 3)).imp (.mem 0 1))))

private theorem bounded_iff {w H C : ℕ} (hw : ρ w = ZFSet.omega)
    (hh : ρ H ∈ M) (hc : ρ C ∈ M) :
    Realize M (boundedF w H C) ρ ↔ BoundedColors (ρ H) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [boundedF, BoundedColors, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine exists_congr fun m ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, envCons_succ, hw]
  refine forall_congr' fun n ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_pairMemF (by simpa using hc), realize_mem]
  rfl

/-- Distinct branch indices give distinct bit strings. -/
def separatedF (A H R : ℕ) : ZFFormula :=
  ball A (ball (A + 1)
    ((ball (H + 2) ((pairMemF 2 0 (R + 3)).iff (pairMemF 1 0 (R + 3)))).imp (.eq 1 0)))

private theorem separated_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (separatedF A H R) ρ ↔ Separated (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [separatedF, Separated, realize_ball_of_transitive ht ha]
  refine forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using ha), envCons_succ]
  refine forall_congr' fun b ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_eq, realize_ball_of_transitive ht (by simpa using hh),
    envCons_succ, envCons_succ]
  refine imp_congr (forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- The small cover of prefixes at each level. -/
def levelsF (A H R : ℕ) : ZFFormula :=
  ball H (.ex (.and (hasInjectionF 0 (H + 2))
    (ball (A + 2) (bex 1 (ball 3 ((.mem 0 1 : ZFFormula).iff (pairMemF 2 0 (R + 5))))))))

private theorem levels_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (levelsF A H R) ρ ↔ SmallLevels M (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [levelsF, SmallLevels, realize_ball_of_transitive ht hh]
  refine forall_congr' fun β ↦ forall_congr' fun hβ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun P ↦ and_congr_right fun hp ↦ ?_
  rw [realize_and, realize_hasInjectionF ht hp (by simpa using hh),
    realize_ball_of_transitive ht (by simpa using ha), envCons_succ, envCons_succ]
  refine and_congr_right fun _ ↦ forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hp)]
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (ht hh hβ)]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_iff, realize_mem, realize_pairMemF (by simpa using hr)]
  rfl

/-- Test the first differing coordinate of two branches. -/
def highF (H R C N a b : ℕ) : ZFFormula :=
  ball H ((ball 0 ((pairMemF (a + 2) 0 (R + 2)).iff (pairMemF (b + 2) 0 (R + 2)))).imp
    ((.not ((pairMemF (a + 1) 0 (R + 1)).iff (pairMemF (b + 1) 0 (R + 1))) : ZFFormula).imp
      (pairMemF 0 (N + 1) (C + 1))))

private theorem high_iff {H R C N a b : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (highF H R C N a b) ρ ↔ High (ρ H) (ρ R) (ρ C) (ρ N) (ρ a) (ρ b) := by
  have ht := TransitiveModel.trans (M := M)
  rw [highF, High, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_imp, realize_imp, realize_not, realize_iff,
    realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr),
    realize_pairMemF (by simpa using hc), realize_ball_of_transitive ht (ht hh hi)]
  refine imp_congr (forall_congr' fun j ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- Simultaneous high splits over a finite tuple. -/
def matchF (H R C N n x y : ℕ) : ZFFormula :=
  ball n (.ex (.and (isApplyF (x + 2) 1 0)
    (.ex (.and (isApplyF (y + 3) 2 0) (highF (H + 3) (R + 3) (C + 3) (N + 3) 1 0)))))

theorem match_iff {H R C N n x y : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M)
    (hc : ρ C ∈ M) (hn : ρ n ∈ M) (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (matchF H R C N n x y) ρ ↔
      Match (ρ H) (ρ R) (ρ C) (ρ N) (ρ n) (ρ x) (ρ y) := by
  have ht := TransitiveModel.trans (M := M)
  rw [matchF, Match, realize_ball_of_transitive ht hn]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_ex]
  constructor
  · rintro ⟨a, ha, h⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) ha, realize_ex] at h
    obtain ⟨ha', b, hb, h⟩ := h
    rw [realize_and, realize_isApplyF (by simpa using hy) hb,
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)] at h
    simp only [envCons_zero, envCons_succ] at ha' h
    exact ha' ▸ h.1 ▸ h.2
  · intro h
    refine ⟨_, apply_mem hx (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) (apply_mem hx (ht hn hi)), realize_ex]
    refine ⟨rfl, _, apply_mem hy (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hy) (apply_mem hy (ht hn hi)),
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)]
    exact ⟨rfl, h⟩

/-- Any set of finite tuples without a matching pair injects into the level set. -/
def richF (w A H R C : ℕ) : ZFFormula :=
  ball w (ball (w + 1) (.all
    ((ball 0 (isFunc 3 (A + 4) 0)).imp
      ((ball 0 (ball 1 ((matchF (H + 5) (R + 5) (C + 5) 3 4 1 0).imp (.eq 1 0)))).imp
        (hasInjectionF 0 (H + 3))))))

private theorem rich_iff {w A H R C : ℕ} (hw : ρ w = ZFSet.omega) (ha : ρ A ∈ M)
    (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (richF w A H R C) ρ ↔ Rich M (ρ A) (ρ H) (ρ R) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [richF, Rich, realize_ball_of_transitive ht hω, hw]
  refine forall_congr' fun n ↦ forall_congr' fun hn ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine forall_congr' fun N ↦ forall_congr' fun _ ↦ ?_
  rw [realize_all]
  refine forall_congr' fun S ↦ forall_congr' fun hs ↦ ?_
  rw [realize_imp, realize_imp, realize_hasInjectionF ht hs (by simpa using hh),
    realize_ball_of_transitive ht hs, realize_ball_of_transitive ht hs]
  refine imp_congr ?_ (imp_congr ?_ Iff.rfl)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    exact realize_isFunc ht (ht TransitiveModel.omega_mem hn) ha (ht hs hx)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive ht hs]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hh) (by simpa using hr)
      (by simpa using hc) (ht TransitiveModel.omega_mem hn) (ht hs hx) (ht hs hy)]
    rfl

/-- A sentence asserting existence of a family with small levels and high splits. -/
def familySentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isAlephOmegaF 2 0)
        (.ex (.ex (.and (boundedF 4 3 0) (.and (separatedF 2 3 1)
          (.and (levelsF 2 3 1) (richF 4 2 3 1 0)))))))))))

theorem isSentence_familySentence : familySentence.IsSentence := rfl

theorem satisfies_familySentence_iff : Satisfies M familySentence ↔ ExistsFamilyIn M := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hh : aleph1In M ∈ M := aleph1In_mem
  have ha : alephOmegaIn M ∈ M := alephOmegaIn_mem
  unfold Satisfies familySentence ExistsFamilyIn
  constructor
  · rintro ⟨w, hw, he, H, hH, heH, A, hA, heA, R, hR, C, hC, h⟩
    rw [realize_isOmega_iff ht hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isCardSuccF_omega rfl hH] at heH
    simp only [envCons_zero] at heH
    subst H
    rw [realize_isAlephOmegaF rfl hA] at heA
    simp only [envCons_zero] at heA
    subst A
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC] at h
    exact ⟨R, hR, C, hC, h⟩
  · rintro ⟨R, hR, C, hC, h⟩
    refine ⟨ZFSet.omega, hω, (realize_isOmega_iff ht hω).mpr rfl,
      aleph1In M, hh, (realize_isCardSuccF_omega rfl hh).mpr rfl,
      alephOmegaIn M, ha, (realize_isAlephOmegaF rfl ha).mpr rfl, R, hR, C, hC, ?_⟩
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC]
    exact h

assert_standard_axioms satisfies_familySentence_iff

end TopologyByExample.Forcing.Singular
