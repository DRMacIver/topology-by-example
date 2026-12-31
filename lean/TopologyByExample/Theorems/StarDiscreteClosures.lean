/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarSeparated
public import TopologyByExample.Theorems.SparseTwin002

/-!
# Discrete families from separated star selections

An open set meets a singleton closure only if it contains the point. Thus
the separating cover itself witnesses discreteness of the singleton closures,
even when the selected points are not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.StarCover

variable {X : Type*} [TopologicalSpace X] {𝒰 : Set (Set X)} {D : Set X}

/-- Closing each singleton of a set separated by an open cover gives a discrete family. -/
theorem discrete_closures_of_separated (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ)
    (hd : ∀ U ∈ 𝒰, (D ∩ U).Subsingleton) :
    IsDiscreteFamily (fun d : D ↦ closure ({d.val} : Set X)) := by
  intro x
  obtain ⟨U, hu, hx⟩ := covered hc x
  have hit (d : D) (h : (U ∩ closure ({d.val} : Set X)).Nonempty) : d.val ∈ D ∩ U := by
    obtain ⟨y, hy, hcl⟩ := h
    obtain ⟨_, hm, rfl⟩ := mem_closure_iff.mp hcl U (ho U hu) hy
    exact ⟨d.property, hm⟩
  exact ⟨U, ho U hu, hx, fun d e h k ↦ Subtype.ext (hd U hu (hit d h) (hit e k))⟩

end TopologyByExample.StarCover
