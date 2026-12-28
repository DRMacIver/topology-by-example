/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Paracompact
public import TopologyByExample.Theorems.DiamondCovers.Tight
public import TopologyByExample.Theorems.DiamondStatUnivBridge
public import TopologyByExample.Theorems.FiniteClopenTests

/-!
# Covering theorems from diamond for stationary systems

We use the full principle at the universe of the space. The partition and tightness
arguments use its consequence on stationary subsets of the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Cardinal OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In the countable tightness case stationary systems suffice on their own. -/
theorem meta_of_tight (h : DiamondForStationarySystemsUniv.{u})
    [CountablyParacompactSpace X] [SubmetacompactSpace X] [CountablyTightSpace X]
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X :=
  metaLindelof (diamondStat_of_univ h) hs

/-- The cardinal arithmetic in the countable π-character case follows from diamond. -/
theorem meta_of_pi (h : DiamondForStationarySystemsUniv.{u})
    [CountablyParacompactSpace X] [SubmetacompactSpace X] [CountablePiCharacter X]
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X :=
  DiamondStatUnivBridge.diamondMetaLindelof_metaLindelofSpace (gch h) h hs

variable [CountablyParacompactSpace X] [LocallyRelativelyCompactSpace X]

/-- Under diamond, either covering property gives a clopen partition of the space
into at most ℵ₁ σ-compact subspaces. -/
theorem clopen_partition (h : DiamondForStationarySystemsUniv.{u})
    (hc : MetaLindelofSpace X ∨ SubmetacompactSpace X) (hs : Cardinals.density X ≤ 𝔠) :
    ∃ f : X → SpecialAronszajn.Stage, IsLocallyConstant f ∧
      ∀ i, IsSigmaCompact {x | f x = i} := by
  rcases hc with hm | hm
  · exact partition_of_density (guesses_of_stat (diamondStat_of_univ h)) hs
  · exact partition_submeta (diamondStat_of_univ h) hs

/-- A point-countable refinement and small density give paracompactness. -/
theorem para_of_meta (h : DiamondForStationarySystemsUniv.{u})
    [MetaLindelofSpace X] (hs : Cardinals.density X ≤ 𝔠) : ParacompactSpace X :=
  paracompact_meta (guesses_of_stat (diamondStat_of_univ h)) hs

/-- The corresponding result for θ-refinements. -/
theorem para_of_submeta (h : DiamondForStationarySystemsUniv.{u})
    [SubmetacompactSpace X] (hs : Cardinals.density X ≤ 𝔠) : ParacompactSpace X :=
  paracompact_submeta (diamondStat_of_univ h) hs

variable [MetaLindelofSpace X]

/-- Pseudocompactness leaves only finitely many pieces of the clopen partition. -/
theorem sigma_of_pseudo (h : DiamondForStationarySystemsUniv.{u})
    [PseudocompactSpace X] (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X :=
  sigmaCompact_pseudocompact (guesses_of_stat (diamondStat_of_univ h)) hs

/-- Connectedness allows at most one nonempty piece. -/
theorem sigma_of_connected (h : DiamondForStationarySystemsUniv.{u})
    [PreconnectedSpace X] (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X := by
  have := IndependentProjection.finiteClopens_of_finite_components X
  exact sigmaCompact_clopens (guesses_of_stat (diamondStat_of_univ h)) hs

/-- Finite generation of homology bounds the number of clopen sets in degree zero. -/
theorem sigma_of_fg (h : DiamondForStationarySystemsUniv.{u})
    [FinitelyGeneratedHomologySpace X] (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X := by
  have := IndependentProjection.finiteClopens_of_fg X
  exact sigmaCompact_clopens (guesses_of_stat (diamondStat_of_univ h)) hs

/-- Finite-dimensional rational homology in degree zero suffices for the same argument. -/
theorem sigma_of_euler (h : DiamondForStationarySystemsUniv.{u})
    [EulerCharacteristicZeroSpace X] (hs : Cardinals.density X ≤ 𝔠) : SigmaCompactSpace X := by
  have := IndependentProjection.finiteClopens_of_euler X
  exact sigmaCompact_clopens (guesses_of_stat (diamondStat_of_univ h)) hs

end TopologyByExample.DiamondCovers
