/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Successor
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideChain
public import TopologyByExample.Forcing.Capture.Steps.Fan.Centred

/-!
# The successor chain condition for both kinds of row

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

/-- The countable chain condition pulls back along a dense map which
lifts common lower bounds. -/
theorem dense_ccc {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    {π : ZFSet.{u} → ZFSet.{u}} (D : DenseMap P Q π) (hc : HasCCC V Q) : HasCCC V P :=
  D.ccc hc

/-- A ccc prefix with a ccc quotient gives the chain condition at the
next stage. -/
theorem successor_ccc (I : C.Iter f (insert j j)) (hc : HasCCC M.carrier I.prev.poset)
    (h : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      HasCCC (M.extend _ hg).carrier (I.quotient I.prev hg)) : HasCCC M.carrier I.poset :=
  I.ccc_of_quotient I.prev (sub_succ j) hc h

/-- Tree stages have the countable chain condition. -/
theorem Link.ccc {I : C.Iter f (insert j j)} (B : Link I U X) : HasCCC M.carrier I.poset :=
  successor_ccc I B.table.tree.ccc fun _ hg ↦ dense_ccc (B.dense hg) (B.system hg).ccc

/-- The analogous chain condition at a fan stage. -/
theorem fan_ccc {I : C.Iter f (insert j j)} (B : Plan.Link I m U X)
    (hc : HasCCC M.carrier I.prev.poset) : HasCCC M.carrier I.poset :=
  successor_ccc I hc fun _ hg ↦ dense_ccc (B.dense hg)
    (isSigmaCentredIn_implies_hasCCC _ (B.system hg).isSigmaCentred)


end TopologyByExample.Forcing.CaptureBranch
