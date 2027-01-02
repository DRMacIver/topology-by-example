/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.CompactTests
public import TopologyByExample.Theorems.CountablyParacompactRelative
import TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.CompactGameBounds

/-!
# Compact bounds without regularity

Countable paracompactness gives countably compact closures. The
Lindelöf property needed to deduce compactness follows from the game.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open CoverGames CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- Countable paracompactness suffices to use compact tests in the game. -/
theorem strategic_countablyParacompact [CountablyParacompactSpace X]
    (h : Wins .compact .fin .history X) : CoversConvergence (X := X) IsCompact := by
  have : LindelofSpace X := menger_lindelof h.selection.point_finite
  exact strategic_compact h fun _ hv ↦ ⟨_,
    isClosed_closure.isLindelof.isCompact hv.isCountablyCompact_closure, subset_closure⟩

/-- Compact coherence or pseudoradiality also suffice if a Rothberger
selection is available for sequences of k-covers. -/
theorem strategic_rothberger (h : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) (hc : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X) :
    CoversConvergence (X := X) IsCompact := by
  apply strategic_compact h
  rcases hc with hK | hp
  · exact CompactBounds.of_kOne h hr
  exact CompactBounds.of_pseudoradial h hr

end TopologyByExample.Alpha.Transversal
