/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Preimage
public import TopologyByExample.Forcing.Boolean.Inclusion
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.Layer018

/-!
# Elementary submodels and orders of partial functions

For an order of partial functions under extension, the carrier
determines the order and any literal inclusion between two carriers
determines its graph. To restrict an elementary generic one only
needs the two carriers in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A B : ZFSet.{u}}
  {G : Set ZFSet.{u}}

namespace ElemModel

variable (h : ElemModel V θ K)
include h

/-- Taking the union of a family stays inside the model. -/
theorem sUnion_mem (ha : A ∈ K) : ZFSet.sUnion A ∈ K := by
  have u : ∀ Y ∈ HThetaSpace V θ,
      ((∀ x ∈ Y, ∃ y ∈ A, x ∈ y) ∧ ∀ y ∈ A, ∀ x ∈ y, x ∈ Y) ↔ Y = ZFSet.sUnion A := by
    intro Y _
    constructor
    · rintro ⟨hl, hr⟩
      ext x
      rw [ZFSet.mem_sUnion]
      exact ⟨hl x, by rintro ⟨y, hy, h⟩; exact hr y hy x h⟩
    rintro rfl
    exact ⟨fun _ hx ↦ ZFSet.mem_sUnion.mp hx,
      fun _ hy _ hx ↦ ZFSet.mem_sUnion.mpr ⟨_, hy, hx⟩⟩
  elem_unique_mem using u
  exact h.toHThetaSize.sUnion (h.member ha)

/-- The Cartesian product of two parameters belongs to the model. -/
theorem prod_mem (ha : A ∈ K) (hb : B ∈ K) : ZFSet.prod A B ∈ K := by
  have u : ∀ Y ∈ HThetaSpace V θ,
      ((∀ z ∈ Y, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
       ∀ a ∈ A, ∀ b ∈ B, ZFSet.pair a b ∈ Y) ↔ Y = ZFSet.prod A B := by
    intro Y _
    constructor
    · rintro ⟨hl, hr⟩
      ext z
      rw [ZFSet.mem_prod]
      exact ⟨hl z, by rintro ⟨a, ha, b, hb, rfl⟩; exact hr a ha b hb⟩
    rintro rfl
    exact ⟨fun _ hz ↦ ZFSet.mem_prod.mp hz,
      fun _ ha _ hb ↦ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
  elem_unique_mem using u
  exact h.prod (h.member ha) (h.member hb)

/-- The identity graph on a parameter belongs to the model. -/
theorem idFunc_mem (ha : A ∈ K) : idFunc A ∈ K := by
  have hp := h.prod_mem ha ha
  unfold idFunc
  elem_sep_mem

/-- Restrict a family to those relations whose domains lie in a fixed parameter. -/
theorem sep_dom (ha : A ∈ K) (hb : B ∈ K) : ZFSet.sep (fun x ↦ dom x ⊆ B) A ∈ K :=
  h.sep (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)) [B] (by simp [hb]) ha fun _ _ ↦ Iff.rfl

/-- The extension relation is determined by its carrier. -/
theorem extension_mem {ha : A ∈ V} {ho : ∅ ∈ A} (hk : A ∈ K) :
    (ForcingPoset.ofExtension ha ho).le ∈ K := by
  have hp := h.prod_mem hk hk
  have he : (ForcingPoset.ofExtension ha ho).le = ZFSet.sep
      (fun z ↦ ∃ a ∈ A, ∃ b ∈ A, z = ZFSet.pair a b ∧ ∀ x ∈ b, x ∈ a)
      (ZFSet.prod A A) := by
    ext z
    rw [ZFSet.mem_sep]
    exact ⟨fun hz ↦ ⟨(ForcingPoset.ofExtension ha ho).le_subset hz, ZFSet.mem_pairSep.mp hz⟩,
      fun hz ↦ ZFSet.mem_pairSep.mpr hz.2⟩
  rw [he]
  elem_sep_mem

end ElemModel

/-- Restriction to a complete suborder under extension needs only the carriers. -/
theorem IsElemGeneric.restrict_extension {ha : A ∈ V} {hb : B ∈ V}
    {ho : ∅ ∈ A} {ht : ∅ ∈ B} (hg : IsElemGeneric (ForcingPoset.ofExtension hb ht) K G)
    (h : ElemModel V θ K) (hA : A ∈ K) (hB : B ∈ K)
    (i : CompleteEmbedding (ForcingPoset.ofExtension ha ho) (ForcingPoset.ofExtension hb ht))
    (hi : i.fn = idFunc A) :
    IsElemGeneric (ForcingPoset.ofExtension ha ho) K {p | p ∈ A ∧ p ∈ G} := by
  have hf : i.fn ∈ K := hi ▸ h.idFunc_mem hA
  have he : {p | p ∈ i.preimage G ∧ p ∈ K} = {p | p ∈ A ∧ p ∈ G} := by
    ext p
    change (p ∈ A ∧ apply i.fn p ∈ G) ∧ p ∈ K ↔ p ∈ A ∧ p ∈ G
    have eq (hp : p ∈ A) : apply i.fn p = p := by
      rw [hi]
      exact apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc A).1.1)
        (pair_mem_idFunc.mpr ⟨hp, rfl⟩)
    exact ⟨fun ⟨⟨hp, hg⟩, _⟩ ↦ ⟨hp, eq hp ▸ hg⟩,
      fun ⟨hp, hq⟩ ↦ ⟨⟨hp, (eq hp).symm ▸ hq⟩, (hg.subset _ hq).2⟩⟩
  rw [← he]
  exact isElemGeneric_preimage i h hA (h.extension_mem hA) h.empty hB
    (h.extension_mem hB) hf hg

end TopologyByExample.Forcing.Elementary
