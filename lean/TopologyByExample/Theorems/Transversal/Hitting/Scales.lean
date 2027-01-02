/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Hull
public import TopologyByExample.Theorems.MengerNotHurewicz
import TopologyByExample.Theorems.TinyBundle047

/-!
# Small families of labels for tests on graphs

For each potential graph, choose a small family of sets of labels.
We may obstruct the graph on label sets orthogonal to this family.
The tails chosen for a member of the proposed cofinite ideal must
meet any such obstruction only finitely often.

Under equality of the bounding and dominating numbers a scale handles
the hull of any family of size at most the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open Filter

namespace RowGraphs

variable {B I : Set (Set ℕ)}

/-- Each function has a small family whose double orthogonal contains its
exceptional sets for a suitable assignment of bounds. -/
def SmallTests (B : Set (Set ℕ)) : Prop :=
  ∃ G : (ℕ → ℕ) → Set (Set ℕ),
    (∀ f, #(G f) < boundingNumber ∧ orth (orth (G f)) ⊆ B) ∧
    ∀ E ∈ B, ∃ g : ℕ → ℕ, ∀ f, {n ∈ E | g n < f n} ∈ orth (orth (G f))

/-- The same family works at every graph if the ideal itself is the double
orthogonal of a small family. -/
theorem smallTests_bipolar (hi : #I < boundingNumber) : SmallTests (orth (orth I)) := by
  exact ⟨fun _ ↦ I, fun _ ↦ ⟨hi, Subset.rfl⟩, fun E he ↦
    ⟨fun _ ↦ 0, fun _ Z hz ↦ (he Z hz).subset (inter_subset_inter (sep_subset _ _) Subset.rfl)⟩⟩

/-- Assign members of I to indices on a scale. For each graph take just the
members assigned before a bound for it on the scale. -/
theorem smallTests_hull (hd : boundingNumber = dominatingNumber)
    (hi : #I ≤ boundingNumber) : SmallTests (rowHull I) := by
  obtain ⟨d, -, hinc, hdom⟩ := exists_increasing_dominating_scale hd
  obtain ⟨a⟩ : Nonempty (I ↪ BoundingIndex) := hi.trans_eq cardinal_boundingIndex.symm
  have he (f : ℕ → ℕ) : ∃ ξ, f ≤ᶠ[atTop] d ξ := by
    obtain ⟨_, ⟨ξ, rfl⟩, hξ⟩ := hdom f
    exact ⟨ξ, hξ⟩
  choose p hp using he
  let G (f : ℕ → ℕ) := Subtype.val '' (a ⁻¹' Iio (p f))
  have small (f) : #(G f) < boundingNumber := by
    refine mk_image_le.trans_lt ?_
    rw [← mk_image_eq (s := a ⁻¹' Iio (p f)) a.injective]
    exact (mk_le_mk_of_subset (image_preimage_subset a _)).trans_lt
      (cardinal_initial_boundingIndex _)
  refine ⟨G, fun f ↦ ⟨small f, fun _ hx ↦
    ⟨G f, image_subset_iff.mpr fun i _ ↦ i.property, small f, hx⟩⟩, ?_⟩
  rintro E ⟨J, hj, hc, he⟩
  let r (A : J) := d (a ⟨A.val, hj A.property⟩)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range r) (mk_range_le.trans_lt hc)
  refine ⟨g, fun f Z hz ↦ ?_⟩
  let C := {n ∈ Z | g n < f n}
  have hC : C ∈ orth J := by
    intro A hA
    let i : I := ⟨A, hj hA⟩
    by_cases h : a i < p f
    · exact (hz A ⟨i, h, rfl⟩).subset (inter_subset_inter (sep_subset _ _) Subset.rfl)
    have hle : d (p f) ≤ᶠ[atTop] d (a i) := by
      rcases (not_lt.mp h).eq_or_lt with h' | h'
      · rw [h']
      exact (hinc _ _ h').mono fun _ h ↦ h.le
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (((hp f).trans hle).trans (hg _ (mem_range_self (⟨A, hA⟩ : J))))
    exact (finite_Iio N).subset fun n hn ↦ lt_of_not_ge fun hn' ↦
      hn.1.2.not_ge (hN n hn')
  exact (he C hC).subset fun _ h ↦ ⟨h.1.1, h.2, h.1.2⟩

/-- In particular the cardinal equality 𝔟 = 𝔠 suffices for all closed families. -/
theorem smallTests_of_closed (hbc : boundingNumber = 𝔠) (h : ClosedBelowBounding B) :
    SmallTests B := by
  have he : rowHull B = B := Subset.antisymm (h.least Subset.rfl) (subset_rowHull B)
  rw [← he]
  exact smallTests_hull
    (le_antisymm boundingNumber_le_dominatingNumber (dominatingNumber_le_continuum.trans hbc.ge))
    ((mk_set_le B).trans (by simp [hbc]))

end RowGraphs

end TopologyByExample.Alpha
