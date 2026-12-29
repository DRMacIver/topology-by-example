/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Active

/-!
# Activity of wall and side masks

The active coordinates of a wall are exactly the possible normals
of its quadrants, and these are the same as the variables on which
the solid depends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

theorem active_meets : Active f.meets i ↔ f.uses i := by
  constructor
  · intro h
    by_contra hn
    apply h
    intro d t
    exact meets_congr fun j hj ↦ update_of_ne (fun h' : j = i ↦ hn (h' ▸ hj)) ..
  rintro ⟨b, t, hb, hn⟩ he
  have eq : update (full b) i (some t) = full (update b i t) := by
    funext j
    by_cases hj : j = i
    · subst j
      rw [update_self, full, update_self]
    rw [update_of_ne hj, full, full, update_of_ne hj]
  have ha := (he (full b) (some t)).mpr (meets_full.mpr hb)
  rw [eq, meets_full] at ha
  exact hn ha

theorem active_wall : Active f.wall i ↔ f.uses i := by
  constructor
  · intro h
    rcases active_and h with h' | h'
    · exact active_meets.mp h'
    exact opp_uses.mp (active_meets.mp h')
  intro hu hi
  obtain ⟨b, hb⟩ := hu.panel (apart_all _) (meets_all _)
  have hv := (hi (quad i b) (some (b i))).mpr hb.1
  rw [quad, update_idem, show some (b i) = full b i from rfl, update_eq_self] at hv
  exact no_wall_full hv

theorem active_piece (h : Active (f.piece g) i) : f.uses i ∨ g.uses i :=
  (active_and (u := f.wall) (v := g.meets) h).imp active_wall.mp active_meets.mp

theorem meets_either (f : Mask) (d : Dir) : f.meets d ∨ f.opp.meets d := by
  let b := fill d (fun _ ↦ true)
  by_cases h : f b
  · exact .inl ⟨_, part_fill _ _, h⟩
  exact .inr ⟨_, part_fill _ _, h⟩

theorem meets_of_part (hd : Part d e) (hn : ¬f.wall d) : f.meets e ↔ f.meets d := by
  refine ⟨fun h ↦ h.part hd, fun hm ↦ ?_⟩
  exact (meets_either _ _).resolve_right fun hh ↦ hn ⟨hm, hh.part hd⟩

theorem opp_character : f.opp.meets d ↔ f.wall d ∨ ¬f.meets d := by
  by_cases hm : f.meets d
  · simp only [wall, hm, true_and, not_true_eq_false, or_false]
  exact iff_of_true ((meets_either _ _).resolve_left hm) (.inr hm)

end TopologyByExample.FixedPointIndex.Cubical.Mask
