/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Expansion
public import TopologyByExample.Theorems.AlphaRowSpectrum.Necessary
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Selection on a union of rows imposes local ideal conditions

The two ideals of cofinite and infinite capture govern four
levels. In the matrix construction the hit ideal will initially
be full. We shall treat the fourth level separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

/-- Local requirements when ordinary hits are unrestricted. -/
def Requires (B H : Set (Set ℕ)) (L : Set ℕ) : Kind → Prop
  | .one => L ∈ B
  | .half => L ∈ H ∧ SubunionsOn B L
  | .two => L ∈ H
  | .three => TallOn H L
  | .four => True

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} {L : Set ℕ}
  {B H : Set (Set ℕ)}

omit [TopologicalSpace X] in
/-- Cut the nth set off the first n rows. -/
theorem trim {t : ℕ → Set X} (hf : ∀ n i, (s i ∩ t n).Finite) :
    ∃ U, (∀ i, (s i ∩ U).Finite) ∧ ∀ n, (t n \ U).Finite := by
  refine ⟨⋃ n, t n \ block s (Iio n), fun i ↦ ?_, fun n ↦ ?_⟩
  · apply ((finite_Iic i).biUnion fun n _ ↦ hf n i).subset
    rintro a ⟨ha, hn⟩
    obtain ⟨n, hm, he⟩ := mem_iUnion.mp hn
    have h : n ≤ i := le_of_not_gt fun hn ↦ he (row_subset (show i ∈ Iio n from hn) ha)
    exact mem_iUnion₂.mpr ⟨n, h, ha, hm⟩
  apply ((finite_Iio n).biUnion fun i _ ↦ hf n i).subset
  rintro a ⟨ha, hn⟩
  have h : a ∈ block s (Iio n) := by_contra fun he ↦ hn (mem_iUnion.mpr ⟨n, ha, he⟩)
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨i, hi, he, ha⟩

/-- Infinite intersection on every specified row. -/
theorem infinite_of_two (hs : Rows x s) (h : L ∈ success x s .two) :
    L ∈ rowIdeal .infinite x s := by
  rcases L.eq_empty_or_nonempty with rfl | hn
  · exact rowIdeal.finite hs finite_empty
  obtain ⟨A, ha, hc⟩ := test_rows hs hn h (.inr rfl)
  exact ⟨A, ha, fun i hi ↦ (hc i hi).2 rfl⟩

/-- Tallness of the infinite-intersection ideal on a successful support. -/
theorem tall_of_three (hs : Rows x s) (h : L ∈ success x s .three) :
    TallOn (rowIdeal .infinite x s) L := by
  intro S he hi
  let r := hi.natEmbedding _
  let f (n) := (r n).val
  have hf : Injective f := Subtype.val_injective.comp r.injective
  obtain ⟨A, -, -, -, ha, ht⟩ := h _ (hs.reindex f)
    (fun n ↦ row_subset (he (r n).property)) (by simp)
  refine ⟨f '' {n | (s (f n) ∩ A).Infinite},
    image_subset_iff.mpr fun n _ ↦ (r n).property,
    Set.Infinite.image hf.injOn ht, A, ha, ?_⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hn

/-- Necessary local conditions for the hierarchy. -/
theorem requirements (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (hb : BaseOne x s)
    (hc : rowIdeal .cofinite x s = B) (hi : rowIdeal .infinite x s = H)
    (k : Kind) (h : L ∈ success x s k) : Requires B H L k := by
  have he : success x s .one = B := (Set.ext fun _ ↦ first_iff hs hd hb).trans hc
  cases k with
  | one => exact he.subset h
  | half =>
    refine ⟨hi.subset (infinite_of_two hs (nested _ _ .half .two (by decide) h)), ?_⟩
    rw [← he]
    exact subunions hs hd hb h
  | two => exact hi.subset (infinite_of_two hs h)
  | three =>
    rw [← hi]
    exact tall_of_three hs h
  | four => trivial

end TopologyByExample.Alpha.RowSpectrum
