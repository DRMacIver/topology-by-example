/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Relative
public import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Dilation
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Installing radial germs at a pair of fixed points

Apply the linear classification at the two points before making
either change. The change at the first point preserves the original
germ at the second, so no comparison of indices after a change is
required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Lefschetz

variable {X : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]
  {e : D 1 → X} {S : Set (D 1)} {J : Isotopy X} {x y : D 1}

/-- Install a source and a sink while keeping all marked points stationary. -/
theorem normalize (I : Index X) (a : FiniteAffine (J.map 1) e S)
    (h : Relative J e S) (hx : x ∈ S) (hy : y ∈ S) (hn : x ≠ y)
    (hi : I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1)
    (hj : I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1) :
    ∃ L : Isotopy X, FiniteAffine (L.map 1) e S ∧ Relative L e S ∧
      Germ (L.map 1) e x ((2 : ℝ) • LinearMap.id) ∧
      Germ (L.map 1) e y ((1 / 2 : ℝ) • LinearMap.id) := by
  obtain ⟨A, ha, hl⟩ := a.dilate_path (d := .left) I hx (fun t ↦ h t x hx) hi
  obtain ⟨B, hb, hr⟩ := a.dilate_path (d := .right) I hy (fun t ↦ h t y hy) hj
  obtain ⟨K, hK, hk, hx', hy'⟩ := change_relative hl a h ha
  obtain ⟨L, hL, hm, hy'', hx''⟩ := change_relative hr hK hk (hb.congr (hy' y hy hn.symm))
  exact ⟨L, hL, hm, hx'.congr (hx'' x hx hn), hy''⟩

assert_standard_axioms normalize

end TopologyByExample.FixedPointIndex.Cancellation.Three
