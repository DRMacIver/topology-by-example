/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Finite
public import TopologyByExample.Theorems.FixedPointDense
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving finitely many marked points by separate translations

Put disjoint neighbourhoods around the marked points. A smaller
neighbourhood at each point can be fixed before specifying the small
translation that will be applied there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

open Cancellation

variable {ι : Type*} [Finite ι] {x : ι → V} {U : Set V}

private theorem divide (hu : IsOpen U) (hx : ∀ i, x i ∈ U) (hi : Injective x) :
    ∃ W : ι → Set V, (∀ i, IsOpen (W i)) ∧ (∀ i, x i ∈ W i) ∧
      (∀ i, W i ⊆ U) ∧ ∀ i j, i ≠ j → Disjoint (W i) (W j) := by
  let D (i j : ι) := {p | i ≠ j → dist p (x i) < dist p (x j)}
  have hd (i j : ι) : IsOpen (D i j) := by
    by_cases h : i = j
    · simp [D, h]
    have hd' : D i j = {p | dist p (x i) < dist p (x j)} :=
      Set.ext fun _ ↦ ⟨fun hb ↦ hb h, fun hb _ ↦ hb⟩
    rw [hd']
    exact (isOpen_lt (continuous_id.dist (continuous_const (y := x i)))
        (continuous_id.dist (continuous_const (y := x j))))
  refine ⟨fun i ↦ U ∩ ⋂ j, D i j, fun i ↦ hu.inter (isOpen_iInter_of_finite (hd i)),
    fun i ↦ ⟨hx i, mem_iInter.mpr fun j h ↦ ?_⟩, fun _ ↦ inter_subset_left,
    fun i j h ↦ disjoint_left.mpr fun p hp hq ↦ ?_⟩
  · rw [dist_self]
    exact dist_pos.mpr (hi.ne h)
  exact (mem_iInter.mp hp.2 j h).not_ge (mem_iInter.mp hq.2 i h.symm).le
theorem glue {W : ι → Set V} {P : ι → V ≃ₜ V} {ε : ℝ} (he : 0 < ε)
    (hs : ∀ i, W i ⊆ U) (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (hh : ∀ i, Small (P i) (W i) ε) :
    ∃ Q : V ≃ₜ V, Small Q U ε ∧ ∀ i, EqOn Q (P i) (W i) := by
  classical
  let := Fintype.ofFinite ι
  obtain ⟨Q, hf, hg⟩ := combine_supported hd (φ := P)
    (fun i p hp ↦ (hh i).inside.fix hp) Finset.univ
  choose K hk hc h₀ using fun i ↦ (hh i).inside
  have h (i) : EqOn Q (P i) (W i) := fun x hx ↦ hg i (Finset.mem_univ _) x hx
  have fix (p) (hp : p ∉ ⋃ i, K i) : Q p = p := by
    by_cases h' : ∃ i, p ∈ W i
    · obtain ⟨i, hi⟩ := h'
      exact (h i hi).trans (h₀ i _ fun h₁ ↦ hp (mem_iUnion.mpr ⟨i, h₁⟩))
    exact hf p fun i _ hi ↦ h' ⟨i, hi⟩
  refine ⟨Q, ⟨⟨_, iUnion_subset fun i ↦ (hk i).trans (hs i),
    isCompact_iUnion hc, fix⟩, fun p ↦ ?_⟩, h⟩
  by_cases h' : p ∈ ⋃ i, K i
  · obtain ⟨i, hi⟩ := mem_iUnion.mp h'
    rw [h i (hk i hi)]
    exact (hh i).small _
  rwa [fix p h', dist_self]

/-- On disjoint open neighbourhoods of a finite family of distinct
points, independently prescribe any sufficiently small translations. -/
theorem patches (hu : IsOpen U) (hx : ∀ i, x i ∈ U) (hi : Injective x) :
    ∃ (O : ι → Set V) (r : ι → ℝ), (∀ i, IsOpen (O i)) ∧ (∀ i, x i ∈ O i) ∧
      (∀ i, 0 < r i) ∧ ∀ {ε : ℝ}, 0 < ε → ∀ v : ι → V,
        (∀ i, ‖v i‖ < min ε (r i)) →
        ∃ P : V ≃ₜ V, Small P U ε ∧ ∀ i, ∀ p ∈ O i, P p = p + v i := by
  obtain ⟨W, hw, hw', hs, hd⟩ := divide hu hx hi
  choose d hd' hkd using fun i ↦
    nhds_basis_closedBall.mem_iff.mp ((hw i).mem_nhds (hw' i))
  choose r hr ht using fun i ↦ Sweep.LocalIsolation.translate_compact
    (isCompact_closedBall (x i) (d i)) (hw i) (hkd i)
  refine ⟨fun i ↦ ball (x i) (d i), r, fun _ ↦ isOpen_ball,
    fun i ↦ mem_ball_self (hd' i), hr, fun he v hv ↦ ?_⟩
  choose P hP hp h₀ using fun i ↦ ht i (v i) (lt_min_iff.mp (hv i)).2
  obtain ⟨Q, hQ, hq⟩ := glue (P := P) he hs hd
    (fun i ↦ ⟨hP i, fun y ↦ (hp i y).trans_lt (lt_min_iff.mp (hv i)).1⟩)
  refine ⟨Q, hQ, fun i p h ↦ ?_⟩
  have hm := ball_subset_closedBall h
  exact (hq i (hkd i hm)).trans (h₀ i p hm).self_of_nhds

assert_standard_axioms patches

end TopologyByExample.FixedPointIndex.StationContacts
