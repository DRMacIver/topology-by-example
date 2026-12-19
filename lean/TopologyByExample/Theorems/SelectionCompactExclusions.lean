/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionDensity
import TopologyByExample.Theorems.DispersionOpenCovers
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.TypeStar

/-!
# Limit point compactness and countable dispersion sets

Limit point compactness bounds a continuous real function on the closed points.
With a countable dispersion set, only countably many values remain, so
connectedness gives a bound on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real function on a limit point compact space is bounded above
on the closed points, without any separation assumption. -/
theorem bddAbove_closedPoints_of_limitPointCompact
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (f : C(X, ℝ)) :
    BddAbove (f '' {x : X | IsClosed ({x} : Set X)}) := by
  by_contra hn
  have hex (n : ℕ) : ∃ x : X, IsClosed ({x} : Set X) ∧ n < f x := by
    obtain ⟨_, ⟨x, hx, rfl⟩, hn'⟩ := not_bddAbove_iff.mp hn n
    exact ⟨x, hx, hn'⟩
  choose y hy hgt using hex
  have hi : (range y).Infinite := by
    intro hf
    obtain ⟨m, hm⟩ := (hf.image f).bddAbove
    obtain ⟨n, hn'⟩ := exists_nat_gt m
    exact (hn'.trans (hgt n)).not_ge (hm ⟨_, mem_range_self n, rfl⟩)
  obtain ⟨x, hx⟩ := hl _ hi
  obtain ⟨k, hk⟩ := exists_nat_gt (f x)
  let B := ⋃ n ∈ Finset.range k, ({y n} : Set X) \ {x}
  have hb : IsClosed B := by
    refine isClosed_biUnion_finset fun n _ ↦ ?_
    by_cases he : y n = x
    · simp [he]
    rw [sdiff_eq_left.mpr (disjoint_singleton.mpr he)]
    exact hy n
  have hxb : x ∉ B := by simp [B]
  obtain ⟨_, ⟨⟨hyU, hyB⟩, n, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (((isOpen_lt f.continuous (continuous_const (y := (k : ℝ)))).sdiff hb).mem_nhds ⟨hk, hxb⟩)
  have hnk : n < k := Nat.cast_lt.mp ((hgt n).trans hyU)
  exact hyB (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hnk, rfl, hne⟩)

variable [PreconnectedSpace X] [HasCountableDispersionSet X]

private theorem bddAbove_of_limitPointCompact_dispersion
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (f : C(X, ℝ)) :
    BddAbove (range f) := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨m, hm⟩ := bddAbove_closedPoints_of_limitPointCompact hl f
  by_contra hn
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := not_bddAbove_iff.mp hn m
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := not_bddAbove_iff.mp hn (f a)
  refine hb.not_ge (Cardinal.Real.Ioo_countable_iff.mp ((hc.image f).mono ?_))
  intro t ht
  obtain ⟨x, rfl⟩ := intermediate_value_univ a b f.continuous ⟨ht.1.le, ht.2.le⟩
  by_contra h
  have hx : x ∉ D := fun hxD ↦ h ⟨x, hxD, rfl⟩
  refine (ha.trans ht.1).not_ge (hm ⟨x, isClosed_of_closure_subset ?_, rfl⟩)
  intro y hy
  by_contra hne
  exact h ⟨y, DispersionOpenCovers.punctured_subset hd hx ⟨hy, hne⟩,
    ((specializes_iff_mem_closure.mpr hy).map f.continuous).eq.symm⟩

/-- A connected limit point compact space with a countable dispersion set
is pseudocompact. -/
theorem pseudocompact_of_connected_limitPointCompact_dispersion
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : PseudocompactSpace X := by
  refine ⟨fun f ↦ ⟨bddAbove_of_limitPointCompact_dispersion hl f, ?_⟩⟩
  obtain ⟨m, hm⟩ := bddAbove_of_limitPointCompact_dispersion hl ⟨fun x ↦ -f x, f.continuous.neg⟩
  refine ⟨-m, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (hm ⟨x, rfl⟩)

end TopologyByExample
