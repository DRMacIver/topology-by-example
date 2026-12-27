/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Names for pairs as formulas

Formulas for the canonical names of unordered and ordered pairs.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- First-order formula expressing `ρ iw = upairName (ρ i0) (ρ ia) (ρ ib)`. -/
def ZFFormula.isUpairNameF (i0 ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (isPair (ia + 1) (i0 + 1) 0)
    (.ex (.and (isPair (ib + 2) (i0 + 2) 0) (isUPair 1 0 (iw + 2)))))

theorem realize_isUpairNameF {M : Set ZFSet.{u}} [TransitiveModel M]
    {i0 ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (h0M : ρ i0 ∈ M) (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isUpairNameF i0 ia ib iw) ρ ↔
      ρ iw = upairName (ρ i0) (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isUpairNameF upairName
  rw [realize_ex]
  constructor
  · rintro ⟨p1, hp1M, hR⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex] at hR
    obtain ⟨h1, p2, hp2M, h2, hU⟩ := hR
    have h2' : p2 = ZFSet.pair (ρ ib) (ρ i0) := (realize_isPair hT hp2M).mp h2
    have hU' := (realize_isUPair hT (by simpa only [envCons_succ] using hwM)).mp hU
    simp only [envCons_zero, envCons_succ, h1, h2'] at hU'
    exact hU'
  · intro hEq
    have hp1M := TransitiveModel.pair_mem haM h0M
    have hp2M := TransitiveModel.pair_mem hbM h0M
    refine ⟨ZFSet.pair (ρ ia) (ρ i0), hp1M, ?_⟩
    rw [realize_and, realize_isPair hT hp1M, realize_ex]
    refine ⟨rfl, ZFSet.pair (ρ ib) (ρ i0), hp2M, (realize_isPair hT hp2M).mpr rfl, ?_⟩
    exact (realize_isUPair hT (by simpa only [envCons_succ] using hwM)).mpr hEq

/-- First-order formula expressing `ρ iw = opairName ∅ (ρ ia) (ρ ib)`. -/
def ZFFormula.isOpairName0F (ia ib iw : ℕ) : ZFFormula :=
  .ex (.and (ZFFormula.isEmpty 0)
    (.ex (.and (isUpairNameF 1 (ia + 2) (ia + 2) 0)
      (.ex (.and (isUpairNameF 2 (ia + 3) (ib + 3) 0)
        (isUpairNameF 2 1 0 (iw + 3)))))))

theorem realize_isOpairName0F {M : Set ZFSet.{u}} [TransitiveModel M]
    {ia ib iw : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ ia ∈ M) (hbM : ρ ib ∈ M) (hwM : ρ iw ∈ M) :
    Realize M (ZFFormula.isOpairName0F ia ib iw) ρ ↔
      ρ iw = opairName ∅ (ρ ia) (ρ ib) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.isOpairName0F opairName
  rw [realize_ex]
  constructor
  · rintro ⟨z, hzM, hR⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons z ρ) hzM, realize_ex] at hR
    obtain ⟨rfl, u1, hu1M, h1, hR2⟩ := hR
    have h1' : u1 = upairName ∅ (ρ ia) (ρ ia) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa only [envCons_succ] using haM) hu1M).mp h1
    rw [realize_ex] at hR2
    obtain ⟨u2, hu2M, h2, h3⟩ := hR2
    have h2' : u2 = upairName ∅ (ρ ia) (ρ ib) :=
      (realize_isUpairNameF (by simpa using hzM) (by simpa using haM)
        (by simpa only [envCons_succ] using hbM) hu2M).mp h2
    have h3' := (realize_isUpairNameF (by simpa using hzM) (by simpa using hu1M)
      (by simpa only [envCons_zero] using hu2M) (by simpa only [envCons_succ] using hwM)).mp h3
    simp only [envCons_zero, envCons_succ, h1', h2'] at h3'
    exact h3'
  · intro hEq
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hu1M : upairName ∅ (ρ ia) (ρ ia) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem haM h0M)
    have hu2M : upairName ∅ (ρ ia) (ρ ib) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.pair_mem haM h0M)
        (TransitiveModel.pair_mem hbM h0M)
    refine ⟨∅, h0M, ?_⟩
    rw [realize_and, realize_isEmpty hT (i := 0) (ρ := envCons ∅ ρ) h0M, realize_ex]
    refine ⟨rfl, upairName ∅ (ρ ia) (ρ ia), hu1M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa only [envCons_succ] using haM) hu1M).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨upairName ∅ (ρ ia) (ρ ib), hu2M,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using haM)
        (by simpa only [envCons_succ] using hbM) hu2M).mpr rfl,
      (realize_isUpairNameF (by simpa using h0M) (by simpa using hu1M)
        (by simpa only [envCons_zero] using hu2M) (by simpa only [envCons_succ] using hwM)).mpr hEq⟩

end

end TopologyByExample.Forcing
