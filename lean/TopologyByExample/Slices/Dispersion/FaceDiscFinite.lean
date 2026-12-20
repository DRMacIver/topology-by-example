/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
import TopologyByExample.Slices.Dispersion.Closed
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite parts with an algebraic obstruction to contractibility

In a connected finite space, subparacompactness makes the least neighbourhood
of a closed point equal to the whole space. This would force both torsion-free
fundamental groups and trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy

variable {X : Type} [TopologicalSpace X] [Finite X]

private theorem open_cone (x : X) : IsOpen {p | p ⤳ x} :=
  isOpen_iff_forall_specializes.mpr fun _ _ hp h ↦ hp.trans h

private theorem semi_finite : SemiContractible X := by
  apply semi_of_weak
  intro x
  refine ⟨_, (open_cone x).mem_nhds (specializes_refl x), ?_⟩
  have : HasFocalPoint {p | p ⤳ x} :=
    ⟨⟨⟨x, specializes_refl _⟩, fun p ↦ (subtype_specializes_iff _ _).mpr p.property⟩⟩
  exact HasFocalPoint.contractible

private theorem contractible_of_subpara [PreconnectedSpace X] (h : SubparacompactSpace X)
    {x : X} (hx : IsClosed {x}) : ContractibleSpace X := by
  let S := {p | p ⤳ x}
  have hc : IsClosed S := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_specializes.mpr fun p y hpy hy hpx ↦ ?_
    let U : Set (Set X) := {{x}ᶜ, (closure {y})ᶜ}
    have ho : ∀ u ∈ U, IsOpen u := by
      rintro _ (rfl | rfl)
      · exact hx.isOpen_compl
      · exact isClosed_closure.isOpen_compl
    have hcov : ⋃₀ U = univ := by
      refine eq_univ_of_forall fun z ↦ mem_sUnion.mpr ?_
      rcases eq_or_ne z x with rfl | hz
      · exact ⟨_, Or.inr rfl, fun hz ↦ hy (specializes_iff_mem_closure.mpr hz)⟩
      · exact ⟨_, Or.inl rfl, hz⟩
    obtain ⟨V, hv, hu⟩ := h.refineCover U ho hcov
    obtain ⟨n, hn⟩ := hu p
    obtain ⟨v, hm, hvx⟩ := Refinements.member (hv n).cover x
    obtain ⟨w, hk, hwy⟩ := Refinements.member (hv n).cover y
    have e : v = w :=
      hn ⟨hm, (show p ⤳ x from hpx).mem_open ((hv n).isOpen _ hm) hvx⟩
        ⟨hk, hpy.mem_open ((hv n).isOpen _ hk) hwy⟩
    subst w
    obtain ⟨_, rfl | rfl, hs⟩ := (hv n).refines v hm
    · exact hs hvx rfl
    · exact hs hwy (subset_closure rfl)
  have hu : S = univ := (show IsClopen S from ⟨hc, open_cone x⟩).eq_univ
    ⟨x, specializes_refl x⟩
  have : HasFocalPoint X := ⟨x, fun p ↦ show p ∈ S from hu.symm ▸ mem_univ p⟩
  exact HasFocalPoint.contractible

/-- A finite T₀ space with the fixed point property and at least one negative
algebraic sign supplies a part with no further failures except subparacompactness. -/
theorem finitePart [T0Space X] {t h : Prop}
    (ht : TorsionFreeFundamentalGroupSpace X ↔ t) (hh : TrivialFirstHomologySpace X ↔ h)
    (hbad : ¬ t ∨ ¬ h) (hF : FixedPointProperty X) :
    Part X True True True True True True True True False t h True True := by
  have : Nonempty X := PolishSpaces.nonempty_of_fixedPointProperty
  have : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  obtain ⟨x, -, hx⟩ := isClosed_univ.exists_closed_singleton (univ_nonempty (α := X))
  have ho : Finite (Opens X) := Finite.of_injective (fun s : Opens X ↦ (s : Set X))
    (fun _ _ h ↦ SetLike.ext' h)
  refine ⟨inferInstance, ⟨x, hx⟩, iff_true_intro alphaOne_of_firstCountable,
    iff_true_intro SizeTwoGapResolutions.baireSpace_of_finite,
    iff_true_intro PilotClosed.countableDimensional_of_countable,
    iff_true_intro CountablePiWeight.of_second, iff_true_intro (FiniteOpens.fgHomology ho),
    iff_true_intro HasCountableDispersionSet.of_countable, iff_true_intro semi_finite,
    iff_true_intro strong_of_paracompact, iff_false_intro ?_, ht, hh,
    iff_true_intro CompactHausdorff.secondCountable_weightAtMostContinuum, iff_true_intro hF⟩
  intro hs
  have : ContractibleSpace X := contractible_of_subpara hs hx
  have : SimplyConnectedSpace X := contractible_simplyConnected
  have : AcyclicSpace X := contractible_acyclic
  exact hbad.elim (fun nt ↦ nt (ht.mp simplyConnected_torsionFreeFundamentalGroup))
    (fun nh ↦ nh (hh.mp acyclic_trivialFirstHomology))

assert_standard_axioms finitePart

end TopologyByExample.Pilot
