/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingTable
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Ordinary
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Special

/-!
# The thirteen-property assignments in pull request #1725

Five exceptional assignments, four choices in each of fifteen cells, and
two choices in the fourteen cells with coding. The checks compare the full
thirteen coordinates and count each assignment once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open Pattern

/-- The assignments in the thirteen-property table with Lean realisations at #1725. -/
@[expose] def listed : List UniverseProfile :=
  [continuumHypothesis false, continuumHypothesis true, martinAxiom,
    largeTowerNumber false, largeTowerNumber true] ++
  (ordinaryPatterns.flatMap fun x ↦ [x.ordinary true false, x.ordinary false false,
    x.ordinary true true, x.ordinary false true]) ++
  (codingPatterns.flatMap fun x ↦ [x.coding false, x.coding true])

/-- The number of assignments in this snapshot. -/
theorem listed_length : listed.length = 93 := by decide

/-- There are no duplicate profiles. -/
theorem listed_nodup : listed.Nodup := by decide +kernel

/-- From every common ground there is a uniform recipe of strict steps
satisfying all thirteen entries for every choice of generics. -/
theorem uniformlyPresented_of_mem_listed {v : UniverseProfile} (h : v ∈ listed) :
    UniformlyPresented.{u} v := by
  simp only [listed, List.mem_append, List.mem_flatMap, List.mem_cons, List.not_mem_nil,
    or_false] at h
  rcases h with ((rfl | rfl | rfl | rfl | rfl) | ⟨x, hx, h⟩) | ⟨x, hx, h⟩
  · exact uniform_ch_tree
  · exact uniform_ch_noTree
  · exact uniform_martin
  · exact uniform_tower_tree
  · exact uniform_tower_noTree
  · rcases h with rfl | rfl | rfl | rfl <;> exact four_of_mem x hx _ _
  · rcases h with rfl | rfl <;> exact bothCodes_of_mem x hx _

/-- The profile holds in an actual generic extension. -/
theorem presented_of_mem_listed {v : UniverseProfile} (h : v ∈ listed) :
    Presented.{u} v :=
  (uniformlyPresented_of_mem_listed h).presented

end TopologyByExample.Forcing.UniverseProfile
