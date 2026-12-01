/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import Mathlib.Analysis.Normed.Group.Uniform

/-!
# The continuum power of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The product of continuum many copies of the real line. -/
abbrev RealsContinuumPower := unitInterval → ℝ

namespace RealsContinuumPower

/-- Coordinatewise natural-number inclusion is a closed embedding. -/
theorem isClosedEmbedding_naturals :
    IsClosedEmbedding (fun f : NaturalsContinuumPower ↦ fun i ↦ (f i : ℝ)) := by
  have hi : Isometry ((↑) : ℕ → ℝ) :=
    Isometry.of_dist_eq fun x y ↦ by simp [Nat.dist_eq]
  exact IsClosedEmbedding.piMap fun _ ↦ hi.isClosedEmbedding

/-- The closed natural-number power obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace RealsContinuumPower := by
  intro h
  let := h
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    isClosedEmbedding_naturals.countablyMetacompactSpace

/-- Continuous functions on the interval are dense in its full real power. -/
theorem denseRange_continuousMaps :
    DenseRange (fun f : C(unitInterval, ℝ) ↦ (f : RealsContinuumPower)) := by
  apply dense_iff_inter_open.2
  intro U hU ⟨x, hx⟩
  obtain ⟨I, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  let : Finite (I : Set unitInterval) := I.finite_toSet.to_subtype
  let f : C((I : Set unitInterval), ℝ) :=
    ⟨fun i ↦ x i, continuous_of_discreteTopology⟩
  obtain ⟨g, hg⟩ := f.exists_restrict_eq I.finite_toSet.isClosed
  refine ⟨g, hAU ?_, ⟨g, rfl⟩⟩
  intro i hi
  have he := congrArg (fun h : C((I : Set unitInterval), ℝ) ↦ h ⟨i, hi⟩) hg
  change g i = x i at he
  simpa only [he] using (hA i hi).2

/-- The continuum power of the real line is separable. -/
theorem separableSpace : SeparableSpace RealsContinuumPower :=
  denseRange_continuousMaps.separableSpace
    (continuous_pi fun i ↦ continuous_eval_const i)

end RealsContinuumPower

end TopologyByExample
