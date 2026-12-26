/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Spaces.WidelyConnected.Large

/-!
# Bellamy's question on the sizes of widely connected spaces

Apply a variant of Lipham's construction from *Large widely-connected spaces*
(arXiv:1611.02303) to an infinite cardinal above the given bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-3327. Widely connected Tychonoff spaces have no cardinal bound. -/
theorem bellamyWidelyConnectedArbitrarilyLargeCard :
    Opit2Ch18To37.BellamyWidelyConnectedArbitrarilyLargeCard := by
  intro κ
  obtain ⟨W, t, h₁, h₂, h₃, h₄, h₅⟩ := LiphamLarge.exists_cardinal (le_max_left ℵ₀ κ)
  refine ⟨W, t, h₁, h₂, h₃, ?_, ?_⟩
  · rw [h₄]
    exact (le_max_right _ _).trans (cantor _).le
  · exact fun S hc hn ↦ WidelyConnectedSpace.dense_of_preconnected S hc.isPreconnected
      hn.not_subsingleton

end TopologyByExample.OpenProblems.Solutions
