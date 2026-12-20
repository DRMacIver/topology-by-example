/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Bases on a bridge

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open Cardinal TopologicalSpace

private theorem weight_subspace {f : X → Y} (hf : IsEmbedding f)
    [h : WeightAtMostContinuum Y] : WeightAtMostContinuum X := by
  obtain ⟨B, hB, hc⟩ := h.out
  refine ⟨⟨preimage f '' B, hf.isInducing.isTopologicalBasis hB, ?_⟩⟩
  have h := mk_image_le_lift (f := preimage f) (s := B)
  exact Cardinal.lift_le.mp (h.trans (by
    simpa only [lift_continuum] using Cardinal.lift_le.mpr hc))

private theorem weight_product [h : WeightAtMostContinuum X] [k : WeightAtMostContinuum Y] :
    WeightAtMostContinuum (X × Y) := by
  obtain ⟨B, hB, hc⟩ := h.out
  obtain ⟨D, hD, hd⟩ := k.out
  refine ⟨⟨image2 (· ×ˢ ·) B D, hB.prod hD, ?_⟩⟩
  let f (p : B × D) : Set (X × Y) := p.1.val ×ˢ p.2.val
  have he : image2 (· ×ˢ ·) B D = range f := by
    ext
    constructor
    · rintro ⟨s, hs, t, ht, rfl⟩
      exact ⟨(⟨s, hs⟩, ⟨t, ht⟩), rfl⟩
    · rintro ⟨⟨s, t⟩, rfl⟩
      exact ⟨_, s.property, _, t.property, rfl⟩
  rw [he]
  refine mk_range_le.trans ?_
  rw [mk_prod, ← mul_eq_self aleph0_lt_continuum.le]
  exact mul_le_mul' (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hc)
    (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hd)

/-- Weight at most the continuum is preserved and reflected by closed-point wedges. -/
theorem wedge_weight_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    WeightAtMostContinuum (WedgeAt X Y a b) ↔ WeightAtMostContinuum X ∧
      WeightAtMostContinuum Y := by
  constructor
  · exact fun _ ↦ ⟨weight_subspace (isClosedEmbedding_inl (x₀ := a) hb).isEmbedding,
      weight_subspace (isClosedEmbedding_inr (y₀ := b) ha).isEmbedding⟩
  rintro ⟨h, k⟩
  have := weight_product (X := X) (Y := Y)
  exact weight_subspace (axes ha hb).isEmbedding

/-- Weight at most the continuum is preserved and reflected by bridges. -/
theorem weight_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    WeightAtMostContinuum (Space a b) ↔ WeightAtMostContinuum X ∧ WeightAtMostContinuum Y := by
  have hi : WeightAtMostContinuum I :=
    ⟨⟨countableBasis I, isBasis_countableBasis I,
      (le_aleph0_iff_set_countable.mpr (countable_countableBasis I)).trans aleph0_lt_continuum.le⟩⟩
  exact distribute hi (wedge_weight_iff ha isClosed_singleton)
    (wedge_weight_iff hb isClosed_singleton) (wedge_weight_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
