/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates

/-!
# The coordinate plane in a strip chart

Use the first two coordinates to include the plane in the ambient
space. Planar sets on finitely many lines have the chart line
condition, and compact subsets of the plane lie in the span of
the two chosen directions in the unsplit coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {e : Space n → X}
local notation "D" => (Fin 2 → ℝ)
local notation "V" => (Fin (2 + n) → ℝ)

/-- The linear inclusion with zero transverse coordinates. -/
@[expose] def planar (n : ℕ) : D →ₗ[ℝ] Space n where
  toFun p := (p 0, p 1, 0)
  map_add' _ _ := by simp
  map_smul' _ _ := by simp

theorem planar_continuous (n : ℕ) : Continuous (planar n) :=
  (continuous_apply 0).prodMk ((continuous_apply 1).prodMk continuous_const)

theorem planar_injective (n : ℕ) : Function.Injective (planar n) := by
  intro x y h
  exact (LinearEquiv.finTwoArrow ℝ ℝ).injective
    (Prod.ext (congrArg (fun z : Space n ↦ z.1) h)
      (congrArg (fun z : Space n ↦ z.2.1) h))

/-- The parametrisation of the coordinate plane in the given chart. -/
@[expose] def plane (e : Space n → X) : D → X := e ∘ planar n

theorem plane_continuous (he : IsOpenEmbedding e) : Continuous (plane e) :=
  he.continuous.comp (planar_continuous n)

theorem plane_injective (he : IsOpenEmbedding e) : Function.Injective (plane e) :=
  he.injective.comp (planar_injective n)

/-- The image of a compact planar grid is on chart lines. -/
theorem plane_lines (he : IsOpenEmbedding e) {S : Set D}
    (hs : IsCompact S) (hl : OnLines S) :
    OnChartLines (2 + n) (plane e ∘ ((↑) : S → D)) := by
  let := isCompact_iff_compactSpace.mp hs
  apply OnChartLines.of_linear_chart (splitAxes n).symm he
    ((planar_continuous n).comp continuous_subtypeVal)
    ((planar_injective n).comp Subtype.val_injective)
  rw [range_comp, Subtype.range_coe]
  exact hl.linear_image _

/-- Express a compact subset of the coordinate plane as a compact
planar set in the original finite power. -/
theorem plane_compact (he : IsOpenEmbedding e) {K : Set X}
    (hk : IsCompact K) (hs : K ⊆ range (plane e)) :
    ∃ L : Set V, IsCompact L ∧
      (∀ x ∈ L, x ∈ Submodule.span ℝ ({horizontal n, vertical n} : Set V)) ∧
      (e ∘ splitAxes n) '' L = K := by
  let f := e ∘ splitAxes n
  have hf : IsOpenEmbedding f := he.comp (splitAxes n).toHomeomorph.isOpenEmbedding
  have h (y) (hy : y ∈ K) : ∃ p : D, f ((splitAxes n).symm (planar n p)) = y := by
    obtain ⟨p, rfl⟩ := hs hy
    exact ⟨p, congrArg e ((splitAxes n).apply_symm_apply _)⟩
  have heq : f '' (f ⁻¹' K) = K := by
    refine image_preimage_eq_of_subset fun y hy ↦ ?_
    obtain ⟨p, hp⟩ := h y hy
    exact ⟨_, hp⟩
  refine ⟨f ⁻¹' K, hf.isEmbedding.isCompact_iff.mpr (heq.symm ▸ hk), fun x hx ↦ ?_, heq⟩
  obtain ⟨p, hp⟩ := h _ hx
  rw [← hf.injective hp]
  exact in_plane _ _ _

end TopologyByExample.FixedPointIndex.ChartStrip
