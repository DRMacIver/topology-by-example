/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.HomeomorphismGroupExamples2

/-!
# A nonseparable power of the circle

The circle power indexed by all subsets of the real line exceeds the
cardinality bound for separable Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.LargeCirclePower

/-- The product of one circle for every subset of the real line. -/
abbrev Space := Set ℝ → Circle

variable {ι : Type*}

/-- Two constant functions suffice. -/
theorem nontrivial [Nonempty ι] : Nontrivial (ι → Circle) := by
  have := Circle.nontrivial
  infer_instance

/-- The group structure is coordinatewise multiplication. -/
theorem group : AdmitsTopologicalGroupStructure (ι → Circle) :=
  ⟨inferInstance, inferInstance⟩

/-- The local motions on powers of a locally Euclidean group apply to the circle. -/
theorem slh : StronglyLocallyHomogeneousSpace (ι → Circle) :=
  GroupPowerCharts.slh ⟨inferInstance, inferInstance⟩ Circle.pathPreconnectedSpace
    (LocalModels.real_fixed LocalModels.circle).variable

/-- Even the two-valued functions exceed the cardinal bound for separable Hausdorff spaces. -/
theorem large : ¬ #Space ≤ 2 ^ 𝔠 := by
  have h := cantor' #(Set ℝ) (one_lt_iff_nontrivial.mpr Circle.nontrivial)
  rw [mk_set, mk_real] at h
  change ¬ #(Set ℝ → Circle) ≤ 2 ^ 𝔠
  rw [mk_arrow, lift_uzero, lift_uzero, mk_set, mk_real]
  exact not_le_of_gt h

/-- Applying a homeomorphism in each coordinate preserves its action on constants. -/
private theorem transfers {X : Type*} [TopologicalSpace X] [Nonempty ι]
    (hx : ¬ TorsionHomeomorphismGroup X) : ¬ TorsionHomeomorphismGroup (ι → X) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  intro h
  apply hx
  refine ⟨fun f ↦ ?_⟩
  let e : (ι → X) ≃ₜ (ι → X) := Homeomorph.piCongrRight fun _ ↦ f
  obtain ⟨n, hn, he⟩ := h.out e
  refine ⟨n, hn, funext fun z ↦ ?_⟩
  have step (k : ℕ) : (e : (ι → X) → _)^[k] (fun _ ↦ z) i =
      (f : X → X)^[k] z := by
    induction k with
    | zero => rfl
    | succ k hk =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact congrArg f hk
  exact (step n).symm.trans (by rw [he]; rfl)

/-- Circle powers with a nonempty index set admit nonperiodic homeomorphisms. -/
theorem not_torsion [Nonempty ι] : ¬ TorsionHomeomorphismGroup (ι → Circle) :=
  transfers HomeoGroups.circle_not_torsion

/-- A permutation of the discrete natural numbers also acts on the continuum power. -/
theorem naturals_not_torsion : ¬ TorsionHomeomorphismGroup (unitInterval → ℕ) := by
  refine transfers fun _ ↦ ?_
  exact @_root_.not_finite ℕ inferInstance HomeoGroups.discrete_torsionHomeo_finite

end TopologyByExample.LargeCirclePower
