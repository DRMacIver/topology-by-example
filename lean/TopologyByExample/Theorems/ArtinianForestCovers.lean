/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitComponents
public import TopologyByExample.Theorems.UltraconnectedCovers
import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Theorems.TriageBatch4Theorems
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# A covering dichotomy from a moving pair of components

With a trivial point stabilizer and a fixed-point-free homeomorphism,
one component and a homeomorphic image exhaust the space. In the
completely normal Alexandrov case the covering dichotomy for
ultraconnected spaces therefore holds on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- One component and a translate suffice. -/
theorem component_pair [LocallyPathConnectedSpace X]
    (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∃ (p : X) (f : X ≃ₜ X), connectedComponent p ∪ f '' connectedComponent p = univ := by
  obtain ⟨p, f, h⟩ := pathComponent_cover LocalHomotopy.paths_of_local hs hf
  refine ⟨p, f, ?_⟩
  rw [← pathComponent_eq_connectedComponent, f.image_pathComponent]
  refine eq_univ_of_forall fun y ↦ ?_
  rcases h y with e | e
  · exact Or.inl (e ▸ mem_pathComponent_self y)
  exact Or.inr (e ▸ mem_pathComponent_self y)

/-- A completely normal Alexandrov space with a trivial point stabilizer and
a fixed-point-free homeomorphism is Lindelöf or countably compact. -/
theorem countablyCompact_of_moving [AlexandrovDiscrete X] [CompletelyNormalSpace X]
    (hs : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X)
    (hl : ¬ LindelofSpace X) : CountablyCompactSpace X := by
  have : PSpace X := alexandrov_pSpace
  obtain ⟨p, f, hp⟩ := component_pair hs hf
  have := PSpace.ultraconnected_connectedComponent p
  have hn : ¬ LindelofSpace (connectedComponent p) := by
    intro h
    have hu := isLindelof_iff_lindelofSpace.mpr h
    exact hl (isLindelof_univ_iff.mp (hp ▸ hu.union (hu.image f.continuous)))
  have hu := isCountablyCompact_iff_countablyCompactSpace.mpr
    (UltraconnectedSpace.countablyCompact_of_not_lindelof hn)
  exact isCountablyCompact_univ_iff.mp (hp ▸ hu.union (hu.image f.continuous))

end TopologyByExample.PointStabilizers
