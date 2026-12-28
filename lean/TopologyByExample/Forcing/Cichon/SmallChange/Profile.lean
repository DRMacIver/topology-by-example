/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Conventional
public import TopologyByExample.Forcing.Cichon.Thinning.Index
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Cichon.Alephs.Indices
import TopologyByExample.Forcing.Cichon.Reflection.Ordered

/-!
# Reading five properties of a universe from a diagram

Counting strict steps suffices to detect equality with the first
uncountable cardinal. This gives a projection on the original
thirteen properties, fixing exactly the profiles with the prescribed
values of CH, bounding, dominating, meagre covering and uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon

open Reflection Thinning

variable {N : Set ZFSet.{u}} [TransitiveModel N] {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

/-- There are no strict gaps below the entry exactly when it equals ℵ₁. -/
theorem ExactIn.index_iff (h : ExactIn N v) (hg : Gaps v e) (i : Fin 10) :
    Pattern.index e i.val = 1 ↔ v i = aleph1In N := by
  induction i using Fin.induction with
  | zero => exact iff_of_true rfl h.one
  | succ i ih =>
    change Pattern.index e (i.val + 1) = 1 ↔ _
    rw [Pattern.index, dite_eq_left i.isLt]
    have hs := hg i
    split
    next hi =>
      rw [ite_eq_left hi] at hs
      have hp : 1 ≤ Pattern.index e i.val := (Indices.consecutive e).positive i.castSucc
      refine iff_of_false (by omega) fun he => ?_
      rw [he, ← h.one] at hs
      exact ZFSet.mem_irrefl _ (entry_mono h hg (Fin.zero_le _) hs)
    next hi =>
      rw [ite_eq_right hi] at hs
      rw [← hs]
      exact ih

/-- Set the five fields determined by the gap pattern, keeping the other eight. -/
def projectProfile (e : Pattern 4) (p : UniverseProfile) : UniverseProfile :=
  { p with
    ch := decide (Pattern.index e 9 = 1)
    largeBounding := decide (Pattern.index e 3 ≠ 1)
    largeDominating := decide (Pattern.index e 6 ≠ 1)
    largeCovering := decide (Pattern.index e 5 ≠ 1)
    largeUniformity := decide (Pattern.index e 4 ≠ 1) }

theorem projectProfile_idem (e : Pattern 4) (p : UniverseProfile) :
    projectProfile e (projectProfile e p) = projectProfile e p := rfl

/-- The five projected properties agree with the original internal predicates. -/
structure Projected (N : Set ZFSet.{u}) [TransitiveModel N] (p : UniverseProfile) : Prop where
  /-- Continuum hypothesis. -/
  ch : p.ch ↔ CHIn N
  /-- Large bounding number. -/
  largeBounding : p.largeBounding ↔ ¬ BoundingNumberEqAleph1In N
  /-- Large dominating number. -/
  largeDominating : p.largeDominating ↔ ¬ DominatingNumberEqAleph1In N
  /-- Large covering number of the meagre ideal. -/
  largeCovering : p.largeCovering ↔ ¬ MeagreCoveringEqAleph1In N
  /-- Large uniformity of the meagre ideal. -/
  largeUniformity : p.largeUniformity ↔ ¬ MeagreUniformityEqAleph1In N

theorem PatternIn.projected (h : PatternIn N e) (hc : CodeCharts N) (p : UniverseProfile) :
    Projected N (projectProfile e p) := by
  obtain ⟨v, hv, hg⟩ := h
  have ht := hv.conventional hc
  exact ⟨decide_eq_true_iff.trans ((hv.index_iff hg 9).trans ht.ch.symm),
    decide_eq_true_iff.trans (not_congr ((hv.index_iff hg 3).trans ht.bounding.symm)),
    decide_eq_true_iff.trans (not_congr ((hv.index_iff hg 6).trans ht.dominating.symm)),
    decide_eq_true_iff.trans (not_congr ((hv.index_iff hg 5).trans ht.meagreCovering.symm)),
    decide_eq_true_iff.trans (not_congr ((hv.index_iff hg 4).trans ht.meagreUniformity.symm))⟩

theorem PatternIn.holds_iff (h : PatternIn N e) (hc : CodeCharts N) (p : UniverseProfile) :
    (projectProfile e p).Holds N ↔ (p.largePower ↔ ¬ PowerAleph1EqContinuumIn N) ∧
      (p.smallSplitting ↔ SplittingNumberEqAleph1In N) ∧
      (p.largeTower ↔ ¬ TowerNumberEqAleph1In N) ∧ (p.noQSet ↔ ¬ ExistsQSetIn N) ∧
      (p.borel ↔ BorelIn N) ∧ (p.martin ↔ MartinAxiomAleph1In N) ∧
      (p.souslinHypothesis ↔ ¬ ExistsBinarySouslinTreeIn N) ∧
      (p.closedPartition ↔ ClosedPartitionIn N) := by
  have k := h.projected hc p
  refine ⟨fun q => ⟨q.largePower, q.smallSplitting, q.largeTower, q.noQSet, q.borel,
    q.martin, q.souslinHypothesis, q.closedPartition⟩, ?_⟩
  rintro ⟨hp, hs, ht, hq, hb, hm, hh, hk⟩
  exact ⟨k.ch, hp, hs, ht, k.largeBounding, k.largeDominating, k.largeCovering,
    k.largeUniformity, hq, hb, hm, hh, hk⟩

theorem PatternIn.fixed_profile (h : PatternIn N e) (hc : CodeCharts N)
    {p : UniverseProfile} (hp : p.Holds N) : projectProfile e p = p := by
  have k := h.projected hc p
  have h₀ := Bool.eq_iff_iff.mpr (k.ch.trans hp.ch.symm)
  have h₁ := Bool.eq_iff_iff.mpr (k.largeBounding.trans hp.largeBounding.symm)
  have h₂ := Bool.eq_iff_iff.mpr (k.largeDominating.trans hp.largeDominating.symm)
  have h₃ := Bool.eq_iff_iff.mpr (k.largeCovering.trans hp.largeCovering.symm)
  have h₄ := Bool.eq_iff_iff.mpr (k.largeUniformity.trans hp.largeUniformity.symm)
  simp only [projectProfile] at h₀ h₁ h₂ h₃ h₄ ⊢
  rw [h₀, h₁, h₂, h₃, h₄]

end TopologyByExample.Forcing.Cichon
