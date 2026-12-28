/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Transfer.GuideTableLift
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideChain
import TopologyByExample.Forcing.Capture.Frame.Start.FixedAfter
import TopologyByExample.Forcing.Capture.Steps.Transfer.ChoiceTransfer

/-!
# Realizing a guide table inside the successor extension

The table and its row are computed over the earlier preparation. Fix
any successor generic over a larger preparation using this row. In the
earlier prefix extension choose any ccc order realizing the named guide
cover. The successor extension contains an extension by that order and
agrees with it on the countable subsets of its sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.GuideTable

open TransitiveModel CapturePatterns CaptureStart CaptureWide Plan

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {W : P.Name}
  {wide : Bool} {B : Plan N.carrier wide} {i y g X : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- A realization of the named guide cover gives an intermediate
generic extension even when the row is used over a larger model. -/
theorem realizes (h : GuideTable P W X wide) (hs : W.SmallRows (letters M.carrier wide))
    (he : y = row M.carrier P.P P.le X wide)
    (J : B.Iter g (insert i i)) (c : Comparison P J.prev.poset) (eq : apply g i = y)
    (hh : IsGeneric J.poset H)
    {Q : ForcingPoset (M.extend _ (c.ground (J.prev_generic hh))).carrier}
    (hQ : GuideCover Q (letters M.carrier wide) (W.eval (c.ground (J.prev_generic hh))))
    (hc : HasCCC (M.extend _ (c.ground (J.prev_generic hh))).carrier Q) :
    ∃ K, ∃ hk : IsGeneric Q K, FixedCounts
      ((M.extend _ (c.ground (J.prev_generic hh))).extend _ hk).carrier
      (N.extend _ hh).carrier := by
  have hg := J.prev_generic hh
  have a := c.accurate hg
  have hQ' : GuideCover (Q.lift a.sub) B.indices ((c.name W).eval hg) := by
    change GuideCover _ (letters N.carrier wide) _
    rw [letters_eq c.over.fixed.aleph1, c.eval_name]
    exact hQ.lift a.sub
  obtain ⟨t, hy⟩ := c.guide_row h hs he
  have L : GuideLink J (c.name W) X := ⟨t, eq.trans hy⟩
  have hk := L.generic hh hQ'
  refine ⟨_, hk.of_lift, ?_⟩
  rw [L.extension hh hQ']
  exact a.toFixedCounts.after_ccc (a.ccc hc) hk

end TopologyByExample.Forcing.CaptureIteration.GuideTable
