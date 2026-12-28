/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.ChainRule
public import TopologyByExample.Forcing.Capture.Iteration.Basic.InclusionQuotient
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideLink
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Successor
public import TopologyByExample.Forcing.Model.Elements

/-!
# Chain condition and extensions of covered iterations

The countable chain condition can be checked on a presentation chosen
separately in each prefix extension. The same choice identifies the
models obtained after the successor step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

/-- A map lifting common lower bounds reflects compatibility. -/
theorem DenseMap.ccc {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    {π : ZFSet.{u} → ZFSet.{u}} (D : DenseMap P Q π) (hc : HasCCC V Q) : HasCCC V P := by
  refine hc.of_relation D.graph (fun _ h ↦ ⟨_, D.mem _ h, h, rfl⟩) ?_
  rintro p hp q hq _ _ _ _ ⟨_, rfl⟩ ⟨_, rfl⟩ ⟨t, _, htp, htq⟩
  obtain ⟨r, hrp, hrq, _⟩ := D.common hp hq htp htq
  exact ⟨_, hrp.mem_left, hrp, hrq⟩

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f X p q t : ZFSet.{u}} {I : C.Iter f (insert j j)}
  {hg : IsGeneric I.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}

/-- Chain condition at a cut, using the usual quotient by a complete embedding. -/
theorem Iter.ccc_of_quotient {i j : ZFSet.{u}} (J : C.Iter f j) (I : C.Iter f i)
    (hi : i ⊆ j) (hc : HasCCC M.carrier I.poset)
    (hq : ∀ G, ∀ hg : IsGeneric I.poset G, HasCCC (M.extend _ hg).carrier (J.quotient I hg)) :
    HasCCC M.carrier J.poset := by
  apply (J.inclusion I hi).hasCCC_of_quotient hc
  intro G hg
  rw [← J.quotient_eq_inclusion I hi hg]
  exact hq G hg

namespace GuideLink

variable {W : I.prev.poset.Name} (B : GuideLink I W X)
include B

theorem ccc (hc : HasCCC M.carrier I.prev.poset)
    (hq : ∀ G, ∀ hg : IsGeneric I.prev.poset G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
      GuideCover Q C.indices (W.eval hg) ∧ HasCCC (M.extend _ hg).carrier Q) :
    HasCCC M.carrier I.poset := by
  refine I.ccc_of_quotient I.prev (subset_insert_self _) hc fun G hg ↦ ?_
  obtain ⟨_, h, hcc⟩ := hq G hg
  exact (B.lastMap hg h).dense.ccc hcc

variable {H : Set ZFSet.{u}} (hh : IsGeneric I.poset H)
  {S : ForcingPoset (M.extend _ (I.prev_generic hh)).carrier}
  (h : GuideCover S C.indices (W.eval (I.prev_generic hh)))

/-- The last generic for the chosen presentation. -/
theorem generic : IsGeneric S ((B.lastMap (I.prev_generic hh) h).dense.image H) :=
  (B.lastMap (I.prev_generic hh) h).dense.image_generic
    (I.quotient_generic I.prev (subset_insert_self j) hh)

/-- The successor extension is exactly the extension by the last generic. -/
theorem extension :
    (M.extend _ hh).carrier =
      ((M.extend _ (I.prev_generic hh)).extend _ (B.generic hh h)).carrier :=
  (I.quotient_extension I.prev (subset_insert_self j) hh).trans
    ((B.lastMap (I.prev_generic hh) h).dense.extension
      (I.quotient_generic I.prev (subset_insert_self j) hh))

end GuideLink

end Plan

end TopologyByExample.Forcing.CaptureIteration
