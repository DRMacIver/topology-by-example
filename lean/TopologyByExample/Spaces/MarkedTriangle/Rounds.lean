/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Sheets

/-!
# The four long cycles of the third rotation

List the fixed point and the four successive rounds. The inverse
table certifies that every sheet occurs, and checking consecutive
entries suffices to compute the return times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Function

namespace TopologyByExample.TriangleGroups.Marked

/-- Order of the sheets, starting with the fixed point. -/
def itinerary : Array ℕ := #[
  1, 0, 2, 51, 48, 112, 23, 144, 58, 116, 130, 201, 39, 96, 174, 99, 87,
  199, 118, 6, 119, 213, 115, 59, 80, 206, 33, 14, 19, 37, 114, 214, 135, 7,
  136, 133, 36, 20, 146, 141, 35, 134, 215, 178, 193, 197, 70, 188, 143, 24, 209,
  76, 123, 106, 50, 16, 3, 68, 172, 66, 22, 113, 38, 202, 18, 15, 34, 142,
  189, 128, 169, 9, 170, 61, 56, 75, 210, 217, 41, 45, 195, 65, 173, 97, 53,
  167, 138, 184, 126, 55, 62, 161, 109, 82, 212, 120, 105, 124, 165, 180, 28, 157,
  89, 152, 8, 153, 74, 57, 145, 21, 67, 4, 85, 220, 12, 30, 156, 29, 13,
  17, 203, 11, 204, 151, 90, 149, 27, 181, 219, 86, 100, 44, 42, 186, 10, 187,
  71, 79, 60, 171, 69, 198, 88, 158, 132, 137, 168, 129, 117, 200, 131, 159, 122,
  77, 192, 179, 166, 54, 127, 190, 92, 47, 52, 98, 175, 84, 5, 102, 208, 25,
  148, 91, 191, 78, 72, 183, 139, 155, 31, 111, 49, 107, 94, 64, 196, 194, 46,
  93, 108, 162, 177, 216, 211, 83, 176, 163, 104, 121, 160, 63, 95, 40, 218, 182,
  73, 154, 140, 147, 26, 150, 205, 81, 110, 32, 207, 103, 164, 125, 185, 43, 101]

/-- The position of each sheet in the itinerary. -/
def ranks : Array ℕ := #[
  1, 0, 2, 56, 111, 166, 19, 33, 104, 71, 134, 121, 114, 118, 27, 65, 55,
  119, 64, 28, 37, 109, 60, 6, 49, 169, 208, 126, 100, 117, 115, 178, 213, 26,
  66, 40, 36, 29, 62, 12, 201, 78, 132, 219, 131, 79, 186, 161, 4, 180, 54,
  3, 162, 84, 157, 89, 74, 107, 8, 23, 138, 73, 90, 199, 183, 81, 59, 110,
  57, 140, 46, 136, 174, 204, 106, 75, 51, 153, 173, 137, 24, 211, 93, 193, 165,
  112, 129, 16, 142, 102, 124, 171, 160, 187, 182, 200, 13, 83, 163, 15, 130, 220,
  167, 215, 196, 96, 53, 181, 188, 92, 212, 179, 5, 61, 30, 22, 9, 148, 18,
  20, 95, 197, 152, 52, 97, 217, 88, 158, 69, 147, 10, 150, 144, 35, 41, 32,
  34, 145, 86, 176, 206, 39, 67, 48, 7, 108, 38, 207, 170, 125, 209, 123, 103,
  105, 205, 177, 116, 101, 143, 151, 198, 91, 189, 195, 216, 98, 156, 85, 146, 70,
  72, 139, 58, 82, 14, 164, 194, 190, 43, 155, 99, 127, 203, 175, 87, 218, 133,
  135, 47, 68, 159, 172, 154, 44, 185, 80, 184, 45, 141, 17, 149, 11, 63, 120,
  122, 210, 25, 214, 168, 50, 76, 192, 94, 21, 31, 42, 191, 77, 202, 128, 113]

/-- Sheet at position j of long cycle i. -/
def visit (i : Fin 4) (j : Fin 55) : Sheet := Fin.ofNat 221 itinerary[1 + 55 * i.val + j.val]!

/-- Index of a given sheet, with the fixed point at index zero. -/
def rank (s : Sheet) : ℕ := ranks[s.val]!

theorem rank_visit : ∀ (i : Fin 4) (j : Fin 55),
    rank (visit i j) = 1 + 55 * i.val + j.val := by decide +kernel

theorem visit_ne (i : Fin 4) (j : Fin 55) : visit i j ≠ 1 := by
  intro e
  have h := rank_visit i j
  rw [e, show rank 1 = 0 by decide +kernel] at h
  omega

theorem visit_inj {i k : Fin 4} {j l : Fin 55} (h : visit i j = visit k l) : i = k ∧ j = l := by
  have he := congrArg rank h
  rw [rank_visit, rank_visit] at he
  omega

theorem visit_cases (s : Sheet) : s = 1 ∨ ∃ i j, s = visit i j := by
  let f : Option (Fin 4 × Fin 55) → Sheet := fun t ↦ t.elim 1 (fun z ↦ visit z.1 z.2)
  have hi : Injective f := by
    rintro (_ | ⟨i, j⟩) (_ | ⟨k, l⟩) h
    · rfl
    · exact (visit_ne k l h.symm).elim
    · exact (visit_ne i j h).elim
    exact congrArg some (Prod.ext (visit_inj h).1 (visit_inj h).2)
  obtain ⟨_ | ⟨i, j⟩, rfl⟩ :=
    (Fintype.bijective_iff_injective_and_card f).mpr ⟨hi, by simp [Sheet]⟩ |>.2 <| s
  · exact Or.inl rfl
  exact Or.inr ⟨i, j, rfl⟩

theorem advance : ∀ (i : Fin 4) (j : Fin 55),
    (left * right) (visit i j) = visit i (j + 1) := by decide +kernel

end TopologyByExample.TriangleGroups.Marked
