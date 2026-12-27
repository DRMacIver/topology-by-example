/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Compactness.Compact

/-!
# Two criteria for shore sets in compact metric spaces

A dense union of continua through a common point is enough to avoid a shore set
in arbitrarily good approximations. Conversely, two open sets that no avoiding
continuum can meet simultaneously witness failure of the shore property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {X : Type*} [MetricSpace X]

/-- A shore set can be avoided by compact connected sets coming arbitrarily close
to every point of the space. -/
def IsShoreSet (A : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K.Nonempty ∧
    Disjoint K A ∧ ∀ x : X, ∃ y ∈ K, dist x y < ε

variable {A : Set X}

/-- A dense union of continua through a common point, all missing `A`, makes `A`
a shore set. Compactness reduces the approximations to finite unions. -/
theorem isShoreSet_of_common_point [CompactSpace X] (r : X)
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ K : Set X,
      IsCompact K ∧ IsConnected K ∧ r ∈ K ∧ Disjoint K A ∧ (K ∩ U).Nonempty) :
    IsShoreSet A := by
  classical
  intro ε hε
  have h₁ (x : X) : ∃ K : Set X, ∃ y, IsCompact K ∧ IsConnected K ∧ r ∈ K ∧
      Disjoint K A ∧ y ∈ K ∧ x ∈ ball y ε := by
    obtain ⟨K, hk, hp, hr, hd, y, hy, hy'⟩ :=
      h _ isOpen_ball (show (ball x ε).Nonempty from ⟨x, mem_ball_self hε⟩)
    exact ⟨K, y, hk, hp, hr, hd, hy, mem_ball_comm.mp hy'⟩
  choose K y hk hp hr hd hy hxy using h₁
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ ball (y x) ε)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, hxy x⟩)
  let L := ⋃ x ∈ s, K x
  have hL : ∀ x, ∃ z ∈ L, dist x z < ε := by
    intro x
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨y i, mem_iUnion₂.mpr ⟨i, hi, hy i⟩, hx⟩
  have hn : L.Nonempty := by
    obtain ⟨z, hz, _⟩ := hL r
    exact ⟨z, hz⟩
  refine ⟨L, s.isCompact_biUnion fun i _ ↦ hk i, ⟨hn, ?_⟩, hn, ?_, hL⟩
  · apply isPreconnected_of_forall r
    intro z hz
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz
    exact ⟨K i, fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩, hr i, hi', (hp i).isPreconnected⟩
  · apply Set.disjoint_left.mpr
    intro z hz hza
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
    exact Set.disjoint_left.mp (hd i) hi hza

/-- A continuum missing a shore set can meet two prescribed nonempty open sets
simultaneously. -/
theorem IsShoreSet.meets_pair (h : IsShoreSet A) {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hu' : U.Nonempty) (hv' : V.Nonempty) :
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K A ∧
      (K ∩ U).Nonempty ∧ (K ∩ V).Nonempty := by
  obtain ⟨u, h₁⟩ := hu'
  obtain ⟨v, h₂⟩ := hv'
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds h₁)
  obtain ⟨ε, he, ht⟩ := Metric.mem_nhds_iff.mp (hv.mem_nhds h₂)
  obtain ⟨K, hk, hp, _, hA, ha⟩ := h _ (lt_min hd he)
  obtain ⟨x, hx, hx'⟩ := ha u
  obtain ⟨y, hy, hy'⟩ := ha v
  exact ⟨K, hk, hp, hA,
    ⟨x, hx, hs (mem_ball'.mpr (lt_min_iff.mp hx').1)⟩,
    ⟨y, hy, ht (mem_ball'.mpr (lt_min_iff.mp hy').2)⟩⟩

end TopologyByExample
