/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Sums
public import TopologyByExample.Theorems.ScottGames.WAnchors.Outcomes
public import TopologyByExample.Theorems.ScottGames.ScottGame.CountableSets

/-!
# The independent profiles are equivalent to each other over ZFC

Any failure of the universal sobriety statement gives a locally compact
complete lattice of the required profile, as well as a new nonsober
grid. Hence the 28 independent profiles vary together, in all models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open WAnchors

/-- The local compactness and point game assumptions on complete lattices
already detect exactly the same independence. -/
theorem lattice_iff : LatticeCharacter ↔ Sobriety := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨H⟩ := failure_iff_families.mp hn
    have : LocallyCompactSpace (Columns.X H.columnSystem) := Columns.local_compact H.stable
    exact Columns.not_first _ (h (Columns.X H.columnSystem))
  intro h X _ _ _ _ _ _ _ _ _
  have : ScottTopologySpace X := FirstCountableScott.scottTopologySpace
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact equivalences.2.1.mp h X

namespace Study

theorem lattice_of_failure (h : ¬Sobriety) : Realized (latticeRow True) := by
  obtain ⟨H⟩ := failure_iff_families.mp h
  let Y := Columns.X H.columnSystem
  have hl : LocallyCompactSpace Y := Columns.local_compact H.stable
  refine ⟨Y, inferInstance, inferInstance, ?_⟩
  rw [scott (X := Y) (Columns.not_first _)]
  simp only [latticeRow, wellFilteredSpace_of_soberSpace (X := Y),
    show SoberSpace Y from inferInstance, coreCompactSpace_of_locallyCompactSpace (X := Y),
    show CompactSpace Y from inferInstance, hl, show CoherentSpace Y from inferInstance,
    show BaireSpace Y from inferInstance]

variable {d w s k l c b : Prop}

theorem core_obstruction (h : Realized (scottRow d w s True k l c False b)) :
    ¬Sobriety := by
  obtain ⟨X, _, _, he⟩ := h
  have : ScottTopologySpace X := show (values X).getD 8 False from by rw [he]; exact trivial
  have : CoreCompactSpace X := show (values X).getD 11 False from by rw [he]; exact trivial
  have : WSpace X := show (values X).getD 23 False from by rw [he]; exact trivial
  have hf : ¬FirstCountableTopology X :=
    show ¬(values X).getD 20 False from by rw [he]; exact id
  exact fun hs ↦ hf (equivalences.2.1.mp hs X)

/-- All 24 conditional sum recipes have exactly the same strength. -/
theorem core_iff (hr : Realized (scottRow d w s True k l c True b)) :
    Realized (scottRow d w s True k l c False b) ↔ ¬Sobriety := by
  refine ⟨core_obstruction, fun h ↦ ?_⟩
  simpa [latticeRow, scottRow] using hr.sum (lattice_of_failure h)

/-- Independently of the compact and Baire bits, the four nonsober
profiles have the same logical strength as each other. -/
theorem nonsober_iff (k b : Prop) : Realized (nonsoberRow k b) ↔ ¬Sobriety := by
  refine ⟨core_obstruction, fun h ↦ ?_⟩
  obtain ⟨H⟩ := failure_iff_families.mp h
  exact nonsober_of_example (Profiles.four_grid H.grid H.win k b)

end Study

end TopologyByExample.ScottGame
