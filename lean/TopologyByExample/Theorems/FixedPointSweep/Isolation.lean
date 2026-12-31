/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Comparison
public import TopologyByExample.Theorems.FixedPointCancellation.Application
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An isotopy with finitely many affine fixed points

An arbitrary compact connected metric manifold without boundary
of dimension at least four admits an isotopy from the identity
whose endpoint has finitely many fixed points in one chart, with
an affine formula on a neighbourhood of each one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

open Cancellation

/-- Place every fixed point in the interior of the same cylinder, with an
affine germ at each of the finitely many points. The cylinder interior is
carried into the chart, so paths between the points can be compared there. -/
theorem finite_affine {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (hm : 3 ≤ m) (hc : ∀ x : X, ∃ e : V (m + 1) → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ J : Isotopy X, ∃ (e : E m → X) (S : Set (E m)), FiniteAffine (J.map 1) e S ∧
      S ⊆ interior (cylinder m) ∧ MapsTo (J.map 1) (e '' interior (cylinder m)) (range e) :=
  finite_of_sweep hm hc (sweep hm)

assert_standard_axioms finite_affine

end TopologyByExample.FixedPointIndex.Sweep
