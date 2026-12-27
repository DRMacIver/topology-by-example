/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InteriorEmbeddings
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Maps to the plane admitting a section near infinity

A section over the exterior of a disc both produces a continuous
self-map increasing the radius and embeds every compact planar
space. These consequences concern the topology of the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {f : X → ℂ}

/-- A continuous map to the plane admitting a section outside
some closed disc. -/
def HasExteriorSection (f : X → ℂ) : Prop :=
  Continuous f ∧ ∃ R : ℝ, ∃ s : C(↥{z : ℂ | R < ‖z‖}, X), ∀ z, f (s z) = z.val

namespace HasExteriorSection

/-- Move points outwards along the positive real axis in the base,
then use the section. -/
theorem exists_increasing (h : HasExteriorSection f) :
    ∃ g : C(X, X), ∀ x, ‖f x‖ < ‖f (g x)‖ := by
  obtain ⟨hf, R, s, hs⟩ := h
  let t (x : X) := ‖f x‖ + |R| + 1
  have ht (x : X) : ‖(t x : ℂ)‖ = t x := by
    rw [Complex.norm_real, Real.norm_of_nonneg]
    unfold t
    positivity
  have hg (x : X) : R < ‖(t x : ℂ)‖ := by
    rw [ht]
    unfold t
    linarith [le_abs_self R, norm_nonneg (f x)]
  let g : C(X, ↥{z : ℂ | R < ‖z‖}) :=
    ⟨fun x ↦ ⟨t x, hg x⟩, (Complex.continuous_ofReal.comp
      ((hf.norm.add continuous_const).add continuous_const)).subtype_mk _⟩
  refine ⟨s.comp g, fun x ↦ ?_⟩
  rw [ContinuousMap.comp_apply, hs]
  change ‖f x‖ < ‖(t x : ℂ)‖
  rw [ht]
  unfold t
  linarith [abs_nonneg R]

/-- A map with a section near infinity precludes the fixed-point property. -/
theorem not_fixedPointProperty (h : HasExteriorSection f) : ¬FixedPointProperty X := by
  obtain ⟨g, hg⟩ := h.exists_increasing
  intro hfix
  obtain ⟨x, hx⟩ := hfix.out _ g.continuous
  exact lt_irrefl _ (show ‖f x‖ < ‖f x‖ by simpa only [hx] using hg x)

/-- The source of a map with a section near infinity is noncompact. -/
theorem not_compactSpace (h : HasExteriorSection f) : ¬CompactSpace X := by
  rintro hc
  obtain ⟨hf, R, s, hs⟩ := h
  obtain ⟨r, hr⟩ := (isCompact_range hf).isBounded.exists_norm_le
  obtain ⟨z, hz⟩ := NormedSpace.exists_lt_norm ℝ ℂ (max r R)
  exact (max_lt_iff.mp hz).1.not_ge (hr z ⟨s ⟨z, (max_lt_iff.mp hz).2⟩, hs _⟩)

/-- A section over a nonempty open plane set suffices to exclude
dimension at most one in any Hausdorff source. -/
theorem not_dimAtMostOneSpace [T2Space X] (h : HasExteriorSection f) :
    ¬DimAtMostOneSpace X := by
  obtain ⟨-, R, s, hs⟩ := h
  obtain ⟨z, hz⟩ := NormedSpace.exists_lt_norm ℝ ℂ R
  have hu : (interior {w : ℂ | R < ‖w‖}).Nonempty := by
    have ho : IsOpen {w : ℂ | R < ‖w‖} := isOpen_lt continuous_const continuous_id.norm
    rw [ho.interior_eq]
    exact ⟨z, hz⟩
  obtain ⟨g, hg⟩ := exists_closedEmbedding_square_of_nonempty_interior hu
  have hi : Injective s := fun x y he ↦ Subtype.ext (by rw [← hs, ← hs, he])
  intro
  exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding
      ((s.continuous.comp hg.continuous).isClosedEmbedding (hi.comp hg.injective)))

end HasExteriorSection

end TopologyByExample
