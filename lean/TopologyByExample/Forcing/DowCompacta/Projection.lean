/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Copies

/-!
# Decoding a generic filter on the labels

Take the image of the generic filter under the decoding map. Since
the order on labels is precisely the pullback, the image itself is
a filter. A test condition distinct from the largest condition is
present exactly when a label carrying that condition occurs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {Q : ForcingPoset V} {W X e f R H : ZFSet.{u}}

/-- The conclusion supplied by the generic at a stage of the iteration. -/
structure Slot (V : Set ZFSet.{u}) (W R H : ZFSet.{u}) : Prop where
  sub : H ⊆ W
  zero : ∅ ∈ H
  up : ∀ i ∈ H, ∀ j ∈ W, ZFSet.pair i j ∈ R → j ∈ H
  dir : ∀ i ∈ H, ∀ j ∈ H, ∃ k ∈ H, ZFSet.pair k i ∈ R ∧ ZFSet.pair k j ∈ R
  hits : ∀ D ∈ V, (∀ i ∈ W, ∃ j ∈ D, j ∈ W ∧ ZFSet.pair j i ∈ R) → ∃ i ∈ H, i ∈ D

theorem Decoding.generic (h : Decoding Q W e f) (hw : W ∈ V) (he : Lists W X e)
    (hs : Q.P ⊆ X) (ho : ∅ ∈ Q.P → Q.one = ∅) (hr : Presents Q.P Q.le Q.one W e R)
    (hH : Slot V W R H) (hu : V ⊆ U) (hm : H ∈ U) :
    ∃ G ∈ U, IsGeneric Q {p | p ∈ G} ∧
      ∀ p ∈ Q.P, p ≠ Q.one → (p ∈ G ↔ ∃ i ∈ H, apply e i = p) := by
  have hf := h.mem
  have hfu := hu hf
  have hom := h.onto he hs
  have hl := h.presents.mp hr
  have hp {i : ZFSet.{u}} (hi : i ∈ W) := apply_mem_codomain h.func hi
  let G := ZFSet.sep (fun p ↦ ∃ i ∈ H, apply f i = p) Q.P
  have hg : G ∈ U := sep_mem_of_definable (by zfdef) (hu Q.P_mem)
  have hg' {p : ZFSet.{u}} : p ∈ G ↔ ∃ i ∈ H, apply f i = p := by
    unfold G
    rw [ZFSet.mem_sep]
    exact and_iff_right_of_imp fun ⟨_, hi, heq⟩ ↦ heq ▸ hp (hH.sub hi)
  refine ⟨G, hg, ⟨⟨fun p hh ↦ ZFSet.sep_subset (show p ∈ G from hh),
    hg'.mpr ⟨_, hH.zero, h.top he (hH.sub hH.zero) ho⟩, ?_, ?_⟩, ?_⟩, ?_⟩
  · intro p q hh hq hpq
    obtain ⟨i, hi, rfl⟩ := hg'.mp hh
    obtain ⟨j, hj, rfl⟩ := hom _ hq
    exact hg'.mpr ⟨j, hH.up _ hi _ hj ((hl _ (hH.sub hi) _ hj).mpr hpq), rfl⟩
  · intro p q h₁ h₂
    obtain ⟨i, hi, rfl⟩ := hg'.mp h₁
    obtain ⟨j, hj, rfl⟩ := hg'.mp h₂
    obtain ⟨k, hk, hki, hkj⟩ := hH.dir _ hi _ hj
    exact ⟨_, hg'.mpr ⟨k, hk, rfl⟩, (hl _ (hH.sub hk) _ (hH.sub hi)).mp hki,
      (hl _ (hH.sub hk) _ (hH.sub hj)).mp hkj⟩
  · intro D hD hd
    let E := ZFSet.sep (fun i ↦ apply f i ∈ D) W
    have hE : E ∈ V := sep_mem_of_definable (by zfdef) hw
    obtain ⟨i, hi, hid⟩ := hH.hits _ hE fun i hi ↦ by
      obtain ⟨p, hpD, hpi⟩ := hd _ (hp hi)
      obtain ⟨j, hj, rfl⟩ := hom _ (ForcingPoset.Le.mem_left hpi)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hj, hpD⟩, hj, (hl _ hj _ hi).mpr hpi⟩
    exact ⟨_, hg'.mpr ⟨i, hi, rfl⟩, (ZFSet.mem_sep.mp hid).2⟩
  intro p hp' hne
  rw [hg']
  refine ⟨fun ⟨i, hi, heq⟩ ↦ ⟨i, hi, ?_⟩,
    fun ⟨i, hi, heq⟩ ↦ ⟨i, hi, h.valid (hH.sub hi) heq hp'⟩⟩
  rcases h.rule _ (hH.sub hi) with ⟨-, hk⟩ | ⟨-, hk⟩
  · exact hk.trans heq
  exact (hne (hk.trans heq).symm).elim

end TopologyByExample.Forcing.DowCompacta
