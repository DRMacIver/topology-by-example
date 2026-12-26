/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.TailFanSelection

/-!
# A large-weight ω-Menger space with a Gδ diagonal under CH

Use a fan whose columns dominate any given function with countably many exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- A fan with dominating column heights witnesses TBE-OP-11406 under CH. -/
theorem op11406_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.RankedTriple0632 := by
  obtain ⟨w, hw⟩ := TailFan.exists_dominating hCH
  exact ⟨TailFan.Space w, inferInstance, TailFan.gdeltaDiagonal w,
    (TailFan.omegaRothberger hw).finite, TailFan.not_weightAtMostContinuum w⟩

end TopologyByExample.OpenProblems.Resolved
