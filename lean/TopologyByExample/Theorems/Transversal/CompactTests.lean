/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.CoverNetworks
public import TopologyByExample.Theorems.AlphaOmega
public import TopologyByExample.Theorems.AlphaSpreadCompact
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.Paracompactness

/-!
# Consequences of first countability on compacta

When compact subspaces control convergence, local bases on individual
compacta suffice. Apply this to countable pseudocharacter, hereditary
Lindelöfness on compact sets and countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Alpha.Transversal

open CoverGames CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- A regular strategic k-Menger space is paracompact since it is Lindelöf. -/
theorem strategic_regular [RegularSpace X] (h : Wins .compact .fin .history X) :
    CoversConvergence (X := X) IsCompact := by
  have : LindelofSpace X := menger_lindelof h.selection.point_finite
  have : ParacompactSpace X := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact strategic_paracompact h

namespace CoversConvergence

variable (h : CoversConvergence (X := X) IsCompact)

include h

/-- Hereditary Lindelöfness of the compact sets suffices when these
sets are R₁. -/
theorem compactHL (hs : R1Space X ∨ KOneHausdorff X)
    (hw : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsLindelof S) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  h.of_first (first_on_compact_quotient hs hw)

/-- A σ-locally finite network or countability of compact sets are
two ways to apply the preceding criterion. -/
theorem compact_network (hs : R1Space X ∨ KOneHausdorff X)
    (hw : HereditarilyLindelofSpace X ∨ SigmaLocallyFiniteNetwork X ∨
      GDeltaSpace X ∨ CompactSetsCountable X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  h.compactHL hs (Alpha.compactHL hw)

/-- Countable pseudocharacter suffices when compacta are Hausdorff. -/
theorem compact_gdelta [KOneHausdorff X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  h.of_first (first_on_compact (.inl hg))

/-- Countable spread suffices under Martin's axiom for ℵ₁ dense sets. -/
theorem compact_spread [CountableSpread X] (hs : R1Space X ∨ KOneHausdorff X)
    (hm : SetTheory.MartinsAxiomKappa ℵ₁) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  h.of_first fun K hk ↦ (AlphaSpread.on_compact hs hm K hk).2.2

end CoversConvergence

end TopologyByExample.Alpha.Transversal
