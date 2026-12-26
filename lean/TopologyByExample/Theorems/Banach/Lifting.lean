/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Separate
public import Mathlib.Topology.Semicontinuity.Michael
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Continuous injective selections and approximate lifts

An open relation with nonempty convex fibres in an infinite-dimensional
Banach space admits a continuous injective selection on a locally compact
second countable metric space. Apply this to lift points near the closure
of the image of an open convex set, with variable precision.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E F X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [MetricSpace X]

/-- Continuous selection for an open relation with nonempty convex fibres. -/
theorem exists_selection_open {W : Set (X × E)} (ho : IsOpen W)
    (hn : ∀ x, ∃ y, (x, y) ∈ W) (hc : ∀ x, Convex ℝ {y | (x, y) ∈ W}) :
    ∃ f : X → E, Continuous f ∧ ∀ x, (x, f x) ∈ W := by
  have h : HasOpenLowerSections (fun x ↦ {y | (x, y) ∈ W}) :=
    hasOpenLowerSections_iff_isOpen.mpr fun _ ↦
      ho.preimage (continuous_id.prodMk continuous_const)
  exact h.exists_continuous_selection hn hc

/-- Continuous injective selection for an open relation with nonempty
convex fibres in an infinite-dimensional Banach space. -/
theorem exists_injective_selection_open [SecondCountableTopology X] [LocallyCompactSpace X]
    [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    {W : Set (X × E)} (ho : IsOpen W) (hn : ∀ x, ∃ y, (x, y) ∈ W)
    (hc : ∀ x, Convex ℝ {y | (x, y) ∈ W}) :
    ∃ f : X → E, Continuous f ∧ Function.Injective f ∧ ∀ x, (x, f x) ∈ W := by
  obtain ⟨f, hf, hm⟩ := exists_selection_open ho hn hc
  rcases eq_empty_or_nonempty Wᶜ with h | h
  · obtain ⟨g, hg, hgi, -⟩ := exists_injective_approximation hi hf
      continuous_const (fun _ ↦ zero_lt_one)
    exact ⟨g, hg, hgi, by simp [compl_empty_iff.mp h]⟩
  let r := fun x ↦ infDist (x, f x) Wᶜ
  have hr : Continuous r := (continuous_infDist_pt Wᶜ).comp (continuous_id.prodMk hf)
  have hp (x) : 0 < r x := (ho.isClosed_compl.notMem_iff_infDist_pos h).mp
    (not_not.mpr (hm x))
  obtain ⟨g, hg, hgi, he⟩ := exists_injective_approximation hi hf hr hp
  refine ⟨g, hg, hgi, fun x ↦ not_not.mp
    (notMem_of_dist_lt_infDist (s := Wᶜ) (y := (x, g x)) (x := (x, f x)) ?_)⟩
  simpa [Prod.dist_eq, dist_comm, r] using he x

/-- Lift a continuous map into the closure of a linear image with pointwise
control. The allowed values in the source form open convex sets. -/
theorem lift_constraints {U : Set E} (hu : IsOpen U) (hc : Convex ℝ U)
    (L : E →L[ℝ] F) {f : X → F} (hf : Continuous f)
    (hm : ∀ x, f x ∈ closure (L '' U)) {r : X → ℝ} (hr : Continuous r) (hp : ∀ x, 0 < r x) :
    let W := {p : X × E | p.2 ∈ U ∧ dist (L p.2) (f p.1) < r p.1}
    IsOpen W ∧ (∀ x, ∃ y, (x, y) ∈ W) ∧ (∀ x, Convex ℝ {y | (x, y) ∈ W}) := by
  intro W
  refine ⟨(hu.preimage continuous_snd).inter (isOpen_lt
    ((L.continuous.comp continuous_snd).dist (hf.comp continuous_fst))
    (hr.comp continuous_fst)), fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ := Metric.mem_closure_iff.mp (hm x) _ (hp x)
    exact ⟨y, hy, (dist_comm ..).trans_lt h⟩
  · exact hc.inter ((convex_ball (f x) (r x)).linear_preimage L.toLinearMap)

/-- An approximate lift to an open convex set. -/
theorem exists_approximate_lift {U : Set E} (hu : IsOpen U) (hc : Convex ℝ U)
    (L : E →L[ℝ] F) {f : X → F} (hf : Continuous f)
    (hm : ∀ x, f x ∈ closure (L '' U)) {r : X → ℝ} (hr : Continuous r) (hp : ∀ x, 0 < r x) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ U ∧ dist (L (g x)) (f x) < r x := by
  obtain ⟨ho, hn, hc⟩ := lift_constraints hu hc L hf hm hr hp
  exact exists_selection_open ho hn hc

/-- An injective approximate lift to an open convex set. -/
theorem exists_injective_lift [SecondCountableTopology X] [LocallyCompactSpace X]
    [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E)
    {U : Set E} (hu : IsOpen U) (hc : Convex ℝ U)
    (L : E →L[ℝ] F) {f : X → F} (hf : Continuous f)
    (hm : ∀ x, f x ∈ closure (L '' U)) {r : X → ℝ} (hr : Continuous r) (hp : ∀ x, 0 < r x) :
    ∃ g : X → E, Continuous g ∧ Function.Injective g ∧
      ∀ x, g x ∈ U ∧ dist (L (g x)) (f x) < r x := by
  obtain ⟨ho, hn, hc⟩ := lift_constraints hu hc L hf hm hr hp
  exact exists_injective_selection_open hi ho hn hc

end TopologyByExample.Banach
