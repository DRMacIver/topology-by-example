/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GridProperties

/-!
# Noetherian semiregular spaces have finitely many open sets

In a Noetherian space the closure of an open set `U` is the union of the irreducible components
that meet `U`: a nonempty open subset of an irreducible set is dense in it. A Noetherian space
has finitely many irreducible components, so the closures of open sets, and hence the regular
open sets, form a finite family. If moreover the regular open sets form a base, every open set
is a union of members of that finite family, so the topology itself is finite.

## Main results

* `TopologicalSpace.NoetherianSpace.finite_setOf_closure_of_isOpen`: in a Noetherian space only
  finitely many sets are closures of open sets.
* `TopologicalSpace.NoetherianSpace.finite_setOf_isRegularOpen`: a Noetherian space has only
  finitely many regular open sets.
* `TopologicalSpace.NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace`: a Noetherian
  semiregular space has only finitely many open sets.
* `TopologicalSpace.NoetherianSpace.finite_opens_of_semiregularSpace`: the same, phrased with
  `TopologicalSpace.Opens`.
* `TopologyByExample.FiniteOpens.alexandrovDiscrete` and `TopologyByExample.FiniteOpens.baireSpace`:
  a space with finitely many open sets is Alexandrov-discrete and Baire.
* `TopologicalSpace.NoetherianSpace.alexandrovDiscrete_of_semiregularSpace`,
  `TopologicalSpace.NoetherianSpace.secondCountableTopology_of_semiregularSpace`,
  `TopologicalSpace.NoetherianSpace.firstCountableTopology_of_semiregularSpace` and
  `TopologicalSpace.NoetherianSpace.baireSpace_of_semiregularSpace`: the resulting properties of
  a Noetherian semiregular space. They are theorems rather than instances, so that they do not
  enter every search for these classes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

namespace TopologyByExample.FiniteOpens

/-- If `Opens X` is finite, only finitely many subsets of `X` are open. -/
theorem finite_setOf_isOpen (h : Finite (Opens X)) : {U : Set X | IsOpen U}.Finite :=
  (finite_range fun U : Opens X ↦ (U : Set X)).subset fun U hU ↦ ⟨⟨U, hU⟩, rfl⟩

/-- A space with finitely many open sets is Alexandrov-discrete. -/
theorem alexandrovDiscrete (h : Finite (Opens X)) : AlexandrovDiscrete X where
  isOpen_sInter _ hS := ((finite_setOf_isOpen h).subset hS).isOpen_sInter hS

/-- A space with finitely many open sets is a Baire space: a countable family of dense open sets
has only finitely many distinct members, and a finite intersection of dense open sets is
dense. -/
theorem baireSpace (h : Finite (Opens X)) : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hfin : (range f).Finite := (finite_setOf_isOpen h).subset (range_subset_iff.2 hfo)
  rw [← sInter_range]
  have key : ∀ S : Set (Set X), S.Finite → S ⊆ range f → Dense (⋂₀ S) := by
    intro S hS
    refine hS.induction_on_subset _ (fun _ ↦ by simp) ?_
    intro a s has _ _ ih hsub
    rw [sInter_insert]
    obtain ⟨n, rfl⟩ := hsub (mem_insert _ _)
    exact (hfd n).inter_of_isOpen_left (ih ((subset_insert _ _).trans hsub)) (hfo n)
  exact key _ hfin subset_rfl

end TopologyByExample.FiniteOpens

namespace TopologicalSpace.NoetherianSpace

open TopologyByExample

variable [NoetherianSpace X]

/-- In a Noetherian space the closure of an open set `U` is the union of the irreducible
components that meet `U`. -/
theorem closure_eq_biUnion_irreducibleComponents_of_isOpen {U : Set X} (hU : IsOpen U) :
    closure U = ⋃ Z ∈ {Z ∈ irreducibleComponents X | (Z ∩ U).Nonempty}, Z := by
  refine subset_antisymm (closure_minimal ?_ ?_) (iUnion₂_subset fun Z hZ ↦ ?_)
  · intro x hx
    obtain ⟨Z, hZ, hxZ⟩ := mem_sUnion.1 (sUnion_irreducibleComponents (X := X) ▸ mem_univ x)
    exact mem_biUnion ⟨hZ, x, hxZ, hx⟩ hxZ
  · refine (NoetherianSpace.finite_irreducibleComponents.subset (sep_subset _ _)).isClosed_biUnion
      fun Z hZ ↦ isClosed_of_mem_irreducibleComponents Z hZ.1
  · exact (subset_closure_inter_of_isPreirreducible_of_isOpen hZ.1.1.2 hU hZ.2).trans
      (closure_mono inter_subset_right)

/-- In a Noetherian space only finitely many sets are closures of open sets. -/
theorem finite_setOf_closure_of_isOpen :
    {t : Set X | ∃ U, IsOpen U ∧ closure U = t}.Finite := by
  have : Finite (irreducibleComponents X) := NoetherianSpace.finite_irreducibleComponents.to_subtype
  refine (finite_range fun S : Set (irreducibleComponents X) ↦ ⋃ Z ∈ S, (Z : Set X)).subset ?_
  rintro _ ⟨U, hU, rfl⟩
  refine ⟨{Z | ((Z : Set X) ∩ U).Nonempty}, ?_⟩
  rw [closure_eq_biUnion_irreducibleComponents_of_isOpen hU]
  ext x
  simp only [mem_iUnion, mem_ofPred_eq, exists_prop, Subtype.exists]
  exact ⟨fun ⟨i, h1, h2, h3⟩ ↦ ⟨i, ⟨h1, h2⟩, h3⟩, fun ⟨i, ⟨h1, h2⟩, h3⟩ ↦ ⟨i, h1, h2, h3⟩⟩

/-- A Noetherian space has only finitely many regular open sets. -/
theorem finite_setOf_isRegularOpen : {s : Set X | IsRegularOpen s}.Finite := by
  refine (finite_setOf_closure_of_isOpen.image interior).subset ?_
  intro s hs
  exact ⟨closure s, ⟨s, hs.isOpen, rfl⟩, hs⟩

/-- A Noetherian semiregular space has only finitely many open sets: each is a union of regular
open sets, of which there are finitely many. -/
theorem finite_setOf_isOpen_of_semiregularSpace [SemiregularSpace X] :
    {U : Set X | IsOpen U}.Finite := by
  have hB := (semiregularSpace_iff_isRegularOpen (X := X)).1 inferInstance
  refine (finite_setOf_isRegularOpen.powerset.image sUnion).subset ?_
  intro U hU
  exact ⟨{s ∈ {s : Set X | IsRegularOpen s} | s ⊆ U}, fun _ h ↦ h.1,
    (hB.open_eq_sUnion' hU).symm⟩

/-- A Noetherian semiregular space has only finitely many open sets. -/
theorem finite_opens_of_semiregularSpace [SemiregularSpace X] : Finite (Opens X) :=
  have : Finite {U : Set X | IsOpen U} := finite_setOf_isOpen_of_semiregularSpace.to_subtype
  .of_injective (fun U : Opens X ↦ (⟨U, U.isOpen⟩ : {U : Set X | IsOpen U}))
    fun _ _ h ↦ SetLike.coe_injective (congrArg Subtype.val h)

variable [SemiregularSpace X]

/-- A Noetherian semiregular space is Alexandrov-discrete. -/
theorem alexandrovDiscrete_of_semiregularSpace : AlexandrovDiscrete X :=
  FiniteOpens.alexandrovDiscrete finite_opens_of_semiregularSpace

/-- A Noetherian semiregular space is second countable. -/
theorem secondCountableTopology_of_semiregularSpace : SecondCountableTopology X :=
  FiniteOpens.secondCountable finite_opens_of_semiregularSpace

/-- A Noetherian semiregular space is first countable. -/
theorem firstCountableTopology_of_semiregularSpace : FirstCountableTopology X :=
  have := secondCountableTopology_of_semiregularSpace (X := X)
  inferInstance

/-- A Noetherian semiregular space is a Baire space. -/
theorem baireSpace_of_semiregularSpace : BaireSpace X :=
  FiniteOpens.baireSpace finite_opens_of_semiregularSpace

end TopologicalSpace.NoetherianSpace
