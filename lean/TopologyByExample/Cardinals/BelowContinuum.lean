/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GapSums
public import TopologyByExample.Cardinals.CoreCoverage

/-!
# All 384 weak orders strictly below the continuum

Retain the countable benchmark but drop the position of the continuum.
The Hasse inequalities and w ≤ max (|X|, χ) are then complete under the
large-continuum hypothesis. In fact one can put all six values strictly
below the continuum at the same time. The construction only takes six
summands and works uniformly with repeated levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- Append the continuum as the unique largest level. -/
def below (s : Rank6) := s.insertShared (s.maxVal + 1)

/-- Supply the density by a final-segment space, or a countable space at
level zero. The other five summands control c, L, χ, min(w, |X|) and |X|. -/
def recipe (s : Rank6) : GapSum.Recipe :=
  (if s.d = 0 then .beth (.disc 0) else .tail (Fin.ofNat 6 (s.d - 1)),
   .adSub (Fin.ofNat 8 s.c),
   [.niem (Fin.ofNat 8 s.L), .cdcube (Fin.ofNat 8 s.chi),
    .sorg (Fin.ofNat 8 (min s.w s.card)), .sub (Fin.ofNat 8 s.card)])

/-- All the ranks computed from the uniform recipe agree with the prescribed ones. -/
theorem recipe_check :
    dense6List.all (fun s ↦ decide (GapSum.rank (recipe s) = below s)) = true := by
  decide +kernel

/-- Every weak order on the six functions with the countable benchmark
from the list is realised strictly below a sufficiently large continuum. -/
theorem below_realised (h : aleph Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {s : Rank6} (hs : s ∈ dense6List) : Realised (below s) := by
  have he := of_decide_eq_true (List.all_eq_true.mp recipe_check s hs)
  rw [← he]
  exact GapSum.rank_realised h _

/-- The Hasse constraints and the weight bound are necessary and sufficient
for a densely numbered order strictly below the continuum. -/
theorem below_iff (h : aleph Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (s : Rank6) (hs : s.isDense = true) :
    Realised (below s) ↔
      s.c ≤ s.d ∧ s.d ≤ s.w ∧ s.L ≤ s.w ∧ s.chi ≤ s.w ∧ s.d ≤ s.card ∧
        s.L ≤ s.card ∧ s.w ≤ max s.card s.chi := by
  constructor
  · rintro ⟨X, t, hi, ht, he⟩
    have hv := denseRank8_isZfcCore X
    rw [he] at hv
    simp only [below, Rank6.insertShared, Rank8.isZfcCore, Bool.and_eq_true] at hv
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨_, hcd⟩, hdw⟩, hlw⟩, hcw⟩, hdx⟩, hlx⟩, hw⟩,
      _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hv
    exact ⟨of_decide_eq_true hcd, of_decide_eq_true hdw, of_decide_eq_true hlw,
      of_decide_eq_true hcw, of_decide_eq_true hdx, of_decide_eq_true hlx, of_decide_eq_true hw⟩
  · rintro ⟨hcd, hdw, hlw, hcw, hdx, hlx, hw⟩
    have hlt (i : ℕ) (hi : i ∈ s.toList) : i < 7 := by
      have ha := List.all_eq_true.mp hs i hi
      simp only [Bool.and_eq_true] at ha
      exact of_decide_eq_true ha.1
    apply below_realised h
    exact mem_dense6List_of_valid s (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) hcd hdx hlx hdw hlw hcw hw hs

assert_standard_axioms below_realised
assert_standard_axioms below_iff

end TopologyByExample.Cardinals.Coverage
