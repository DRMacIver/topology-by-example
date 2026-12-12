/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable dense homogeneity and countable dispersion sets

A countable dispersion set can be moved off any closed set with empty interior
in a separable countable dense homogeneous space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X] [CountableDenseHomogeneousSpace X]
  [HasCountableDispersionSet X]

/-- Every closed set with empty interior in a separable countable dense homogeneous
space with a countable dispersion set is totally disconnected. -/
theorem totallyDisconnected_of_isClosed_interior_eq_empty {K : Set X} (hK : IsClosed K)
    (hKi : interior K = ∅) : IsTotallyDisconnected K := by
  obtain ⟨S, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := X)
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hKd : Dense Kᶜ := by rw [dense_iff_closure_eq, closure_compl, hKi, compl_empty]
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out (D ∪ S) (S ∩ Kᶜ)
    (hDc.union hc) (hd.mono subset_union_right) (hc.mono inter_subset_left)
    (hd.inter_of_isOpen_right hKd hK.isOpen_compl)
  have ht := e.isEmbedding.isTotallyDisconnected_image.mpr hDt
  intro t htk
  refine ht t fun x hx ↦ ⟨e.symm x, ?_, e.apply_symm_apply x⟩
  intro h
  have hx' : x ∈ S ∩ Kᶜ := by
    rw [← he]
    exact ⟨e.symm x, Or.inl h, e.apply_symm_apply x⟩
  exact hx'.2 (htk hx)

/-- In a nowhere locally compact separable Hausdorff CDH space, a countable dispersion
set forces punctiformity. -/
theorem punctiform_of_cdh_countableDispersionSet [T2Space X] [NowhereLocallyCompactSpace X] :
    PunctiformSpace X where
  out K hK hconn := totallyDisconnected_of_isClosed_interior_eq_empty hK.isClosed
    (NowhereLocallyCompactSpace.out K hK) K Subset.rfl hconn

end TopologyByExample.PolishSpaces
