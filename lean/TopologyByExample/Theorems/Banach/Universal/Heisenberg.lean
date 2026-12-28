/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Bilinear
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Topology.Algebra.Group.Defs
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-!
# The Heisenberg group of a normed space

Use the pairing of a real normed space with its continuous dual to
construct a topological group in which this pairing is a commutator.
The group is second countable when the space and its dual are separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Topology TopologicalSpace
open scoped commutatorElement

namespace TopologyByExample.Banach

/-- The generalized Heisenberg group of the duality pairing. -/
@[ext]
structure Heisenberg (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The vector coordinate. -/
  vector : E
  /-- The functional coordinate. -/
  form : StrongDual ℝ E
  /-- The central real coordinate. -/
  scalar : ℝ

namespace Heisenberg

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

instance : Group (Heisenberg E) where
  one := ⟨0, 0, 0⟩
  mul a b := ⟨a.vector + b.vector, a.form + b.form, a.scalar + b.scalar + a.form b.vector⟩
  inv a := ⟨-a.vector, -a.form, -a.scalar + a.form a.vector⟩
  mul_assoc a b c := by
    refine Heisenberg.ext (add_assoc _ _ _) (add_assoc _ _ _) ?_
    change a.scalar + b.scalar + a.form b.vector + c.scalar + (a.form + b.form) c.vector =
      a.scalar + (b.scalar + c.scalar + b.form c.vector) + a.form (b.vector + c.vector)
    rw [add_apply, map_add]
    ring
  one_mul a := by
    refine Heisenberg.ext (zero_add _) (zero_add _) ?_
    change 0 + a.scalar + (0 : StrongDual ℝ E) a.vector = a.scalar
    simp
  mul_one a := by
    refine Heisenberg.ext (add_zero _) (add_zero _) ?_
    change a.scalar + 0 + a.form 0 = a.scalar
    simp
  inv_mul_cancel a := by
    refine Heisenberg.ext (neg_add_cancel _) (neg_add_cancel _) ?_
    change -a.scalar + a.form a.vector + a.scalar + (-a.form) a.vector = 0
    rw [neg_apply]
    ring

/-- The product coordinates. -/
def coordinates (a : Heisenberg E) := (a.vector, a.form, a.scalar)

instance : TopologicalSpace (Heisenberg E) := TopologicalSpace.induced coordinates inferInstance

/-- The topology is induced by the product coordinates. -/
theorem isEmbedding_coordinates : IsEmbedding (coordinates (E := E)) :=
  .induced <| by
    rintro ⟨x, f, t⟩ ⟨y, g, s⟩ h
    simpa [coordinates] using h

instance : T2Space (Heisenberg E) := isEmbedding_coordinates.t2Space

instance [SeparableSpace E] [SeparableSpace (StrongDual ℝ E)] :
    SecondCountableTopology (Heisenberg E) :=
  isEmbedding_coordinates.isInducing.secondCountableTopology

/-- Continuity of the vector projection. -/
@[fun_prop] theorem continuous_vector : Continuous (vector (E := E)) :=
  continuous_fst.comp isEmbedding_coordinates.continuous

/-- Continuity of the functional projection. -/
@[fun_prop] theorem continuous_form : Continuous (form (E := E)) :=
  continuous_fst.comp (continuous_snd.comp isEmbedding_coordinates.continuous)

/-- Continuity of the central coordinate. -/
@[fun_prop] theorem continuous_scalar : Continuous (scalar (E := E)) :=
  continuous_snd.comp (continuous_snd.comp isEmbedding_coordinates.continuous)

instance : IsTopologicalGroup (Heisenberg E) where
  continuous_mul := by
    rw [isEmbedding_coordinates.continuous_iff]
    change Continuous (fun p : Heisenberg E × Heisenberg E ↦
      (p.1.vector + p.2.vector, p.1.form + p.2.form,
        p.1.scalar + p.2.scalar + p.1.form p.2.vector))
    refine Continuous.prodMk (by fun_prop) (Continuous.prodMk (by fun_prop) ?_)
    exact ((continuous_scalar.comp continuous_fst).add
      (continuous_scalar.comp continuous_snd)).add ((continuous_form.comp continuous_fst).clm_apply
        (continuous_vector.comp continuous_snd))
  continuous_inv := by
    rw [isEmbedding_coordinates.continuous_iff]
    change Continuous fun a : Heisenberg E ↦
      (-a.vector, -a.form, -a.scalar + a.form a.vector)
    exact continuous_vector.neg.prodMk (continuous_form.neg.prodMk
      (continuous_scalar.neg.add (continuous_form.clm_apply continuous_vector)))

/-- Include vectors in the group. -/
def left : Multiplicative E →* Heisenberg E where
  toFun x := ⟨x.toAdd, 0, 0⟩
  map_one' := rfl
  map_mul' x y := by
    refine Heisenberg.ext rfl (zero_add _).symm ?_
    change (0 : ℝ) = 0 + 0 + (0 : StrongDual ℝ E) y.toAdd
    simp

/-- Include the dual in the group. -/
def right (f : StrongDual ℝ E) : Heisenberg E := ⟨0, f, 0⟩

/-- Include the real center in the group. -/
def central (r : ℝ) : Heisenberg E := ⟨0, 0, r⟩

/-- The vector inclusion is continuous. -/
theorem continuous_left : Continuous (left (E := E)) :=
  isEmbedding_coordinates.continuous_iff.mpr <|
    continuous_id.prodMk (continuous_const.prodMk continuous_const)

/-- The dual inclusion is continuous. -/
theorem continuous_right : Continuous (right (E := E)) :=
  isEmbedding_coordinates.continuous_iff.mpr <|
    continuous_const.prodMk (continuous_id.prodMk continuous_const)

/-- The central element at scalar one differs from the identity. -/
theorem central_one_ne : central 1 ≠ (1 : Heisenberg E) :=
  fun he ↦ one_ne_zero (congrArg scalar he)

/-- The dual pairing is recovered as a commutator. -/
theorem commutator (f : StrongDual ℝ E) (x : E) :
    ⁅right f, left (Multiplicative.ofAdd x)⁆ = central (f x) := by
  rw [commutatorElement_def]
  change (⟨0, f, 0⟩ : Heisenberg E) * ⟨x, 0, 0⟩ * ⟨0, f, 0⟩⁻¹ * ⟨x, 0, 0⟩⁻¹ = _
  change (⟨0 + x + -0 + -x, f + 0 + -f + -0,
    0 + 0 + f x + (-0 + f 0) + (f + 0) (-0) + (-0 + (0 : StrongDual ℝ E) x) +
      (f + 0 + -f) (-x)⟩ : Heisenberg E) = _
  simp [central]

end Heisenberg

end TopologyByExample.Banach
