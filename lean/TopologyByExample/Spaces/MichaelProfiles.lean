/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelCompact
public import TopologyByExample.Spaces.MichaelBernstein
public import TopologyByExample.Spaces.MichaelProducts
public import TopologyByExample.Spaces.MichaelParacompact
public import TopologyByExample.Spaces.MichaelMonotone
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.DispersionIsolated

/-!
# Michael modifications over integer sequence space

The Bernstein partition gives a Lindelöf example failing Menger.
Under CH two further examples distinguish Rothberger, ω-Menger,
and ω-Rothberger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

/-- The retained part of the Bernstein partition has only countable compact sets. -/
theorem bern_small : SmallCompacts bernD := by
  intro K hk
  apply countable_of_injective_of_countable_image Subtype.val_injective.injOn
  by_contra hu
  obtain ⟨_, ⟨x, _, rfl⟩, h⟩ := (bern_meets (hk.image continuous_subtypeVal).isClosed hu).1
  exact x.property h

variable {X : Type} {D L : Set X}

/-- Every large modification is nontrivial. -/
theorem Large.nontrivial (h : Large D L) : Nontrivial (Space D L) := by
  by_contra hn
  have : Subsingleton (Space D L) := not_nontrivial_iff_subsingleton.mp hn
  exact h.not_countable inferInstance

/-- In particular it is nonempty. -/
theorem Large.nonempty (h : Large D L) : Nonempty (Space D L) :=
  h.nontrivial.to_nonempty

variable [TopologicalSpace X]

/-- The uncountably many isolated points rule out the countable chain condition. -/
theorem Large.not_ccc (h : Large D L) :
    ¬(∀ S : Set (Set (Space D L)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  fun hc ↦ h.uncountable ((DispersionIsolated.countable_of_ccc hc).mono
    fun _ hp ↦ open_singleton hp)

/-- For a second-countable ambient space concentration suffices. -/
theorem lindelof_of_secondCountable [SecondCountableTopology X] (h : Concentrated D L) :
    LindelofSpace (Space D L) := lindelof h

/-- With only countable compact subsets in the retained part, a large modification
cannot be σ-compact. -/
theorem Large.not_sigmaCompact [T2Space X] [SecondCountableTopology X] (h : Large D L)
    (hs : SmallCompacts D) : ¬SigmaCompactSpace (Space D L) :=
  MichaelModification.not_sigmaCompact hs h.not_countable

end TopologyByExample.MichaelModification
