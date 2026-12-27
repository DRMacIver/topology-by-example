/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointFiniteness
public import TopologyByExample.Theorems.CompactPointSingle
public import TopologyByExample.Theorems.Metacompactness

/-!
# Gruenhage's tactic characterization of metacompactness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

theorem tactical_of_metacompact (h : MetacompactSpace X) : Tactical X := by
  obtain ⟨F, ho, hc, hf, hr⟩ :=
    h.pointFinite_refinement (patches X) (fun _ h ↦ h.1) patches_cover
  have hb (U : Set X) (hu : U ∈ F) : ∃ K : Set X, IsCompact K ∧ U ⊆ K := by
    obtain ⟨W, hw, hs⟩ := hr U hu
    obtain ⟨K, hk, he⟩ := hw.2
    exact ⟨K, hk, hs.trans he⟩
  have ht (x : X) : {U ∈ F | x ∈ U}.Finite := by
    refine ((hf x).image Subtype.val).subset ?_
    exact fun U hu ↦ ⟨⟨U, hu.1⟩, hu.2, rfl⟩
  choose R hk he using fun x ↦ compact_envelope F x (ht x) hb
  refine tactical_iff_sparse.mpr ⟨R, hk, ?_⟩
  intro p hp x
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
  exact ⟨U, ho U hu, hx, at_most_one_late 0 fun i _ hi j hj hy ↦
    hp i j hj (he (p i) U hu hi hy)⟩

theorem Tactical.metacompact [T2Space X] (h : Tactical X) : MetacompactSpace X := by
  obtain ⟨R, hc, hs⟩ := h.sparse
  constructor
  intro U ho he
  have covers (x : X) : ∃ u ∈ U, x ∈ u :=
    mem_sUnion.mp (he.symm ▸ mem_univ x)
  choose u hu hx using covers
  obtain ⟨F, hf, hE, ht⟩ := hs.point_finite hc (fun x ↦ ho _ (hu x)) hx
  refine ⟨F, fun V hv ↦ (hf V hv).1, hE, ?_, ?_⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    refine (ht x).subset ?_
    rintro _ ⟨V, hv, rfl⟩
    exact ⟨V.property, hv⟩
  intro V hv
  obtain ⟨x, hh⟩ := (hf V hv).2
  exact ⟨u x, hu x, hh⟩

theorem tactical_iff [T2Space X] : Tactical X ↔ MetacompactSpace X :=
  ⟨Tactical.metacompact, tactical_of_metacompact⟩

end TopologyByExample.CompactPoint
