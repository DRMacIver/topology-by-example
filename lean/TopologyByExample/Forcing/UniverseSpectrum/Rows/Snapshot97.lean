/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Snapshot
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Capture
public import TopologyByExample.Forcing.Capture.Models.Trees

/-!
# The 97-profile snapshot including the four capture models with a Souslin tree

Extends `snapshot` (the 93 profiles from #1725) with the four profiles certified
in `Forcing.CaptureModels.Trees`. Each profile has a strict uniform Boolean recipe
over any GCH ground containing a binary Souslin tree.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- The 97 assignments including the four capture models with a Souslin tree. -/
@[expose] def listed97 : List UniverseProfile :=
  listed ++
  [withTree true false true true false true false false,
   withTree false false true true false true false false,
   withQSet false true true false true false false false,
   withQSet true true true false true false false false]

/-- The 97 profiles read directly from the Lean realisation theorems. -/
@[expose] def snapshot97 : List UniverseProfile :=
  snapshot ++
  [profileOf realised_capture_power,
   profileOf realised_capture_plain,
   profileOf realised_capture_qset,
   profileOf realised_capture_random_qset]

theorem listed97_eq_snapshot97 : listed97 = snapshot97 := rfl

theorem listed97_length : listed97.length = 97 := by decide

theorem listed97_nodup : listed97.Nodup := by decide +kernel

theorem uniformlyPresented_of_mem_listed97 {v : UniverseProfile} (h : v ∈ listed97) :
    UniformlyPresented.{u} v := by
  simp only [listed97, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | rfl | rfl | rfl | rfl
  · exact uniformlyPresented_of_mem_listed h
  · exact Pattern.uniform_capture_power
  · exact Pattern.uniform_capture_plain
  · exact Pattern.uniform_capture_qset
  · exact Pattern.uniform_capture_random_qset

theorem uniformlyPresented_of_mem_snapshot97 {v : UniverseProfile} (h : v ∈ snapshot97) :
    UniformlyPresented.{u} v :=
  uniformlyPresented_of_mem_listed97 (listed97_eq_snapshot97.symm ▸ h)

theorem booleanRecipe_of_mem_snapshot97 {v : UniverseProfile} (h : v ∈ snapshot97) :
    ∃ n : ℕ, ∀ M : CTM.{u}, CommonGround M →
      ∃ r : CTM.Recipe (fun N => v.Holds N.carrier) (n + 1) M, r.IsBoolean :=
  CTM.Builds.boolean (uniformlyPresented_of_mem_snapshot97 h)

end TopologyByExample.Forcing.UniverseProfile
