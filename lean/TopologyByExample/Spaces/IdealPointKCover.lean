/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointTransversal
public import TopologyByExample.Spaces.IdealPointHit
public import TopologyByExample.Spaces.IdealPointSets
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A compact-cover obstruction on the ranked ideal point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

open CoverGames

namespace Panel

variable (P : Panel)

/-- Omit all entries from the indicated row. -/
def window (a : OmegaOne) := (family.point '' range (P.x a))ᶜ

/-- The open complements of the rows form a k-cover. -/
theorem legal : Legal .compact (range P.window) := by
  refine ⟨range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    refine family.isOpen_iff.mpr fun _ ↦ family.mono ?_ (P.small_row a)
    exact fun d hd ↦ family.injective.mem_set_image.mp (not_not.mp hd)
  · rintro _ ⟨a, he⟩
    have hx : family.point (P.x a 0) ∈ P.window a := he.symm ▸ mem_univ _
    exact hx (mem_image_of_mem _ (mem_range_self 0))
  intro K hk
  have hc := P.countable_hits (family.compact_orthogonal hk)
  obtain ⟨a, _, ha⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨_, mem_range_self a, fun z hz ↦ ?_⟩
  rintro ⟨_, ⟨n, rfl⟩, rfl⟩
  exact ha ⟨n, hz⟩

/-- Countably many rows can be hit by a single compact set. -/
theorem no_subcover {V : Set (Set family.Domain)} (hv : V ⊆ range P.window)
    (hc : V.Countable) : ¬Covers .compact V := by
  intro h
  choose a ha using fun U : V ↦ hv U.property
  have := hc.to_subtype
  obtain ⟨S, ho, hs⟩ := P.transversal (countable_range a)
  let K := insert family.star (family.point '' S)
  have hK : IsCompact K := by
    refine (family.compact_at_star (mem_insert _ _)).mpr fun A hA ↦ ?_
    refine (ho _ hA).subset fun d hd ↦ ⟨?_, hd.2⟩
    exact family.injective.mem_set_image.mp (hd.1.resolve_left (family.point_ne d))
  obtain ⟨U, hu, he⟩ := h K hK
  let u : V := ⟨U, hu⟩
  obtain ⟨n, hn⟩ := hs _ (mem_range_self u)
  have hx : family.point (P.x (a u) n) ∈ P.window (a u) :=
    (ha u).symm ▸ he (mem_insert_of_mem _ (mem_image_of_mem _ hn))
  exact hx (mem_image_of_mem _ (mem_range_self n))

end Panel

theorem not_k_lindelof : ¬CountableSubcover .compact family.Domain := by
  intro h
  obtain ⟨P⟩ := panel
  obtain ⟨_, hv, hc, hu⟩ := h.out _ P.legal
  exact P.no_subcover hv hc hu

end Ranked.Tree

end TopologyByExample.IdealPoint
