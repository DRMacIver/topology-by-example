/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Cover
import TopologyByExample.Theorems.PlaneContacts.Dimension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Isolating a totally disconnected fixed set along a line

In dimensions at least three the cylinder comparison applies to
all compactly supported coordinate models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

/-- Arbitrarily small changes on either side of a homeomorphism suffice to
isolate a totally disconnected, locally realisable fixed set on an axis.
The affine germs are read in the original chart. -/
theorem perturb_high {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
    (hm : 2 ≤ m) {e : E m → X} (he : IsOpenEmbedding e) {h : X ≃ₜ X}
    (hl : ∀ x, h x = x → CanLocalize h x) (hd : IsTotallyDisconnected {x | h x = x})
    (ha : ∀ x, h x = x → ∃ s : ℝ, e (0, s) = x) {ε : ℝ} (hε : 0 < ε) :
    ∃ P Q : Isotopy X, (∀ t x, dist (P.map t x) x < ε) ∧
      (∀ t x, dist (Q.map t x) x < ε) ∧
      ∃ S, FiniteAffine (((P.map 1).trans h).trans (Q.map 1)) e S := by
  have : NeZero m := ⟨by omega⟩
  exact perturb (sweep_of_two hm) he hl hd ha hε

assert_standard_axioms perturb_high

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
