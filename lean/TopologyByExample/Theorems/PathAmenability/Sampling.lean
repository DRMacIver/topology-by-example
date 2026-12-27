/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Words
public import TopologyByExample.Theorems.PathAmenability.Arcs
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# Measurable selection of approximating paths

Round each vertex to the first point of a dense sequence within a prescribed tolerance.
Only countably many codes can occur on a fixed mesh. Consequently an arbitrary choice
of interpolating path for each admissible code suffices for measurability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [MetricSpace K]

open TopologicalSpace

variable [Group K] [IsTopologicalGroup K] [CompactSpace K]
  [MeasurableSpace K] [BorelSpace K]

omit [IsTopologicalGroup K] in
private theorem rounding {r : ℝ} (hr : 0 < r) :
    ∃ u : ℕ → K, ∃ c : K → ℕ, Measurable c ∧ ∀ x, dist x (u (c x)) < r := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq K
  have hx (x : K) : ∃ i, dist x (u i) < r := hu.exists_dist_lt x hr
  exact ⟨u, fun x ↦ Nat.find (hx x), measurable_find hx fun i ↦
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const).measurableSet,
    fun x ↦ Nat.find_spec (hx x)⟩

variable [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

/-- The selected paths follow all samples of sufficiently small increments. Every real
function on paths pulls back to a measurable function on words. -/
theorem select {r d : ℝ} (hr : 0 < r) (hd : r ≤ d)
    (ha : Arcs K d (4 * r)) (n : ℕ) :
    ∃ s : Word K n → C(I, K), (∀ F : C(I, K) → ℝ, Measurable (F ∘ s)) ∧
      ∀ w, Short w (r + r) → Follows (s w) n (vertex w) (2 * d) := by
  classical
  obtain ⟨u, c, hc, hcu⟩ := rounding (K := K) hr
  let code (w : Word K n) (i : Fin (n + 1)) := c (vertex w i)
  have hm : Measurable code :=
    measurable_pi_iff.mpr fun i ↦ hc.comp (continuous_vertex n i).measurable
  let v (a : Fin (n + 1) → ℕ) (i : ℕ) :=
    if h : i ≤ n then u (a ⟨i, Nat.lt_succ_of_le h⟩) else 1
  have hround (w : Word K n) (i : ℕ) (hi : i ≤ n) : dist (vertex w i) (v (code w) i) < r := by
    simp only [v, dite_eq_left hi, code]
    exact hcu _
  have hp (a : Fin (n + 1) → ℕ) : ∃ p : C(I, K),
      (∀ i < n, dist (v a i) (v a (i + 1)) < 4 * r) → Follows p n (v a) d := by
    by_cases h : ∀ i < n, dist (v a i) (v a (i + 1)) < 4 * r
    · obtain ⟨p, -, he⟩ := ha.interpolate _ _ h
      exact ⟨p, fun _ ↦ he⟩
    exact ⟨ContinuousMap.const _ 1, fun hn ↦ (h hn).elim⟩
  choose p hp using hp
  refine ⟨p ∘ code, fun F ↦ (measurable_of_countable (F ∘ p)).comp hm, fun w hw ↦ ?_⟩
  have ht : Follows (p (code w)) n (v (code w)) d := by
    apply hp
    intro i hi
    refine (dist_triangle4 _ (vertex w i) (vertex w (i + 1)) _).trans_lt ?_
    rw [dist_comm _ (vertex w i)]
    linarith [hround w i hi.le, hw i hi, hround w (i + 1) hi]
  intro i hi t h h'
  refine (dist_triangle_right _ _ (v (code w) i)).trans ?_
  exact (add_le_add (ht i hi t h h') ((hround w i hi.le).le.trans hd)).trans_eq (two_mul d).symm

end TopologyByExample.PathAmenability
