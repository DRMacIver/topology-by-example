/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition
import TopologyByExample.Forcing.Internal.Selector

/-!
# Isomorphisms of ground forcing posets

Every bijective, order-reflecting complete embedding has an inverse
whose graph is in the same ground model. The inverse preserves
incompatibility by monotonicity of the original map. The image of each
condition under the original map serves as its reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

/-- Invertibility in the category with complete embeddings as arrows. -/
def IsIso (i : CompleteEmbedding P Q) : Prop :=
  ∃ j : CompleteEmbedding Q P, j.comp i = id P ∧ i.comp j = id Q

/-- Pointwise criteria for invertibility, with no antisymmetry assumption. -/
structure OrderBijection (i : CompleteEmbedding P Q) : Prop where
  /-- The map reflects the order on conditions. -/
  reflect : ∀ p ∈ P.P, ∀ q ∈ P.P, Q.Le (apply i.fn p) (apply i.fn q) → P.Le p q
  /-- Images distinguish conditions even in a preorder. -/
  injective : ∀ p ∈ P.P, ∀ q ∈ P.P, apply i.fn p = apply i.fn q → p = q
  /-- Every target condition is an image. -/
  surjective : ∀ q ∈ Q.P, ∃ p ∈ P.P, apply i.fn p = q

variable {i : CompleteEmbedding P Q} {j : CompleteEmbedding Q R}

namespace IsIso

/-- The inverse as a complete embedding in the ground. -/
def inv (h : i.IsIso) : CompleteEmbedding Q P := h.choose

@[simp]
theorem inv_comp (h : i.IsIso) : h.inv.comp i = id P := h.choose_spec.1

@[simp]
theorem comp_inv (h : i.IsIso) : i.comp h.inv = id Q := h.choose_spec.2

theorem unique (h : i.IsIso) {g : CompleteEmbedding Q P} (hg : g.comp i = id P) :
    g = h.inv := by
  calc
    g = g.comp (i.comp h.inv) := by rw [h.comp_inv, comp_id]
    _ = h.inv := by rw [← comp_assoc, hg, id_comp]

theorem symm (h : i.IsIso) : h.inv.IsIso := ⟨i, h.comp_inv, h.inv_comp⟩

theorem comp (hj : j.IsIso) (hi : i.IsIso) : (j.comp i).IsIso := by
  refine ⟨hi.inv.comp hj.inv, ?_, ?_⟩
  · rw [comp_assoc, ← comp_assoc j i hj.inv, hj.inv_comp, id_comp, hi.inv_comp]
  · rw [comp_assoc, ← comp_assoc hi.inv hj.inv i, hi.comp_inv, id_comp, hj.comp_inv]

theorem inv_apply (h : i.IsIso) {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply h.inv.fn (apply i.fn p) = p := by
  rw [← comp_apply _ _ hp, h.inv_comp, id_apply hp]

theorem apply_inv (h : i.IsIso) {q : ZFSet.{u}} (hq : q ∈ Q.P) :
    apply i.fn (apply h.inv.fn q) = q := by
  rw [← comp_apply _ _ hq, h.comp_inv, id_apply hq]

theorem orderBijection (h : i.IsIso) : i.OrderBijection where
  reflect p hp q hq he := by
    have ht := h.inv.mono _ (i.apply_mem_P hp) _ (i.apply_mem_P hq) he
    rwa [h.inv_apply hp, h.inv_apply hq] at ht
  injective p hp q hq he := by
    have ht := congrArg (apply h.inv.fn) he
    rwa [h.inv_apply hp, h.inv_apply hq] at ht
  surjective q hq := ⟨_, h.inv.apply_mem_P hq, h.apply_inv hq⟩

theorem dense (h : i.IsIso) : i.Dense := by
  intro q hq
  exact ⟨_, h.inv.apply_mem_P hq, by rw [h.apply_inv hq]; exact .refl hq⟩

end IsIso

theorem OrderBijection.isIso (h : i.OrderBijection) : i.IsIso := by
  have hd : Definable2 M (fun q p => pair p q ∈ i.fn) :=
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
      i.fn_mem 1 0).toDefinable
  obtain ⟨g, hg, hu, he⟩ := exists_selector_of_definable Q.P_mem P.P_mem hd fun q hq => by
    obtain ⟨p, hp, rfl⟩ := h.surjective q hq
    exact ⟨p, hp, i.graph_pair hp⟩
  have right {q} (hq : q ∈ Q.P) : apply i.fn (apply g q) = q :=
    apply_eq_of_mem (isFunction_of_isFunc i.isFunc) (he q hq)
  have left {p} (hp : p ∈ P.P) : apply g (apply i.fn p) = p :=
    h.injective _ (apply_mem_codomain hu (i.apply_mem_P hp)) _ hp (right (i.apply_mem_P hp))
  have mono : ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Le a b → P.Le (apply g a) (apply g b) := by
    intro a ha b hb hab
    apply h.reflect _ (apply_mem_codomain hu ha) _ (apply_mem_codomain hu hb)
    rwa [right ha, right hb]
  let k : CompleteEmbedding Q P := {
    fn := g
    fn_mem := hg
    isFunc := hu
    map_one := i.map_one ▸ left P.one_mem_P
    mono := mono
    incompat := by
      intro a ha b hb hn hc
      obtain ⟨r, hr, hra, hrb⟩ := hc
      have h₁ := i.mono r hr _ (apply_mem_codomain hu ha) hra
      have h₂ := i.mono r hr _ (apply_mem_codomain hu hb) hrb
      rw [right ha] at h₁
      rw [right hb] at h₂
      exact hn ⟨_, i.apply_mem_P hr, h₁, h₂⟩
    reduction := by
      intro p hp
      refine ⟨_, i.apply_mem_P hp, fun q hq hqp => .of_le ?_⟩
      have ht := mono q hq _ (i.apply_mem_P hp) hqp
      rwa [left hp] at ht }
  refine ⟨k, ext fun p hp => ?_, ext fun q hq => ?_⟩
  · rw [comp_apply _ _ hp, id_apply hp]
    exact left hp
  · rw [comp_apply _ _ hq, id_apply hq]
    exact right hq

theorem isIso_iff : i.IsIso ↔ i.OrderBijection :=
  ⟨IsIso.orderBijection, OrderBijection.isIso⟩

end TopologyByExample.Forcing.CompleteEmbedding
