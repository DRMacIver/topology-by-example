/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Search.Constructors
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Table

/-!
# Coverage of the thirteen-property search

The comparison with the classification lives downstream of the search.
Completeness is checked on the actual paths, including every preparation,
tree choice and continuation. In the converse direction a path supplies a
recipe, giving a model whose profile satisfies the necessary implications.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

/-- All 101 profiles are covered. Several paths can have the same profile. -/
theorem covers :
    profiles.all ((full.{u}.paths 4 .initial).map Plan.profile).contains = true := by
  decide +kernel

/-- A partial query matches exactly the realised profiles satisfying all its literals. -/
theorem find_iff (v : UniverseProfile) (wanted : List (String × Bool)) :
    v ∈ (full.{u}.find 4 .initial wanted).map Plan.profile ↔
      v.Realised.{u} ∧ ∀ x ∈ wanted, x ∈ signs v := by
  constructor
  · intro h
    obtain ⟨hb, ha⟩ := Index.sound (b := full) (n := 4) (s := .initial) (wanted := wanted) h
    exact ⟨(UniformlyPresented.presented hb).realised, ha⟩
  · rintro ⟨⟨N, hN⟩, ha⟩
    have hm := List.contains_iff_mem.mp (List.all_eq_true.mp covers.{u} v hN.mem_profiles)
    obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hm
    exact List.mem_map.mpr ⟨p, List.mem_filter.mpr ⟨hp, List.all_eq_true.mpr fun x hx ↦
      List.contains_iff_mem.mpr (ha x hx)⟩, rfl⟩

end TopologyByExample.Forcing.UniverseProfile.Search
