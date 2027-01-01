/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Codes
public import TopologyByExample.Theorems.Transversal.Hitting.Tests
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Three sorts of positions in each converging row

Put a branch through a finite set of positions in each row for
single hits and through a disjoint infinite set for infinite
intersections. Use the remaining positions to test cofinite capture.
The same graph tests can now impose three different ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

variable {B H T : Set (Set ℕ)} {G : (ℕ → ℕ) → Set (Set ℕ)}

/-- Require each designated branch to converge. -/
def Coding.designated (C : Coding) (H T : Set (Set ℕ)) : Set (Set D) :=
  C.many '' H ∪ C.hits '' T

/-- If the codes at the entries on Z do not follow a particular branch,
the partial graph meets the corresponding set on that branch finitely. -/
theorem Coding.finite {C : Coding} {f : ℕ → ℕ} {Q Z : Set ℕ} {A : Set D}
    (hs : A ⊆ C.many Q ∪ C.hits Q)
    (hf : {i ∈ Z | i ∈ Q ∧ ∀ j < i, (j ∈ C.code (entry f i) ↔ j ∈ Q)}.Finite) :
    (entry f '' Z ∩ A).Finite := by
  refine (hf.image (entry f)).subset ?_
  rintro _ ⟨⟨i, hi, rfl⟩, ha⟩
  exact ⟨i, ⟨hi, C.agrees Q _ (hs ha)⟩, rfl⟩

/-- The unreserved positions force the cofinite ideal into the proposed bound. -/
theorem Coding.cofinite_le (C : Coding) (hl : ∀ f, orth (orth (G f)) ⊆ B) :
    rowIdeal .cofinite (Raw.origin (graphTests G (C.designated H T))) row ⊆ B := by
  rintro E ⟨A, ha, he⟩
  by_contra hn
  have hw (i : ℕ) (hi : i ∈ E) : (row i ∩ (A ∩ C.blank)).Nonempty := by
    obtain ⟨z, ⟨hr, hb⟩, hz⟩ := (C.infinite_blank i).exists_notMem_finite (he i hi)
    exact ⟨z, hr, by_contra fun h ↦ hz ⟨hr, h⟩, hb⟩
  obtain ⟨f, hf⟩ := choose_graph hw
  have hbad : ¬ ∀ Z ∈ orth (G f), (E ∩ Z).Finite := fun h ↦ hn (hl f h)
  push Not at hbad
  obtain ⟨Z, hz, hi⟩ := hbad
  refine reject ha (f := f) hi
    (fun Q hQ ↦ (hz Q hQ).subset (inter_subset_inter inter_subset_right Subset.rfl))
    ?_ (fun i h ↦ (hf i h.1).1)
  have hb : entry f '' (E ∩ Z) ⊆ C.blank :=
    image_subset_iff.mpr fun i h ↦ (hf i h.1).2
  rintro _ (⟨Q, -, rfl⟩ | ⟨Q, -, rfl⟩)
  · exact finite_empty.subset fun _ h ↦
      (disjoint_left.mp (C.not_blank Q) (.inl h.2) (hb h.1)).elim
  exact finite_empty.subset fun _ h ↦
    (disjoint_left.mp (C.not_blank Q) (.inr h.2) (hb h.1)).elim

/-- Branch avoidance is needed for the two weaker ideals only. -/
def AvoidsBranches (G : (ℕ → ℕ) → Set (Set ℕ)) (H : Set (Set ℕ)) : Prop :=
  ∀ f, ∀ E ∉ H, ∀ c : ℕ → Set ℕ,
    ∃ Z ⊆ E, Z.Infinite ∧ Z ∈ orth (G f) ∧ ∀ Q ∈ H,
      {i ∈ Z | i ∈ Q ∧ ∀ j < i, (j ∈ c i ↔ j ∈ Q)}.Finite

/-- Any candidate for infinite intersection admits a graph off the reserved positions.
Avoid all the branches coding infinite intersections on that graph. -/
theorem Coding.infinite_le (C : Coding) (h : AvoidsBranches G H) :
    rowIdeal .infinite (Raw.origin (graphTests G (C.designated H T))) row ⊆ H := by
  rintro E ⟨A, ha, he⟩
  by_contra hn
  have hw (i : ℕ) (hi : i ∈ E) : (row i ∩ (A \ C.reserved)).Nonempty := by
    have hi' : (row i ∩ A).Infinite := he i hi
    obtain ⟨z, hz, h⟩ := hi'.exists_notMem_finite (C.finite_reserved i)
    exact ⟨z, hz.1, hz.2, fun hm ↦ h ⟨hz.1, hm⟩⟩
  obtain ⟨f, hf⟩ := choose_graph hw
  obtain ⟨Z, hs, hi, hz, ht⟩ := h f E hn fun i ↦ C.code (entry f i)
  refine reject ha (f := f) hi hz ?_ fun i h ↦ (hf i (hs h)).1
  rintro _ (⟨Q, hQ, rfl⟩ | ⟨Q, -, rfl⟩)
  · exact Coding.finite (C := C) subset_union_left (ht Q hQ)
  refine finite_empty.subset ?_
  rintro _ ⟨⟨i, hm, rfl⟩, h⟩
  exact ((hf i (hs hm)).2 (C.in_reserved Q h)).elim

/-- For arbitrary hits we avoid both types of branches at once. -/
theorem Coding.hit_le (C : Coding) (hh : H ⊆ T) (h : AvoidsBranches G T) :
    rowIdeal .hit (Raw.origin (graphTests G (C.designated H T))) row ⊆ T := by
  rintro E ⟨A, ha, he⟩
  by_contra hn
  obtain ⟨f, hf⟩ := choose_graph (E := E) (A := A) he
  obtain ⟨Z, hs, hi, hz, ht⟩ := h f E hn fun i ↦ C.code (entry f i)
  refine reject ha (f := f) hi hz ?_ fun i h ↦ hf i (hs h)
  rintro _ (⟨Q, hQ, rfl⟩ | ⟨Q, hQ, rfl⟩)
  · exact Coding.finite (C := C) subset_union_left (ht Q (hh hQ))
  exact Coding.finite (C := C) subset_union_right (ht Q hQ)

/-- Assemble the three tests in a single countable almost discrete space. -/
theorem display_of_avoid (hn : Nested B H T)
    (hl : ∀ f, orth (orth (G f)) ⊆ B)
    (hb : ∀ E ∈ B, ∃ g : ℕ → ℕ, ∀ f, {n ∈ E | g n < f n} ∈ orth (orth (G f)))
    (hh : AvoidsBranches G H) (ht : AvoidsBranches G T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T := by
  obtain ⟨C⟩ := exists_coding
  let M := C.designated H T
  let tests := graphTests G M
  have hrows := rows_avoid G M
  refine ⟨_, _, Raw.origin tests, Raw.ground _ hrows, row, Raw.rows _ hrows, Timing.disjoint_rows,
    Subset.antisymm (C.cofinite_le hl) ?_, Subset.antisymm (C.infinite_le hh) ?_,
    Subset.antisymm (C.hit_le hn.second ht) ?_⟩
  · intro E he
    obtain ⟨g, hg⟩ := hb E he
    exact tails hg
  · intro E he
    exact ⟨C.many E, converge (M := M) (.inl (mem_image_of_mem _ he)), C.often E⟩
  intro E he
  exact ⟨C.hits E, converge (M := M) (.inr (mem_image_of_mem _ he)), C.hit E⟩

end RowGraphs

end TopologyByExample.Alpha
