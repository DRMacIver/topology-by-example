/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dispersion sets in Baire groups

A compact connected set in a nowhere locally compact Hausdorff Baire group can be
moved off any countable set by inversion followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

/-- A nowhere locally compact Hausdorff Baire group with a countable dispersion set
is punctiform. -/
theorem group_baire_nowhereLocallyCompact_cds_punctiform {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [T2Space X] [BaireSpace X]
    [NowhereLocallyCompactSpace X] [HasCountableDispersionSet X] : PunctiformSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let _ : Group X := g
  have _ : IsTopologicalGroup X := hg
  obtain ⟨D, hD, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have := hD.to_subtype
  refine ⟨fun K hK hc ↦ ?_⟩
  let F (d : D) := (fun x ↦ d.val * x) '' K
  have hF (d : D) : IsCompact (F d) := hK.image (continuous_const.mul continuous_id)
  have hd : Dense (⋂ d : D, (F d)ᶜ) :=
    dense_iInter_of_isOpen (fun d ↦ (hF d).isClosed.isOpen_compl) fun d ↦ by
      rw [← interior_eq_empty_iff_dense_compl]
      exact NowhereLocallyCompactSpace.out _ (hF d)
  obtain ⟨a, ha⟩ := hd.nonempty
  let f (x : X) := a * x⁻¹
  have hf : Continuous f := continuous_const.mul continuous_inv
  have hsub : f '' K ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact mem_iInter.mp ha ⟨f x, h⟩ ⟨x, hx, inv_mul_cancel_right a x⟩
  have hs := ht _ hsub (hc.image f hf.continuousOn)
  intro x hx y hy
  exact inv_injective (mul_left_cancel (hs (mem_image_of_mem f hx) (mem_image_of_mem f hy)))

end TopologyByExample.PolishSpaces
