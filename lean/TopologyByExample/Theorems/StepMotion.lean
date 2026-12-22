/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepPeel
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Right translations and rational endpoints

Right translations act transitively on the orbits under left translation by constants.
For a countable group, products of pulses with rational endpoints form a countable
dense subset of the covering space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.StepOrbits

variable {G : Type} [Group G]

/-- Right translations commute with left multiplication by the constant functions. -/
theorem homogeneous : HomogeneousSpace (Space G) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep p
  obtain ⟨y, rfl⟩ := Quotient.exists_rep q
  let e := Homeomorph.mulRight (x⁻¹ * y)
  have hxy : e x = y := mul_inv_cancel_left x y
  have he (g : G) (z : Total G) : e (g • z) = g • e z := by
    rw [smul_def, smul_def]
    exact mul_assoc _ _ _
  refine ⟨Homeomorph.Quotient.congr e ?_, congrArg project hxy⟩
  intro z w
  simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  refine exists_congr fun g ↦ ?_
  rw [← he]
  exact e.injective.eq_iff.symm

private noncomputable def word : List (G × ℚ) → Total G
  | [] => 1
  | (g, q) :: l => word l * segment g q

private theorem mem_closure_word {f : Total G} {T : Finset ℝ} (h : Controlled T f.val) :
    f ∈ closure (range word) := by
  rcases T.eq_empty_or_nonempty with rfl | hT
  · rw [eq_one_of_controlled_empty h]
    exact subset_closure ⟨[], rfl⟩
  obtain ⟨f', S, hS, hs, hstep⟩ := peel h hT
  have ih := mem_closure_word hs
  rcases hstep with rfl | ⟨a, _, t, _, _, _, _, _, rfl⟩
  · exact ih
  refine map_mem_closure₂ (f := fun x r ↦ x * segment a r)
    (continuous_fst.mul ((continuous_segment a).comp continuous_snd)) ih
    (Rat.denseRange_cast t) ?_
  rintro _ ⟨l, rfl⟩ _ ⟨q, rfl⟩
  exact ⟨(a, q) :: l, rfl⟩
termination_by T.card

/-- A countable label group gives a separable metric group of finite step functions. -/
theorem secondCountable [Countable G] : SecondCountableTopology (Total G) := by
  have : SeparableSpace (Total G) := by
    refine ⟨⟨range word, countable_range _, fun f ↦ ?_⟩⟩
    obtain ⟨T, hT⟩ := f.property
    exact mem_closure_word hT
  infer_instance

end TopologyByExample.StepOrbits
