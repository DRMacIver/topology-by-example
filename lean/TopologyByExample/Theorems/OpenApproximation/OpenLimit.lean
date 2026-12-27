/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.OpenMap
public import TopologyByExample.Theorems.OpenApproximation.Stages

/-!
# An open surjection from a sequence of improving stages

Successive homeomorphisms matching decreasing compact domains can converge to a
continuous open surjection. The witness estimates ensure nontrivial fibres and preserve
all values on which the forward approximations eventually agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]

/-- A sequence of matching stages satisfying the two-sided error estimates. -/
structure Chain (M : Model X) where
  /-- The matched domains and their inverse relations. -/
  stage : ∀ n, Stage M n
  /-- Successive stages satisfy the budget estimates. -/
  step : ∀ n, (stage n).Follows (stage (n + 1))

namespace Chain

variable {M : Model X} (C : Chain M)

/-- The approximation scheme attached to a chain of motions. -/
def scheme : Scheme X X X where
  A n := (C.stage n).A
  B n := (C.stage n).B
  q := M.q
  continuous_q := M.continuous (C.stage 0).good
  f n := (C.stage n).f
  R n := (C.stage n).R
  compact_A n := (C.stage n).compact
  compact_B n := M.compact (C.stage n).good
  anti_A := antitone_nat_of_succ_le fun n ↦ (C.step n).spatial
  anti_B := antitone_nat_of_succ_le fun n ↦ (C.step n).param
  continuous_f n := (C.stage n).continuous
  total n := (C.stage n).total
  saturated n := (C.stage n).fibre
  error n := (C.stage n).error
  move n := (C.step n).move
  back n := (C.step n).back
  forth n := (C.step n).forth

/-- A chain starting with large fibres determines an open surjection with nontrivial
fibres. Its values agree with all eventually fixed forward values. -/
theorem open_limit (h : ∀ y ∈ (C.stage 0).B, ∃ u ∈ (C.stage 0).R.value y,
    ∃ v ∈ (C.stage 0).R.value y, 1 / 8 < dist u v) :
    ∃ f : (⋂ n, (C.stage n).A) → ↥(M.q '' ⋂ n, (C.stage n).B),
      Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
      (∀ y, (f ⁻¹' {y}).Nontrivial) ∧
      ∀ x z, (∀ᶠ n in atTop, M.q ((C.stage n).H.symm x.val) = z) → (f x).val = z :=
  ⟨C.scheme.map, C.scheme.continuous, C.scheme.isOpenMap, C.scheme.surjective,
    fun z ↦ C.scheme.nontrivial_fibre z h, fun x _ ↦ C.scheme.map_of_eventually x⟩

end Chain

end TopologyByExample.OpenApproximation
