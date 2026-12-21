/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PartialAlternating
public import TopologyByExample.Theorems.RankLocal
public import TopologyByExample.Theorems.RankSober
public import TopologyByExample.Theorems.RankNull
public import TopologyByExample.Theorems.QuotientWeakCover

/-!
# A locally contractible ultraconnected model for the alternating group

The finite alphabet gives compact charts. Bounded rank changes allow
contraction of each chart with all tests held fixed. Compact subsets of
the covering space deform into charts, so the quotient is aspherical.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- The compact contractions compute all homotopy groups of the quotient. -/
theorem RankLabels.homotopy {G : Type} [Group G] :
    PathConnectedSpace (RankLabels.Space G) ∧ AsphericalSpace (RankLabels.Space G) ∧
    ∀ x : RankLabels.Space G, Nonempty (FundamentalGroup (RankLabels.Space G) x ≃* G) :=
  homotopy_of_quotient_cover RankLabels.quotient_covering RankLabels.nullhomotopic

namespace RankAlternating

/-- Bounded rank words on the alternating group, up to left translation. -/
abbrev Space := RankLabels.Space (alternatingGroup (Fin 5))

theorem nonempty : Nonempty Space := RankLabels.homotopy.1.nonempty

theorem countable : Countable Space := RankLabels.countable

theorem secondCountable : SecondCountableTopology Space := RankLabels.secondCountable

theorem ultraconnected : UltraconnectedSpace Space := RankLabels.ultraconnected

theorem t0 : T0Space Space := RankLabels.t0

theorem locallyCompact : LocallyCompactSpace Space := RankLabels.locallyCompact

theorem quasiSober : QuasiSober Space := RankLabels.quasiSober

theorem coherent : CoherentSpace Space := RankLabels.coherent

/-- Each basic chart contracts by erasing an initial segment and filling from the left. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  RankLabels.localContractible RankLabels.tiny

theorem path_connected : PathPreconnectedSpace Space := ⟨RankLabels.homotopy.1.joined⟩

theorem aspherical : AsphericalSpace Space := RankLabels.homotopy.2.1

/-- The endpoint of a lifted loop identifies its class with an even permutation. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* alternatingGroup (Fin 5)) :=
  RankLabels.homotopy.2.2 x

theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space :=
  ⟨fun x ↦ Finite.of_equiv _ (fundamentalGroup x).some.symm.toEquiv⟩

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have : PathConnectedSpace Space := RankLabels.homotopy.1
  exact PartialAlternating.torsion_of_equiv fundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space := by
  have : PathConnectedSpace Space := RankLabels.homotopy.1
  exact PartialAlternating.trivialFirst_of_equiv fundamentalGroup

end RankAlternating

end TopologyByExample
