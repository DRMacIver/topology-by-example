/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Equivariant bijections from homogeneous Polish spaces

Suppose a continuous bijection onto a Hausdorff Baire space carries all self-homeomorphisms
to homeomorphisms. Translates of each nonempty open set cover the domain, so the Lindelöf
property rules out a meagre image. By Lusin–Souslin the images of the closures of basic open
sets are Borel. Approximate each of these images by an open set modulo a meagre set.
The approximation lies entirely in the image, since any excess would pull back to an open
set with meagre image. Using a countable basis gives a residual set of continuity points of
the inverse. Transitivity then gives continuity everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem not_isMeagre_image_of_homogeneous [SecondCountableTopology X]
    [HomogeneousSpace X] [BaireSpace Y] (e : X ≃ Y)
    (hc : ∀ h : X ≃ₜ X, Continuous fun y ↦ e (h (e.symm y)))
    (U : Set X) (ho : IsOpen U) (hne : U.Nonempty) : ¬ IsMeagre (e '' U) := by
  obtain ⟨a, ha⟩ := hne
  have hcov : (univ : Set X) ⊆ ⋃ h : X ≃ₜ X, h '' U := by
    intro x _
    obtain ⟨h, hh⟩ := HomogeneousSpace.out a x
    exact mem_iUnion.mpr ⟨h, a, ha, hh⟩
  obtain ⟨S, hS, hsub⟩ := isLindelof_univ.elim_countable_subcover
    (fun h : X ≃ₜ X ↦ h '' U) (fun h ↦ h.isOpenMap _ ho) hcov
  let k (h : X ≃ₜ X) : Y ≃ₜ Y :=
    { toEquiv := (e.symm.trans h.toEquiv).trans e
      continuous_toFun := hc h
      continuous_invFun := hc h.symm }
  intro hm
  have hm' : IsMeagre (⋃ h ∈ S, k h '' (e '' U)) :=
    isMeagre_biUnion hS fun h _ ↦ (k h).isInducing.isMeagre_image hm
  refine not_isMeagre_of_isOpen isOpen_univ ⟨e a, mem_univ _⟩ (hm'.mono ?_)
  intro y _
  obtain ⟨h, hh, x, hx, hxy⟩ := mem_iUnion₂.mp (hsub (mem_univ (e.symm y)))
  refine mem_iUnion₂.mpr ⟨h, hh, e x, mem_image_of_mem e hx, ?_⟩
  change e (h (e.symm (e x))) = y
  rw [e.symm_apply_apply, hxy, e.apply_symm_apply]

private theorem residual_continuousAt_symm [PolishSpace X] [T2Space Y]
    (e : X ≃ Y) (he : Continuous e)
    (hne : ∀ U, IsOpen U → U.Nonempty → ¬ IsMeagre (e '' U)) :
    ∀ᶠ y in residual Y, ContinuousAt e.symm y := by
  let : MeasurableSpace Y := borel Y
  have : BorelSpace Y := ⟨rfl⟩
  have h : ∀ U : countableBasis X, ∃ V : Set Y,
      IsOpen V ∧ e '' closure (U : Set X) =ᵇ V := by
    intro U
    have hm : MeasurableSet (e '' closure (U : Set X)) :=
      isClosed_closure.measurableSet_image_of_continuousOn_injOn he.continuousOn
        e.injective.injOn
    exact hm.residualEq_isOpen
  choose V hV hUV using h
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  have hev : ∀ᶠ y in residual Y, ∀ U : countableBasis X,
      y ∈ e '' closure (U : Set X) ↔ y ∈ V U :=
    eventually_countable_forall.mpr fun U ↦ (hUV U).mem_iff
  filter_upwards [hev] with y hy
  apply continuousAt_def.mpr
  intro S hS
  obtain ⟨B, hB, hyB, hBS⟩ := (isBasis_countableBasis X).exists_closure_subset hS
  let U : countableBasis X := ⟨B, hB⟩
  have hyV := (hy U).mp ⟨e.symm y, subset_closure hyB, e.apply_symm_apply y⟩
  refine mem_of_superset ((hV U).mem_nhds hyV) ?_
  intro z hz
  apply hBS
  by_contra hn
  have hopen : IsOpen (e ⁻¹' V U ∩ (closure B)ᶜ) :=
    ((hV U).preimage he).inter isClosed_closure.isOpen_compl
  have hz' : e.symm z ∈ e ⁻¹' V U := by
    change e (e.symm z) ∈ V U
    rwa [e.apply_symm_apply]
  apply hne _ hopen ⟨e.symm z, hz', hn⟩
  change ∀ᶠ w in residual Y, w ∉ e '' (e ⁻¹' V U ∩ (closure B)ᶜ)
  filter_upwards [(hUV U).mem_iff] with w hw
  rintro ⟨x, ⟨hx, hx'⟩, rfl⟩
  obtain ⟨b, hb, hbe⟩ := hw.mpr hx
  exact hx' ((e.injective hbe) ▸ hb)

/-- A continuous bijection from a homogeneous Polish space onto a Hausdorff Baire space
has continuous inverse if it conjugates every self-homeomorphism to a continuous map. -/
theorem continuous_symm_of_homogeneous [PolishSpace X] [HomogeneousSpace X]
    [T2Space Y] [BaireSpace Y] (e : X ≃ Y) (he : Continuous e)
    (hc : ∀ h : X ≃ₜ X, Continuous fun y ↦ e (h (e.symm y))) :
    Continuous e.symm := by
  rw [continuous_iff_continuousAt]
  intro y
  have : Nonempty Y := ⟨y⟩
  have hres := residual_continuousAt_symm e he (not_isMeagre_image_of_homogeneous e hc)
  obtain ⟨z, hz⟩ := (dense_of_mem_residual (s := {w | ContinuousAt e.symm w}) hres).nonempty
  change ContinuousAt e.symm z at hz
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (e.symm y) (e.symm z)
  have hz' : ContinuousAt e.symm (e (h (e.symm y))) := by
    rwa [hh, e.apply_symm_apply]
  have hh' : ContinuousAt (fun u ↦ h.symm (e.symm (e (h (e.symm u))))) y :=
    h.symm.continuous.continuousAt.comp
      (hz'.comp (f := fun u ↦ e (h (e.symm u))) (hc h).continuousAt)
  simpa only [e.symm_apply_apply, h.symm_apply_apply] using hh'

end TopologyByExample.PolishSpaces
