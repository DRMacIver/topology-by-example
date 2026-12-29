/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Initial
public import TopologyByExample.Theorems.FixedPointCancellation.Modify
public import TopologyByExample.Theorems.FixedPointCancellation.Finite
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Abel

/-!
# Passing back from a cylinder comparison to fixed points

Lift the comparison and a sufficiently small final perturbation.
The compact exterior prevents additional fixed points there. Each
surviving germ can consequently be read on an open part of the
working cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {X : Type} [MetricSpace X]

theorem finite_of_model {e : E m → X} {H : E m ≃ₜ E m} {h : X ≃ₜ X}
    (a : Model (cylinder m) h e H) (hf : {x ∈ cylinder m | H x = x}.Finite)
    (ha : ∀ x ∈ cylinder m, H x = x → AffineAt H x) :
    FiniteAffine h e {x ∈ cylinder m | H x = x} := by
  refine ⟨a.chart, hf, fun x ↦ ⟨fun hx ↦ ?_, ?_⟩, fun x hx ↦ ?_⟩
  · obtain ⟨z, hz, rfl⟩ := a.fixed x hx
    exact ⟨z, ⟨interior_subset hz, a.chart.injective
      ((a.agree z (interior_subset hz)).trans hx)⟩, rfl⟩
  · rintro ⟨z, ⟨hz, he⟩, rfl⟩
    exact (a.agree z hz).symm.trans (congrArg e he)
  · obtain ⟨A, b, he⟩ := ha x hx.1 hx.2
    have he' : x = A x + b := hx.2.symm.trans he.self_of_nhds
    refine ⟨A, ?_⟩
    filter_upwards [he, mem_interior_iff_mem_nhds.mp
      (a.interior_of_fixed hx.1 hx.2)] with z hz hz'
    rw [← a.agree z hz', hz, map_sub]
    exact congrArg e (by rw [show x + (A z - A x) = A z + (x - A x) by abel,
      show x - A x = b from sub_eq_iff_eq_add'.mpr he'])

/-- Reduction from the manifold problem to the bounded comparison
problem in cylinder coordinates. -/
theorem finite_of_sweep [CompactSpace X] [ConnectedSpace X] (hm : 3 ≤ m)
    (hc : ∀ x : X, ∃ e : V (m + 1) → X, IsOpenEmbedding e ∧ e 0 = x)
    (hw : ∀ H : E m ≃ₜ E m, (∃ C, IsCompact C ∧ ∀ x ∉ C, H x = x) →
      (∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
        ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100) →
      ∀ {δ : ℝ}, 0 < δ → (∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y) →
      ∀ {ε : ℝ}, 0 < ε → ∃ K L : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
        (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
        {x ∈ cylinder m | ((K.symm.trans H).trans L) x = x}.Finite ∧
        ∀ x ∈ cylinder m, ((K.symm.trans H).trans L) x = x →
          AffineAt ((K.symm.trans H).trans L) x) :
    ∃ J : Isotopy X, ∃ (e : E m → X) (S : Set (E m)), FiniteAffine (J.map 1) e S ∧
      S ⊆ interior (cylinder m) ∧ MapsTo (J.map 1) (e '' interior (cylinder m)) (range e) := by
  obtain ⟨J, e, H, a, hsec, δ, hd, hgap⟩ := initial hm hc
  obtain ⟨ε, hε, hmod⟩ := a.modify (compact_cylinder m) (isCompact_closedBall 0 2)
  obtain ⟨C, -, hC, hC'⟩ := a.support
  obtain ⟨K, L, hk, hl, hl', hf, ha⟩ := hw H ⟨C, hC, hC'⟩ hsec hd hgap hε
  obtain ⟨J', b⟩ := hmod K L hk
    (fun x hx ↦ hl' x (le_of_not_ge (mt mem_closedBall_zero_iff.mpr hx))) hl
  refine ⟨J', e, _, finite_of_model b hf ha,
    fun _ hx ↦ b.interior_of_fixed hx.1 hx.2, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨_, b.agree x (interior_subset hx)⟩

assert_standard_axioms finite_of_sweep

end TopologyByExample.FixedPointIndex.Sweep
