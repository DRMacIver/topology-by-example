/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Slicing
public import TopologyByExample.Theorems.Transversal.Product.AllRows
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Fourth.Matching
import TopologyByExample.Theorems.Transversal.Submatrix

/-!
# Cofinite capture and the union of the supports

For a sequence of converging rows the union of their supports is finite
precisely when one converging set almost contains every row. With the
thinning property, full hits after every thinning force the same bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

open MADSlicing Orthogonal

variable {F A : Set (Set ℕ)} {s : ℕ → Set ℕ}

/-- The part of a set with finite support lying in the union of the family
is covered by a finite subfamily, including all exceptional points. -/
private theorem cover (hm : IsMaximalAlmostDisjointFamily F) {S : Set ℕ}
    (hf : (support F S).Finite) :
    ∃ C : Set (Set ℕ), C.Finite ∧ C ⊆ F ∧ S ∩ ⋃₀ F ⊆ ⋃₀ C := by
  let R := (S \ ⋃₀ support F S) ∩ ⋃₀ F
  have hr : R.Finite := (almostSubset_sUnion_support hm S).subset inter_subset_left
  have := hr.to_subtype
  choose f hF hh using fun a : R ↦ mem_sUnion.mp a.property.2
  refine ⟨support F S ∪ range f, hf.union (finite_range f),
    union_subset (support_subset F S) (range_subset_iff.mpr hF), ?_⟩
  intro a ha
  by_cases h : a ∈ ⋃₀ support F S
  · exact sUnion_subset_sUnion subset_union_left h
  let r : R := ⟨a, ⟨ha.1, h⟩, ha.2⟩
  exact mem_sUnion.mpr ⟨f r, .inr (mem_range_self r), hh r⟩

/-- The support criterion for simultaneous cofinite capture, even without
the thinning property. -/
theorem cofinite_iff (hm : IsMaximalAlmostDisjointFamily F) (ha : A ⊆ F)
    (hc : MADSlicing.Captures F A univ) (hs : @Rows ℕ (topology A) 0 s) :
    (∃ Z, @Converges ℕ (topology A) 0 Z ∧ Alpha.Captures s Z .one) ↔
      (⋃ n, support F (s n)).Finite := by
  constructor
  · rintro ⟨Z, hz, h⟩
    refine (finite_support hc ((converges_iff _ _).mp hz)).subset (iUnion_subset ?_)
    exact fun n ↦ support_mono_almost (h n)
  intro hf
  refine ⟨⋃₀ ⋃ n, support F (s n), (converges_iff _ _).mpr ?_, ?_⟩
  · intro E he
    refine (hf.biUnion (t := fun B ↦ B ∩ E) ?_).subset ?_
    · intro B hb
      obtain ⟨i, hi⟩ := mem_iUnion.mp hb
      apply hm.finite_inter hi.1 (ha he)
      rintro rfl
      exact hi.2 (by rw [inter_comm]; exact (converges_iff _ _).mp (hs i).2.2 B he)
    rintro z ⟨hz, hz'⟩
    obtain ⟨B, hb, hB⟩ := mem_sUnion.mp hz
    exact mem_iUnion₂.mpr ⟨B, hb, hB, hz'⟩
  intro n
  exact (almostSubset_sUnion_support hm (s n)).subset
    (sdiff_subset_sdiff_right
      (sUnion_subset_sUnion (subset_iUnion (fun i ↦ support F (s i)) n)))

/-- Matching infinitely many distinct generators with distinct rows would
let us thin the rows so that every finite union misses at least one. -/
theorem support_of_full (hm : IsMaximalAlmostDisjointFamily F) (ht : Escapes F)
    (hc : MADSlicing.Captures F A univ) (hs : @Rows ℕ (topology A) 0 s)
    (hh : @HasFull ℕ (topology A) 0 s) : (⋃ i, support F (s i)).Finite := by
  by_contra h
  obtain ⟨j, b, hj, hb, hsupp⟩ := Sparse.Fourth.matching
    (fun i ↦ finite_support hc ((converges_iff _ _).mp (hs i).2.2)) h
  obtain ⟨t, hsub, hmiss⟩ := ht b hb (fun n ↦ (hsupp n).1)
    (fun n ↦ b n ∩ s (j n)) fun n ↦ ⟨inter_subset_left, (hsupp n).2⟩
  let := topology A
  have hh' := hh.reindex hs hj (r := t) fun n ↦ (hsub n).1.trans inter_subset_right
  obtain ⟨Z, hz, hmeet⟩ := hh' t (fun _ ↦ Subset.rfl) (fun n ↦ (hsub n).2)
  obtain ⟨C, hf, hF, hZ⟩ := cover hm (finite_support hc ((converges_iff _ _).mp hz))
  obtain ⟨n, hn⟩ := hmiss C hf hF
  obtain ⟨z, hzt, hzZ⟩ := hmeet n (mem_univ _)
  exact disjoint_left.mp hn hzt (hZ ⟨hzZ, mem_sUnion.mpr
    ⟨b n, (hsupp n).1, ((hsub n).1 hzt).1⟩⟩)

/-- The slice topology admits cofinite capture on every row at zero. -/
theorem allRowsAt (hm : IsMaximalAlmostDisjointFamily F) (ht : Escapes F)
    (ha : A ⊆ F) (hc : MADSlicing.Captures F A univ) :
    @AllRowsAt ℕ (topology A) 0 :=
  fun _ hs hh ↦ (cofinite_iff hm ha hc hs).mpr (support_of_full hm ht hc hs hh)

end TopologyByExample.Alpha.Transversal.Sliced
