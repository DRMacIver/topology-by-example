/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWManifoldMotion
public import TopologyByExample.Theorems.FixedPointCancellation.Induction
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Remove
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.MetricSpace.PiNat
import all TopologyByExample.Theorems.CWManifoldMotion
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving every point of a closed topological manifold by an isotopy

For connected closed topological manifolds of dimension at least four
with a CW structure, the Euler characteristic is the complete obstruction
to finding a fixed-point-free homeomorphism isotopic to the identity.
No differentiable structure is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.FixedPointIndex

open CWComplexes Cancellation

private theorem high_isotopy {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [CWComplexSpace X] {n : ℕ} (hn : 2 ≤ n)
    (hc : ∀ x : X, ∃ e : (Fin (2 + n) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  refine fixed_free_of_pair_removal hn hc hχ (fun I ↦ ?_)
  intro J e S U ha ho hc' hs hm x y hx hy hne hd h₁ h₂
  exact remove_pair hn hc I ha ho hc' hs hm hx hy hne hd h₁ h₂

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ConnectedSpace X] [CWComplexSpace X]
  {d : ℕ} (hd : 4 ≤ d) (h : ∀ x : X, LocalModels.At x (Fin d → ℝ))

include hd h

/-- In dimension at least four the identity on a closed connected topological
manifold with a CW structure is isotopic to a homeomorphism having no fixed
points if and only if its Euler characteristic is zero. -/
theorem isotopy_iff_eulerCharacteristicZero_of_four :
    (∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨H, hH⟩
    exact eulerCharacteristicZero_of_motion _ H.homotopic hH
  intro hχ
  have : MetrizableSpace X := cw_compact_metrizable
  let := metrizableSpaceMetric X
  obtain ⟨_, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  have : Small.{0} X := small_of_injective he.injective
  let e : X ≃ₜ Shrink.{0} X := Shrink.homeomorph X
  have := e.compactSpace
  have := e.surjective.connectedSpace e.continuous
  have := (Homeomorph.cwComplexSpace_iff e).mp inferInstance
  have : MetrizableSpace (Shrink.{0} X) := cw_compact_metrizable
  let := metrizableSpaceMetric (Shrink.{0} X)
  obtain ⟨n, rfl⟩ : ∃ n, d = 2 + n := ⟨d - 2, by omega⟩
  have hc (z : Shrink.{0} X) :
      ∃ f : (Fin (2 + n) → ℝ) → Shrink.{0} X, IsOpenEmbedding f ∧ f 0 = z := by
    obtain ⟨x, rfl⟩ := e.surjective z
    exact centered_chart ((h x).map e)
  obtain ⟨H, hh⟩ :=
    high_isotopy (by omega) hc ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mp hχ)
  refine ⟨H.conjugate e.symm, fun x hx ↦ hh (e x) ?_⟩
  exact e.symm.injective (hx.trans (e.symm_apply_apply x).symm)

/-- Euler characteristic zero suffices for a fixed-point-free homeomorphism
of a closed connected topological manifold of dimension at least four with a
CW structure. -/
theorem not_homeomorphismFixedPointProperty_of_four (hχ : EulerCharacteristicZeroSpace X) :
    ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨H, hH⟩ := (isotopy_iff_eulerCharacteristicZero_of_four hd h).mpr hχ
  intro hf
  obtain ⟨x, hx⟩ := hf.out (H.map 1)
  exact hH x hx

assert_standard_axioms isotopy_iff_eulerCharacteristicZero_of_four
assert_standard_axioms not_homeomorphismFixedPointProperty_of_four

end TopologyByExample.FixedPointIndex
