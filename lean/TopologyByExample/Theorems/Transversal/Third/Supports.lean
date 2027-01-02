/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Display
import TopologyByExample.Theorems.AlphaOverlap.Thin
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Controlling the supports of infinitely many rows

A P-point bounds a sequence of small projections modulo finite sets.
Among the remaining columns, only those carrying an infinite section
need attention. Once we include those which recur infinitely often,
the exceptional sets form a point-finite sequence of finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Third

open TopologyByExample.Alpha.Matrix SetTheory Triple

variable {q : Ultrafilter ℕ} {s : ℕ → Set D}

/-- Columns carrying an infinite section of infinitely many rows. -/
def recurring (s : ℕ → Set D) : Set ℕ :=
  {i | {n | i ∈ many (s n)}.Infinite}

private theorem finite_outside {A : Set D} {K : Set ℕ} (hf : (used A \ K).Finite)
    (hm : many A ⊆ K) : (A \ Prod.fst ⁻¹' K).Finite := by
  have hs (i) (hi : i ∈ used A \ K) : (row i ∩ A).Finite :=
    not_infinite.mp fun h ↦ hi.2 (hm (mem_many.mpr h))
  apply (hf.biUnion hs).subset
  rintro z ⟨hz, hn⟩
  exact mem_iUnion₂.mpr ⟨z.1, ⟨mem_image_of_mem _ hz, hn⟩, rfl, hz⟩

/-- A small set of columns carries almost all of each of infinitely
many rows if each projection is small and the recurring columns are small. -/
theorem subfamily (hq : IsPPointUltrafilter q) (hs : ∀ n, used (s n) ∉ q)
    (hr : recurring s ∉ q) :
    ∃ K ∉ q, {n | (s n \ Prod.fst ⁻¹' K).Finite}.Infinite := by
  obtain ⟨L, hl, hf, -⟩ := envelope hq _ hs 0
  let F (n) := many (s n) \ (L ∪ recurring s)
  have hfin (n) : (F n).Finite := (hf n).subset fun _ h ↦
    ⟨many_subset _ h.1, fun he ↦ h.2 (.inl he)⟩
  have hp : PointFinite F := by
    intro i
    by_cases h : i ∈ recurring s
    · exact finite_empty.subset fun _ he ↦ he.2 (.inr h)
    have hf : {n | i ∈ many (s n)}.Finite := not_infinite.mp h
    exact hf.subset fun _ he ↦ he.1
  obtain ⟨I, -, hi, hd⟩ := Overlap.disjoint_subsequence hp infinite_univ hfin
  obtain ⟨E, -, he, hu⟩ := Overlap.small_subunion q hi hd
  let K := (L ∪ recurring s) ∪ ⋃ n ∈ E, F n
  have hk : K ∉ q := fun h ↦ (Ultrafilter.union_mem_iff.mp h).elim
    (fun h' ↦ (Ultrafilter.union_mem_iff.mp h').elim hl hr) hu
  refine ⟨K, hk, he.mono fun n hn ↦ finite_outside ((hf n).subset ?_) ?_⟩
  · exact fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (.inl (.inl h'))⟩
  intro i hi
  by_cases h : i ∈ L ∪ recurring s
  · exact .inl h
  exact .inr (mem_iUnion₂.mpr ⟨n, hn, hi, h⟩)

open PowerMatrices

variable {m : Data} {p : Ultrafilter ℕ} {J : Set (Set ℕ)}

/-- For equal bounds, an entire union of columns is allowed as soon
as its labels belong to the common ideal. -/
theorem columns (h : Built m p J J J) {K : Set ℕ} (hk : K ∈ J) :
    m.plan.small (Prod.fst ⁻¹' K) := by
  have hw := h.nested.hit
  have hu := hw.lower (image_preimage_subset (Prod.fst : D → ℕ) K) hk
  have hi := hw.lower (many_subset _) hu
  exact (h.bound _).mpr ⟨hw.lower (large_subset h.point _) hi, hi, hu⟩

end TopologyByExample.Alpha.Transversal.Third
