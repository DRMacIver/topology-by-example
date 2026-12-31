/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Characters
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import Mathlib.Tactic

/-!
# The compact space of all characters and its dual

Give the abstract character group the topology of pointwise convergence.
Its continuous characters are precisely the evaluations. In the other
direction the evaluations induce the Bohr topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable (G : Type) [CommGroup G]

/-- Abstract characters as a closed subgroup of a circle power. -/
def dual : Subgroup (G → Circle) where
  carrier := {f | f 1 = 1 ∧ ∀ x y, f (x * y) = f x * f y}
  one_mem' := ⟨rfl, fun _ _ ↦ (one_mul _).symm⟩
  inv_mem' := by
    intro f hf
    exact ⟨by simp [hf.1], fun x y ↦ by simp [hf.2, mul_comm]⟩
  mul_mem' := by
    intro f g hf hg
    exact ⟨by simp [hf.1, hg.1], fun x y ↦ by simp [hf.2, hg.2, mul_mul_mul_comm]⟩

instance : CompactSpace (dual G) := by
  have h : IsClosed (dual G : Set (G → Circle)) := by
    change IsClosed {f : G → Circle | f 1 = 1 ∧ ∀ x y, f (x * y) = f x * f y}
    simp only [ofPred_and, ofPred_forall]
    exact (isClosed_eq (continuous_apply 1) continuous_const).inter
        (isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
          isClosed_eq (continuous_apply (x * y)) ((continuous_apply x).mul (continuous_apply y)))
  exact isCompact_iff_compactSpace.mp h.isCompact

/-- The full circle power in which to embed the group. -/
abbrev Cube := ↥(dual G) → Circle

/-- Evaluation on the group of all characters. -/
def ev : G →* Cube G where
  toFun x a := a.val x
  map_one' := funext fun a ↦ a.property.1
  map_mul' x y := funext fun a ↦ a.property.2 x y

/-- Evaluation as a character. -/
def rep : G →* (↥(dual G) →* Circle) where
  toFun x := MonoidHom.mk' (ev G x) fun _ _ ↦ rfl
  map_one' := MonoidHom.ext fun a ↦ a.property.1
  map_mul' x y := MonoidHom.ext fun a ↦ a.property.2 x y

theorem ev_continuous (x : G) : Continuous (ev G x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A homomorphism into the circle gives a point of the dual. -/
def point (a : G →* Circle) : ↥(dual G) := ⟨a, map_one a, map_mul a⟩

theorem ev_injective : Function.Injective (ev G) := by
  let _ : TopologicalSpace G := ⊥
  have _ : DiscreteTopology G := ⟨rfl⟩
  intro x y e
  by_contra hn
  obtain ⟨a, ha⟩ := Solutions.TbeOp0322.characters_separate (x / y) (div_ne_one.mpr hn)
  apply ha
  rw [map_div, div_eq_one]
  exact congrFun e (point G a.toMonoidHom)

theorem represented (a : ↥(dual G) →* Circle) (ha : Continuous a) :
    (⇑a) ∈ range (ev G) := by
  have h : a ∈ @Characters.chars _ _ (Characters.topology (rep G).range) := by
    have hle : Characters.topology (rep G).range ≤
        (inferInstance : TopologicalSpace (dual G)) := by
      change _ ≤ TopologicalSpace.induced (Subtype.val : ↥(dual G) → G → Circle) _
      refine continuous_iff_le_induced.mp ?_
      let _ := Characters.topology (rep G).range
      exact continuous_pi fun x ↦ Characters.continuous_of_mem (rep G).range
        (γ := rep G x) ⟨x, rfl⟩
    exact continuous_iff_le_induced.mpr (hle.trans ha.le_induced)
  rw [Characters.chars_topology] at h
  obtain ⟨x, rfl⟩ := h
  exact ⟨x, rfl⟩

variable {G} {X : Type} [TopologicalSpace X]

/-- Maps into a precompact abelian group are continuous if all their
composites with abstract characters are continuous. -/
theorem continuous_via_ev [TopologicalSpace G] [T2Space G] (h : IsPrecompactGroup G)
    {f : X → G} (hf : Continuous (ev G ∘ f)) : Continuous f := by
  have hc : @Continuous X G _ (Characters.topology (Characters.chars G)) f := by
    refine continuous_induced_rng.mpr ?_
    exact continuous_pi fun a ↦ (continuous_apply (point G a.val)).comp hf
  rwa [Characters.topology_chars h] at hc

/-- Each homomorphism into a Bohr cube respects continuity detected
by the source cube. -/
theorem continuous_post {H : Type} [CommGroup H] {f : X → G}
    (hf : Continuous (ev G ∘ f)) (q : G →* H) : Continuous (ev H ∘ (q ∘ f)) := by
  refine continuous_pi fun a ↦ ?_
  let b : H →* Circle := MonoidHom.mk' a.val a.property.2
  exact (continuous_apply (point G (b.comp q))).comp hf

end TopologyByExample.OpenProblems.Resolved.CompactHulls
