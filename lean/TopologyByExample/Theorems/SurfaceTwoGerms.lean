/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceLocalInverse
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import TopologyByExample.Theorems.SurfaceGerm
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One surface chart compatible with two given germs

Change coordinates in the given common chart near the first point.
Afterwards change coordinates near the second point by a map which
is regular at the first point. This gives one chart with regular
transitions at both points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Surface

variable {X : Type*} [TopologicalSpace X]
variable {d e f : OpenPartialHomeomorph X ℂ} {x y : X}

private theorem interpolate (hx : x ∈ d.source) (hy : y ∈ d.source)
    (hne : x ≠ y) (he : x ∈ e.source) :
    ∃ H : ℂ ≃ₜ ℂ, Regular (H ∘ d ∘ e.symm) (e x) ∧ Regular H (d y) := by
  have hp : d x ∈ (d.symm.trans e).source := ⟨d.map_source hx, by
    change d.symm (d x) ∈ e.source
    rwa [d.left_inv hx]⟩
  obtain ⟨H, ha, hb⟩ := extend_germ hp (d.injOn.ne hx hy hne)
  refine ⟨H, (Regular.identity _).congr ?_, hb⟩
  rw [EventuallyEq, e.eventually_nhds _ he]
  filter_upwards [(d.continuousAt hx).eventually ha, e.eventually_left_inverse he,
    d.eventually_left_inverse hx] with z hz he' hd'
  change H (d (e.symm (e z))) = e z
  rw [he', hz, OpenPartialHomeomorph.trans_apply, hd']

/-- In a common chart containing two distinct points, find a single coordinate
system with regular changes relative to individually prescribed charts there. -/
theorem two_germs (hx : x ∈ d.source) (hy : y ∈ d.source)
    (hne : x ≠ y) (he : x ∈ e.source) (hf : y ∈ f.source) :
    ∃ g : OpenPartialHomeomorph X ℂ, g.source = d.source ∧
      Regular (g ∘ e.symm) (e x) ∧ Regular (g ∘ f.symm) (f y) := by
  obtain ⟨H, ha, -⟩ := interpolate hx hy hne he
  let d' := d.transHomeomorph H
  have hx' : x ∈ d'.source := hx
  have hy' : y ∈ d'.source := hy
  obtain ⟨L, hb, hc⟩ := interpolate hy' hx' hne.symm hf
  refine ⟨d'.transHomeomorph L, rfl, ?_, hb⟩
  have hc' : Regular L ((H ∘ d ∘ e.symm) (e x)) := by
    rw [comp_apply, comp_apply, e.left_inv he]
    exact hc
  exact hc'.comp ha

assert_standard_axioms two_germs

end TopologyByExample.FixedPointIndex.Surface
