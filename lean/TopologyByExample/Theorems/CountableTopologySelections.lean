/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenFamilyCriteria
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Operators.SelectionReflection
public import TopologyByExample.Operators.KolmogorovQuotient
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.Compactness
import Mathlib.Tactic.TypeStar

/-!
# Selection from covers of a countable topology

The points of the Kolmogorov quotient enumerate the classes of
indistinguishable points. Each class is compact and zero-dimensional.
One member of a cover containing a representative covers the whole class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CountablyManyOpenSets

open CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] [CountablyManyOpenSets X]

/-- There are at most countably many classes of indistinguishable points. -/
theorem countable_quotient : Countable (SeparationQuotient X) := by
  have : CountablyManyOpenSets (SeparationQuotient X) :=
    image SeparationQuotient.continuous_mk SeparationQuotient.surjective_mk
  exact countable

/-- Each fibre of the quotient is compact. -/
theorem sigmaCompact : SigmaCompactSpace X := by
  have : Countable (SeparationQuotient X) := countable_quotient
  exact KolmogorovQuotient.sigmaCompactSpace_iff.mp sigmaCompactSpace_of_countable

/-- Each fibre has the indiscrete topology. -/
theorem countableDimensional : CountableDimensionalSpace X := by
  classical
  have : Countable (SeparationQuotient X) := countable_quotient
  let := Classical.choice (nonempty_encodable (SeparationQuotient X))
  let f := Encodable.encode (α := SeparationQuotient X) ∘ SeparationQuotient.mk (X := X)
  refine ⟨fun n ↦ {x | f x = n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩, ?_⟩
  intro n
  have : IndiscreteTopology {x | f x = n} := by
    refine IndiscreteTopology.of_forall_inseparable fun x y ↦ (subtype_inseparable_iff x y).mpr ?_
    exact SeparationQuotient.mk_eq_mk.mp (Encodable.encode_injective
      ((show f x.val = n from x.property).trans y.property.symm))
  infer_instance

/-- A countable quotient suffices for the Gerlits–Nagy γ property. -/
theorem gamma : OmegaGamma X := by
  have : Countable (SeparationQuotient X) := countable_quotient
  exact OmegaGamma.quotient_iff.mp OmegaGamma.of_countable

/-- In inning n one selects an open set containing the nth class. -/
theorem markovRothberger : Wins .point .one .current X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => exact markov_of_countable
  | inr hn =>
    have : Countable (SeparationQuotient X) := countable_quotient
    obtain ⟨g, hg⟩ := exists_surjective_nat (SeparationQuotient X)
    choose p hp using fun n ↦ SeparationQuotient.surjective_mk (g n)
    choose! f hf hmem using CoverGames.pick (X := X)
    refine ⟨fun U n ↦ {f (p n) (U n)}, ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
    · intro U V n he
      simp only [he n rfl]
    · exact fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩
    · rintro s ⟨x, rfl⟩
      obtain ⟨n, he⟩ := hg (SeparationQuotient.mk x)
      have hi := SeparationQuotient.mk_eq_mk.mp ((hp n).trans he)
      refine ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr ?_⟩
      exact (hi.mem_open_iff ((hu n).2.1 _ (hf _ _ (hu n)))).mp (hmem _ _ (hu n))

end TopologyByExample.CountablyManyOpenSets
