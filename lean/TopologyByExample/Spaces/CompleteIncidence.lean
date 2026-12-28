/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Real.Cardinality

/-!
# Incidences of all ordered pairs of reals

A vertex belongs to one least neighbourhood, and an edge to at most
three. Yet the least vertex neighbourhoods all pairwise intersect,
so there is no σ-disjoint base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompleteIncidence

/-- A vertex for each real number and an isolated edge for each ordered pair. -/
inductive Space
  /-- A vertex. -/
  | vertex (x : ℝ)
  /-- An edge joining two vertices, possibly equal. -/
  | edge (x y : ℝ)

open Space

instance : Nontrivial Space := ⟨vertex 0, edge 0 0, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x y, vertex x ∈ U ∨ vertex y ∈ U → edge x y ∈ U
  isOpen_univ _ _ _ := trivial
  isOpen_inter _ _ hu hv x y h :=
    ⟨hu x y (h.imp And.left And.left), hv x y (h.imp And.right And.right)⟩
  isOpen_sUnion _ hs x y h := by
    rcases h with ⟨U, hu, hx⟩ | ⟨U, hu, hx⟩
    · exact ⟨U, hu, hs U hu _ _ (.inl hx)⟩
    · exact ⟨U, hu, hs U hu _ _ (.inr hx)⟩

private def star (x : ℝ) : Set Space := {p | match p with
  | vertex y => y = x
  | edge y z => y = x ∨ z = x}

private def least : Space → Set Space
  | vertex x => star x
  | edge x y => {edge x y}

private theorem open_least (p : Space) : IsOpen (least p) := by
  cases p with
  | vertex _ => exact fun _ _ h ↦ h
  | edge _ _ => intro x y h; simp [least] at h

private theorem mem_least (p : Space) : p ∈ least p := by
  cases p <;> rfl

private theorem least_subset {p : Space} {U : Set Space} (hu : IsOpen U) (hp : p ∈ U) :
    least p ⊆ U := by
  cases p with
  | edge _ _ => exact singleton_subset_iff.mpr hp
  | vertex x =>
    rintro (w | ⟨y, z⟩) h
    · exact (show w = x from h).symm ▸ hp
    exact hu y z ((show y = x ∨ z = x from h).imp (fun he : y = x ↦ he.symm ▸ hp)
      (fun he : z = x ↦ he.symm ▸ hp))

/-- The least neighbourhoods of vertices and edges form a point-finite base. -/
theorem pointFinite : HasPointFiniteBase Space := by
  refine ⟨range least, isTopologicalBasis_of_isOpen_of_nhds
    (forall_mem_range.mpr open_least) (fun p _ hp hu ↦
      ⟨_, mem_range_self p, mem_least p, least_subset hu hp⟩), ?_⟩
  rintro (x | ⟨x, y⟩)
  · refine (finite_singleton (least (vertex x))).subset ?_
    rintro _ ⟨⟨(i | ⟨y, z⟩), rfl⟩, h⟩
    · have he : x = i := h
      rw [he]
      rfl
    · simp [least] at h
  refine ((finite_singleton (least (edge x y))).insert
    (least (vertex y)) |>.insert (least (vertex x))).subset ?_
  rintro _ ⟨⟨(z | ⟨u, v⟩), rfl⟩, h⟩
  · rcases (show x = z ∨ y = z from h) with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr (Or.inl rfl)
  have he : edge x y = edge u v := h
  exact Or.inr (Or.inr (congrArg least he.symm))

/-- Each dense set contains all the edges. -/
theorem submaximal : SubmaximalSpace Space := by
  intro D hd x y _
  exact hd.mem_of_isOpen_singleton (open_least (edge x y))

/-- The compulsory vertex stars cannot be split into countably many
disjoint families. -/
theorem not_sigmaDisjoint : ¬ HasSigmaDisjointBase Space := by
  rintro ⟨B, hd, hb⟩
  have need (x : ℝ) : ∃ n, star x ∈ B n := by
    obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open
      (mem_least (vertex x)) (open_least _)
    have he : U = star x := Subset.antisymm hs (least_subset (hb.isOpen hu) hx)
    exact mem_iUnion.mp (he ▸ hu)
  choose n hn using need
  have hi : Function.Injective n := by
    intro x y he
    have hy : star y ∈ B (n x) := he.symm ▸ hn y
    have heq : star x = star y := by_contra fun h ↦
      disjoint_left.mp (hd _ (hn x) hy h) (show edge x y ∈ star x from Or.inl rfl)
        (show edge x y ∈ star y from Or.inr rfl)
    exact heq.subset (mem_least (vertex x))
  exact not_countable hi.countable

end TopologyByExample.CompleteIncidence
