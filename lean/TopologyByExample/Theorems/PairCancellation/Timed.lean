/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Sparse
public import TopologyByExample.Theorems.PairCancellation.PreparedRemoval
public import TopologyByExample.Theorems.PlaneReturns.Time
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exact time near a disk with both edges clear

No one-step return meets the boundary. A continuous time with
unit step near the disk can therefore have any prescribed values
in a neighbourhood of its entire boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing Tent Boundary OrbitTime

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ} {N m : ℕ}

/-- Keep all sparse visit hypotheses and both boundary separations. -/
structure Timed (f : X ≃ₜ X) (e : Space → X) (O : Set X) (a b : ℝ)
    (l : ℝ → ℝ) (N : ℕ) : Prop extends Prepared f e O a b l N where
  /-- The window includes the first four terms. -/
  window : 3 ≤ N
  /-- No one-step return starts on either edge. -/
  out : Disjoint (f '' loop e a b l) (disk e a b l)
  /-- No one-step return ends on either edge. -/
  back : Disjoint (f '' disk e a b l) (loop e a b l)

theorem Timed.time (h : Timed f e O a b l N) (hm : 3 * m ≤ N) :
    ∃ (U : Set X) (r : C(X, ℝ)), IsOpen U ∧ disk e a b l ⊆ U ∧
      (∀ x, r x ∈ Icc (0 : ℝ) ↑(3 * m)) ∧
      ∀ x ∈ U, ∀ i : ℕ, i ≤ m → r ((f ^ i) x) = r x + i :=
  h.sparse.time (h.toTent.compact_disk h.chart) hm

/-- Integrate anywhere near the disk and prescribe values near its boundary. -/
theorem Timed.relative (h : Timed f e O a b l N) (c d : C(X, ℝ)) :
    ∃ (U V : Set X) (r : C(X, ℝ)), IsOpen U ∧ IsOpen V ∧
      disk e a b l ⊆ U ∧ loop e a b l ⊆ V ∧
      (∀ x ∈ U, r (f x) = r x + c x) ∧ EqOn r d V := by
  have he : Leaves f (disk e a b l) 3 := by
    intro x
    by_contra! hy
    exact h.sparse.no_four zero_lt_one (by decide : 1 < 2) (by decide : 2 < 3)
      h.window (hy 0 (by decide)) (hy 1 (by decide)) (hy 2 (by decide)) (hy 3 le_rfl)
  refine he.relative (h.toTent.compact_disk h.chart).isClosed
    (compact_loop h.chart h.cont).isClosed (loop_sub h.toTent.heights) ?_ ?_ c d
  · exact fun _ hx ↦ disjoint_left.mp h.out (mem_image_of_mem _ hx)
  exact fun x hx hy ↦ disjoint_left.mp h.back ⟨f.symm x, hy, f.apply_symm_apply x⟩ hx

/-- For pair removal one may require both boundary separations
and a time window as long as desired. -/
def TimedRemoval (X : Type) [MetricSpace X] (N : ℕ) : Prop :=
  ∀ {e : Space → X} {O : Set X} {J : Isotopy X} {a b : ℝ} {l : ℝ → ℝ},
    J ∈ Isotopy.supportedIn O → Timed (J.map 1) e O a b l N →
    Removable (J.map 1) O (e 0) (e (1, 0))

variable [CompactSpace X]

theorem TimedRemoval.prepared (h : TimedRemoval X N) (hn : 3 ≤ N) :
    PreparedRemoval X 0 := by
  intro e O J a b l hj hp
  have hi : MapsTo (J.map 1).symm O O :=
    Isotopy.mapsTo_supportedIn (Isotopy.inverse_mem_supportedIn hj) 1
  obtain ⟨g, hg, _, hc, hd, hs⟩ := hp.boundary hi N
  apply hg.remove
  obtain ⟨P, he, rfl⟩ := hg
  exact h (Isotopy.trans_mem_supportedIn hj he.support) ⟨hc, hn, hd, hs⟩

theorem TimedRemoval.free [ConnectedSpace X] [CWComplexSpace X]
    (h : TimedRemoval X N) (hn : 3 ≤ N)
    (hc : ∀ x : X, ∃ e : Sweep.V 3 → X, IsOpenEmbedding e ∧ e 0 = x)
    (hχ : EulerCharacteristicZeroSpace X) : ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x :=
  PreparedRemoval.free (h.prepared hn) hc hχ

assert_standard_axioms Timed.relative
assert_standard_axioms Timed.time
assert_standard_axioms TimedRemoval.free

end TopologyByExample.FixedPointIndex.Cancellation.Three
