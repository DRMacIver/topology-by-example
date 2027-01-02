/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Game
public import TopologyByExample.Theorems.AlphaParacompact
import TopologyByExample.Theorems.TinyBundle048
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# First countability on pieces after identifying indistinguishable points

The Kolmogorov quotient need only have countable closed pseudocharacter.
Use its local bases on the images of relatively compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Countable closed pseudocharacter on the Kolmogorov quotient suffices
to make every relatively compact piece first countable. -/
theorem first_relative_quotient (hp : CountableClosedPseudocharacter (SeparationQuotient X))
    (V : Set X) (hv : WayBelowOpen V univ) : FirstCountableTopology V := by
  let q := (SeparationQuotient.mk : X → SeparationQuotient X)
  have hw : WayBelowOpen (q '' V) univ := by
    simpa only [image_univ, SeparationQuotient.surjective_mk.range_eq] using
      hv.image SeparationQuotient.continuous_mk
  have := hp.first_relative _ hw
  have ht : MapsTo q V (q '' V) := fun _ h ↦ mem_image_of_mem q h
  exact (SeparationQuotient.isInducing_mk.restrict ht).firstCountableTopology

variable [R1Space X]

/-- Hereditary Lindelöfness supplies the pseudocharacter on the quotient. -/
theorem strategic_lindelof [HereditarilyLindelofSpace X]
    (h : Wins .compact .fin .history X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  (strategic h).of_first (first_relative_quotient quotient_closedPseudo)

/-- Hereditary paracompactness ensures hereditary Lindelöfness
on the relevant closed subspaces. -/
theorem strategic_hereditarilyParacompact [HereditarilyParacompactSpace X]
    (h : Wins .compact .fin .history X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have aux (V : Set X) (hv : IsClosed V ∧ SeparableSpace V) :
      FullTransversalDichotomy V ∧ PartialTransversalDichotomy V := by
    have := hv.2
    have : HereditarilyParacompactSpace V :=
      HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
    have : HereditarilyLindelofSpace V :=
      hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
    exact strategic_lindelof (Wins.of_closedEmbedding hv.1.isClosedEmbedding_subtypeVal h)
  exact ⟨closed_separable.full.mpr fun V hv ↦ (aux V hv).1,
    closed_separable.partialDichotomy.mpr fun V hv ↦ (aux V hv).2⟩

end TopologyByExample.Alpha.Transversal
