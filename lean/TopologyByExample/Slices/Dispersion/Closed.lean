/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Block
public import TopologyByExample.Operators.CoreExtensionTransfers
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Closed extensions for the countable-dispersion construction

The added point belongs to every nonempty open set. Refinements of the cover
by complements of two distinct closed points must therefore cover the new point
at least twice. Strong paracompactness has a different test, namely compactness
of the base. A two-point discrete base and a countably infinite discrete base
give the two cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotClosed

open Pilot SpecializationContractions

variable {X : Type*} [TopologicalSpace X]

/-- Two distinct closed points and a point in all nonempty opens obstruct
subparacompactness. -/
theorem not_subparacompact_of_generic {x y p : X} (hne : x ≠ y)
    (hx : IsClosed {x}) (hy : IsClosed {y}) (hp : ∀ z, p ⤳ z) :
    ¬ SubparacompactSpace X := by
  let U : Set (Set X) := {{x}ᶜ, {y}ᶜ}
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | rfl)
    · exact hx.isOpen_compl
    · exact hy.isOpen_compl
  have hc : ⋃₀ U = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_sUnion.mpr ?_
    rcases eq_or_ne z x with rfl | hz
    · exact ⟨_, Or.inr rfl, hne⟩
    · exact ⟨_, Or.inl rfl, hz⟩
  intro h
  obtain ⟨V, hv, hu⟩ := h.refineCover U ho hc
  obtain ⟨n, hn⟩ := hu p
  obtain ⟨v, hm, hvx⟩ := Refinements.member (hv n).cover x
  obtain ⟨w, hk, hwy⟩ := Refinements.member (hv n).cover y
  have e : v = w :=
    hn ⟨hm, (hp x).mem_open ((hv n).isOpen _ hm) hvx⟩
      ⟨hk, (hp y).mem_open ((hv n).isOpen _ hk) hwy⟩
  subst w
  obtain ⟨_, rfl | rfl, hs⟩ := (hv n).refines v hm
  · exact hs hvx rfl
  · exact hs hwy rfl

/-- Old closed points are still closed. -/
theorem closed_some {x : X} (hx : IsClosed {x}) :
    IsClosed ({(x : ClosedExtension X)} : Set (ClosedExtension X)) := by
  rw [← image_singleton]
  exact ClosedExtension.isClosedEmbedding_some.isClosedMap _ hx

/-- A nontrivial T₁ base gives a closed extension failing subparacompactness. -/
theorem not_subparacompact [Nontrivial X] [T1Space X] :
    ¬ SubparacompactSpace (ClosedExtension X) := by
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  exact not_subparacompact_of_generic (ClosedExtension.some_injective.ne hn)
    (closed_some isClosed_singleton) (closed_some isClosed_singleton)
    ClosedExtension.point_specializes

/-- The closed extension has a star-finite refinement for every open cover
exactly when the base is compact. -/
theorem stronglyParacompact_iff :
    StronglyParacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · exact fun _ ↦ ClosedExtension.paracompactSpace_iff.mp paracompact_of_strong
  · exact fun _ ↦ strong_of_paracompact

/-- Singletons form a countable cover by zero-dimensional subspaces. -/
theorem countableDimensional_of_countable [Countable X] [Nonempty X] :
    CountableDimensionalSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  refine ⟨fun n ↦ {e n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
  obtain ⟨n, rfl⟩ := he x
  exact mem_iUnion.mpr ⟨n, rfl⟩

/-- The complete input data for a countable, second-countable T₁ base with at
least two points. -/
theorem block {Y : Type} [TopologicalSpace Y] [Nontrivial Y] [Countable Y]
    [SecondCountableTopology Y] [T1Space Y] {s : Prop} (hs : CompactSpace Y ↔ s) :
    Block (ClosedExtension Y) True True True s False := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨iff_true_intro alphaOne_of_firstCountable, iff_true_intro hyperconnected_isolated_baire,
    countableDimensional_of_countable, iff_true_intro CountablePiWeight.of_second,
    HasCountableDispersionSet.of_countable, stronglyParacompact_iff.trans hs,
    iff_false_intro not_subparacompact, ⟨_, isBasis_countableBasis _,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans
        aleph0_le_continuum⟩, hyperconnected_isolated_contractible,
    ClosedExtension.fixed_of_fpp_or_t1 (Or.inr inferInstance), y,
    closed_some isClosed_singleton⟩

/-- The closed extension of the discrete naturals fails both covering properties. -/
theorem naturals : Block (ClosedExtension ℕ) True True True False False :=
  block (iff_false_intro fun _ ↦ Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ)))

/-- The three-point fork has the strong property and fails subparacompactness. -/
theorem fork : Block (ClosedExtension Bool) True True True True False :=
  block (iff_true_intro inferInstance)

end TopologyByExample.PilotClosed

namespace TopologyByExample.Pilot

/-- A building block for failure of both covering properties. -/
theorem available_closedNat : Available True True True False False :=
  ⟨_, _, PilotClosed.naturals⟩

/-- A building block for failure of subparacompactness alone. -/
theorem available_fork : Available True True True True False :=
  ⟨_, _, PilotClosed.fork⟩

end TopologyByExample.Pilot
