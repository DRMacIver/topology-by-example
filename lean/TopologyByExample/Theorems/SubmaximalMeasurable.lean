/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalComponents
public import TopologyByExample.Theorems.CompactBoundedBaire
public import TopologyByExample.Theorems.DiscreteCoversCategory
import Mathlib.Tactic.TypeStar

/-!
# Isolated points below every measurable cardinal

A crowded open subspace of a weakly compact-bounded submaximal space
inherits weak compact-boundedness and has finite cellularity. Below every
measurable cardinal it would be both σ-discrete and Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem bounded_open (h : SubmaximalSpace X) (hw : WeaklyCompactBoundedSpace X)
    {U : Set X} (ho : IsOpen U) (hi : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) :
    WeaklyCompactBoundedSpace U := by
  intro V hv hn
  obtain ⟨K, hk, hh⟩ := hw (fun n ↦ Subtype.val '' V n)
    (fun n ↦ ho.isOpenMap_subtypeVal _ (hv n)) (fun n ↦ (hn n).image _)
  have hf : (K ∩ U).Finite :=
    h.finite_nonisolated hk inter_subset_left (fun _ hx ↦ hi _ hx.2)
  let F := (Subtype.val : U → X) ⁻¹' (K ∩ U)
  have hF : F.Finite := hf.preimage Subtype.val_injective.injOn
  refine ⟨F, hF.isCompact, hh.mono ?_⟩
  rintro n ⟨_, ⟨x, hx, rfl⟩, hK⟩
  exact ⟨x, hx, hK, x.property⟩

/-- Weakly compact-bounded submaximal spaces below every measurable
cardinal have dense isolated points. -/
theorem denseIsolated_of_weaklyCompactBounded [hb : BelowMeasurable X]
    (h : SubmaximalSpace X) (hw : WeaklyCompactBoundedSpace X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr fun U ho hn ↦ ?_
  by_contra! hi
  have : Nonempty U := hn.to_subtype
  have hu : SubmaximalSpace U := h.of_isEmbedding .subtypeVal
  have hnu : ¬ HasIsolatedPoint U := by
    rintro ⟨x, hx⟩
    exact hi x.val x.property (by simpa using ho.isOpenMap_subtypeVal _ hx)
  have : AnticompactSpace U := hu.anticompact hnu
  have huw := h.bounded_open hw ho hi
  have : BaireSpace U := huw.baire
  have : CountablyManyRegularOpenSets U := huw.regularOpens
  have : BelowMeasurable U := BelowMeasurable.of_injective Subtype.val_injective hb
  have : SigmaDiscreteSpace U := hu.sigmaDiscrete_of_regularOpens_below
  have : TDSpace U := hu.tHalf.td
  exact hnu SigmaDiscreteSpace.dense_isolated.hasIsolatedPoint

end TopologyByExample.SubmaximalSpace
