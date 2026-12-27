/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Cubes
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Counterexamples to three uniform selection questions

The compactification of the sum of the cubes is strongly countable
dimensional and has property C. A lower semicontinuous compact-valued
field there has no continuous selection even though all its values
are absolute extensors, with uniform bounds on extensions of maps
of small diameter. This answers TBE-OP-2088, TBE-OP-2530 and
TBE-OP-2940 in the negative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped lp
open TopologyByExample.Banach TopologyByExample.Banach.Pixley
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.Pixley

/-- The domain is a countable union of closed finite-dimensional
subspaces in the catalogue formulation. -/
theorem strongly_countable_dimensional_cubes : IsStronglyCountableDimensional Cubes := by
  have := t2_cubes
  refine ⟨piece, iUnion_piece, fun n ↦ ⟨(compact_piece n).isClosed, ?_⟩⟩
  obtain ⟨d, hd⟩ := (finiteDimensional_piece n).out
  refine ⟨d, fun m U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs, hcov, horder⟩ := hd m U ho hc
  exact ⟨m, V, fun i ↦ ⟨hv i, i, hs i⟩, hcov, horder⟩

theorem isClosed_euclideanSphere (k : ℕ) : IsClosed (EuclideanSphere k) := by
  exact isClosed_eq (continuous_finsetSum _ fun i _ ↦
    ((continuous_apply i).comp continuous_subtypeVal).pow 2) continuous_const

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {S : Set E}

/-- A nonempty controlled retract is an absolute extensor. -/
theorem isAeMetric_of_retraction (R : ControlledRetraction S) (hn : S.Nonempty) :
    IsAeMetric S := by
  refine ⟨inferInstance, ?_⟩
  intro M _ A g ha hg
  obtain ⟨f, hf, hm, he⟩ := R.exists_extension hn ha (continuous_subtypeVal.comp hg)
    (fun a ↦ (g a).property)
  exact ⟨fun x ↦ ⟨f x, hm x⟩, hf.subtype_mk _, fun a ↦ Subtype.ext (he a)⟩

/-- In particular, each such set is aspherical. -/
theorem aspherical_of_retraction (R : ControlledRetraction S) (hn : S.Nonempty) :
    IsAsphericalSet S :=
  fun _ ↦ ⟨hn, fun k _ _ hg hm ↦ R.exists_extension hn (isClosed_euclideanSphere k) hg hm⟩

variable {X : Type} {F : X → Set E}

/-- The small-extension modulus for these retractions is independent
of the member of the family. -/
theorem equiLae_of_retractions
    (h : ∀ x, (F x).Nonempty ∧ IsCompact (F x) ∧ Nonempty (ControlledRetraction (F x))) :
    IsUniformlyEquiLae (range F) := by
  intro ε hp
  refine ⟨_, ControlledRetraction.tolerance_pos hp, ?_⟩
  rintro _ ⟨x, rfl⟩ M _ A g ha hg hm hd
  exact (h x).2.2.some.exists_small_extension (h x).1 ha hg hm hp hd

/-- Specializing to spheres gives the uniform local connectivity
condition of all orders. -/
theorem equiLCOmega_of_retractions
    (h : ∀ x, (F x).Nonempty ∧ IsCompact (F x) ∧ Nonempty (ControlledRetraction (F x))) :
    IsUniformlyEquiLCOmega (range F) := by
  refine ⟨?_, fun ε hp ↦ ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (h x).1
  obtain ⟨δ, hd, he⟩ := equiLae_of_retractions h ε hp
  exact ⟨δ, hd, fun S hs k g ↦ he S hs _ _ g (isClosed_euclideanSphere k)⟩

/-- TBE-OP-2088 fails on a compact C-space, with compact values. -/
theorem not_op2088 : ¬ GutevCSpaceUniformEquiLCOmegaSelection := by
  intro h
  have := t2_cubes
  obtain ⟨F, hl, hv, hn⟩ := exists_field_cubes
  exact hn (h Cubes ℓ¹(ℕ, ℝ) inferInstance t2_cubes propertyC_cubes inferInstance F
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
    (fun x ↦ ⟨(hv x).1, (hv x).2.1.isClosed,
      aspherical_of_retraction (hv x).2.2.some (hv x).1⟩) (equiLCOmega_of_retractions hv))

/-- TBE-OP-2530 fails on a strongly countable-dimensional compactum. -/
theorem not_op2530 : ¬ GutevStronglyCountableDimUniformEquiLCOmegaSelection := by
  intro h
  have := t2_cubes
  obtain ⟨F, hl, hv, hn⟩ := exists_field_cubes
  exact hn (h Cubes ℓ¹(ℕ, ℝ) inferInstance t2_cubes strongly_countable_dimensional_cubes
    inferInstance F (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
    (fun x ↦ ⟨(hv x).1, (hv x).2.1.isClosed,
      aspherical_of_retraction (hv x).2.2.some (hv x).1⟩) (equiLCOmega_of_retractions hv))

/-- TBE-OP-2940 fails even with compact absolute extensors. -/
theorem not_op2940 : ¬ GutevCSpaceUniformEquiLaeSelection := by
  intro h
  have := t2_cubes
  obtain ⟨F, hl, hv, hn⟩ := exists_field_cubes
  exact hn (h Cubes ℓ¹(ℕ, ℝ) inferInstance t2_cubes propertyC_cubes inferInstance F
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl)
    (fun x ↦ ⟨(hv x).1, (hv x).2.1.isClosed,
      isAeMetric_of_retraction (hv x).2.2.some (hv x).1⟩) (equiLae_of_retractions hv))

end TopologyByExample.OpenProblems.Solutions.Pixley
