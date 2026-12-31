/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedCorson
public import TopologyByExample.Theorems.Independence.CechMartin
public import TopologyByExample.Forcing.Precaliber.Universe

/-!
# An independence certificate for Čech-complete subspaces of W-groups

The sentence is the negation of the small precaliber principle. Its
interpretation in the universe of sets used here is equivalent to the
existence of a Čech-complete ccc subspace of a W-group with uncountable
extent. The certificate concerns models of the set-theoretic sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

/-- The topological existence assertion, with no separation assumptions
beyond those included in Čech completeness. -/
def ExistsCechWGroup : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CechCompleteSpace X ∧ TopologicalCcc X ∧
    EmbedsInWGroup X ∧ ¬ ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)

/-- Failure of Martin's axiom at `ℵ₁` is necessary and sufficient. -/
theorem existsCechWGroup_iff :
    ExistsCechWGroup ↔ ¬ SetTheory.MartinsAxiomKappa (aleph 1) := by
  constructor
  · rintro ⟨X, _, hX, hc, hw, he⟩ hma
    exact he (cech_countableExtent hma hc)
  intro hma
  exact ⟨TaggedCorson.Space hma, inferInstance, CechCompleteSpace.of_weaklyLocallyCompact,
    TaggedCorson.ccc hma, TaggedCorson.wgroup hma, TaggedCorson.not_countableExtent hma⟩

/-- The negation of the small precaliber principle witnesses independence,
with the topological assertion on the Lean side of the equivalence. -/
def cechWGroupIndependentOfZFC : Forcing.IndependentOfZFC ExistsCechWGroup :=
  Forcing.existsCccComplexIndependentOfZFC.congr
    (CccPrecaliber.existsCccComplex_iff_not_martinsAxiomKappa_aleph_one.trans
      existsCechWGroup_iff.symm)

end TopologyByExample.Independence
