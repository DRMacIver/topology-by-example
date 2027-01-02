/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Filter
public import TopologyByExample.Theorems.AlphaTriple.Basic
public import TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The bounding ideal for three prescribed row ideals

Apply three different tests to each section of a matrix set.
Ultrafilter membership detects cofinite sections, and the other
two tests are infinitude and nonemptiness. We prescribe a separate
ideal of exceptional labels for each test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix SetTheory

/-- The second coordinates of points in the section over i. -/
def fibre (A : Set D) (i : ℕ) : Set ℕ := Prod.mk i ⁻¹' A

/-- Labels where the section belongs to the chosen free ultrafilter. -/
def large (p : Ultrafilter ℕ) (A : Set D) : Set ℕ := {i | fibre A i ∈ p}

/-- Labels of infinite sections. -/
def many (A : Set D) : Set ℕ := {i | (fibre A i).Infinite}

/-- All labels present. -/
def used (A : Set D) : Set ℕ := Prod.fst '' A

/-- A matrix set satisfies the three bounds. -/
structure Allowed (p : Ultrafilter ℕ) (B H T : Set (Set ℕ)) (A : Set D) : Prop where
  /-- The ultrafilter bound. -/
  cofinite : large p A ∈ B
  /-- The bound on infinite sections. -/
  infinite : many A ∈ H
  /-- The bound on the projection. -/
  hit : used A ∈ T

variable {p : Ultrafilter ℕ} {A C : Set D} {i : ℕ} {B H T : Set (Set ℕ)}

/-- Each label in the projection has a nonempty section. -/
theorem mem_used : i ∈ used A ↔ (fibre A i).Nonempty := by
  constructor
  · rintro ⟨⟨j, k⟩, hk, rfl⟩
    exact ⟨k, hk⟩
  rintro ⟨k, hk⟩
  exact ⟨(i, k), hk, rfl⟩

/-- One section in the two coordinate systems. -/
theorem fibre_image (A : Set D) (i : ℕ) : Prod.mk i '' fibre A i = row i ∩ A := by
  ext z
  constructor
  · rintro ⟨k, hk, rfl⟩
    exact ⟨rfl, hk⟩
  rintro ⟨hz, hm⟩
  exact ⟨z.2, (show z.1 = i from hz) ▸ (show (z.1, z.2) ∈ A from hm),
    Prod.ext (show z.1 = i from hz).symm rfl⟩

/-- Infinite sections are exactly infinite intersections with the
standard rows. -/
theorem mem_many : i ∈ many A ↔ (row i ∩ A).Infinite := by
  rw [← fibre_image]
  exact ⟨fun h ↦ Set.Infinite.image (Prod.mk_right_injective i).injOn h,
    Set.Infinite.of_image _⟩

/-- A cofinite section necessarily passes the ultrafilter test. -/
theorem forced_large (hp : IsPPointUltrafilter p) (h : (row i \ A).Finite) :
    i ∈ large p A := by
  apply hp.1
  exact mem_cofinite.mpr ((h.preimage (Prod.mk_right_injective i).injOn).subset
    fun _ h ↦ ⟨rfl, h⟩)

/-- Disjoint sets cannot both have large section at the same label. -/
theorem large_disjoint (p : Ultrafilter ℕ) (hd : Disjoint A C) :
    Disjoint (large p A) (large p C) := by
  apply disjoint_left.mpr
  intro i ha hc
  obtain ⟨k, hk, he⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (show fibre A i ∈ p from ha) (show fibre C i ∈ p from hc))
  exact disjoint_left.mp hd hk he

/-- The union of two allowed sets is allowed. -/
theorem Allowed.union (hc : Nested B H T) (ha : Allowed p B H T A) (he : Allowed p B H T C) :
    Allowed p B H T (A ∪ C) := by
  refine ⟨hc.cofinite.lower ?_ (hc.cofinite.union ha.cofinite he.cofinite),
    hc.infinite.lower ?_ (hc.infinite.union ha.infinite he.infinite),
    by simpa only [used, image_union] using hc.hit.union ha.hit he.hit⟩
  · exact fun _ h ↦ Ultrafilter.union_mem_iff.mp h
  intro i h
  by_contra hn
  obtain ⟨hs, ht⟩ := not_or.mp hn
  exact h ((not_infinite.mp hs).union (not_infinite.mp ht))

/-- The bound is hereditary. -/
theorem Allowed.mono (hc : Nested B H T) (he : Allowed p B H T C) (h : A ⊆ C) :
    Allowed p B H T A :=
  ⟨hc.cofinite.lower (fun _ e ↦ mem_of_superset e (preimage_mono h)) he.cofinite,
    hc.infinite.lower (fun _ e ↦ Set.Infinite.mono (preimage_mono h) e) he.infinite,
    hc.hit.lower (image_mono h) he.hit⟩

end TopologyByExample.Alpha.Triple
