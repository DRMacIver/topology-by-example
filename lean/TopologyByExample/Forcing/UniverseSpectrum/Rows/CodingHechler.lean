/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
import TopologyByExample.Forcing.HechlerQSet.Model
import TopologyByExample.Forcing.TowerQSet.Model

/-!
# Coding with large bounding and covering

The Hechler stages give the two inequalities. In the first recipe a ground
splitting family survives. The second keeps a tower while raising splitting.
Both accept a parameter for Souslin's hypothesis.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.HechlerQSet.Model` and `Forcing.TowerQSet.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Hechler and avoiding stages, with optional tree stages. -/
theorem codes_hechler (sh : Bool) : (largeB true true false).Codes.{u} sh := by
  intro M hGCH hT
  obtain ⟨B, -, h⟩ := Avoid.exists_stems_extension (sh = true) M hGCH hT
  refine CodeStep.of_small rfl (B.poset B.index_top) fun G hG ↦ ?_
  obtain ⟨-, -, hs, hb, hC, hQ, hST⟩ := h G hG
  exact ⟨hST, hQ, fits_largeBC (iff_of_true rfl hs) hb hC⟩

/-- Interleaving Laver–Prikry stages raises splitting while preserving a tower. -/
theorem codes_tower (sh : Bool) : (largeB false true false).Codes.{u} sh := by
  intro M hGCH hT
  obtain ⟨B, -, h⟩ := Tower.exists_stems_extension (sh = true) M hGCH hT
  refine ⟨B.poset B.index_top, fun G hG ↦ ?_⟩
  obtain ⟨-, -, ht, hs, hb, hC, hQ, hST⟩ := h G hG
  exact ⟨hST, hQ, ht, fits_largeBC (iff_of_false Bool.false_ne_true hs) hb hC⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
