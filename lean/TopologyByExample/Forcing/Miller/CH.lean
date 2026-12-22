/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CH
public import TopologyByExample.Forcing.Miller.ChainCondition

/-!
# CH below the last stage of the Miller iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Every stage strictly below ω₂ of the countable support iteration of
Miller forcing over a model of CH still satisfies CH. -/
theorem millerIter_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (millerIterSpec M) (ZFSet.mem_insert_of_mem _ hα)) G) :
    CHIn (M.extend _ hG).carrier :=
  csIter_ch _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hα hG

end TopologyByExample.Forcing
