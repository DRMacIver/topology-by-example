/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.ChargeSum
public import TopologyByExample.Theorems.FixedPointCancellation.GroupCoordinates
import Mathlib.Data.Set.Card
import TopologyByExample.Crosswalk.AssertDecl

/-!
# From local pair removal to a fixed-point-free isotopy endpoint

The next pair can always be selected in the original convex
neighbourhood. Only the remaining affine germs and the inclusion
of the working neighbourhood into the chart need to be retained
by the cancellation step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {X : Type} [MetricSpace X] {n : ℕ}

/-- The pair removal operation needed for the induction. -/
def PairRemoval (n : ℕ) (I : Index X) : Prop :=
  ∀ {J : Isotopy X} {e : D n → X} {S U : Set (D n)}, FiniteAffine (J.map 1) e S →
    IsOpen U → Convex ℝ U → S ⊆ U → MapsTo (J.map 1) (e '' U) (range e) →
    ∀ {x y : D n}, x ∈ S → y ∈ S → x ≠ y → Disjoint (openSegment ℝ x y) S →
      I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1 →
      I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1 →
      ∃ J' : Isotopy X, FiniteAffine (J'.map 1) e (S \ {x, y}) ∧
        MapsTo (J'.map 1) (e '' U) (range e)

variable [CompactSpace X] [CWComplexSpace X]

theorem PairRemoval.clear {I : Index X} (h : PairRemoval n I)
    (hχ : EulerCharacteristicZeroSpace X) {e : D n → X} {U : Set (D n)}
    (ho : IsOpen U) (hc : Convex ℝ U) {J : Isotopy X} {S : Set (D n)}
    (ha : FiniteAffine (J.map 1) e S) (hs : S ⊆ U)
    (hm : MapsTo (J.map 1) (e '' U) (range e)) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  rcases S.eq_empty_or_nonempty with h₀ | hne
  · refine ⟨J, fun x hx ↦ ?_⟩
    have h' := (ha.fixed x).mp hx
    rw [h₀, image_empty] at h'
    exact notMem_empty _ h'
  obtain ⟨x, hx, y, hy, hn, hd, h₁, h₂⟩ := ha.pair I hχ hne
  obtain ⟨J', ha', hm'⟩ := h ha ho hc hs hm hx hy hn hd h₁ h₂
  exact PairRemoval.clear h hχ ho hc ha' (sdiff_subset.trans hs) hm'
termination_by S.ncard
decreasing_by
  exact ncard_lt_ncard ⟨sdiff_subset, fun e ↦ (e hx).2 (mem_insert _ _)⟩ ha.finite

theorem fixed_free_of_pair_removal [ConnectedSpace X] (hn : 2 ≤ n)
    (hc : ∀ x : X, ∃ e : Sweep.V (2 + n) → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) (h : ∀ I : Index X, PairRemoval n I) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  obtain ⟨I⟩ := exists_index X
  obtain ⟨_, _, _, _, ha, ho, hc', hs, hm⟩ := isolate hn hc
  exact PairRemoval.clear (h I) hχ ho hc' ha hs hm

assert_standard_axioms fixed_free_of_pair_removal

end TopologyByExample.FixedPointIndex.Cancellation
