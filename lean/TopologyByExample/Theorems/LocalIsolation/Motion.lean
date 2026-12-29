/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Initial
public import TopologyByExample.Theorems.LocalIsolation.Cover
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small motions in dimension three under the cylinder comparison

In a small isotopy every track stays in a chart. The two additional
perturbations needed for isolation can be chosen small enough to
retain this property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

theorem small_motion (hw : Available 2)
    (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x) {ε : ℝ} (hε : 0 < ε) :
    ∃ (J : Isotopy X) (e : E 2 → X) (S : Set (E 2)), FiniteAffine (J.map 1) e S ∧
      ∀ t x, dist (J.map t x) x < ε := by
  have hr : 0 < ε / 3 := by linarith
  obtain ⟨J, e, he, hj, hl, ht, ha⟩ := initial hc hr
  obtain ⟨P, Q, hp, hq, S, hf⟩ := perturb hw he hl ht ha hr
  refine ⟨(P.trans J).trans Q, e, S, hf, fun t x ↦ ?_⟩
  let y := P.map t x
  let z := J.map t y
  change dist (Q.map t z) x < ε
  have h₁ : dist y x < ε / 3 := hp t x
  have h₂ : dist z y < ε / 3 := hj t y
  exact (dist_triangle _ z x).trans_lt (by linarith [hq t z, dist_triangle z y x])

/-- All endpoint fixed points lie in a common chart and their tracks
lie individually in charts, possibly different for different points. -/
theorem small_tracks (hw : Available 2)
    (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x) {ε : ℝ} (hε : 0 < ε) :
    ∃ (J : Isotopy X) (e : E 2 → X) (S : Set (E 2)), FiniteAffine (J.map 1) e S ∧
      (∀ x : X, ∃ b : V 3 → X, IsOpenEmbedding b ∧ ∀ t, J.map t x ∈ range b) ∧
      ∀ t x, dist (J.map t x) x < ε := by
  choose a ha ha' using hc
  obtain ⟨δ, hδ, hd⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := X))
    (fun x ↦ (ha x).isOpen_range) (fun x _ ↦ mem_iUnion.mpr ⟨x, 0, ha' x⟩)
  obtain ⟨J, e, S, hf, hj⟩ := small_motion hw (fun x ↦ ⟨a x, ha x, ha' x⟩) (lt_min hδ hε)
  refine ⟨J, e, S, hf, fun x ↦ ?_, fun t x ↦ (lt_min_iff.mp (hj t x)).2⟩
  obtain ⟨y, hy⟩ := hd x (mem_univ _)
  exact ⟨a y, ha y, fun t ↦ hy (mem_ball.mpr (lt_min_iff.mp (hj t x)).1)⟩

/-- Keep the track containment without specifying a displacement bound. -/
theorem finite_tracks (hw : Available 2)
    (hc : ∀ x : X, ∃ e : V 3 → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ (J : Isotopy X) (e : E 2 → X) (S : Set (E 2)), FiniteAffine (J.map 1) e S ∧
      ∀ x : X, ∃ b : V 3 → X, IsOpenEmbedding b ∧ ∀ t, J.map t x ∈ range b := by
  obtain ⟨J, e, S, hf, ht, _⟩ := small_tracks hw hc zero_lt_one
  exact ⟨J, e, S, hf, ht⟩

assert_standard_axioms finite_tracks

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
