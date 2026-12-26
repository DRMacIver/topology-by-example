/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Alternative
public import TopologyByExample.Forcing.Capture.Steps.Branch.Absolute
public import TopologyByExample.Forcing.Capture.Steps.Wide.ChoiceTransfer
public import TopologyByExample.Forcing.Boolean.ChangeGround.GroundPoint

/-!
# Preserving the resolution of a tree request

Use the smaller prefix extension as the origin of the request. If
the same forcing is used in the two extensions, ccc in the larger
one, its generic extensions have the same first uncountable ordinal.
Either way of resolving the request therefore still works. In the
tree case accuracy also transfers preservation of the trace chain
condition, since region forcing preserves countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel CaptureTraces CaptureStart CaptureWide

variable {V W : CTM.{u}} {P : ForcingPoset V.carrier} {Q : ForcingPoset W.carrier}
  {Ω π T X : ZFSet.{u}}

/-- A resolution over the original prefix suffices after the change of
ground, for either choice of iterand. -/
theorem Resolved.lift (h : FixedCounts V.carrier W.carrier)
    (he : Q = P.lift h.sub) (hc : HasCCC W.carrier Q)
    (hr : ∀ G, ∀ hg : IsGeneric P G, Resolved V.carrier (V.extend _ hg).carrier T) :
    ∀ G, ∀ hg : IsGeneric Q G, Resolved V.carrier (W.extend _ hg).carrier T := by
  subst Q
  intro G hg
  have hf := h.after_ccc hc hg
  exact (hr _ hg.of_lift).mono hf.sub hf.aleph1

/-- If the tree preserves the trace chain condition, it still does so
when used over the larger prefix extension. -/
theorem Tall.trace_lift (J : Tall V.carrier Ω π) (a : Accurate V.carrier W.carrier)
    (hx : X ∈ V.carrier)
    (ht : ∀ G, ∀ hg : IsGeneric J.poset G, TraceCCC (V.extend _ hg).carrier X)
    (K : Tall W.carrier Ω π) :
    ∀ G, ∀ hg : IsGeneric K.poset G, TraceCCC (W.extend _ hg).carrier X := by
  have he : K.poset = J.poset.lift a.sub := order_eq a.toFixedCounts J.levels K.levels
  have hf : ∀ G, ∀ hg : IsGeneric K.poset G,
      FixedCounts W.carrier (W.extend _ hg).carrier := fun _ hg ↦ K.fixed hg
  rw [he] at hf ⊢
  exact fun _ hg ↦ a.trace_after J.ccc hx (fun _ hg ↦ J.fixed hg) ht hg (hf _ hg)

end TopologyByExample.Forcing.CaptureBranch
