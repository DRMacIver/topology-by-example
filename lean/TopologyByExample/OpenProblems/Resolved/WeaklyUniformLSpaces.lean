/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Lindelof
public import TopologyByExample.Theorems.WeaklyUniformL.Construction
public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1

/-!
# Peregudov's L-space question under Martin's axiom and diamond

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeaklyUniformLSpaces

/-- Puncturing stars gives a point-countable base, so Szentmiklóssy's
theorem applies. -/
theorem op3725 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬PearlTopologyProceedings2.OxfordPeregudov2LSpaceWithWeaklyUniformBase := by
  rintro ⟨X, t, hr, ht, hl, hn, B, hb, hw⟩
  exact hn (PointCountable.separable_of_ma hMA hb (PointCountable.pairs_iff.mpr hw))

open Cardinal SpecialAronszajn CountableStages

/-- The opposite consistency direction. Apply the stationary system
principle to the constant stationary set consisting of all stages. -/
theorem op3725_of_diamond (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    PearlTopologyProceedings2.OxfordPeregudov2LSpaceWithWeaklyUniformBase := by
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  obtain ⟨t, hr, ht, hl, hn, hb⟩ :=
    WeaklyUniformL.exists_space (diamondOn_of_diamondStat
      (h _ aleph0_lt_aleph_one isRegular_aleph_one) _ IsStationary.univ)
  exact ⟨_, t, hr, ht, hl, hn, hb⟩

end TopologyByExample.OpenProblems.Solutions.WeaklyUniformLSpaces
