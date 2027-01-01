/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMultiplicity
public import TopologyByExample.Theorems.AlphaProductsTestSpace
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Ultrafilter bounds for α₁.₅

Any ultrafilter on the matrix which misses each row and contains
every set cofinite in every row supplies an ideal for separating
α₁.₅ from α₁. Different choices of the ultrafilter yield different
behaviours when we relax disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

/-- For pairwise disjoint sets, even just on some infinite set of indices,
one can always take an infinite subunion outside the ultrafilter. -/
theorem small_subunion {X : Type*} (u : Ultrafilter X) {s : ℕ → Set X}
    {I : Set ℕ} (hi : I.Infinite) (hd : I.Pairwise (Disjoint on s)) :
    ∃ J ⊆ I, J.Infinite ∧ (⋃ n ∈ J, s n) ∉ u := by
  obtain ⟨A, ha, B, hb, ha', hb', hd'⟩ := InfiniteThinning.exists_disjoint_infinite_subsets hi
  by_cases hm : (⋃ n ∈ A, s n) ∈ u
  · refine ⟨B, hb, hb', fun hn ↦ ?_⟩
    obtain ⟨z, hz, hw⟩ := Ultrafilter.nonempty_of_mem (inter_mem hm hn)
    obtain ⟨n, hna, hnz⟩ := mem_iUnion₂.mp hz
    obtain ⟨m, hmb, hmz⟩ := mem_iUnion₂.mp hw
    have hne : n ≠ m := fun h ↦ disjoint_left.mp hd' hna (h.symm ▸ hmb)
    exact disjoint_left.mp (hd (ha hna) (hb hmb) hne) hnz hmz
  exact ⟨A, ha, ha', hm⟩

/-- Ultrafilters disallowing a cofinite amalgamation of the standard rows. -/
structure Bound (u : Ultrafilter D) : Prop where
  /-- No row belongs to the ultrafilter. -/
  rows : ∀ n, row n ∉ u
  /-- Every cofinite amalgamation of the rows belongs to the ultrafilter. -/
  block : ∀ A, Captures row A .one → A ∈ u

variable {u : Ultrafilter D}

/-- The ideal of sets outside such an ultrafilter separates α₁.₅ from α₁. -/
def Bound.plan (h : Bound u) : Plan where
  yes := .half
  no := .one
  small A := A ∉ u
  mono h ha hm := ha (mem_of_superset hm h)
  union hs ht h := (Ultrafilter.union_mem_iff.mp h).elim hs ht
  rows := h.rows
  thin s hs := by
    obtain ⟨J, -, hj, hu⟩ := small_subunion u (infinite_univ (α := ℕ))
      (s := s) (fun _ _ _ _ h ↦ hs.2 rfl h)
    obtain ⟨j, h⟩ := hj.nonempty
    refine ⟨_, iUnion₂_subset fun i _ ↦ subset_iUnion s i,
      (hs.1 j).mono (subset_iUnion₂ (s := fun i _ ↦ s i) j h), hu, hj.mono ?_⟩
    intro n hn
    change (s n \ _).Finite
    rw [sdiff_eq_empty.mpr (subset_iUnion₂ (s := fun i _ ↦ s i) n hn)]
    exact finite_empty
  block A ha hc := ha (h.block A hc)

end TopologyByExample.Alpha.Overlap
