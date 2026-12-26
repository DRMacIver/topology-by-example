/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Snapshot97
public import TopologyByExample.Forcing.Capture.Mixed.Final.Models

/-!
# The 99-profile snapshot including the two large/plain Souslin-hypothesis capture models

Extends `snapshot97` with `2 power S` and `2 plain S`, certified in
`Forcing.CaptureFinal.Models` (`realised_capture_power_noTree` and
`realised_capture_plain_noTree`). Each profile has a strict uniform Boolean recipe
over any GCH ground containing a binary Souslin tree.

This file is structured so adding the two remaining Q-set Souslin-hypothesis models
(`2 Q S` and `6 Q S`) upgrades directly to a 101-profile complete spectrum.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- The 99 assignments including `2 power S` and `2 plain S`. -/
@[expose] def listed99 : List UniverseProfile :=
  listed97 ++
  [withoutTree true false true true false true false false,
   withoutTree false false true true false true false false]

/-- The 99 profiles read directly from the Lean realisation theorems. -/
@[expose] def snapshot99 : List UniverseProfile :=
  snapshot97 ++
  [profileOf realised_capture_power_noTree,
   profileOf realised_capture_plain_noTree]

theorem listed99_eq_snapshot99 : listed99 = snapshot99 := rfl

theorem listed99_length : listed99.length = 99 := by decide

theorem listed99_nodup : listed99.Nodup := by decide +kernel

theorem subset_listed99_of_listed97 {v : UniverseProfile} (h : v ∈ listed97) : v ∈ listed99 :=
  List.mem_append_left _ h

theorem subset_snapshot99_of_snapshot97 {v : UniverseProfile} (h : v ∈ snapshot97) :
    v ∈ snapshot99 :=
  List.mem_append_left _ h

theorem uniformlyPresented_of_mem_listed99 {v : UniverseProfile} (h : v ∈ listed99) :
    UniformlyPresented.{u} v := by
  simp only [listed99, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | rfl | rfl
  · exact uniformlyPresented_of_mem_listed97 h
  · exact Pattern.uniform_capture_power_noTree
  · exact Pattern.uniform_capture_plain_noTree

theorem uniformlyPresented_of_mem_snapshot99 {v : UniverseProfile} (h : v ∈ snapshot99) :
    UniformlyPresented.{u} v :=
  uniformlyPresented_of_mem_listed99 (listed99_eq_snapshot99.symm ▸ h)

theorem booleanRecipe_of_mem_snapshot99 {v : UniverseProfile} (h : v ∈ snapshot99) :
    ∃ n : ℕ, ∀ M : CTM.{u}, CommonGround M →
      ∃ r : CTM.Recipe (fun N => v.Holds N.carrier) (n + 1) M, r.IsBoolean :=
  CTM.Builds.boolean (uniformlyPresented_of_mem_snapshot99 h)

end TopologyByExample.Forcing.UniverseProfile
