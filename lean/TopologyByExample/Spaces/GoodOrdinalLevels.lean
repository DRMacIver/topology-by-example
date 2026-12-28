/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalProperties

/-!
# Discrete levels of Good's ordinal Dowker space

Each basic neighbourhood meets its centre's own level in a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

/-- The decomposition into stationary levels witnesses σ-discreteness. -/
theorem ordinal_sigmaDiscrete (h : ClubGuessingStar) : SigmaDiscreteSpace (OrdinalDowker h) := by
  let G := Classical.choice h
  let L := stationaryLevels.level
  let D (n : ℕ) := {a : OrdinalDowker h | L a = n}
  refine ⟨D, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨L x, rfl⟩, fun n ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨basicSet G L x 0, isOpen_basicSet G L x 0, ?_⟩
  ext y
  constructor
  · rintro ⟨hy, hyD⟩
    rcases eq_or_level_lt_of_mem_basic G L hy with hxy | hl
    · exact hxy
    · exact (hl.ne ((show L y = n from hyD).trans (show L x = n from hx).symm)).elim
  rintro rfl
  exact ⟨mem_basic G L y 0, hx⟩

/-- Every point lies in a countable open initial segment. -/
theorem ordinal_locallyCountable (h : ClubGuessingStar) :
    LocallyCountableSpace (OrdinalDowker h) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hc, ho, hx⟩ := exists_countable_open_neighbourhood _ _ x
  exact ⟨U, ho.mem_nhds hx, hc⟩

/-- The closed tails of levels have no point-finite open expansion. -/
theorem ordinal_not_countablyMetacompact (h : ClubGuessingStar) :
    ¬ CountablyMetacompactSpace (OrdinalDowker h) :=
  not_countablyMetacompactSpace _ _

end TopologyByExample.GoodDowker
