/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Graph

/-!
# A dense map onto the order of regions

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

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

include B

/-- An entry denoting a subregion gives a refinement after strengthening
the prefix in the filter. -/
theorem push_refines (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (he : e ∈ entries M.carrier true) (ht : val G (apply X e) ⊆ lastRegion M G X j p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p :=
  (B.lastMap hg).push_refines hp he ht

/-- Two refinements are realized simultaneously by the same tagged entry. -/
theorem push_common (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (hq : q ∈ (I.quotient I.prev hg).P) (he : e ∈ entries M.carrier true)
    (htp : val G (apply X e) ⊆ lastRegion M G X j p)
    (htq : val G (apply X e) ⊆ lastRegion M G X j q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q :=
  (B.lastMap hg).push_common hp hq he htp htq

/-- Reading the last region defines a surjective map lifting common lower bounds. -/
theorem dense (hg : IsGeneric I.prev.poset G) :
    DenseMap (I.quotient I.prev hg) (B.system hg).poset (lastRegion M G X j) :=
  (B.lastMap hg).dense

end Link


end TopologyByExample.Forcing.CaptureBranch
