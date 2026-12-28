/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Accurate
public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierIteration
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Safe

/-!
# Moving a generic prefix to the earlier preparation

Given a generic for a ccc iteration through a cut, the same filter is
generic for the iteration computed in the earlier preparation. After
extending both models by that filter, the larger extension preserves
the smaller model's countable sets of old elements and the chain
condition of its ccc forcings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open CapturePatterns

variable {M N : CTM.{u}} {G H : Set ZFSet.{u}} {D E F f : ZFSet.{u}}

/-- Transport both genericity and accuracy across an identified lift. -/
theorem ClosedOver.after_eq {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (h : ClosedOver M N) (e : Q = P.lift h.fixed.sub)
    (hc : HasCCC N.carrier Q) (hh : IsGeneric Q H) :
    ∃ hh' : IsGeneric P H, Accurate (M.extend _ hh').carrier (N.extend _ hh).carrier := by
  subst Q
  exact ⟨IsGeneric.of_lift hh, h.after (down_ccc h.fixed hc) hh⟩

/-- The smaller iteration, the exact same filter, and the resulting accuracy. -/
theorem Division.after (d : Division M.carrier D E F)
    (hg : IsGeneric (prep d.whole true) G) (ho : D.IsOrdinal) (he : E.IsOrdinal)
    (I : (widePlan hg ho).Iter f E) (hf : restrict f E ∈ (d.earlier hg).carrier)
    (hc : HasCCC (M.extend _ hg).carrier I.poset) (hh : IsGeneric I.poset H) :
    ∃ hh' : IsGeneric (d.earlierIter hg ho he I hf).poset H,
      Accurate ((d.earlier hg).extend _ hh').carrier ((M.extend _ hg).extend _ hh).carrier :=
  (d.over hg).after_eq (d.poset_eq_lift hg ho he I hf) hc hh

end TopologyByExample.Forcing.CaptureWide
