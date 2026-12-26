/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelIntegerPair
public import TopologyByExample.Spaces.MichaelImages

/-!
# Two ω-Rothberger Michael modifications with non-Menger product

Under CH choose the two generic sets with full sumset. Addition
then gives a continuous surjection from the product of the
modifications onto integer sequence space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open CoverGames Cardinal

/-- Full sumset sends the product onto integer sequence space. -/
theorem product_not_menger {A B D E : Set (ℕ → ℤ)} (h : FullSum A B) :
    ¬Wins .point .fin .sequence (Space D A × Space E B) := by
  apply not_menger_of_surjective
    ((continuous_out.comp continuous_fst).add (continuous_out.comp continuous_snd))
  intro b
  obtain ⟨x, hx, y, hy, he⟩ := h b
  exact ⟨(point x (.inr hx), point y (.inr hy)), he⟩

/-- Neither the ω-Rothberger property nor even Menger survives this product. -/
theorem pair_product (hCH : continuum.{0} = aleph 1) :
    Wins .omega .one .sequence LeftSpace ∧ Wins .omega .one .sequence RightSpace ∧
    ¬Wins .point .fin .sequence (LeftSpace × RightSpace) :=
  ⟨(pair_selections hCH).1, (pair_selections hCH).2, product_not_menger (pair_sum hCH)⟩

/-- The enlarged special Luzin set has full sumset in the ambient space. -/
theorem special_full (hCH : continuum.{0} = aleph 1) : FullPair special :=
  ⟨id, continuous_id, special_sum hCH⟩

end TopologyByExample.MichaelModification
