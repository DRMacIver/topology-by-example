/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleComplement
public import TopologyByExample.Spaces.MichaelScalePartner

/-!
# Failure of the Lindelöf property for the mixed product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

/-- The projection of the graph to the second factor is discrete. -/
theorem discrete_image : IsDiscrete (Prod.snd '' p.graph) := by
  apply discrete_of_subset
  rintro _ ⟨z, hz, rfl⟩
  have he : flip (out z.1) = out z.2 := hz
  change out z.2 ∉ finiteSupport
  rw [← he]
  exact p.infinite z.1

/-- Every isolated enumeration in the second factor occurs as a second
coordinate of a complementary pair. -/
theorem occurs : p.snd.family.codes ⊆ out '' (Prod.snd '' p.graph) := by
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨f, hf, he⟩ := p.backward _ hg
  let x : p.Space := point _ (.inr ⟨f, hf, rfl⟩)
  let y : p.swap.Space := point _ (.inr ⟨g, hg, rfl⟩)
  refine ⟨y, ⟨(x, y), ?_, rfl⟩, rfl⟩
  exact flip_code (f := f) (g := g) (by rw [he, compl_compl])

/-- Each factor satisfies the Scheepers condition in all finite powers,
but their product is not Lindelöf. -/
theorem mixed : ¬LindelofSpace (p.Space × p.swap.Space) := by
  intro h
  have hc := (p.closed_graph.isLindelof.image continuous_snd).countable_of_isDiscrete
    p.discrete_image
  apply p.snd.large
  refine MapsTo.countable_of_injOn (f := rangeCode) ?_ p.snd.family.inj (hc.image out)
  exact fun f hf ↦ p.occurs ⟨f, hf, rfl⟩

/-- Neither factor can be Hurewicz, since the other factor makes
a Menger product with every Hurewicz space. -/
theorem not_hurewicz : ¬Hurewicz p.Space := by
  intro h
  have : LindelofSpace p.snd.family.space := p.swap.lindelof
  exact p.swap.mixed (menger_lindelof (p.snd.family.partner h))

end Pair

end TopologyByExample.MichaelScale
