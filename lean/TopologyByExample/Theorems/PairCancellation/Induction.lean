/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Erase
public import TopologyByExample.Theorems.FixedPointCancellation.ChargeSum
public import TopologyByExample.Theorems.LocalIsolation.Motion
import TopologyByExample.Theorems.FiniteTracks.Stationary
import Mathlib.Data.Set.Card
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The three-dimensional induction on fixed points

After simultaneous straightening, a shortest pair of opposite
charges admits a clear segment. Cancelling along such a segment
leaves the next pair stationary throughout the new isotopy.
The only geometric inputs are the cylinder comparison for plane
grids and the removal of a radial pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Lefschetz Sweep

variable {X : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]

theorem RadialRemoval.clear (hr : RadialRemoval X) (I : Index X)
    (hχ : EulerCharacteristicZeroSpace X) {e : D 1 → X} {J : Isotopy X} {S : Set (D 1)}
    (ha : FiniteAffine (J.map 1) e S) (h : Relative J e S) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  rcases S.eq_empty_or_nonempty with h₀ | hne
  · refine ⟨J, fun x hx ↦ ?_⟩
    have h' := (ha.fixed x).mp hx
    rw [h₀, image_empty] at h'
    exact notMem_empty _ h'
  obtain ⟨x, hx, y, hy, hn, hd, hi, hj⟩ := ha.pair I hχ hne
  obtain ⟨K, hk, hK⟩ := hr.pair I ha h hx hy hn hd hi hj
  exact RadialRemoval.clear hr I hχ hk hK
termination_by S.ncard
decreasing_by
  exact ncard_lt_ncard ⟨sdiff_subset, fun e ↦ (e hx).2 (mem_insert _ _)⟩ ha.finite

/-- From an isotopy with finitely many affine fixed points, each track
lying in a chart, obtain a fixed-point-free endpoint. -/
theorem RadialRemoval.tracks (hr : RadialRemoval X) (hχ : EulerCharacteristicZeroSpace X)
    {e : E 2 → X} {J : Isotopy X} {S : Set (E 2)}
    (ha : FiniteAffine (J.map 1) e S)
    (hc : ∀ x : X, ∃ b : V 3 → X, IsOpenEmbedding b ∧ ∀ t, J.map t x ∈ range b) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  have : Nonempty X := ⟨e 0⟩
  obtain ⟨I⟩ := exists_index X
  let W : E 2 ≃L[ℝ] D 1 :=
    ContinuousLinearEquiv.ofFinrankEq (by simp [E, D, V, Module.finrank_prod])
  have hb := ha.change W
  obtain ⟨K, hK, hk⟩ := J.stationary_finite (hb.finite.image (e ∘ W.symm))
    (fun x hx ↦ (hb.fixed x).mpr hx) (fun x _ ↦ hc x)
  refine hr.clear I hχ (J := K) (e := e ∘ W.symm) (S := W '' S) ?_
    (fun t z hz ↦ hk t _ (mem_image_of_mem _ hz))
  rwa [hK]

/-- Reduction of the three-dimensional problem to two geometric statements. -/
theorem RadialRemoval.reduce [ConnectedSpace X] (hr : RadialRemoval X)
    (hw : LocalIsolation.Available 2) (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) : ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  obtain ⟨_, _, _, ha, ht⟩ := LocalIsolation.finite_tracks hw hc
  exact hr.tracks hχ ha ht

assert_standard_axioms RadialRemoval.reduce

end TopologyByExample.FixedPointIndex.Cancellation.Three
