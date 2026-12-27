/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis

/-!
# Avoiding countably many two-coordinate tests

At an endpoint avoid the finitely many thresholds shared with
earlier endpoints. Either orientation may occur in the cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set

variable {A J : Type} [LinearOrder A] [Nonempty A]

theorem finite_avoid (h : ¬ ∃ a : A, IsBot a) {s : Set A} (hs : s.Finite) :
    ∃ b : A, ∀ a ∈ s, b < a := by
  obtain ⟨a, ha⟩ := hs.bddBelow
  have hx : ∃ b : A, b < a := by
    by_contra! hb
    exact h ⟨a, hb⟩
  obtain ⟨b, hb⟩ := hx
  exact ⟨b, fun _ hx ↦ hb.trans_le (ha hx)⟩

theorem avoid_pairs (h : ¬ ∃ a : A, IsBot a) (t : J → J → A)
    {s : Set J} (hs : s.Countable) :
    ∃ x : J → A, ∀ i ∈ s, ∀ j ∈ s, i ≠ j → x i < t i j ∨ x j < t i j := by
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp hs
  let P (i : J) := {j ∈ s | r j < r i}
  have hf (i : J) : (P i).Finite :=
    (finite_Iio (r i)).of_injOn (f := r) (fun _ hj ↦ hj.2) (hr.mono fun _ hj ↦ hj.1)
  choose x hx using fun i ↦ finite_avoid h
    (((hf i).image (t i)).union ((hf i).image fun j ↦ t j i))
  refine ⟨x, fun i hi j hj hij ↦ ?_⟩
  rcases lt_or_gt_of_ne (fun he ↦ hij (hr hi hj he)) with hlt | hgt
  · exact .inr (hx j _ (.inr (mem_image_of_mem _ (show i ∈ P j from ⟨hi, hlt⟩))))
  · exact .inl (hx i _ (.inl (mem_image_of_mem _ (show j ∈ P i from ⟨hj, hgt⟩))))

end TopologyByExample.RayPowers
