/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Positive

/-!
# Naturality of the embedding into the Boolean completion

Completing both ends of a complete embedding gives a commuting square
with the canonical dense maps. This square also commutes on generic
filters, with pullback along the complete embeddings and pushforward
along the dense maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q)

@[simp]
theorem onPositive_id (P : ForcingPoset M) : (id P).onPositive = id P.booleanPoset := by
  apply ext
  intro s hs
  rw [id_apply hs, onPositive_apply _ hs, mapCode_id (positive_regular hs)]

@[simp]
theorem onPositive_comp (j : CompleteEmbedding Q R) :
    (j.comp i).onPositive = j.onPositive.comp i.onPositive := by
  apply ext
  intro s hs
  rw [comp_apply _ _ hs, onPositive_apply _ hs, onPositive_apply _ hs,
    onPositive_apply _ (i.mapCode_positive hs), mapCode_comp _ _ (positive_regular hs)]

theorem Dense.onPositive {i : CompleteEmbedding P Q} (hi : i.Dense) : i.onPositive.Dense := by
  intro t ht
  obtain ⟨q, hq, hqt⟩ := basicOpen_dense ht
  obtain ⟨p, hp, hpq⟩ := hi q hq
  refine ⟨_, basicOpen_mem hp, ?_⟩
  rw [onPositive_apply _ (basicOpen_mem hp), mapCode_basicOpen _ hp]
  exact (basicOpen_mono hpq).trans hqt

/-- The canonical dense embedding commutes with all complete embeddings. -/
theorem naturality :
    i.onPositive.comp P.booleanEmbedding = Q.booleanEmbedding.comp i := by
  apply ext
  intro p hp
  rw [comp_apply _ _ hp, comp_apply _ _ hp, booleanEmbedding_apply hp,
    onPositive_apply _ (basicOpen_mem hp), mapCode_basicOpen _ hp,
    booleanEmbedding_apply (i.apply_mem_P hp)]

/-- The corresponding commuting square of complete Boolean homomorphisms. -/
theorem naturality_values :
    i.onPositive.values.comp P.booleanEmbedding.values =
      Q.booleanEmbedding.values.comp i.values := by
  rw [← values_comp, naturality, values_comp]

theorem preimage_naturality (H : Set ZFSet.{u}) :
    P.booleanEmbedding.preimage (i.onPositive.preimage H) =
      i.preimage (Q.booleanEmbedding.preimage H) := by
  rw [← preimage_comp, naturality, preimage_comp]

theorem preimage_boolean_push {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    i.onPositive.preimage (Q.booleanEmbedding.push G) =
      P.booleanEmbedding.push (i.preimage G) := by
  have h := i.preimage_naturality (Q.booleanEmbedding.push G)
  rw [Q.booleanEmbedding_dense.preimage_push hG] at h
  rw [← h]
  exact (P.booleanEmbedding_dense.push_preimage
    (i.onPositive.preimage_isGeneric (Q.booleanEmbedding_dense.push_isGeneric hG))).symm

/-- A positive regular open is in the lifted generic precisely when some
condition in the old generic belongs to it. -/
theorem mem_boolean_push {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {s : ZFSet.{u}} (hs : s ∈ P.positive) :
    s ∈ P.booleanEmbedding.push G ↔ ∃ p ∈ G, p ∈ s := by
  constructor
  · rintro ⟨p, hp, h⟩
    rw [booleanEmbedding_apply (hG.subset hp), basicOpen_le_iff (hG.subset hp) hs] at h
    exact ⟨p, hp, h⟩
  · rintro ⟨p, hp, h⟩
    refine ⟨p, hp, ?_⟩
    rw [booleanEmbedding_apply (hG.subset hp), basicOpen_le_iff (hG.subset hp) hs]
    exact h

/-- A Boolean value pushed along a complete embedding evaluates exactly
as the original value does in the pulled-back generic. -/
theorem evaluates_values {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (a : P.completion) :
    (∃ q ∈ G, q ∈ Q.openCode (i.internalHom a).val) ↔
      ∃ p ∈ i.preimage G, p ∈ P.openCode a.val := by
  by_cases h : a.val = ⊥
  · simp [h]
  have hs := P.mem_positive.mpr ⟨a.val, a.property, h, rfl⟩
  have ht := Q.mem_positive.mpr ⟨_, i.values_mem a.property, i.values_ne_bot h, rfl⟩
  rw [internalHom_val, ← mem_boolean_push hG ht, ← mem_boolean_push (i.preimage_isGeneric hG) hs,
    ← i.preimage_boolean_push hG]
  change _ ↔ _ ∈ P.positive ∧ apply i.onPositive.fn (P.openCode a.val) ∈ _
  rw [onPositive_apply _ hs, mapCode_openCode, and_iff_right hs]

end TopologyByExample.Forcing.CompleteEmbedding
