/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.ShrinkingLemma
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cutting off a finite segment of an orbit

If every orbit leaves a closed set within a prescribed number of steps,
one continuous weight can detect an exit on every such segment.
It can even be kept equal to one throughout a neighbourhood of the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.OrbitTime

variable {X : Type*} [TopologicalSpace X] {K : Set X} {n : ℕ} {f : X ≃ₜ X}

/-- Every segment consisting of its starting point and the next
`n` iterates has at least one term outside `K`. -/
def Leaves (f : X ≃ₜ X) (K : Set X) (n : ℕ) : Prop :=
  ∀ x : X, ∃ i ≤ n, (f ^ i) x ∉ K

/-- A zero weight on each of the specified orbit segments. -/
def Breaks (f : X ≃ₜ X) (b : X → ℝ) (n : ℕ) : Prop :=
  ∀ x : X, ∃ i ≤ n, b ((f ^ i) x) = 0

theorem Leaves.cutoff [T4Space X] (h : Leaves f K n) (hk : IsClosed K) :
    ∃ (U : Set X) (b : C(X, ℝ)), IsOpen U ∧ K ⊆ U ∧
      (∀ x, b x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ U, b x = 1) ∧ Breaks f b n := by
  let V := fun i : Fin (n + 1) ↦ (f ^ (i : ℕ)) ⁻¹' Kᶜ
  have hv (i : Fin (n + 1)) : IsOpen (V i) :=
    hk.isOpen_compl.preimage (f ^ (i : ℕ)).continuous
  have hall : ⋃ i, V i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi, hx⟩ := h x
    exact mem_iUnion.mpr ⟨⟨i, Nat.lt_succ_of_le hi⟩, hx⟩
  obtain ⟨W, hw, hw', hsub⟩ :=
    exists_iUnion_eq_closed_subset hv (fun _ ↦ Set.toFinite _) hall
  let A := ⋃ i : Fin (n + 1), (f ^ (i : ℕ)) '' W i
  have ha : IsClosed A := isClosed_iUnion_of_finite fun i ↦
    (f ^ (i : ℕ)).isClosedMap _ (hw' i)
  have hd : K ⊆ Aᶜ := by
    intro x hx h'
    obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp h'
    exact hsub i hy hx
  obtain ⟨U, hu, hu', hc⟩ := normal_exists_closure_subset hk ha.isOpen_compl hd
  obtain ⟨b, hb, hb', hb''⟩ := exists_continuous_zero_one_of_isClosed ha
    isClosed_closure (disjoint_left.mpr fun _ hx hy ↦ hc hy hx)
  refine ⟨U, b, hu, hu', hb'', fun _ hx ↦ hb' (subset_closure hx), fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, W i by rw [hw]; trivial)
  exact ⟨i, Nat.le_of_lt_succ i.isLt, hb (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩)⟩

assert_standard_axioms Leaves.cutoff

end TopologyByExample.FixedPointIndex.OrbitTime
