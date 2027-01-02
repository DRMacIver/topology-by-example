/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# An α₄ plan for every tall hit bound

A transversal either has infinitely many points over one label or has
only finite sections. In the latter case thin its labels into the hit
ideal. Both selections respect the two stronger bounds, regardless of
their size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix SetTheory

variable {p : Ultrafilter ℕ} {A C : Set D} {B H T : Set (Set ℕ)}

/-- The large labels form a subset of the labels with infinite section. -/
theorem large_subset (hp : IsPPointUltrafilter p) (A : Set D) : large p A ⊆ many A :=
  fun _ hm hf ↦ small_finite hp hf hm

/-- Every infinite section occurs in the projection. -/
theorem many_subset (A : Set D) : many A ⊆ used A :=
  fun _ h ↦ mem_used.mpr (Set.Infinite.nonempty h)

/-- For sets with only finitely many infinite sections, the projection
is the only additional condition. -/
theorem of_finite_many (hp : IsPPointUltrafilter p) (hc : Nested B H T)
    (he : (many A).Finite) (ht : used A ∈ T) : Allowed p B H T A :=
  ⟨hc.cofinite.finite (he.subset (large_subset hp A)), hc.infinite.finite he, ht⟩

/-- In particular every standard fibre is allowed. -/
theorem allowed_row (hp : IsPPointUltrafilter p) (hc : Nested B H T) (i : ℕ) :
    Allowed p B H T (row i) := by
  have hf : (used (row i)).Finite := by
    apply (finite_singleton i).subset
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  exact of_finite_many hp hc (hf.subset (many_subset _)) (hc.hit.finite hf)

/-- Thin an injective choice of points so its range satisfies the three
bounds. -/
theorem thin (hp : IsPPointUltrafilter p) (hc : Nested B H T) (ht : Tall T)
    (u : ℕ → D) : ∃ E : Set ℕ, E.Infinite ∧ Allowed p B H T (u '' E) := by
  by_cases h : ∃ i, (row i ∩ range u).Infinite
  · obtain ⟨i, hi⟩ := h
    refine ⟨u ⁻¹' row i, ?_, (allowed_row hp hc i).mono hc (image_preimage_subset _ _)⟩
    intro hf
    apply hi
    apply (hf.image u).subset
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, hx, rfl⟩
  obtain ⟨E, he, hu⟩ := hc.hit.thin ht (Prod.fst ∘ u)
  refine ⟨E, he, of_finite_many hp hc (finite_empty.subset ?_) ?_⟩
  · intro i hi
    exact h ⟨i, (mem_many.mp hi).mono (inter_subset_inter Subset.rfl (image_subset_range _ _))⟩
  rwa [used, image_image]

/-- The plan respects a tall hit bound with arbitrary nested stronger
bounds, provided at least the cofinite bound is proper. -/
def plan (hp : IsPPointUltrafilter p) (hc : Nested B H T) (ht : Tall T)
    (hb : B ≠ univ) : Plan where
  yes := .four
  no := .one
  small := Allowed p B H T
  mono h he := he.mono hc h
  union := Allowed.union hc
  rows := allowed_row hp hc
  thin s hs := by
    obtain ⟨u, hu, hm⟩ := choose_distinct s hs.1
    obtain ⟨E, he, ha⟩ := thin hp hc ht u
    refine ⟨u '' E, ?_, he.image hu.injOn, ha, he.mono fun i hi ↦ ?_⟩
    · rintro _ ⟨i, -, rfl⟩
      exact mem_iUnion.mpr ⟨i, hm i⟩
    exact ⟨u i, hm i, mem_image_of_mem u hi⟩
  block A ha h := by
    apply (hc.cofinite.law hb).proper
    exact hc.cofinite.lower (fun i _ ↦ forced_large hp (h i)) ha.cofinite

end TopologyByExample.Alpha.Triple
