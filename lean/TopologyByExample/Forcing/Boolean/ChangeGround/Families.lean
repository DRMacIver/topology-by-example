/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Local
public import TopologyByExample.Forcing.Boolean.ChangeGround.Joins
public import TopologyByExample.Forcing.Boolean.Equality

/-!
# Detecting incompleteness using new families of old elements

Every new regular open is a union of old basic opens. Consequently
the comparison is invertible exactly when every family of old values
coded in the new model has an old supremum. Both the order-theoretic
test and the equivalent closure of codes under regularized unions
are stated here.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P : ForcingPoset M} {p s : ZFSet.{u}}

/-- The old basic opens inside a new regular open still have union that open. -/
theorem sUnion_imageCode_openCode (a : P.Values) :
    sUnion (P.booleanEmbedding.imageCode (P.openCode a)) = P.openCode a := by
  ext x
  constructor
  · intro hx
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨_, p, hp, he⟩ := P.booleanEmbedding.mem_imageCode.mp hs
    have hp' := openCode_subset _ hp
    have hb := apply_eq_of_mem (isFunction_of_isFunc P.booleanEmbedding.isFunc) he
    rw [booleanEmbedding_apply hp', basicOpen_eq hp'] at hb
    rw [← hb] at hxs
    exact openCode_subset_iff.mpr (RO.principal_le_iff.mpr ((mem_openCode hp').mp hp)) hxs
  · intro hx
    have hp := openCode_subset _ hx
    refine mem_sUnion.mpr ⟨_, P.booleanEmbedding.mem_imageCode.mpr
      ⟨P.booleanEmbedding.apply_mem_P hp, _, hx, P.booleanEmbedding.graph_pair hp⟩, ?_⟩
    rw [booleanEmbedding_apply hp]
    exact mem_basicOpen hp

/-- Closure under newly coded families of old regular opens is the
exact completeness condition for the old algebra in the larger model. -/
theorem recompletion_isIso_iff_joins (P : ForcingPoset M) (h : M ⊆ N) :
    (P.recompletion h).IsIso ↔
      ∀ F ∈ N, F ⊆ P.regularCodes → P.hull (sUnion F) ∈ M := by
  rw [recompletion_isIso_iff_groundHom]
  constructor
  · intro hi F hf _
    let a : (P.over h).completion :=
      ⟨_, (P.over h).generatedValue_mem (TransitiveModel.sUnion_mem hf)⟩
    have hm := (groundHom_range h a).mp (hi a)
    exact (P.openCode_generatedValue (sUnion F)) ▸
      (show P.openCode (P.generatedValue (sUnion F)) ∈ M from hm)
  · intro hj a
    apply (groundHom_range h a).mpr
    have hf : P.booleanEmbedding.imageCode (P.openCode a.val) ∈ N :=
      (P.booleanEmbedding.over h).imageCode_mem a.property
    have hs : P.booleanEmbedding.imageCode (P.openCode a.val) ⊆ P.regularCodes :=
      fun _ hx => positive_regular (P.booleanEmbedding.mem_imageCode.mp hx).1
    have hm := hj _ hf hs
    rw [sUnion_imageCode_openCode (P := P) a.val, hull_openCode (P := P) a.val] at hm
    exact hm

theorem recompletion_isIso_iff_isLUB (P : ForcingPoset M) (h : M ⊆ N) :
    (P.recompletion h).IsIso ↔
      ∀ (S : Set P.completion) (F : ZFSet.{u}), F ∈ N →
        (∀ s, s ∈ F ↔ ∃ a ∈ S, P.openCode a.val = s) → ∃ b, IsLUB S b := by
  rw [recompletion_isIso_iff_joins]
  constructor
  · intro hj S F hf hc
    let U : Set P.Values := Subtype.val '' S
    have hu (s) : s ∈ F ↔ ∃ a ∈ U, P.openCode a = s := by
      rw [hc, Set.exists_mem_image]
    have hm : sSup U ∈ P.completion := by
      rw [mem_completion, sSup_eq_generatedValue hu, openCode_generatedValue]
      apply hj _ hf
      intro s hs
      obtain ⟨a, _, rfl⟩ := (hc _).mp hs
      exact P.mem_regularCodes.mpr ⟨_, a.property, rfl⟩
    exact ⟨⟨_, hm⟩, internal_isLUB_iff.mpr (isLUB_sSup U)⟩
  · intro hj F hf hs
    let S : Set P.completion := {a | P.openCode a.val ∈ F}
    have hc (s) : s ∈ F ↔ ∃ a ∈ S, P.openCode a.val = s := by
      constructor
      · intro he
        obtain ⟨a, ha, rfl⟩ := P.mem_regularCodes.mp (hs he)
        exact ⟨⟨a, ha⟩, he, rfl⟩
      · rintro ⟨a, ha, rfl⟩
        exact ha
    have hu (s) : s ∈ F ↔ ∃ a ∈ Subtype.val '' S, P.openCode a = s := by
      rw [hc, Set.exists_mem_image]
    obtain ⟨b, hb⟩ := hj S F hf hc
    have he := (internal_isLUB_iff.mp hb).unique (isLUB_sSup _)
    rw [sSup_eq_generatedValue hu] at he
    rw [← openCode_generatedValue, ← he]
    exact b.property

end TopologyByExample.Forcing.ForcingPoset
