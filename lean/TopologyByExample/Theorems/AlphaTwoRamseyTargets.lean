/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoRamsey
public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaTwoTests
import Mathlib.Topology.MetricSpace.Ultra.Pi

/-!
# Ramsey selection in pointwise spaces

Use path tests or tests by clopen sets to recognize the Ramsey
property from the fourth α-property. On a γ-domain the real-valued
space supplies the tests for every pseudometrizable target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonconstant path in a T₁ testing target suffices for Ramsey
selection with every pseudometrizable target. -/
theorem ramsey_of_path [T1Space Y] [TopologicalSpace Z] [PseudoMetrizableSpace Z]
    (hp : ¬TotallyPathDisconnectedSpace Y) [Alpha.Space .four (PointwiseFunctionSpace X Y)] :
    Alpha.Ramsey (PointwiseFunctionSpace X Z) := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  let := pseudoMetrizableSpacePseudoMetric Z
  exact ramsey_of_tests (U := {b}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hab)
    (notMem_compl_iff.mpr rfl) (path_tests p)

/-- On a γ-domain the real-valued space supplies all the distance tests. -/
theorem ramsey_of_gamma [PseudoMetrizableSpace Y] (h : GerlitsNagy X) :
    Alpha.Ramsey (PointwiseFunctionSpace X Y) := by
  have : Develop.Developable ℝ := Develop.metric
  have hα : Alpha.Space .two (PointwiseFunctionSpace X ℝ) :=
    (strict_of_gerlitsNagy h).alphaTwo
  have := Alpha.three_four (Alpha.two_three hα)
  have p : Path (0 : ℝ) 1 := ⟨⟨Subtype.val, continuous_subtypeVal⟩, rfl, rfl⟩
  let := pseudoMetrizableSpacePseudoMetric Y
  exact ramsey_of_tests (U := {(1 : ℝ)}ᶜ)
    (isClosed_singleton.isOpen_compl.mem_nhds (show (0 : ℝ) ≠ 1 from zero_ne_one))
    (notMem_compl_iff.mpr rfl) (path_tests p)

private theorem same {W : Type*} [PseudoMetricSpace W]
    (h : ∀ a b : W, Tests X W a b) [Alpha.Space .four (PointwiseFunctionSpace X W)] :
    Alpha.Ramsey (PointwiseFunctionSpace X W) := by
  by_cases ht : ∃ a b : W, 0 < dist b a
  · obtain ⟨a, b, ha⟩ := ht
    exact ramsey_of_tests (ball_mem_nhds a ha) (show b ∉ ball a (dist b a) by simp [mem_ball])
      (h a b)
  intro f s _ _ _
  refine ⟨univ, infinite_univ, fun U hu ↦ ?_⟩
  have he (g : PointwiseFunctionSpace X W) : Tendsto (fun _ : ℕ ↦ g) atTop (𝓝 f) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦
      Metric.tendsto_nhds.mpr fun ε hε ↦ Eventually.of_forall fun _ ↦ ?_)
    exact lt_of_le_of_lt (le_of_not_gt fun h' ↦ ht ⟨_, _, h'⟩) hε
  refine ⟨0, fun i _ j _ _ _ ↦ ?_⟩
  obtain ⟨_, hg⟩ := ((he (s i j)).eventually hu).exists
  exact hg

/-- With a path, a strongly zero-dimensional domain, or an ultrametric
target, the fourth α-property is equivalent to the Ramsey property. -/
theorem ramsey_iff_four
    (h : (MetrizableSpace Y ∧ ¬TotallyPathDisconnectedSpace Y) ∨
      (StronglyZeroDimensionalSpace X ∧ PseudoMetrizableSpace Y) ∨ UltrametrizableSpace Y) :
    Alpha.Ramsey (PointwiseFunctionSpace X Y) ↔ Alpha.Space .four (PointwiseFunctionSpace X Y) := by
  refine ⟨fun h ↦ Alpha.three_four h.three, fun ha ↦ ?_⟩
  rcases h with ⟨hm, hp⟩ | ⟨hx, hm⟩ | hu
  · exact ramsey_of_path hp
  · let := pseudoMetrizableSpacePseudoMetric Y
    exact same strong_tests
  obtain ⟨m, ht, hd⟩ := hu.out
  cases ht
  let := m
  have : IsUltrametricDist Y := ⟨hd⟩
  exact same ultra_tests

end TopologyByExample.PointwiseFunctionSpace
