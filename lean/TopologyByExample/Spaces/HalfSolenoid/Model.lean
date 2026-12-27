/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Group
public import TopologyByExample.Spaces.ArcFibres.Levels

/-!
# Collapsing the end fibres over the seam of the circle

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

/-- An interval decomposed into pseudo-arcs, before the seam identifications. -/
abbrev M := ArcFibres.Space

/-- Pairs with a matching zeroth coordinate. -/
abbrev Pair := {p : S × M // charAt 0 p.1 = angle (ArcFibres.height p.2)}

instance : CompactSpace Pair :=
  isCompact_iff_compactSpace.mp (isClosed_eq ((charAt 0).continuous.comp continuous_fst)
    (continuous_angle.comp (continuous_subtypeVal.comp
      (ArcFibres.height_continuous.comp continuous_snd)))).isCompact

/-- The first entry of a pair. -/
abbrev base (p : Pair) : S := p.val.1

/-- The second entry of a pair. -/
abbrev point (p : Pair) : M := p.val.2

/-- Height of the second entry. -/
abbrev ht (p : Pair) : I := ArcFibres.height (point p)

@[fun_prop]
theorem continuous_base : Continuous base := continuous_subtypeVal.fst

@[fun_prop]
theorem continuous_point : Continuous point := continuous_subtypeVal.snd

@[fun_prop]
theorem continuous_ht : Continuous ht := ArcFibres.height_continuous.comp continuous_point

theorem compatible (p : Pair) : charAt 0 (base p) = angle (ht p) := p.property

theorem seam (p : Pair) : charAt 0 (base p) = 1 ↔ ht p = 0 ∨ ht p = 1 := by
  rw [compatible, seam_iff]

/-- The scalar is positive except at the two ends. -/
def scale (t : I) : ℝ := t.val * (1 - t.val)

theorem scale_eq (p : Pair) : scale (ht p) = 0 ↔ charAt 0 (base p) = 1 := by
  rw [seam, scale, mul_eq_zero, sub_eq_zero]
  exact or_congr ⟨fun h ↦ Subtype.ext h, fun h ↦ by rw [h]; rfl⟩
    ⟨fun h ↦ Subtype.ext h.symm, fun h ↦ by rw [h]; rfl⟩

/-- Realise the identifications inside a metrizable Hausdorff product. -/
def encode (p : Pair) : S × (ℕ → ℝ) :=
  (base p, fun n ↦ scale (ht p) * (ArcFibres.coord n (point p)).val)

theorem continuous_encode : Continuous encode := by
  refine continuous_base.prodMk (continuous_pi fun n ↦ ?_)
  exact (((continuous_subtypeVal.comp continuous_ht).mul
    (continuous_const.sub (continuous_subtypeVal.comp continuous_ht))).mul
    (continuous_subtypeVal.comp ((ArcFibres.coord n).continuous.comp continuous_point)))

/-- The compactum obtained after the identifications. -/
abbrev Space := range encode

instance : CompactSpace Space :=
  isCompact_iff_compactSpace.mp (isCompact_range continuous_encode)

/-- The collapse map to the compactum. -/
def collapse : Pair → Space := rangeFactorization encode

@[fun_prop]
theorem continuous_collapse : Continuous collapse := continuous_encode.rangeFactorization

theorem collapse_onto : Surjective collapse := rangeFactorization_surjective

/-- The map to the solenoid. -/
def proj (x : Space) : S := x.val.1

@[fun_prop]
theorem continuous_proj : Continuous proj := continuous_subtypeVal.fst

@[simp]
theorem proj_collapse (p) : proj (collapse p) = base p := rfl

end TopologyByExample.HalfSolenoid
