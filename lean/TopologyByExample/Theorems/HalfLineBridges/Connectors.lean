/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Junctions
public import TopologyByExample.Theorems.HalfLineBridges.Leaves

/-!
# Completing the interval atlas

The first circle supplies all the marks. Each ordered pair of leaves has a
junction on the second circle. These give every connector required by the
recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {X : Type} {L : Set X} [Countable L] (i j : L)

/-- A connector from the right port of one leaf to the left port of another. -/
def forward : (ports L).Connector false i j where
  path := Route.cat (outward_join (i, j))
  first := by rw [Route.cat_first, outward_first]; rfl
  last := by rw [Route.cat_last, Route.back_last, outward_first]; rfl
  support := by
    rw [Route.cat_track, Route.back_track]
    rintro y (hy | hy)
    · rcases outward_trace (i, j) false hy with rfl | ⟨s, hs, rfl⟩
      · exact Or.inl (Or.inr ⟨rfl, j, rfl⟩)
      exact Or.inl (Or.inl ⟨s, hs, rfl⟩)
    rcases outward_trace (i, j) true hy with rfl | ⟨s, hs, rfl⟩
    · exact Or.inl (Or.inr ⟨rfl, j, rfl⟩)
    exact Or.inr (Or.inl ⟨s, hs, rfl⟩)
  starts := by rw [Route.cat_fromFirst, outward_from]; rfl
  ends := by rw [Route.cat_toLast, Route.back_toLast, outward_from]; rfl

theorem forward_follows (G : X → Filter (Carrier X L)) :
    (forward i j).path.Follows (atlas G) := by
  refine Route.cat_follows (outward_join (i, j)) (stub_follows G) (stub_follows G).back ?_
  rw [Route.back_fromFirst, outward_last, junction_filter]

/-- The same family provides connectors for both directions. -/
def connectors (L : Set X) [Countable L] : (ports L).Links := by
  intro b i j
  cases b
  · exact forward i j
  exact (forward j i).back

/-- A supply of singleton tiles and connectors at every leaf. -/
def supply (T : Layout X) [Countable T.leaf] : Supply T (ports T.leaf) where
  links := connectors T.leaf
  seed := seed
  middle := seed_middle

variable (T : Layout X) [Countable T.leaf]

theorem fits : (supply T).Fits (atlas (supply T).atCentre) where
  mark := port_filter _
  follows b i j := by
    cases b
    · exact forward_follows i j _
    exact (forward_follows j i _).back
  leaf i := seed_follows i _
  centre _ := rfl

theorem charted : ∀ y, ChartAt (atlas (supply T).atCentre) y :=
  all_charts _ ((supply T).chart (fits T))

end Circles

end TopologyByExample.HalfLineBridges
