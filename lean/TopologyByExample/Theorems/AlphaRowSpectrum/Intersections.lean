/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Bounds
import all TopologyByExample.Theorems.AlphaTriple.Hits
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Restricted infinite intersections in the matrix model

A proposed row either has infinite projection or has an infinite
section. All rows of the first type can be met at once by a set
with finite sections. For the remaining rows choose an appropriate
set of distinguished sections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.RowSpectrum

open TopologyByExample.Alpha.Matrix Triple PowerMatrices Timing

variable {m : Data} {p : Ultrafilter ℕ} {B H : Set (Set ℕ)} {L : Set ℕ}

private theorem label {A : Set D} (ha : A.Infinite) (he : A ⊆ block row L) :
    ∃ i ∈ L, (used A).Finite → (fibre A i).Infinite := by
  by_cases hf : (used A).Finite
  · obtain ⟨i, hi⟩ := Triple.choose_label ha
    exact ⟨i, used_subset he (mem_used.mpr (hi hf).nonempty), hi⟩
  obtain ⟨a, hm⟩ := ha.nonempty
  exact ⟨a.1, used_subset he (mem_image_of_mem _ hm), fun h ↦ (hf h).elim⟩

private theorem labels (h : Built m p B H univ) {s : ℕ → Set (PowerMatrices.Point m)}
    (hs : Rows (corner m) s) (he : ∀ i, s i ⊆ block row L) :
    ∃ g : ℕ → ℕ, (∀ n, g n ∈ L) ∧
      ∀ M ∈ H, g ⁻¹' M ∈ rowIdeal .infinite (corner m) s := by
  choose g hg ht using fun n ↦ label (hs n).2.1 (he n)
  refine ⟨g, hg, fun M hm ↦ ?_⟩
  obtain ⟨A, ha, hA⟩ := Triple.concentrated h.point h.nested s hm
  obtain ⟨C, hc, hC⟩ := Triple.spread h.point h.nested s (mem_univ univ)
  refine (h.merge.row_iff hs (by simp)).mpr
    ⟨_, (h.bound _).mpr (ha.union h.nested hc), fun n hn ↦ ?_⟩
  rcases (used (s n)).finite_or_infinite with hf | hi
  · exact (hA n (g n) hn (ht n hf)).mono (inter_subset_inter Subset.rfl subset_union_left)
  exact (hC n (by rwa [inter_univ])).mono (inter_subset_inter Subset.rfl subset_union_right)

/-- The support itself belongs to the infinite-section ideal. -/
theorem two (h : Built m p B H univ) (hl : L ∈ H) : L ∈ success (corner m) row .two := by
  intro s hs he _
  obtain ⟨g, hg, ht⟩ := labels h hs he
  obtain ⟨A, ha, hm⟩ := ht L hl
  exact hs.solution ha (show ∀ i, (s i ∩ A).Infinite from fun i ↦ hm i (hg i))

/-- Every infinite subset of the support contains an infinite set in
the infinite-section ideal. -/
theorem three (h : Built m p B H univ) (hl : TallOn H L) :
    L ∈ success (corner m) row .three := by
  intro s hs he _
  obtain ⟨g, hg, ht⟩ := labels h hs he
  have hn : ¬∃ S ⊆ L, S.Infinite ∧ Triple.Orthogonal H S := by
    rintro ⟨S, hs, hi, ho⟩
    obtain ⟨T, hT, hw, hm⟩ := hl S hs hi
    exact hw ((ho T hm).subset (subset_inter Subset.rfl hT))
  obtain ⟨M, hm, hf⟩ := frequent h.nested.infinite hn hg
  obtain ⟨A, ha, hc⟩ := ht M hm
  exact hs.solution ha ((Nat.frequently_atTop_iff_infinite.mp hf).mono hc)

/-- One matrix simultaneously attains the requirements on *every*
set of its row indices. -/
theorem built_iff (h : Built m p B H univ) (k : Kind) :
    L ∈ success (corner m) row k ↔ Requires B H L k := by
  have hb := base h
  refine ⟨requirements (rows m) disjoint_rows hb h.cofinite h.infinite k, ?_⟩
  cases k with
  | one =>
    rw [first_iff (rows m) disjoint_rows hb, h.cofinite]
    exact id
  | half => exact fun hl ↦ half h hl.1 hl.2
  | two => exact two h
  | three => exact three h
  | four => exact fun _ ↦ Selects.on (h.four.out _) _

end TopologyByExample.Alpha.RowSpectrum
