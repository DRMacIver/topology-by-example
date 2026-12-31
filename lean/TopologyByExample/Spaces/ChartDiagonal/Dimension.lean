/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Images
public import TopologyByExample.Spaces.ChartDiagonal.Pieces
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Sharp dimension and piece counts on the twisted ray manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface SpecialAronszajn ChartDimension
open scoped Cardinal

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

open PolishSpaces

/-- The matching lower bound comes from any single chart. -/
theorem cube : ∃ f : (Fin 3 → unitInterval) → Space h, IsClosedEmbedding f := by
  have := hausdorff h
  obtain ⟨x⟩ := nonempty h
  obtain ⟨V, -, -, ⟨e⟩⟩ := chart h x
  have hi : IsEmbedding (fun z : Fin 3 → unitInterval ↦ fun i ↦ (z i).val) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have he := IsEmbedding.subtypeVal.comp (e.symm.isEmbedding.comp hi)
  exact ⟨_, he.continuous.isClosedEmbedding he.injective⟩

/-- Exact covering dimension and the minimum number of pieces. -/
theorem calculation :
    CoveringDimLe (Space h) 3 ∧ ¬ CoveringDimLe (Space h) 2 ∧
    Pieces (Space h) 4 ∧ ¬ Pieces (Space h) 3 := by
  obtain ⟨_, he⟩ := cube h
  refine ⟨dimension_three h, fun hb ↦ ?_, four_pieces h, fun hp ↦ ?_⟩
  · exact not_coveringDimLe_fin_unitInterval 2 (coveringDimLe_of_isClosedEmbedding he hb)
  obtain ⟨S, hs, hc⟩ := hp.pull he.isEmbedding
  exact not_coveringDimLe_fin_unitInterval 2 (dimension_of_pieces S hs hc)

theorem finite : FiniteDimensionalSpace (Space h) := ⟨3, dimension_three h⟩

theorem countable : CountableDimensionalSpace (Space h) := (four_pieces h).countable

end

end TopologyByExample.ChartDiagonal
