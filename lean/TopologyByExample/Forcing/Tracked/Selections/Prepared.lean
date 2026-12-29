/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Prepared
public import TopologyByExample.Forcing.Tracked.Selections.Section

/-!
# Joint preparation using a guarded ultrafilter

The countably closed preparatory order retains the guard. Hence its
omitted point satisfies the product section property in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open FarRelationRows CompactPoints.Cells

variable {T : Space.{u}} {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}

theorem prepared (A : Preparation Q) (hCH : CHIn N.carrier) (hT : T.Good N.carrier)
    (hX : T.X = aleph1In N.carrier) (hc : T.Close N.carrier) (hl : Space.Stable N.carrier T.Good)
    (hH : IsGeneric Q H) (hn : NoFree (N.extend Q hH).carrier A.R)
    (g : Guard N.carrier T.B A.R A.k A.z) :
    ∃ k I, Prepared (N.extend Q hH).carrier A.R k I ∧
      Joint (N.extend Q hH).carrier T A.R k I := by
  refine prepared_of_reaches A hCH hT hc hH hn fun G hG hp hc' K hF hz hu ↦ ?_
  have ht := hl.of_closed hp hG
  exact ⟨ht, (g.extend hp hG).reaches ht
    (hX.trans (countablyClosed_aleph1In_eq N _ hp hG).symm) hc' K hF hz hu⟩

end TopologyByExample.Forcing.Tracked.Selections
