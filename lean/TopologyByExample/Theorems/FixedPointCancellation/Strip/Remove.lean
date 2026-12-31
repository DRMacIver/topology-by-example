/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Matched
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Straighten
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Pair
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cancelling a pair of opposite local indices

Two affine fixed points of opposite index can be removed when their
open segment is free of other fixed points. The new map remains the
endpoint of an isotopy and retains all the hypotheses needed to repeat
the cancellation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]

/-- Geometric cancellation on a strip with normalized endpoint neighbourhoods. -/
theorem strip_removal (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ e : (Fin (2 + n) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x) :
    StripRemoval X n :=
  strip_of_matched hn hX (fun _ _ _ ↦ Matched.removable hn)

/-- Remove an opposite pair whose open segment contains no other fixed point. -/
theorem remove_pair [CWComplexSpace X] (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ e : (Fin (2 + n) → ℝ) → X, IsOpenEmbedding e ∧ e 0 = x)
    (I : Index X) {J : Isotopy X} {e : D n → X} {S U : Set (D n)}
    (ha : FiniteAffine (J.map 1) e S) (ho : IsOpen U) (hc : Convex ℝ U) (hs : S ⊆ U)
    (hm : MapsTo (J.map 1) (e '' U) (range e)) {x y : D n} (hx : x ∈ S) (hy : y ∈ S)
    (hne : x ≠ y) (hd : Disjoint (openSegment ℝ x y) S)
    (h₁ : I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (h₂ : I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e (S \ {x, y}) ∧
      MapsTo (J'.map 1) (e '' U) (range e) :=
  (strip_removal hn hX).pair I ha ho hc hs hm hx hy hne hd h₁ h₂

assert_standard_axioms strip_removal
assert_standard_axioms remove_pair

end TopologyByExample.FixedPointIndex.Cancellation
