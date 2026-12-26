/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.Heisenberg
public import Mathlib.Topology.Algebra.Group.Units
public import Mathlib.Analysis.Normed.Operator.Prod
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
import Mathlib.Tactic.Ring

/-!
# Upper and lower Heisenberg operators

The Heisenberg group of a normed space acts by upper unipotent operators
on the direct sum of the space with two real lines. Interchanging the
outer coordinates gives the lower unipotent representation. Both are
continuous in operator norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open ContinuousLinearMap

namespace TopologyByExample.Banach.Heisenberg

/-- Add an outer coordinate on both sides of E. -/
abbrev Triple (E : Type*) := ℝ × E × ℝ

/-- The group of all invertible bounded operators on the three summands. -/
abbrev Operators (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  (Triple E →L[ℝ] Triple E)ˣ

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The middle projection. -/
def middle : Triple E →L[ℝ] E := (fst ℝ E ℝ).comp (snd ℝ ℝ (E × ℝ))

/-- The last projection. -/
def last : Triple E →L[ℝ] ℝ := (snd ℝ E ℝ).comp (snd ℝ ℝ (E × ℝ))

/-- The upper triangular linear operator associated to a Heisenberg element. -/
def triangular (h : Heisenberg E) : Triple E →L[ℝ] Triple E :=
  (fst ℝ ℝ (E × ℝ) + h.form.comp middle + h.scalar • last).prod
    ((middle + last.smulRight h.vector).prod last)

/-- The coordinate formula of the upper triangular operator. -/
theorem triangular_apply (h : Heisenberg E) (v : Triple E) :
    triangular h v = (v.1 + h.form v.2.1 + h.scalar * v.2.2,
      v.2.1 + v.2.2 • h.vector, v.2.2) := rfl

/-- The triangular operators depend continuously on the three parameters. -/
theorem continuous_triangular : Continuous (triangular (E := E)) := by
  have ha : Continuous (fun h : Heisenberg E ↦
      fst ℝ ℝ (E × ℝ) + h.form.comp middle + h.scalar • last) :=
    (continuous_const.add (continuous_form.clm_comp continuous_const)).add
      (continuous_scalar.smul continuous_const)
  have hb : Continuous (fun h : Heisenberg E ↦ middle + last.smulRight h.vector) :=
    continuous_const.add (((StrongDual.smulRightL ℝ (Triple E) E) last).continuous.comp
      continuous_vector)
  have hc : Continuous (fun h : Heisenberg E ↦ (middle + last.smulRight h.vector).prod last) :=
    (prodₗᵢ ℝ).continuous.comp (hb.prodMk continuous_const)
  exact (prodₗᵢ ℝ).continuous.comp (ha.prodMk hc)

/-- The group law agrees with composition of the upper triangular operators. -/
def triangularHom : Heisenberg E →* (Triple E →L[ℝ] Triple E) where
  toFun := triangular
  map_one' := by
    refine ContinuousLinearMap.ext fun v ↦ ?_
    rw [triangular_apply]
    change (v.1 + (0 : StrongDual ℝ E) v.2.1 + 0 * v.2.2, v.2.1 + v.2.2 • (0 : E),
      v.2.2) = v
    simp
  map_mul' g h := by
    refine ContinuousLinearMap.ext fun v ↦ ?_
    change triangular (g * h) v = triangular g (triangular h v)
    simp only [triangular_apply]
    refine Prod.ext ?_ (Prod.ext ?_ rfl)
    · change v.1 + (g.form + h.form) v.2.1 + (g.scalar + h.scalar + g.form h.vector) * v.2.2 =
        v.1 + h.form v.2.1 + h.scalar * v.2.2 + g.form (v.2.1 + v.2.2 • h.vector) +
          g.scalar * v.2.2
      rw [add_apply, map_add, map_smul, smul_eq_mul]
      ring
    · change v.2.1 + v.2.2 • (g.vector + h.vector) =
        v.2.1 + v.2.2 • h.vector + v.2.2 • g.vector
      rw [smul_add, add_comm (v.2.2 • g.vector), add_assoc]

/-- The upper unipotent representation. -/
def upper : Heisenberg E →* Operators E := triangularHom.toHomUnits

/-- Evaluation of the upper unipotent representation. -/
theorem upper_apply (h : Heisenberg E) (v : Triple E) :
    (upper h).val v = (v.1 + h.form v.2.1 + h.scalar * v.2.2,
      v.2.1 + v.2.2 • h.vector, v.2.2) := rfl

/-- Operator-norm continuity of the upper unipotent representation. -/
theorem continuous_upper : Continuous (upper (E := E)) :=
  Units.continuous_iff.mpr ⟨continuous_triangular, continuous_triangular.comp continuous_inv⟩

/-- Interchange the outer two coordinates. -/
def flipOuter : Operators E :=
  let T := last.prod (middle.prod (fst ℝ ℝ (E × ℝ)))
  ⟨T, T, ContinuousLinearMap.ext fun _ ↦ rfl, ContinuousLinearMap.ext fun _ ↦ rfl⟩

/-- The lower unipotent representation. -/
def lower : Heisenberg E →* Operators E :=
  (MulAut.conj flipOuter).toMonoidHom.comp upper

/-- Evaluation of the lower unipotent representation. -/
theorem lower_apply (h : Heisenberg E) (v : Triple E) :
    (lower h).val v = (v.1, v.2.1 + v.1 • h.vector,
      v.2.2 + h.form v.2.1 + h.scalar * v.1) := rfl

/-- Operator-norm continuity of the lower unipotent representation. -/
theorem continuous_lower : Continuous (lower (E := E)) :=
  (continuous_const.mul (continuous_upper (E := E))).mul continuous_const

end TopologyByExample.Banach.Heisenberg
