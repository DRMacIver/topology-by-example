/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin018
public import Mathlib.Topology.Homotopy.Path

/-!
# The pinched earring over a loop

Attach a collar to a loop in a space, and then the mapping torus of
the constant self-map of the Hawaiian earring to the free rim of the collar.
Use Euclidean coordinates so that the result is a compact metric space
whenever the original space is compact metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

/-- An angle coordinate with zero and one identified. -/
def bend (r t : I) : ℝ × ℝ :=
  (r.val * t.val * (1 - t.val), r.val * t.val * (1 - t.val) * t.val)

/-- The parameter spaces before the identifications. -/
abbrev Source (K : Type) := K ⊕ (I × I) ⊕ (I × HawaiianEarring)

/-- Ambient product containing the attached space. -/
abbrev Ambient (K : Type) := K × ℝ × (ℝ × ℝ) × ℝ × ℝ

/-- The quotient parametrisation. -/
def draw : Source K → Ambient K :=
  Sum.elim (fun y ↦ (y, 0, 0, 0)) (Sum.elim
    (fun p ↦ (a p.2, p.1.val, bend p.1 p.2, 0))
    (fun p ↦ (a p.1, 1, bend 1 p.1, (1 - p.1.val) • p.2.val)))

/-- The mapping torus of the constant earring map attached along the given loop. -/
abbrev Space := ↥(range (draw a))

/-- The map onto the image. -/
def glue : Source K → Space a := rangeFactorization (draw a)

/-- The original space at height zero. -/
def base (y : K) : Space a := glue a (.inl y)

/-- Height and angular coordinates on the collar. -/
def collar (r t : I) : Space a := glue a (.inr (.inl (r,t)))

/-- Time and earring coordinates on the mapping torus. -/
def sheet (t : I) (z : HawaiianEarring) : Space a := glue a (.inr (.inr (t,z)))

/-- The free rim of the collar. -/
def rim (t : I) : Space a := collar a 1 t

theorem continuous_draw : Continuous (draw a) := by
  unfold draw bend
  exact Continuous.sumElim (by fun_prop) (Continuous.sumElim (by fun_prop) (by fun_prop))

@[fun_prop]
theorem continuous_glue : Continuous (glue a) :=
  (continuous_draw a).subtype_mk _

@[fun_prop]
theorem continuous_base : Continuous (base a) :=
  (continuous_glue a).comp continuous_inl

@[fun_prop]
theorem continuous_collar : Continuous (fun p : I × I ↦ collar a p.1 p.2) :=
  (continuous_glue a).comp (continuous_inr.comp continuous_inl)

@[fun_prop]
theorem continuous_sheet : Continuous (fun p : I × HawaiianEarring ↦ sheet a p.1 p.2) :=
  (continuous_glue a).comp (continuous_inr.comp continuous_inr)

@[fun_prop]
theorem continuous_rim : Continuous (rim a) :=
  (continuous_collar a).comp (continuous_const.prodMk continuous_id)

theorem glue_surjective : Surjective (glue a) := by
  rintro ⟨_, y, rfl⟩
  exact ⟨y, rfl⟩

instance [CompactSpace K] : CompactSpace (Space a) :=
  isCompact_iff_compactSpace.mp (isCompact_range (continuous_draw a))

theorem quotient_glue [CompactSpace K] [T2Space K] : IsQuotientMap (glue a) :=
  (continuous_glue a).isClosedMap.isQuotientMap (continuous_glue a) (glue_surjective a)

@[simp]
theorem collar_zero (t : I) : collar a 0 t = base a (a t) := by
  apply Subtype.ext
  change (_, (0 : I).val, bend 0 t, _) = (_, (0 : ℝ), (0 : ℝ × ℝ), _)
  simp [bend]

theorem collar_ends (r : I) : collar a r 1 = collar a r 0 := by
  apply Subtype.ext
  change (a 1, r.val, bend r 1, _) = (a 0, r.val, bend r 0, _)
  simp [bend]

@[simp]
theorem sheet_origin (t : I) : sheet a t HawaiianEarring.origin = rim a t := by
  apply Subtype.ext
  change (a t, (1 : ℝ), bend 1 t, (1 - t.val) • (0 : ℝ × ℝ)) =
    (a t, (1 : I).val, bend 1 t, 0)
  simp

@[simp]
theorem sheet_end (z : HawaiianEarring) : sheet a 1 z = rim a 0 := by
  apply Subtype.ext
  change (a 1, (1 : ℝ), bend 1 1, (1 - (1 : I).val) • z.val) =
    (a 0, (1 : I).val, bend 1 0, 0)
  simp [bend]

theorem rim_ends : rim a 1 = rim a 0 := collar_ends a 1

end TopologyByExample.EarringTorus
