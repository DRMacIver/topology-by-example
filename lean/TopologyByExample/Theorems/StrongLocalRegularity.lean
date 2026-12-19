/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SeparationVariants
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Algebra.Indicator

/-!
# Improving separation by homeomorphisms with small support

Separate a point from its image under a homeomorphism fixing the complement
of a prescribed open set. When the two points can be separated by a real
function, subtracting the translate gives a function vanishing off the open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.StrongLocalRegularity

variable {X : Type*} [TopologicalSpace X] [StronglyLocallyHomogeneousSpace X]

/-- R₁ suffices for a basis of regular open sets. -/
theorem semiregular [R1Space X] : SemiregularSpace X := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs)
    fun x V hx hv ↦ ?_
  obtain ⟨U, hu, hxu, huv, hm⟩ := StronglyLocallyHomogeneousSpace.out x V hv hx
  by_cases h : ∃ y ∈ U, ¬Inseparable x y
  · obtain ⟨y, hy, hne⟩ := h
    obtain ⟨e, he, hf⟩ := hm x hxu y hy
    obtain ⟨A, B, ha, hb, hxa, hyb, hd⟩ := r1_separation hne
    let W := A ∩ e ⁻¹' B
    have hw : IsOpen W := ha.inter (hb.preimage e.continuous)
    have hxw : x ∈ W := ⟨hxa, show e x ∈ B from he.symm ▸ hyb⟩
    refine ⟨interior (closure W), isRegularOpen_interior_closure _,
      interior_maximal subset_closure hw hxw, fun z hz ↦ huv ?_⟩
    by_contra hn
    have hza : z ∈ interior (closure A) := interior_mono (closure_mono inter_subset_left) hz
    have hzb : e z ∈ closure B :=
      (closure_minimal (show W ⊆ e ⁻¹' closure B from
        inter_subset_right.trans (preimage_mono subset_closure))
        (isClosed_closure.preimage e.continuous)) (interior_subset hz)
    rw [hf z hn] at hzb
    exact Set.disjoint_left.mp
      (((hd.closure_left hb).mono_left interior_subset).closure_right isOpen_interior) hza hzb
  · push Not at h
    have hcl : closure U ⊆ closure ({x} : Set X) :=
      closure_minimal (fun y hy ↦ (h y hy).specializes.mem_closure) isClosed_closure
    refine ⟨interior (closure U), isRegularOpen_interior_closure _,
      interior_maximal subset_closure hu hxu, fun y hy ↦ ?_⟩
    have hs : x ⤳ y := specializes_iff_mem_closure.mpr (hcl (interior_subset hy))
    exact (specializes_iff_inseparable.mp hs).mem_open_iff hv |>.mp hx

/-- Strong local homogeneity upgrades Urysohn separation to regularity. -/
theorem regular [T25Space X] : RegularSpace X := by
  apply ((regularSpace_tfae X).out 1 4).mpr
  intro x S hS
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hS
  obtain ⟨U, hu, hxu, huv, hm⟩ := StronglyLocallyHomogeneousSpace.out x V ho hx
  by_cases h : ∃ y ∈ U, x ≠ y
  · obtain ⟨y, hy, hne⟩ := h
    obtain ⟨e, he, hf⟩ := hm x hxu y hy
    obtain ⟨A, ha, B, hb, hd⟩ := exists_nhds_disjoint_closure hne
    have hb' : B ∈ 𝓝 (e x) := he.symm ▸ hb
    refine ⟨closure A ∩ e ⁻¹' closure B,
      inter_mem (mem_of_superset ha subset_closure)
        (e.continuous.continuousAt (mem_of_superset hb' subset_closure)),
      isClosed_closure.inter (isClosed_closure.preimage e.continuous), fun z hz ↦ ?_⟩
    refine hv (huv ?_)
    by_contra hn
    exact Set.disjoint_left.mp hd hz.1 ((hf z hn) ▸ (show e z ∈ closure B from hz.2))
  · have he : U = {x} := Subset.antisymm (fun y hy ↦
      (not_ne_iff.mp fun hn ↦ h ⟨y, hy, hn⟩).symm) (singleton_subset_iff.mpr hxu)
    exact ⟨U, hu.mem_nhds hxu, he.symm ▸ isClosed_singleton, huv.trans hv⟩

omit [StronglyLocallyHomogeneousSpace X] in
/-- A real function separating a point from its translate under a supported
homeomorphism gives a unit interval function separating the point from the exterior. -/
private theorem separate {x : X} {V : Set X} (e : X ≃ₜ X)
    (hf : ∀ z, z ∉ V → e z = z) (f : C(X, ℝ)) (hne : f x ≠ f (e x)) :
    ∃ g : X → I, Continuous g ∧ g x = 0 ∧ EqOn g 1 Vᶜ := by
  let F (z : X) := f z - f (e z)
  have hc : Continuous F := f.continuous.sub (f.continuous.comp e.continuous)
  have hh : F x ∉ ({0} : Set ℝ) := sub_ne_zero.mpr hne
  obtain ⟨g, hg, hx, hg'⟩ := CompletelyRegularSpace.completely_regular _ _
    isClosed_singleton hh
  refine ⟨g ∘ F, hg.comp hc, hx, fun z hz ↦ hg' ?_⟩
  exact sub_eq_zero.mpr (congrArg f (hf z hz).symm)

/-- Functional Hausdorff separation upgrades to complete regularity. -/
theorem completelyRegular [FunctionallyHausdorffSpace X] : CompletelyRegularSpace X := by
  classical
  apply completelyRegularSpace_iff_isOpen.mpr
  intro x V hv hx
  obtain ⟨U, hu, hxu, huv, hm⟩ := StronglyLocallyHomogeneousSpace.out x V hv hx
  by_cases h : ∃ y ∈ U, x ≠ y
  · obtain ⟨y, hy, hne⟩ := h
    obtain ⟨e, he, hf⟩ := hm x hxu y hy
    obtain ⟨f, hxy⟩ := functionallyHausdorffSpace_iff_real.mp
      (inferInstance : FunctionallyHausdorffSpace X) x y hne
    exact separate e (fun z hz ↦ hf z (mt (@huv z) hz)) f (he.symm ▸ hxy)
  · have he : U = {x} := Subset.antisymm (fun y hy ↦
      (not_ne_iff.mp fun hn ↦ h ⟨y, hy, hn⟩).symm) (singleton_subset_iff.mpr hxu)
    have hc : IsClopen U := ⟨he.symm ▸ isClosed_singleton, hu⟩
    refine ⟨Uᶜ.indicator fun _ ↦ (1 : I), hc.compl.continuous_indicator continuous_const,
      indicator_of_notMem (notMem_compl_iff.mpr hxu) _, fun z hz ↦ ?_⟩
    exact indicator_of_mem (show z ∈ Uᶜ from mt (@huv z) hz) _

/-- In a connected space even one nonconstant continuous real function suffices. -/
theorem completelyRegular_of_connected [PreconnectedSpace X] (hn : ¬StronglyConnectedSpace X) :
    CompletelyRegularSpace X := by
  have := HomeoGroups.slh_openOrbits (X := X)
  have := HomeoGroups.openOrbits_connected_homogeneous (X := X)
  apply completelyRegularSpace_iff_isOpen.mpr
  intro x V hv hx
  obtain ⟨U, hu, hxu, huv, hm⟩ := StronglyLocallyHomogeneousSpace.out x V hv hx
  by_cases h : ∃ y ∈ U, ∃ f : C(X, ℝ), f x ≠ f y
  · obtain ⟨y, hy, f, hne⟩ := h
    obtain ⟨e, he, hf⟩ := hm x hxu y hy
    exact separate e (fun z hz ↦ hf z (mt (@huv z) hz)) f (he.symm ▸ hne)
  push Not at h
  apply (hn _).elim
  constructor
  intro f a b
  have ho : IsOpen (f ⁻¹' {f a}) := by
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    obtain ⟨e, he⟩ := HomogeneousSpace.out x z
    refine mem_of_superset (e.isOpenMap U hu |>.mem_nhds
      (show z ∈ e '' U from ⟨x, hxu, he⟩)) ?_
    rintro _ ⟨w, hw, rfl⟩
    exact (h w hw (f.comp e.toContinuousMap)).symm.trans ((congrArg f he).trans hz)
  have hc : IsClopen (f ⁻¹' {f a}) := ⟨isClosed_singleton.preimage f.continuous, ho⟩
  have hall := isPreconnected_univ.subset_isClopen hc ⟨a, mem_univ _, rfl⟩
  exact (show f b = f a from hall (mem_univ b)).symm

end TopologyByExample.StrongLocalRegularity
