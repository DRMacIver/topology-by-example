/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Dichotomy
public import TopologyByExample.Theorems.GlimmEffros.Shift
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# TBE-OP-1997 for the stated dense-orbit definition

Every continuous action of the integers on a Polish space satisfies the
strong Glimm–Effros dichotomy. Their shift on binary functions of support
at most one has a dense nonmeagre orbit and a fixed point. This refutes
the implication with the specified transitivity conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology
open TopologyByExample.GlimmEffros

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress2

/-- The strong dichotomy in the catalogue convention for σ-compact acting groups. -/
theorem strongGlimmEffros_of_sigmaCompact {G X : Type} [Group G]
    [TopologicalSpace G] [SigmaCompactSpace G] [TopologicalSpace X] [PolishSpace X]
    {act : G → X → X} (ha : IsContinuousAction act) :
    SatisfiesStrongGlimmEffrosDichotomy act := by
  let : MulAction G X := { smul := act, one_smul := ha.2.1, mul_smul := ha.2.2 }
  have : ContinuousSMul G X := ⟨ha.1⟩
  rcases strong_of_sigmaCompact G X with h | ⟨f, hf, h⟩
  · exact Or.inl h
  · exact Or.inr ⟨f, fun U hU _ ho _ _ ↦ ho _ (hU.preimage hf.continuous), h⟩

/-- An infinite countable discrete group fails the dense-orbit transitivity property. -/
theorem not_glimmEffrosGroup_of_countable_discrete
    (G : Type) [Group G] [TopologicalSpace G] [DiscreteTopology G]
    [Countable G] [Infinite G] : ¬IsGlimmEffrosGroup G := by
  intro h
  have := Shift.polish (G := G)
  have ht := h (Shift.Space G) Shift.act (Shift.polish (G := G))
    ⟨Shift.continuous_act, Shift.act_one, Shift.act_mul⟩
  have he : ∃ x : Shift.Space G, Dense {y | orbitEquiv Shift.act x y} ∧
      ¬IsMeagre {y | orbitEquiv Shift.act x y} := by
    refine ⟨Shift.pulse 1, ?_⟩
    unfold orbitEquiv
    rw [Shift.orbit_pulse]
    exact ⟨Shift.dense_pulse, not_isMeagre_of_isOpen Shift.open_pulse (range_nonempty _)⟩
  obtain ⟨g, hg⟩ := ht he (Shift.pulse 1) (Shift.blank G)
  rw [Shift.act_pulse] at hg
  exact Shift.pulse_ne_blank g hg

/-- The strong dichotomy for all actions does not imply that a dense
nonmeagre orbit must be the entire space. -/
theorem tbeOp1997 : ¬HjorthStrongGlimmEffrosImpliesGlimmEffrosGroup := by
  intro h
  have : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  have : Infinite (Multiplicative ℤ) := inferInstanceAs (Infinite ℤ)
  have : PolishSpace (Multiplicative ℤ) := {}
  apply not_glimmEffrosGroup_of_countable_discrete (Multiplicative ℤ)
  apply h _ (by infer_instance) (by infer_instance)
  exact fun X _ act _ ha ↦ strongGlimmEffros_of_sigmaCompact ha

end TopologyByExample.OpenProblems.Solutions
