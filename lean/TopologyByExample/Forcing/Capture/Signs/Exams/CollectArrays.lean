/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Deciders

/-!
# Collecting internal arrays uniformly in parameters

A bounded family of subsets can be collected into a function.
Do this simultaneously over a further set of parameters. The result
is a single parameter for any elementary submodel that must also
contain the resulting arrays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TransitiveModel

open CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I A D : ZFSet.{u}}

/-- A common bound for arrays of subsets of a fixed set. -/
def arraySpace (V : Set ZFSet.{u}) [TransitiveModel V] (I A : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod I (powersetIn V A))

theorem arraySpace_mem (hi : I ∈ V) (ha : A ∈ V) : arraySpace V I A ∈ V :=
  powersetIn_mem (prod_mem hi (powersetIn_mem ha))

/-- Collect the sets in each array. -/
theorem collect_arrays {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : D ∈ V) (hi : I ∈ V) (ha : A ∈ V) (hr : Definable3 V R) :
    ∃ T ∈ V, ∀ d ∈ D, apply T d ∈ arraySpace V I A ∧
      ∀ i ∈ I, ∀ u, u ∈ apply (apply T d) i ↔ u ∈ A ∧ R d i u := by
  have hp := powersetIn_mem ha
  have hf : Definable2 V fun d E ↦ ZFSet.IsFunc I (powersetIn V A) E ∧
      ∀ i ∈ I, ∀ u ∈ A, u ∈ apply E i ↔ R d i u := by zfdef [hr, def_app, app_mem]
  obtain ⟨T, ht, ht', hT⟩ := exists_selector_of_definable hd (arraySpace_mem hi ha) hf
    fun d h ↦ by
      have h' := trans hd h
      have hh : Definable2 V (R d) := by zfdef [hr]
      obtain ⟨E, he, hf, hh⟩ := collect_sets hi ha hh
      exact ⟨E, (mem_powersetIn (prod_mem hi hp)).mpr ⟨he, hf.1⟩, hf,
        fun i hi u hu ↦ (hh _ hi u).trans (and_iff_right hu)⟩
  refine ⟨T, ht, fun d h ↦ ⟨apply_mem_codomain ht' h, fun i hi u ↦ ?_⟩⟩
  have hs := ((mem_powersetIn ha).mp (apply_mem_codomain (hT d h).1 hi)).2
  exact ⟨fun hu ↦ ⟨hs hu, ((hT _ h).2 _ hi _ (hs hu)).mp hu⟩, fun hu ↦
    ((hT _ h).2 _ hi _ hu.1).mpr hu.2⟩

end TopologyByExample.Forcing.TransitiveModel
