/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Process

/-!
# Persistence of the bans

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable {T : Stage → Task D} {p : Stage → Entry X}
  {a : Stage} {x : Coordinate → X}

omit [TopologicalSpace X] in
theorem banned_mono {b : Stage} (ha : a ≤ b) : banned p a ⊆ banned p b := by
  rintro t (rfl | ⟨j,rfl⟩)
  · exact mem_insert _ _
  · exact .inr ⟨⟨j.val, lt_of_lt_of_le j.property ha⟩, rfl⟩

theorem later (w : Wall f) (hx : x ∈ built d p univ) (hn : x ∉ built d p (Iio a)) :
    ∃ b ≥ a, ∃ y ∈ built d p (Iio b), x = (p b).1 + y := by
  obtain ⟨b,y,hy,rfl⟩ := last_row w hx (fun he ↦ hn (seed_le _ _ _ he))
  refine ⟨b, le_of_not_gt fun h ↦ hn ?_, y, hy, rfl⟩
  exact AddSubgroup.add_mem _ (point_mem _ _ h) (rows_mono (Iio_subset_Iio h.le) hy)

theorem Process.admissible (s : Process f d T p) (w : Wall f)
    (hx : x ∈ built d p univ) (hn : x ∉ built d p (Iio a)) (i : Coordinate) :
    Fresh f (built d p (Iio a)) (banned p a) i (x i) := by
  obtain ⟨b,hab,y,hy,rfl⟩ := later w hx hn
  intro z hz
  have hf := (s b).fresh i (y + z)
    (AddSubgroup.add_mem _ hy (rows_mono (Iio_subset_Iio hab) hz))
  rw [Pi.add_apply, add_assoc]
  exact ⟨hf.1, fun he ↦ hf.2 (banned_mono hab he)⟩

theorem Process.separated (s : Process f d T p) (w : Wall f)
    (hx : x ∈ built d p univ) (hn : x ∉ built d p (Iio a)) (i : Coordinate)
    {y} (hy : y ∈ built d p (Iio a)) : x i ≠ y i := by
  intro he
  have ht := (s.admissible w hx hn i y hy).2
  rw [he, w.twice] at ht
  exact ht (mem_insert _ _)

theorem Process.excluded (s : Process f d T p) (w : Wall f)
    {i : Coordinate} (ha : Absent (built d p (Iio a)) (p a).1 i (p a).2)
    (hx : x ∈ built d p univ) : (p a).2 ≠ x i := by
  by_cases ho : x ∈ built d p (Iio a)
  · exact (ha _ ho).1
  obtain ⟨b,hab,y,hy,rfl⟩ := later w hx ho
  rcases hab.eq_or_lt with rfl | h
  · exact (ha _ hy).2
  · intro he
    exact ((s b).fresh i y hy).2 (.inr ⟨⟨a,h⟩,he⟩)

end TopologyByExample.BooleanLipham
