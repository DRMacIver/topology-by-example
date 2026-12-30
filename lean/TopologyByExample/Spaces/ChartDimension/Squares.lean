/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDimension.Lower
public import TopologyByExample.Theorems.ChartDimension.Euclidean

/-!
# Sharp lower bounds from the central fibre and the initial chart

Each central fibre contains a nonconstant path. Each upper chart
contains a closed square. Restriction to this square also rules out
a cover by two zero-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

namespace Rudin

open ChartLoops.Rudin RudinManifold RudinManifold.Panel PolishSpaces TopologicalSpace

variable {X : Type} [TopologicalSpace X] (A : Atlas X)

private def unit : unitInterval → I := RudinDiagonal.height.symm ∘ Subtype.val

private theorem unit_embedding : IsEmbedding unit :=
  RudinDiagonal.height.symm.toHomeomorph.isEmbedding.comp IsEmbedding.subtypeVal

/-- The lower square contains a nonconstant path in a single fibre. -/
theorem central_path :
    ∃ f : unitInterval → lowerPart A, Continuous f ∧ f 0 ≠ f 1 := by
  let g := A.chart (stage mid) ∘ Prod.mk mid ∘ unit
  have hg : IsEmbedding g := (A.open_chart _).isEmbedding.comp
    ((isEmbedding_prodMkRight mid).comp unit_embedding)
  have hm (x : unitInterval) : g x ∈ lowerPart A := by
    change (A.raw (A.chart (stage mid) (mid, unit x))).below = true
    rw [A.lower, A.raw.apply_symm_apply]
    rfl
  exact ⟨fun x ↦ ⟨g x, hm x⟩, hg.continuous.subtype_mk _,
    fun h ↦ zero_ne_one (hg.injective (congrArg Subtype.val h))⟩

/-- The lower square cannot have covering dimension zero. -/
theorem lower_nonzero [T1Space X] : ¬ CoveringDimLe (lowerPart A) 0 := by
  intro h
  obtain ⟨f, hf, hn⟩ := central_path A
  obtain ⟨S, hs, h₀, h₁⟩ := split_zero h (isClosed_singleton (x := f 0))
    (isClosed_singleton (x := f 1)) (disjoint_singleton.mpr hn)
  have he : f ⁻¹' S = Set.univ := (hs.preimage hf).eq_univ ⟨0, h₀ (mem_singleton _)⟩
  exact h₁ (mem_singleton _) (he.symm.subset (mem_univ 1))

/-- The ordinary upper square is a Euclidean subspace. -/
theorem upper_euclidean :
    ∃ f : ((lowerPart A)ᶜ : Set X) → Fin 2 → ℝ, IsEmbedding f := by
  rw [upper_range]
  have hd : IsEmbedding (Prod.map (Subtype.val : I → ℝ) (Subtype.val : I → ℝ)) :=
    IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  exact ⟨_, _root_.Homeomorph.finTwoArrow.symm.isEmbedding.comp (hd.comp
    (A.open_chart ⊥).isEmbedding.toHomeomorph.symm.isEmbedding)⟩

include A in
/-- A closed embedded square in the surface. -/
theorem square [T2Space X] :
    ∃ f : unitInterval × unitInterval → X, IsClosedEmbedding f := by
  have hf := (A.open_chart ⊥).isEmbedding.comp (unit_embedding.prodMap unit_embedding)
  exact ⟨_, hf.continuous.isClosedEmbedding hf.injective⟩

include A in
/-- Closed subspaces inherit a covering dimension bound of one. -/
theorem not_one [T2Space X] : ¬ DimAtMostOneSpace X := by
  intro h
  obtain ⟨_, hf⟩ := square A
  exact not_dimAtMostOneSpace_unitInterval_sq (dimAtMostOneSpace_of_isClosedEmbedding hf)

include A in
/-- A decomposition into only two pieces would give the square
covering dimension at most one. -/
theorem not_two [T2Space X] : ¬ Pieces X 2 := by
  intro h
  obtain ⟨_, hf⟩ := square A
  obtain ⟨S, hs, hc⟩ := h.pull hf.isEmbedding
  exact not_dimAtMostOneSpace_unitInterval_sq ⟨dimension_of_pieces S hs hc⟩

end Rudin

end TopologyByExample.ChartDimension
