/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Prepared
public import TopologyByExample.Theorems.PairCancellation.Reduction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reduction to the removal of a prepared pair

The time window may be chosen in advance to suit the removal
argument. The map to which it must apply still comes from an
isotopy supported in the available open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

/-- A local cancellation statement for an accelerated graph in sparse
position, for maps isotopic to the identity within the given region. -/
def PreparedRemoval (X : Type) [MetricSpace X] (N : ℕ) : Prop :=
  ∀ {e : Space → X} {O : Set X} {J : Isotopy X} {a b : ℝ} {l : ℝ → ℝ},
    J ∈ Isotopy.supportedIn O → Prepared (J.map 1) e O a b l N →
    Removable (J.map 1) O (e 0) (e (1, 0))

variable {X : Type} [MetricSpace X] [CompactSpace X] {N : ℕ}

theorem PreparedRemoval.radial (h : PreparedRemoval X N) : RadialRemoval X := by
  apply radial_of_motion
  intro e O W J G he hw hx hy hg ho hj ha hf ht hr hm
  have hp : Patch (J.map 1) e O :=
    ⟨he, ho, Isotopy.mapsTo_supportedIn hj 1, ha, hf, hr⟩
  obtain ⟨_, ⟨K, hk, rfl⟩, a, b, l, hd⟩ := hp.arrange hw hx hy hg ht hm N
  exact (h (Isotopy.trans_mem_supportedIn hj hk.support) hd).post
    hk.support hk.fixed hk.last

/-- The prepared cancellation problem for any given time window suffices
for a fixed-point-free end map in dimension three. -/
theorem PreparedRemoval.free [ConnectedSpace X] [CWComplexSpace X] (h : PreparedRemoval X N)
    (hc : ∀ x : X, ∃ e : Sweep.V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) : ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x :=
  RadialRemoval.reduce h.radial (Sweep.sweep_of_two le_rfl) hc hχ

assert_standard_axioms PreparedRemoval.free

end TopologyByExample.FixedPointIndex.Cancellation.Three
