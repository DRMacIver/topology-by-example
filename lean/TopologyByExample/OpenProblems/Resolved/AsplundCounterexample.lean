/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03

/-!
# An Asplund representable group without a reflexive representation embedding

The group of convergent real sequences in the supremum norm acts by pointwise
isometries on the Asplund space of convergent sequences in a separable Hilbert
space. Restriction gives the same conclusion for the closed subgroup c₀.
The Ferri–Galindo obstruction rules out embeddings on reflexive spaces in
both cases. The group c₀ is Polish, so it answers TBE-OP-1974 and TBE-OP-2745.

The Ferri–Galindo obstruction was formalised by Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology
open TopologyByExample.ReflexiveRepresentability
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

/-- Restriction along a topological group embedding preserves Asplund representability. -/
theorem asplundRep_of_embedding {G H : Type} [Group G] [Group H] [TopologicalSpace G]
    [TopologicalSpace H] (ι : G → H) (he : IsEmbedding ι) (h₁ : ι 1 = 1)
    (hm : ∀ x y, ι (x * y) = ι x * ι y) (h : IsAsplundRep H) : IsAsplundRep G := by
  obtain ⟨V, hV, hR, ρ, ha, ⟨hc, hρ₁, hρm⟩, hρ⟩ := h
  refine ⟨V, hV, hR, ρ ∘ ι, ha, ⟨hc.comp he.continuous, ?_, ?_⟩, hρ.comp he⟩
  · intro v
    simp only [Function.comp_apply, h₁, hρ₁]
  · intro a b v
    simp only [Function.comp_apply, hm, hρm]

/-- The group of convergent real sequences has no reflexive representation embedding. -/
theorem not_reflexive_convergent : ¬ IsReflexivelyRep (Multiplicative C(OnePoint ℕ, ℝ)) :=
  not_isReflexivelyRep_of_cZero Multiplicative.toAdd IsEmbedding.id
    (fun _ _ ↦ rfl) (fun f _ ↦ ⟨Multiplicative.ofAdd f, rfl⟩)

/-- The additive group of c₀ is Asplund representable. -/
theorem asplund_cZero : IsAsplundRep (Multiplicative cZeroSubmodule) :=
  asplundRep_of_embedding (fun g ↦ Multiplicative.ofAdd g.toAdd.val) IsEmbedding.subtypeVal
    rfl (fun _ _ ↦ rfl) asplund_convergent

/-- The additive group of c₀ is Polish. -/
theorem polish_cZero : PolishSpace (Multiplicative cZeroSubmodule) := by
  have : PolishSpace C(OnePoint ℕ, ℝ) := polish_convergent
  exact isClosed_cZeroSubmodule.polishSpace

/-- TBE-OP-1974. The additive group of c₀ is Asplund representable and fails
to be reflexively representable. -/
theorem op1974 : GlasnerMegrelishviliAsplundNotReflexivelyRepresentable :=
  ⟨Multiplicative cZeroSubmodule, inferInstance, inferInstance, inferInstance, inferInstance,
    asplund_cZero, not_isReflexivelyRep_multiplicative_cZero⟩

/-- TBE-OP-2745. The same example works with the Polish group hypothesis. -/
theorem op2745 : RecentProgress3Part2.GlasnerMegrelishviliPolishGroupAsplundNotReflexiveRep :=
  ⟨Multiplicative cZeroSubmodule, inferInstance, inferInstance, inferInstance, polish_cZero,
    asplundRepresentable_iff.mpr asplund_cZero,
    fun h ↦ not_isReflexivelyRep_multiplicative_cZero (reflexivelyRepresentable_iff.mp h)⟩

end TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
