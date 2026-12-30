/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Basic
public import TopologyByExample.Theorems.RigidTraces.Choquet
public import TopologyByExample.Theorems.RigidTraces.Perfection
public import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Theorems.CountableChainCondition

/-!
# The ordinary category ideal and the refined Borel sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

/-- In any nodec space, the sets with the Baire property are precisely
the Borel sets. -/
theorem borel_nodec {X : Type*} [TopologicalSpace X] (hn : NodecSpace X) (B : Set X) :
    BaireMeasurableSet B ↔ @MeasurableSet _ (borel X) B := by
  let := borel X
  have : BorelSpace X := ⟨rfl⟩
  refine ⟨fun h ↦ ?_, fun h ↦ MeasurableSet.baireMeasurableSet h⟩
  obtain ⟨U, ho, he⟩ := h.residualEq_isOpen
  rw [eventuallyEqSet_iff] at he
  have ha : IsMeagre (U \ B) := by
    filter_upwards [he] with _ h hh
    exact hh.2 (h.mpr hh.1)
  have hb : IsMeagre (B \ U) := by
    filter_upwards [he] with _ h hh
    exact hh.2 (h.mp hh.1)
  have heq : B = (U ∩ (U \ B)ᶜ) ∪ (B \ U) := by grind
  rw [heq]
  exact (ho.measurableSet.inter (meagre_compl_gdelta hn ha).measurableSet).union
    (meagre_compl_gdelta hn hb).measurableSet.of_compl

variable {S : Set Branch} {B : Set (Lift S)}

theorem refined_gdelta (hd : Dense S) : GDeltaSpace (Lift S) := by
  have := separable hd
  refine gdelta (nodec hd) ?_ countableChainCondition_of_separableSpace
  rintro U ho ⟨x, hx⟩
  obtain ⟨T, ht, hm, hs⟩ := (model direction S).isOpen_iff.mp ho x hx
  have hc := (model direction S).isClopen_trace ht
  exact ⟨_, hc.2, ⟨_, hm⟩, hc.1.closure_eq.subset.trans hs⟩

/-- The same sets are meagre in the two topologies, taking the
ambient rather than relative category ideal on ordinary coordinates. -/
theorem meagre_iff (hd : Dense S) :
    IsMeagre B ↔ IsMeagre (project '' B) := by
  rw [isMeagre_iff_countable_union_isNowhereDense,
    isMeagre_iff_countable_union_isNowhereDense]
  constructor
  · rintro ⟨T, ht, hc, hs⟩
    refine ⟨_, ?_, hc.image (image project), ?_⟩
    · rintro _ ⟨D, hD, rfl⟩
      exact (nowhere_iff hd).mp (ht D hD)
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨D, hD, hm⟩ := hs hx
    exact ⟨_, mem_image_of_mem _ hD, mem_image_of_mem _ hm⟩
  rintro ⟨T, ht, hc, hs⟩
  refine ⟨_, ?_, hc.image (preimage project), ?_⟩
  · rintro _ ⟨D, hD, rfl⟩
    exact (nowhere_iff hd).mpr ((ht D hD).mono (image_preimage_subset _ _))
  intro x hx
  obtain ⟨D, hD, hm⟩ := hs (mem_image_of_mem _ hx)
  exact ⟨_, mem_image_of_mem _ hD, hm⟩

/-- The refinement of the whole Baire space. -/
abbrev Full := Lift univ

theorem onto : Surjective (project : Full → Branch) := fun a ↦ ⟨⟨⟨a, trivial⟩⟩, rfl⟩

/-- At full range the projection identifies the two residual filters. -/
theorem residual_iff {T : Set Branch} :
    ((project : Full → Branch) ⁻¹' T) ∈ residual Full ↔ T ∈ residual Branch := by
  have h := meagre_iff dense_univ (B := ((project : Full → Branch) ⁻¹' T)ᶜ)
  rw [← preimage_compl, image_preimage_eq _ onto] at h
  simpa only [IsMeagre, preimage_compl, compl_compl] using h

/-- A set is Borel in the full refinement exactly when its ordinary
projection has the Baire property. -/
theorem borel_iff (A : Set Full) :
    @MeasurableSet _ (borel Full) A ↔ BaireMeasurableSet (project '' A) := by
  rw [← borel_nodec (nodec dense_univ)]
  constructor
  · intro ha
    obtain ⟨U, ho, he⟩ := ha.residualEq_isOpen
    let F := closure (project '' U)
    have hf : IsNowhereDense (frontier F) :=
      isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier isClosed_closure)
    have hb : BaireMeasurableSet F := isClosed_closure.isOpen_compl.baireMeasurableSet.of_compl
    apply hb.congr
    rw [eventuallyEqSet_iff]
    apply residual_iff.mp
    have ht := residual_iff.mpr (show (frontier F)ᶜ ∈ residual Branch from hf.isMeagre)
    have he' := (closure_residualEq ho.isLocallyClosed).trans he.symm
    rw [eventuallyEqSet_iff] at he'
    filter_upwards [ht, he'] with x hx hx'
    change project x ∈ F ↔ project x ∈ project '' A
    rw [project_injective.mem_set_image, ← hx']
    refine ⟨fun h ↦ (hasOpenShadows direction univ).mem_closure ?_, fun h ↦ ?_⟩
    · exact by_contra fun hn ↦ hx ⟨subset_closure h, hn⟩
    exact image_closure_subset_closure_image continuous_project (mem_image_of_mem _ h)
  intro ha
  obtain ⟨U, ho, he⟩ := ha.residualEq_isOpen
  apply (ho.preimage continuous_project).baireMeasurableSet.congr
  rw [eventuallyEqSet_iff] at he ⊢
  filter_upwards [residual_iff.mpr he] with x hx
  change project x ∈ project '' A ↔ project x ∈ U at hx
  rw [project_injective.mem_set_image] at hx
  exact hx.symm

end TopologyByExample.RigidTraces
