/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormHull
public import TopologyByExample.Theorems.ConnectedCuts.Corrections

/-!
# Functions invariant under an infinite subspace

A line in the subspace pairs terms of equal value, and there are enough
lines to avoid any finite set of nonzero vectors. This puts even arbitrary
functions constant on the cosets into the norm hull.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- The line spanned by a coordinate, viewed as a finite sample. -/
def lineWindow (i : Coordinate) : Window :=
  ⟨line i, (Set.finite_singleton i.val).insert 0⟩

open Classical in
theorem lineWindow_sum (i : Coordinate) (f : Full) (x : V) :
    (lineWindow i).norm f x = f x + f (x + i.val) := by
  have he : (lineWindow i).property.toFinset = {0, i.val} := by
    ext w
    rw [Set.Finite.mem_toFinset, Finset.mem_insert, Finset.mem_singleton]
    rfl
  rw [Window.norm_apply, he, Finset.sum_pair (Ne.symm i.property), add_zero]

theorem periodic_mem {L : Flat} (hL : (L : Set V).Infinite) {f : Full}
    (h : ∀ x, ∀ u ∈ L, f (x + u) = f x) : f ∈ fullHull := by
  apply mem_fullHull.mpr
  intro D hD h0
  obtain ⟨v, hv, hn⟩ := hL.exists_notMem_finite (hD.insert 0)
  let i : Coordinate := ⟨v, fun he ↦ hn (.inl he)⟩
  refine ⟨lineWindow i, disjoint_left.mpr ?_, ?_⟩
  · rintro x (rfl | he) hx
    · exact h0 hx
    · rw [he] at hx
      exact hn (.inr hx)
  · funext x
    rw [lineWindow_sum, h x _ hv]
    exact ZModModule.add_self _

theorem fullSubgroup_le_hull : fullSubgroup V ≤ fullHull := by
  apply Submodule.span_le.mpr
  rintro _ ⟨L, rfl⟩
  apply periodic_mem L.property
  intro x u hu
  have he : x + u ∈ L.val ↔ x ∈ L.val := by
    refine ⟨fun h ↦ ?_, fun h ↦ L.val.add_mem h hu⟩
    simpa only [add_assoc, ZModModule.add_self, add_zero] using L.val.add_mem h hu
  classical
  change (if x + u ∈ L.val then (1 : Scalar) else 0) = (if x ∈ L.val then 1 else 0)
  simp only [he]

theorem subgroup_le_hull : subgroup ≤ hull :=
  Submodule.map_mono fullSubgroup_le_hull

end TopologyByExample.ConnectedCuts.Boolean
