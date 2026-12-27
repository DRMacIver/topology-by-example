/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Induction
public import TopologyByExample.Theorems.OrderRealizationHomology
public import TopologyByExample.Spaces.KanThurston.Seed
public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# A finite Kan–Thurston theorem for order complexes

For every finite poset, another finite poset gives an aspherical order
complex and a monotone map inducing isomorphisms on singular homology
over every commutative ring. No connectedness is required. Over each
lower subset the replacement remains aspherical, and over each principal
lower subset it is acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open Set McCord

section Order

variable (P : Type) [PartialOrder P] [Finite P]

/-- Choose a simultaneous replacement over the lower sets of P. -/
def diagram : Diagram P :=
  (Diagram.exists_valid seed_nonempty.some univ isLowerSet_univ).choose

theorem valid : (diagram P).Valid univ :=
  (Diagram.exists_valid seed_nonempty.some univ isLowerSet_univ).choose_spec.1

/-- The replacement order. -/
abbrev Model := (diagram P).X

noncomputable instance : Fintype (Model P) := Fintype.ofFinite _

/-- The monotone projection of the replacement onto the given order. -/
def projection : Model P →o P := (diagram P).q

theorem surjective : Function.Surjective (projection P) := fun p ↦
  (Diagram.exists_valid seed_nonempty.some univ isLowerSet_univ).choose_spec.2 p (mem_univ p)

theorem aspherical_model : AsphericalSpace (Model P) := (valid P).aspherical

theorem aspherical_lower {A : Set P} (h : IsLowerSet A) :
    AsphericalSpace (projection P ⁻¹' A) :=
  ((valid P).envelope h).domain

theorem acyclic_lower (p : P) : AcyclicSpace (projection P ⁻¹' Iic p) :=
  (valid P).principal p (mem_univ p)

/-- The compact aspherical CW complex replacing the order complex of P. -/
abbrev Space := Realization (Model P)

theorem cw : CWComplexSpace (Space P) := Realization.cwComplexSpace

theorem compact : CompactSpace (Space P) := compactSpace_realization

theorem aspherical : AsphericalSpace (Space P) :=
  Realization.asphericalSpace_iff.mpr
    ((Homeomorph.asphericalSpace_iff Topology.IsUpperSet.WithUpperSetHomeomorph).mpr
      (aspherical_model P))

end Order

variable (P : Type) [PartialOrder P] [Fintype P]

/-- The comparison map of the finite aspherical replacement. -/
def comparison : C(Space P, Realization P) := Realization.map (projection P)

/-- The comparison induces homology isomorphisms with all constant coefficients. -/
theorem comparison_iso (R : Type) [CommRing R] : HomologyIso R (comparison P) :=
  Realization.homologyIso_of_lower (projection P) R (acyclic_lower P)

/-- Finite aspherical replacement by a monotone map of finite posets. -/
theorem exists_aspherical_replacement :
    ∃ (T : Type) (_ : PartialOrder T) (_ : Fintype T) (q : T →o P),
      Function.Surjective q ∧ AsphericalSpace (Realization T) ∧
      ∀ (R : Type) [CommRing R], HomologyIso R (Realization.map q) :=
  ⟨Model P, inferInstance, inferInstance, projection P, surjective P, aspherical P,
    comparison_iso P⟩

end TopologyByExample.KanThurston
