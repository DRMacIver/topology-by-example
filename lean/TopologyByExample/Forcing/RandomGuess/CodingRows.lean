/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.LastModel
public import TopologyByExample.Forcing.RandomGuess.RowFusion
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows

/-!
# Row preservation alongside coding tasks

To preserve escaping pairs in the whole iteration, it suffices to check the companion iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess.CodingGround

open TransitiveModel ProperIteration TrivialInPowerRows

/-- The coding forcing preserves all rows, so a companion need only preserve the pairs. -/
theorem supplies_escape {M : CTM.{u}} (D : CodingGround M) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
    {T : CSIterSpec M (aleph2In M.carrier)}
    (hT : Supplies T fun N Q ↦ KeepsEscape N.carrier Q) :
    Supplies (D.spec hb T) fun N Q ↦ KeepsEscape N.carrier Q :=
  D.supplies hb hT fun _ hN _ hY ↦ (rowPreserving_codePoset D.ground hN hY).keepsEscape

end TopologyByExample.Forcing.RandomGuess.CodingGround
