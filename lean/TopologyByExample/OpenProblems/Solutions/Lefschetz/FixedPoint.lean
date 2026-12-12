/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Control
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.LocalScale
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.LocalLabels
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Obstruction

/-!
# The rationally acyclic case of the Lefschetz fixed-point theorem

Suppose a self-map moves every point. Compactness gives a positive lower
bound for its displacement. A finite cover of bounded order and local
contractions give a finite approximation of the map on small singular
chains. Its images avoid the original simplices, contradicting the
augmented trace formula. The argument uses finite covering dimension
and local contractibility, both available for compact CW complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem choose_scheme [Nonempty X] (lc : LocallyContractibleSpace X)
    (f : C(X, X)) {D : ℕ} (hD : CoveringDimLe X D) {ε : ℝ} (he : 0 < ε) :
    ∃ (m : ℕ) (P : Scheme X m) (r : ℕ → ℝ) (δ : ℝ),
      0 < δ ∧ r D + δ ≤ ε ∧ Control P f D r δ := by
  classical
  obtain ⟨r, hr, hm, htop, hb⟩ := scales lc D (half_pos he)
  obtain ⟨m, c, a, d, hd, ha⟩ := label_cover f hD (half_pos (hr 0))
  let δ := min d (ε / 2)
  have hδ (x : X) : ball x δ ⊆ ball x d := ball_subset_ball (min_le_left _ _)
  let u (A : Finset (Fin m)) := if h : A.Nonempty then c h.choose else Classical.arbitrary X
  have hex (n : ℕ) (A : Finset (Fin m)) :
      ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), n < D → ∀ z,
        Supported (ball (u A) (2 * r n)) z → Cycle z →
          bd X n (L z) = z ∧ Supported (ball (u A) (r (n + 1) / 2)) (L z) := by
    by_cases hn : n < D
    · obtain ⟨h, hh⟩ := hb n hn (u A)
      obtain ⟨L, hL⟩ := local_fill h hh n
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose L hL using hex
  refine ⟨m, ⟨a, u, L⟩, r, δ, lt_min hd (half_pos he),
    by linarith [show δ ≤ ε / 2 from min_le_right _ _],
    hr, hm, ?_, ?_, fun n hn A ↦ hL n A hn⟩
  · intro x
    exact (ncard_le_ncard (image_mono (hδ x))).trans (ha x).1
  · intro x A hA hs
    change dist (u A) (f x) < r 0 / 2
    dsimp only [u]
    rw [dite_eq_left hA]
    obtain ⟨z, hz, heq⟩ := hs hA.choose_spec
    rw [← heq]
    exact (ha x).2 z (hδ x hz)

/-- A rationally acyclic compact metric space of finite covering dimension
has the fixed-point property if it is locally contractible. -/
theorem fixedPoint_of_locallyContractible [RationallyAcyclicSpace X]
    [hdim : FiniteDimensionalSpace X] (lc : LocallyContractibleSpace X) :
    FixedPointProperty X := by
  have := RationallyAcyclicSpace.pathConnected (X := X)
  obtain ⟨D, hD⟩ := hdim.out
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, _, hmin⟩ := isCompact_univ.exists_isMinOn univ_nonempty
    (hf.dist continuous_id).continuousOn
  by_contra! h
  have hε : 0 < dist (f x) x := dist_pos.mpr (h x)
  obtain ⟨m, P, r, δ, hd, he, hc⟩ := choose_scheme lc ⟨f, hf⟩ hD hε
  have hm : ∀ y, r D + δ ≤ dist (f y) y :=
    fun y ↦ he.trans (hmin (mem_univ y))
  refine obstruction hd (Control.truncate P D) ?_ ⟨D + 1, ?_⟩ ?_ hc.chain (hc.separate hm)
  · intro n
    rw [Control.truncate]
    split
    · exact P.finite_approx n
    · exact ⟨∅, fun _ ↦ by simp⟩
  · intro n hn
    rw [Control.truncate, ite_eq_right (by omega)]
  · intro c
    simp only [Control.truncate, Nat.zero_le, ite_true, P.approx_aug]

/-- Rationally acyclic compact CW complexes have the fixed-point property. -/
theorem fixedPoint (Y : Type*) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : FixedPointProperty Y := by
  have := CWComplexes.cw_compact_metrizable (X := Y)
  let := TopologicalSpace.metrizableSpaceMetric Y
  have := CWComplexes.cw_compact_finiteDimensional (X := Y)
  exact fixedPoint_of_locallyContractible (cw_locallyContractibleSpace Y)

end TopologyByExample.Lefschetz
