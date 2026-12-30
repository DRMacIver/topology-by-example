/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Straight
public import TopologyByExample.Spaces.LineBridges.Offsets

/-!
# Injective paths by a single detour

When two points cannot be joined by an increasing interval, a
bridge crossing both relevant coordinates lets us concatenate two
increasing intervals with disjoint interiors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

variable {I : Type} (P : Pattern I)

open HalfLineBridges.Paths

/-- A large downward jump connects any two points in the wrong order. -/
theorem detour (hj : P.JumpsAcross) {x y : P.Space} (hn : x ≠ y)
    (h : P.enter y ≤ P.leave x) : Passage x y univ := by
  obtain ⟨b, ha, hc⟩ := hj (max (P.enter x) (P.leave x)) (min (P.enter y) (P.leave y))
  let z := P.rows.joint b
  have hx : P.leave x < P.enter z := lt_of_le_of_lt (le_max_right _ _) ha
  have hy : P.leave z < P.enter y := lt_of_lt_of_le hc (min_le_left _ _)
  have hnx : x ≠ z := fun he ↦
    (lt_of_le_of_lt (le_max_left _ _) ha).ne (congrArg P.enter he)
  have hny : z ≠ y := fun he ↦
    (lt_of_lt_of_le hc (min_le_right _ _)).ne (congrArg P.leave he)
  refine ((P.straight hnx hx).append (P.straight hny hy) ?_).joined
  rintro w (rfl | h₁ | ⟨s, hs, rfl⟩) h₂
  · rcases h₂ with he | he | ⟨t, ht, he⟩
    · exact he
    · exact (hn he).elim
    exact (ht.2.not_ge (h.trans_eq (congrArg P.leave he).symm)).elim
  · exact h₁
  rcases h₂ with he | he | ⟨t, ht, he⟩
  · exact he
  · exact (hs.1.not_ge ((congrArg P.enter he).trans_le h)).elim
  exact ((ht.2.trans_le h).trans hs.1).ne (P.rows.base_injective he) |>.elim

theorem all_pairs (hj : P.JumpsAcross) {x y : P.Space} (hn : x ≠ y) :
    Passage x y univ := by
  rcases lt_or_ge (P.leave x) (P.enter y) with h | h
  · exact (P.straight hn h).joined
  exact P.detour hj hn h

theorem injective_paths (hj : P.JumpsAcross) : InjectivelyPathConnectedSpace P.Space := by
  refine ⟨fun x y hn ↦ ?_⟩
  obtain ⟨p, hp, _⟩ := P.all_pairs hj hn
  exact ⟨p, hp⟩

end Pattern

end TopologyByExample.LineBridges
