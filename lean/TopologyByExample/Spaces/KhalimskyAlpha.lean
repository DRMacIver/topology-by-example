/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.AlphaSelections
public import TopologyByExample.Operators.AlphaFirst
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.KhalimskyLongLine

/-!
# Countable local bases on the two-sided Khalimsky long line

At the shared origin one combines neighbourhoods from the two copies.
The α-topology keeps countable local bases since the isolated points are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.KhalimskyLongLine

private theorem closed_origin : IsClosed ({origin} : Set KhalimskyOmegaOneOpen) := by
  open KhalimskyOmegaOneOpen in
    suffices ({origin} : Set KhalimskyOmegaOneOpen) = segOpen ⊥ by
      rw [this]
      exact isClosed_segOpen KhalimskyOmegaOne.not_isOdd_bot
  rw [KhalimskyOmegaOneOpen.segOpen_eq_image, Iic_bot, image_singleton]
  rfl

/-- The wedge of two Khalimsky rays at zero is first countable. -/
theorem firstCountable : FirstCountableTopology Space :=
  (WedgeAt.firstCountableTopology_iff closed_origin closed_origin).mpr
    ⟨KhalimskyOmegaOneOpen.firstCountableTopology, KhalimskyOmegaOneOpen.firstCountableTopology⟩

/-- The nowhere dense refinement of the two-sided Khalimsky long line. -/
abbrev Refined := NowhereDenseRefinement Space

end TopologyByExample.KhalimskyLongLine
