/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanGeneric
public import TopologyByExample.Spaces.LuzinBooleanPivot
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Meagre subsets of powers are covered by lower powers

For a closed nowhere dense obstruction, apply the section requirement to the
complement after each possible change of coordinates. All tuples above a
common bound must then reduce to one of the exceptional meagre sets of the
preceding power. The remaining tuples form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {r : OmegaOne → Cube} {n : ℕ}

private theorem cover_outside (hr : GoodSections r)
    (h : ∀ E : Set (Power n), IsMeagre E →
      Covered r n ((tuples r n ∩ E) ×ˢ (subgroup r : Set Cube)))
    {D : Set (Power (n + 1))} (ho : IsOpen D) (hd : Dense D) :
    Covered r n (tuples r (n + 1) ∩ Dᶜ) := by
  choose b E hm hg using fun p : Pivot n ↦
    hr n _ (ho.preimage (pivot p).continuous) (hd.preimage (pivot p).isOpenMap)
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  have images := Covered.iUnion fun p ↦ (h _ (hm p)).image (pivot p).continuous
  apply ((Covered.of_countable (countable_bounded r (n + 1) c)).union images).mono
  rintro x ⟨hx, hn⟩
  by_cases hlow : x ∈ bounded r (n + 1) c
  · exact Or.inl hlow
  obtain ⟨p, a, ha, y, hy, s, hs, he⟩ := exists_pivot hx hlow
  have hey : y ∈ E p := by
    by_contra h'
    apply hn
    rw [he]
    exact hg p a ((hc (mem_range_self p)).trans_lt ha) y hy h' s hs
  have hty : y ∈ tuples r n := by
    intro i
    obtain ⟨t, -, ht⟩ := hy i
    exact ⟨t, ht⟩
  have ht : r a + total r s ∈ subgroup r :=
    (subgroup r).add_mem (row_mem r _) ⟨s, rfl⟩
  exact Or.inr (mem_iUnion.mpr ⟨p, _, ⟨⟨hty, hey⟩, ht⟩, he.symm⟩)

private theorem cover_meagre (hr : GoodSections r)
    (h : ∀ E : Set (Power n), IsMeagre E →
      Covered r n ((tuples r n ∩ E) ×ˢ (subgroup r : Set Cube)))
    {M : Set (Power (n + 1))} (hm : IsMeagre M) :
    Covered r n (tuples r (n + 1) ∩ M) := by
  obtain ⟨S, hs, hc, he⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have : Countable S := hc.to_subtype
  have hcov (A : S) := cover_outside hr h isClosed_closure.isOpen_compl
    (interior_eq_empty_iff_dense_compl.mp (hs A A.property))
  apply (Covered.iUnion hcov).mono
  rintro x ⟨hx, hm⟩
  obtain ⟨A, ha, hxa⟩ := mem_sUnion.mp (he hm)
  exact mem_iUnion.mpr ⟨⟨A, ha⟩, hx, not_not.mpr (subset_closure hxa)⟩

/-- A meagre set in a positive power meets the subgroup power only in a subset
of a countable union of continuous images of the preceding subgroup power. -/
theorem GoodSections.covered (hr : GoodSections r) {n : ℕ} {M : Set (Power (n + 1))}
    (hm : IsMeagre M) : Covered r n (tuples r (n + 1) ∩ M) := by
  induction n with
  | zero =>
    refine cover_meagre hr (fun E he ↦ Covered.of_countable ?_) hm
    obtain ⟨x, hx⟩ := (dense_of_mem_residual he).nonempty
    apply (countable_empty).mono
    rintro ⟨y, t⟩ ⟨⟨-, hy⟩, -⟩
    exact (hx (Subsingleton.elim y x ▸ hy)).elim
  | succ n ih =>
    exact cover_meagre hr (fun _ he ↦ (ih he).product) hm

end TopologyByExample.LuzinBoolean
