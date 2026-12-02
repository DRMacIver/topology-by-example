/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldInducedOrigins

/-!
# Recovering the ordinal profile from the surface

Continuous longitude, lower-rank origin neighborhoods and the actual compact
fibre-tail convergence produce the required ordinal profile on the induced
origin topology. Only the singleton fibre head is needed for the ladder-tail
condition. The profile therefore records the constructed geometry directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Geometric controls sufficient to recover the actual ordinal origin topology. -/
structure InducedOriginControl (D : StageData) (G : ClubGuessingStarSequence)
    (S : StationaryLevels) : Prop where
  /-- The actual longitude is continuous. -/
  longitudeContinuous : Continuous (fun p : D.Space ↦ longitude p)
  /-- Every origin has an ambient neighborhood meeting only itself and lower ranks. -/
  lowerNeighbourhood : ∀ a : PositiveIndex, ∃ V : Set D.Space,
    IsOpen V ∧ (show D.Space from origin a) ∈ V ∧
      ∀ b : PositiveIndex, (show D.Space from origin b) ∈ V →
        b = a ∨ S.level b.val < S.level a.val
  /-- The selected compact old fibre heads converge to the actual new origin. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (show D.Space from origin (positiveLimit G a)), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (fun t : Fibre ↦ (fibrePoint (positiveLadder G a j) t : D.Space)) '' K ⊆ U

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

include H

/-- Ambient lower-rank neighborhoods induce the required neighborhoods on the ordinal carrier. -/
theorem exists_lower_neighbourhood (a : D.OriginOrdinals) :
    ∃ U : Set D.OriginOrdinals, IsOpen U ∧ a ∈ U ∧
      ∀ b ∈ U, b = a ∨ S.level b < S.level a := by
  by_cases ha : a = zero
  · subst a
    exact ⟨{zero}, D.isClopen_originZero.isOpen, rfl, fun b hb ↦ Or.inl hb⟩
  · have hapos : zero < (a : Index) := lt_of_le_of_ne (zero_le a) (Ne.symm ha)
    obtain ⟨V, hV, haV, hVl⟩ := H.lowerNeighbourhood ⟨a, hapos⟩
    refine ⟨D.positiveVal '' (D.literalOrigin ⁻¹' V),
      D.isOpenEmbedding_positiveVal.isOpenMap _
        (hV.preimage D.isEmbedding_literalOrigin.continuous),
      ⟨⟨a, hapos⟩, haV, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    rcases hVl b hb with h | h
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr h

/-- Compact-tail convergence gives ordinary convergence of selected ladder origins. -/
theorem origin_tail (a : LimitStage) {V : Set D.Space} (hV : IsOpen V)
    (haV : (show D.Space from origin (positiveLimit G a)) ∈ V) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (show D.Space from origin (positiveLadder G a j)) ∈ V := by
  obtain ⟨k, hk⟩ := H.compactTail a {icoZero} isCompact_singleton V (hV.mem_nhds haV)
  exact ⟨k, fun j hj hlev ↦ hk j hj hlev ⟨icoZero, rfl, rfl⟩⟩

/-- Every induced ordinal neighborhood contains the selected ladder tail. -/
theorem ladder_tail (a : LimitStage) (U : Set D.OriginOrdinals)
    (hU : IsOpen U) (haU : (a.val : D.OriginOrdinals) ∈ U) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        ((G.ladder a).point (j + 1) : D.OriginOrdinals) ∈ U := by
  obtain ⟨V, hV, htrace⟩ := D.exists_open_origin_trace hU
  have haV : (show D.Space from origin (positiveLimit G a)) ∈ V := by
    change (positiveLimit G a : D.PositiveOrigins) ∈ D.literalOrigin ⁻¹' V
    rw [htrace]
    exact haU
  obtain ⟨k, hk⟩ := H.origin_tail a hV haV
  refine ⟨k, fun j hj hlev ↦ ?_⟩
  change (positiveLadder G a j : D.PositiveOrigins) ∈ D.positiveVal ⁻¹' U
  rw [← htrace]
  exact hk j hj hlev

/-- The ordinal profile of the actual origin subspace, with an isolated zero adjoined. -/
def profile : OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace D.OriginOrdinals)
  initialClopen := D.isClopen_originInitial H.longitudeContinuous
  lowerNeighbourhood := H.exists_lower_neighbourhood
  ladderTail := H.ladder_tail

end InducedOriginControl

end TopologyByExample.GoodManifold
