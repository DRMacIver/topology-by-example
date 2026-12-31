/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.GraphMotion
public import TopologyByExample.Theorems.CWFixedPoints.Graph.CrossingFixed

/-!
# Combining disjoint crossings on a graph

Every edge has one crossing whose constant value is its right endpoint.
Further crossings fit in disjoint intervals to its left. Their profiles
sum to an edge map taking values in the unit interval, constant near
both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace

variable {Y : Type} [TopologicalSpace Y] {G : EdgeSpace Y} {κ : Type}

/-- Disjoint crossings with one terminal crossing on each edge. -/
structure Layout (G : EdgeSpace Y) (κ : Type) where
  /-- Edge on which the crossing is placed. -/
  edge : κ → G.E
  /-- Parameters of the crossing. -/
  pair : κ → Crossing
  /-- Different crossings on the same edge use disjoint intervals. -/
  separate : ∀ a b, edge a = edge b → a ≠ b → Disjoint (pair a).zone (pair b).zone
  /-- A final crossing on every edge. -/
  terminal : ∀ e, ∃ a, edge a = e ∧ (pair a).q = 1

namespace Layout

variable [Fintype κ] (L : Layout G κ)

open Classical in
/-- Sum of the crossing maps on an edge. -/
def profile (e : G.E) : C(ℝ, ℝ) :=
  ⟨fun t ↦ ∑ a, if L.edge a = e then (L.pair a).profile t else 0, by
    apply continuous_finsetSum
    intro a _
    by_cases h : L.edge a = e
    · simp only [ite_eq_left h]
      exact (L.pair a).profile.continuous
    simp only [ite_eq_right h]
    exact continuous_const⟩

theorem inside {a : κ} {t : ℝ} (ht : t ∈ (L.pair a).zone) :
    L.profile (L.edge a) t = (L.pair a).profile t := by
  rw [profile, ContinuousMap.coe_mk, Finset.sum_eq_single a]
  · exact ite_eq_left rfl
  · intro b _ hb
    split
    · rename_i h
      exact (L.pair b).profile_off
        (disjoint_left.mp (L.separate a b h.symm (Ne.symm hb)) ht)
    rfl
  simp

theorem outside {e : G.E} {t : ℝ} (h : ∀ a, L.edge a = e → t ∉ (L.pair a).zone) :
    L.profile e t = 0 := by
  rw [profile, ContinuousMap.coe_mk]
  refine Finset.sum_eq_zero fun a _ ↦ ?_
  split
  · exact (L.pair a).profile_off (h a ‹_›)
  rfl

theorem maps (e : G.E) : MapsTo (L.profile e) I I := by
  intro t _
  by_cases h : ∃ a, L.edge a = e ∧ t ∈ (L.pair a).zone
  · obtain ⟨a, rfl, ht⟩ := h
    rw [L.inside ht]
    exact (L.pair a).profile_mem t
  push Not at h
  rw [L.outside h]
  exact unitInterval.zero_mem

theorem zero (e : G.E) : ∀ᶠ t in 𝓝 0, L.profile e t = 0 := by
  have h : ∀ᶠ t in 𝓝 0, ∀ a, t < (L.pair a).path 0 :=
    eventually_all.mpr fun a ↦ gt_mem_nhds (L.pair a).pos
  exact h.mono fun _ ht ↦ L.outside fun a _ ha ↦ (ht a).asymm ha.1

theorem flat (a : κ) :
    ∀ᶠ t in 𝓝 (L.pair a).q, L.profile (L.edge a) t = (L.pair a).q := by
  filter_upwards [(L.pair a).profile_flat, isOpen_Ioo.mem_nhds (L.pair a).mem_zone]
    with t h ht
  exact (L.inside ht).trans h

theorem one (e : G.E) : ∀ᶠ t in 𝓝 1, L.profile e t = 1 := by
  obtain ⟨a, rfl, ha⟩ := L.terminal e
  exact ha ▸ L.flat a

theorem fixed {e : G.E} {t : ℝ} (ht : 0 < t) (he : L.profile e t = t) :
    ∃ a, L.edge a = e ∧ (t ∈ (L.pair a).model.locus ∨ t = (L.pair a).q) := by
  by_cases h : ∃ a, L.edge a = e ∧ t ∈ (L.pair a).zone
  · obtain ⟨a, rfl, hm⟩ := h
    exact ⟨a, rfl, (L.pair a).profile_fixed ht ((L.inside hm).symm.trans he)⟩
  push Not at h
  exact (ht.ne ((L.outside h).symm.trans he)).elim

end Layout

end TopologyByExample.FixedPointIndex.EdgeSpace
