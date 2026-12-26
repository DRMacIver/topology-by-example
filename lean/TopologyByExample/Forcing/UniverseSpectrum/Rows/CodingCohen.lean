/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Keeping a small nonmeagre set in the coding extension

The Cohen sequence supplied by the preparation continues to escape the
relevant tests. Its range remains nonmeagre.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Keep the actual iteration and its preservation facts so other
observations can be made in precisely the same extension. -/
theorem Prepared.cohenBook {M₀ M : CTM.{u}} {d : EscapeData.{u}}
    (h : Prepared M₀ M d) (sh : Bool) :
    ∃ B : Book M, B.Ready d (ZFSet.prod rndBinSeqs d.F) sh ∧
      B.Tame d (ZFSet.prod rndBinSeqs d.F) ∧
      (splitBD true true false).CodeAt (M := M) sh (B.poset B.index_top) := by
  obtain ⟨B, hr, hTame, hB⟩ := h.exists_tame_book sh
  refine ⟨B, hr, hTame, h.codeAt hr
    (h.isCountableIn_prod_finite rndBinSeqs_mem isCountableIn_rndBinSeqs) fun G hG ↦ ?_⟩
  obtain ⟨hn, hT⟩ := hB G hG
  exact ⟨iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn),
    meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn,
    iff_of_false Bool.false_ne_true (not_not_intro hn), hT⟩

/-- Coding over Cohen with small bounding, splitting and uniformity. -/
theorem codes_cohen (sh : Bool) : (splitBD true true false).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨_, _, _, hc⟩ := h.cohenBook sh
  exact hc.step

end TopologyByExample.Forcing.UniverseProfile.Pattern
