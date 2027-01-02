/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.CoverNetworks
public import TopologyByExample.Theorems.AlphaMonotoneGame
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# The k-Menger game and countable closed pseudocharacter

Use relative compactness to improve pseudocharacter to character on
each piece of a cover. It suffices to have countable closed
pseudocharacter on all closed separable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames Alpha Alpha.Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every relatively compact subspace of a space of countable closed
pseudocharacter is first countable. -/
theorem CountableClosedPseudocharacter.first_relative (hp : CountableClosedPseudocharacter X)
    (V : Set X) (hv : WayBelowOpen V univ) : FirstCountableTopology V := by
  constructor
  intro x
  obtain ⟨P, -, ho, hb⟩ := relative_basis hp x.val
  refine HasBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
    (s := fun n ↦ (Subtype.val : V → X) ⁻¹' P n) ?_
  rw [nhds_subtype]
  refine hasBasis_iff.mpr fun A ↦ ⟨fun ha ↦ ?_, ?_⟩
  · obtain ⟨U, ⟨hx, hu⟩, hU⟩ :=
      ((nhds_basis_opens x.val).comap (Subtype.val : V → X)).mem_iff.mp ha
    obtain ⟨n, hn⟩ := hb V hv U hu hx
    exact ⟨n, trivial, fun z hz ↦ hU (hn ⟨z.property, hz⟩)⟩
  rintro ⟨n, -, hn⟩
  exact mem_comap.mpr ⟨P n, (ho n).1.mem_nhds (ho n).2, hn⟩

/-- The strategy suffices for both dichotomies at countable closed
pseudocharacter. No α-property is assumed. -/
theorem CountableClosedPseudocharacter.transversal (hp : CountableClosedPseudocharacter X)
    (h : Wins .compact .fin .history X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  (strategic h).of_first hp.first_relative

/-- Closed separable subspaces are enough to test the pseudocharacter. -/
theorem Alpha.Transversal.of_separable (h : Wins .compact .fin .history X)
    (hp : ∀ V : Set X, IsClosed V → SeparableSpace V → CountableClosedPseudocharacter V) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have hw (V : Set X) (hv : IsClosed V ∧ SeparableSpace V) :=
    (hp V hv.1 hv.2).transversal (Wins.of_closedEmbedding hv.1.isClosedEmbedding_subtypeVal h)
  exact ⟨closed_separable.full.mpr fun V hv ↦ (hw V hv).1,
    closed_separable.partialDichotomy.mpr fun V hv ↦ (hw V hv).2⟩

variable [MonotonicallyNormalSpace Y]

/-- A continuous injection into a monotonically normal space gives the
required pseudocharacter on separable subspaces. -/
theorem AlphaMonotone.transversal_of_injection {e : X → Y} (he : Continuous e) (hi : Injective e)
    (h : Wins .compact .fin .history X) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  refine Alpha.Transversal.of_separable h fun V _ _ ↦ ?_
  exact closedPseudo (he.comp continuous_subtypeVal) (hi.comp Subtype.val_injective)

/-- Monotone normality together with the strategic k-Menger property
implies both dichotomies. -/
theorem AlphaMonotone.transversal (h : Wins .compact .fin .history Y) :
    FullTransversalDichotomy Y ∧ PartialTransversalDichotomy Y :=
  AlphaMonotone.transversal_of_injection continuous_id injective_id h

end TopologyByExample
