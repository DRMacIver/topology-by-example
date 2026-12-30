/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Values
public import TopologyByExample.Spaces.ChartGood.Fixed
public import TopologyByExample.Spaces.ChartGood.BoundaryDimension
public import TopologyByExample.Spaces.ChartShrinking.Example

/-!
# Dimension, images and fixed points of Good’s Dowker manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace ChartDimension PolishSpaces

variable (h : ClubGuessingStar)

/-- The stages underlying the selected surface. -/
abbrev data := constructedStages (Classical.choice h) stationaryLevels

/-- Every map to a Hausdorff space with Gδ diagonal factors through an
open plane in the manifold and has σ-compact image. -/
theorem plane_factorization {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    (f : Space h → Y) (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    (∃ (p : ℝ × ℝ → Space h) (q : Space h → ℝ × ℝ),
      IsOpenEmbedding p ∧ Continuous q ∧ f ∘ p ∘ q = f) ∧
    IsSigmaCompact (range f) :=
  ⟨(model h).factor hf hd, (model h).sigmaCompact hf hd⟩

/-- The full surface has dimension two and needs three zero-dimensional
pieces. Its upper edge has dimension one and splits into two pieces. -/
theorem dimensions :
    CoveringDimLe (Space h) 2 ∧ ¬ DimAtMostOneSpace (Space h) ∧
    Pieces (Space h) 3 ∧ ¬ Pieces (Space h) 2 ∧
    CoveringDimLe (boundary (data h)) 1 ∧ ¬ CoveringDimLe (boundary (data h)) 0 ∧
    (∃ A : Set (boundary (data h)), ZeroDimensionalSpace A ∧
      ZeroDimensionalSpace (Aᶜ : Set (boundary (data h)))) := by
  let := GoodManifold.normalSpace h
  exact ⟨(model h).dimension, not_one _, (model h).three, not_two _,
    (model h).boundary_one, (model h).boundary_positive, (model h).boundary_pieces⟩

/-- Countably many self-homeomorphisms share a club of fixed origins. -/
theorem fixed_origins {ι : Type*} [Countable ι] (e : ι → Space h ≃ₜ Space h) :
    ∃ C : Set Index, IsClub C ∧ ∀ a : PositiveIndex, a.val ∈ C →
      ∀ i, e i (edge (data h) a icoZero) = edge (data h) a icoZero :=
  (model h).fixed_club e

/-- The three pieces witness countable dimensionality. -/
theorem countable : CountableDimensionalSpace (Space h) := (model h).three.countable

/-- The covering dimension is finite. -/
theorem finite : FiniteDimensionalSpace (Space h) := ⟨2, (dimensions h).1⟩

/-- Every cozero set has a cozero complement. -/
theorem cozero : CozeroComplementedSpace (Space h) := by
  let := GoodManifold.normalSpace h
  exact (model h).cozero

/-- Every separable metrizable image is σ-compact. -/
theorem projective : ProjectivelySigmaCompact (Space h) := (model h).projective

/-- The weakly contractible surface is not contractible. -/
theorem not_contractible : ¬ ContractibleSpace (Space h) := (model h).not_contractible

/-- No compatible uniformity is complete. -/
theorem not_dieudonne : ¬ DieudonneCompleteSpace (Space h) := (model h).not_dieudonne

/-- A horizontal copy of the open long ray precludes a small diagonal. -/
theorem not_small : ¬ SmallDiagonal (Space h) := (model h).not_small

/-- The surface admits a fixed-point-free self-map. -/
theorem not_fixedPoint : ¬ FixedPointProperty (Space h) := (model h).not_fixedPoint

/-- Every self-homeomorphism has a fixed point. -/
theorem homeomorphism_fixed : HomeomorphismFixedPointProperty (Space h) :=
  (model h).homeomorphism_fixed

end TopologyByExample.ChartGood
