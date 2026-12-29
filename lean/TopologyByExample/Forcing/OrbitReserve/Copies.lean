/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Linked
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Replacing a preorder by a copy with repeated labels

The surjection makes the largest element correspond to label zero.
It carries generic filters forward and reflects the product test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitProduct

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I R S T X w i j : ZFSet.{u}} {P Q U : ForcingPoset V}

local notation "W" => aleph1In V
open Hechler

/-- A numbered preorder with zero as top. -/
@[expose] def pos (hi : I ∈ V) (hr : R ∈ V) (hp : IsPre I R) : ForcingPoset V :=
  ⟨I, R, ∅, hi, hr, empty_mem V, hp.zero, hp.sub, hp.refl, fun _ _ _ ↦ hp.trans _ _ _, hp.top⟩

/-- A surjection from labels to labels fixing zero. -/
structure Labels (I w : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc I I w
  zero : apply w ∅ = ∅
  onto : ∀ i ∈ I, ∃ j ∈ I, apply w j = i

/-- Pull the order back along the label map. -/
@[expose] def copy (I w R : ZFSet.{u}) :=
  ZFSet.pairSep (fun i j ↦ ZFSet.pair (apply w i) (apply w j) ∈ R) I I

theorem copy_mem (hi : I ∈ V) (hw : w ∈ V) (hr : R ∈ V) : copy I w R ∈ V :=
  pairSep_mem (by zfdef) hi hi

theorem pair_copy :
    ZFSet.pair i j ∈ copy I w R ↔ i ∈ I ∧ j ∈ I ∧ ZFSet.pair (apply w i) (apply w j) ∈ R :=
  pair_mem_pairSep

namespace Labels

variable (h : Labels I w)
include h

theorem value (hi : i ∈ I) : apply w i ∈ I := apply_mem_codomain h.func hi

theorem pre (hr : IsPre I R) : IsPre I (copy I w R) := by
  refine ⟨fun z hz ↦ ?_, hr.zero, fun i hi ↦ pair_copy.mpr ⟨hi, hi, hr.refl _ (h.value hi)⟩,
    fun i hi ↦ pair_copy.mpr ⟨hi, hr.zero, by rw [h.zero]; exact hr.top _ (h.value hi)⟩, ?_⟩
  · obtain ⟨_, ha, _, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  intro a b c h₁ h₂
  obtain ⟨ha, -, h₁⟩ := pair_copy.mp h₁
  obtain ⟨-, hc, h₂⟩ := pair_copy.mp h₂
  exact pair_copy.mpr ⟨ha, hc, hr.trans _ _ _ h₁ h₂⟩

theorem link (hr : IsPre I R) : IsLink I (copy I w R) R w := by
  refine ⟨h.func.1, fun i hi ↦ ⟨i, _, (h.pre hr).refl _ hi, pair_apply_mem_of_isFunc h.func hi⟩,
    fun j hj ↦ ?_, fun _ _ _ _ he ↦ ⟨_, pair_apply_mem_of_isFunc h.func
      ((h.pre hr).left he)⟩, fun _ _ _ _ he ↦ ?_, ?_⟩
  · obtain ⟨i, hi, rfl⟩ := h.onto j hj
    exact ⟨_, _, hr.refl _ (h.value hi), pair_apply_mem_of_isFunc h.func hi⟩
  · obtain ⟨i, hi, rfl⟩ := h.onto _ (hr.left he)
    exact ⟨_, pair_apply_mem_of_isFunc h.func hi⟩
  intro a b x y hab hxy
  have ha := (ZFSet.pair_mem_prod.mp (h.func.1 hab)).1
  have hx := (ZFSet.pair_mem_prod.mp (h.func.1 hxy)).1
  rw [pair_copy, and_iff_right ha, and_iff_right hx,
    apply_eq_of_mem (isFunction_of_isFunc h.func) hab,
    apply_eq_of_mem (isFunction_of_isFunc h.func) hxy]

theorem generic {N : Set ZFSet.{u}} [TransitiveModel N] (hs : V ⊆ N)
    (hi : I ∈ V) (hw : w ∈ V) (hr : R ∈ V) (hp : IsPre I R)
    {g : ZFSet.{u}} (hg : g ∈ N) (hh : IsGenericSet V I (copy I w R) g) :
    ∃ H ∈ N, IsGenericSet V I R H :=
  ⟨_, move_mem (hs hi) (hs hr) (hs hw) hg,
    (h.link hp).isGenericSet_move (h.pre hp) hp hi hr hw hh⟩

end Labels

end TopologyByExample.Forcing.OrbitReserve
