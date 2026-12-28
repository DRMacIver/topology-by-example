/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Data.Nat.Pairing

/-!
# Finite families of subsets of the natural-number grid

A vertex has finite fibres over all but finitely many columns. Every
sequence in the grid visits a fixed vertex infinitely often, yet
finitely many vertices never cover the grid. The nonempty finite
families of vertices with nonempty intersection, ordered by inclusion,
translate these conditions into weak compact-boundedness and failure
of compact-boundedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GridIncidence

/-- A vertex of the grid incidence space. -/
def Vertex (A : Set (ℕ × ℕ)) : Prop :=
  ∀ᶠ i in atTop, {j | (i, j) ∈ A}.Finite

/-- Nonempty finite families of vertices with a common grid point. -/
structure Space where
  /-- The vertices of a point. -/
  family : Set (Set (ℕ × ℕ))
  /-- At least one vertex. -/
  inhabited : family.Nonempty
  /-- Only finitely many vertices. -/
  finite : family.Finite
  /-- Each member is a vertex. -/
  valid : ∀ A ∈ family, Vertex A
  /-- The common grid point. -/
  witness : ∃ p, ∀ A ∈ family, p ∈ A

private def one (A : Set (ℕ × ℕ)) (ha : Vertex A) (hn : A.Nonempty) : Space :=
  ⟨{A}, singleton_nonempty _, finite_singleton _, forall_mem_singleton.mpr ha,
    hn.imp fun _ h ↦ forall_mem_singleton.mpr h⟩

private def test (p : ℕ × ℕ) : Space :=
  one {p} (Eventually.of_forall fun _ ↦ (finite_singleton p.2).subset
    fun _ he ↦ congrArg Prod.snd (mem_singleton_iff.mp he)) (singleton_nonempty _)

instance : Nontrivial Space := by
  refine ⟨test (0, 0), test (0, 1), fun h ↦ ?_⟩
  have he : ({(0, 0)} : Set (ℕ × ℕ)) ∈ (test (0, 1)).family :=
    h ▸ (show ({(0, 0)} : Set (ℕ × ℕ)) ∈ (test (0, 0)).family from rfl)
  simp [test, one] at he

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ y, x.family ⊆ y.family → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hv x hx y hy := ⟨hu x hx.1 y hy, hv x hx.2 y hy⟩
  isOpen_sUnion _ hs x hx y hy := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hu, hs U hu x hx y hy⟩

private def up (S : Set (Set (ℕ × ℕ))) : Set Space := {x | S ⊆ x.family}

private theorem open_up (S) : IsOpen (up S) := fun _ hx _ hy ↦
  (show S ⊆ _ from hx).trans hy

/-- A point lies in only finitely many least neighbourhoods. -/
theorem pointFinite : HasPointFiniteBase Space := by
  refine ⟨range fun x : Space ↦ up x.family, isTopologicalBasis_of_isOpen_of_nhds
    (forall_mem_range.mpr fun _ ↦ open_up _) (fun x _ hx ho ↦
      ⟨_, mem_range_self x, Subset.rfl, fun y hy ↦ ho x hx y hy⟩), fun x ↦ ?_⟩
  refine (x.finite.powerset.image up).subset ?_
  rintro _ ⟨⟨y, rfl⟩, h⟩
  exact ⟨_, h, rfl⟩

private theorem recurrent (p : ℕ → ℕ × ℕ) :
    ∃ A : Set (ℕ × ℕ), Vertex A ∧ ∃ᶠ n in atTop, p n ∈ A := by
  classical
  by_cases h : ∃ i, ∃ᶠ n in atTop, (p n).1 = i
  · obtain ⟨i, hi⟩ := h
    refine ⟨{a | a.1 = i}, ?_, hi⟩
    filter_upwards [eventually_gt_atTop i] with k hk
    exact (finite_empty : (∅ : Set ℕ).Finite).subset fun _ he ↦
      (hk.ne' (show k = i from he)).elim
  have visit (i : ℕ) : ∃ j : ℕ, (∃ n, (p n).1 = i) → ∃ n, p n = (i, j) := by
    by_cases hi : ∃ n, (p n).1 = i
    · obtain ⟨n, rfl⟩ := hi
      exact ⟨_, fun _ ↦ ⟨n, rfl⟩⟩
    exact ⟨0, fun he ↦ (hi he).elim⟩
  choose f hf using visit
  refine ⟨{a | a.2 = f a.1}, Eventually.of_forall fun i ↦ finite_singleton (f i), ?_⟩
  by_contra hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (not_frequently.mp hn)
  have hf' : ∀ᶠ n in atTop, (p n).1 ∈ (fun m ↦ (p m).1) '' Iio N := by
    refine Eventually.of_forall fun n ↦ ?_
    obtain ⟨m, hm⟩ := hf _ ⟨n, rfl⟩
    refine ⟨m, lt_of_not_ge fun he ↦ hN m he ?_, by change (p m).1 = _; rw [hm]⟩
    rw [hm]
    rfl
  have hh : ∃ᶠ n in atTop, ∃ i ∈ (fun m ↦ (p m).1) '' Iio N, (p n).1 = i :=
    hf'.frequently.mono fun _ hn ↦ ⟨_, hn, rfl⟩
  obtain ⟨i, -, hi⟩ := ((finite_Iio N).image _).frequently_exists.mp hh
  exact h ⟨i, hi⟩

/-- A recurring vertex gives one compact neighbourhood meeting infinitely
many terms. -/
theorem weaklyCompactBounded : WeaklyCompactBoundedSpace Space := by
  intro U ho hn
  choose x hx using hn
  choose p hp using fun n ↦ (x n).witness
  obtain ⟨A, ha, hf⟩ := recurrent p
  obtain ⟨m, hm⟩ := hf.exists
  let a := one A ha ⟨p m, hm⟩
  refine ⟨saturation {a}, isCompact_saturation_singleton _, hf.mono fun n hn ↦ ?_⟩
  let y : Space := ⟨insert A (x n).family, insert_nonempty _ _, (x n).finite.insert _,
    forall_mem_insert.mpr ⟨ha, (x n).valid⟩, p n, forall_mem_insert.mpr ⟨hn, hp n⟩⟩
  refine ⟨y, ho n _ (hx n) y (subset_insert _ _), mem_sInter.mpr fun V hv ↦ ?_⟩
  exact hv.1 a (hv.2 rfl) y (singleton_subset_iff.mpr (mem_insert _ _))

/-- The tests at individual grid points cannot all be met by a compact set. -/
theorem not_compactBounded : ¬ CompactBoundedSpace Space := by
  classical
  intro h
  obtain ⟨K, hk, hh⟩ := h (fun n ↦ up (test n.unpair).family)
    (fun _ ↦ open_up _) fun n ↦ ⟨test _, Subset.rfl⟩
  choose A ha using fun x : Space ↦ x.inhabited
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun x ↦ up {A x}) (fun _ ↦ open_up _)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, singleton_subset_iff.mpr (ha x)⟩)
  have hfin : ∀ᶠ i in atTop, ∀ x ∈ s, {j | (i, j) ∈ A x}.Finite :=
    (eventually_all_finset s).mpr fun x _ ↦ x.valid _ (ha x)
  obtain ⟨i, hi⟩ := hfin.exists
  have hf := s.finite_toSet.biUnion (fun x hx ↦ hi x hx)
  obtain ⟨j, hj⟩ := hf.exists_notMem
  obtain ⟨y, hy, hyK⟩ := hh (Nat.pair i j)
  rw [Nat.unpair_pair] at hy
  obtain ⟨p, hp⟩ := y.witness
  have he : p = (i, j) := hp _ ((show (test (i, j)).family ⊆ _ from hy) rfl)
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hs hyK)
  subst p
  exact hj (mem_iUnion₂.mpr ⟨x, hx, hp _ ((show {A x} ⊆ y.family from hxy) rfl)⟩)

end TopologyByExample.GridIncidence
