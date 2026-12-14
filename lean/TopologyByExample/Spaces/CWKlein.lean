/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinHomology
public import TopologyByExample.Spaces.CWKleinMotion
import TopologyByExample.Theorems.CWTorsion
import TopologyByExample.Theorems.CWCompact1D

/-!
# The Klein bottle

A homogeneous compact connected aspherical CW complex whose fundamental group
is torsion-free but whose first integral homology contains two-torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWKleinBottle

theorem compact : CompactSpace CWKleinBottle := inferInstance

theorem pathConnected : PathConnectedSpace CWKleinBottle := inferInstance

theorem connected : PreconnectedSpace CWKleinBottle := inferInstance

theorem nonempty : Nonempty CWKleinBottle := inferInstance

theorem nontrivial : Nontrivial CWKleinBottle := by
  apply not_subsingleton_iff_nontrivial.mp
  intro h
  exact not_hfpp ⟨fun _ ↦ ⟨q 0, Subsingleton.elim _ _⟩⟩

/-- The fundamental group is isomorphic to the group of the planar covering. -/
theorem fundamental_group : Nonempty (FundamentalGroup CWKleinBottle (q 0) ≃* Deck) :=
  ⟨fundamentalGroupEquiv⟩

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace CWKleinBottle := by
  have := cwComplexSpace
  have := aspherical
  exact CWComplexes.cw_compact_connected_aspherical_torsionFree

theorem not_dimAtMostOne : ¬DimAtMostOneSpace CWKleinBottle := by
  have := cwComplexSpace
  have := euler
  intro h
  exact nonabelian CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_abelianPi1

theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace CWKleinBottle := by
  intro h
  obtain ⟨x, hx, _⟩ := first_homology_torsion
  exact hx (h.out.elim _ _)

end TopologyByExample.CWKleinBottle
