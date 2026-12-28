/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCoversBase
public import TopologyByExample.Theorems.OpenFamilyCriteria
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SparseTwin015

/-!
# Counting the open sets of an Artinian space

After passing to the Kolmogorov quotient one can count closed sets using
their finite dense subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]

private theorem countableOpens [Countable X] : CountablyManyOpenSets X := by
  let f : Finset X → Opens X := fun F ↦ ⟨(closure (F : Set X))ᶜ, isClosed_closure.isOpen_compl⟩
  apply Function.Surjective.countable (f := f)
  intro U
  obtain ⟨S, hs, hfin, hd⟩ := finite_dense (U : Set X)ᶜ
  have he := Subset.antisymm (closure_minimal hs U.isOpen.isClosed_compl) hd
  refine ⟨hfin.toFinset, SetLike.coe_injective ?_⟩
  change (closure (hfin.toFinset : Set X))ᶜ = (U : Set X)
  rw [hfin.coe_toFinset, he, compl_compl]

/-- The topology of a second countable Artinian space is itself countable. -/
public theorem countablyManyOpenSets [SecondCountableTopology X] : CountablyManyOpenSets X := by
  have : ArtinianSpace (SeparationQuotient X) :=
    of_isInducing KolmogorovQuotient.isInducing_mkSection
  have : AlexandrovDiscrete (SeparationQuotient X) := alexandrov
  have : SecondCountableTopology (SeparationQuotient X) :=
    KolmogorovQuotient.secondCountableTopology_iff.mpr inferInstance
  have : Countable (SeparationQuotient X) :=
    countable_of_alexandrovDiscrete_of_secondCountableTopology
  have : CountablyManyOpenSets (SeparationQuotient X) := countableOpens
  exact CountablyManyOpenSets.of_inducing SeparationQuotient.isInducing_mk

end TopologyByExample.ArtinianSpace
