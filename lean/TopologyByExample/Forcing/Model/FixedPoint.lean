/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Model.Expressions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Inductively defined subsets in a model

A positive rule on subsets has a least fixed point obtained by separation
over the internal power set. This supplies membership equations without
requiring the model to formalise a termination proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Intersect all the internally available sets closed under the rule. -/
theorem least_fixed_subset {I : ZFSet.{u}} (hi : I ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P)
    (mono : ∀ {i x y}, P i x → x ⊆ y → P i y) :
    ∃ X ∈ powersetIn M I, (∀ i ∈ I, i ∈ X ↔ P i X) ∧
      ∀ Y ∈ powersetIn M I, (∀ i ∈ I, P i Y → i ∈ Y) → X ⊆ Y := by
  let X := ZFSet.sep (fun i ↦ ∀ Y ∈ powersetIn M I, (∀ j ∈ I, P j Y → j ∈ Y) → i ∈ Y) I
  have hm : X ∈ M := sep_mem_of_definable (by zfdef [hd]) hi
  have low : ∀ Y ∈ powersetIn M I, (∀ i ∈ I, P i Y → i ∈ Y) → X ⊆ Y :=
    fun Y hy h _ hj ↦ (ZFSet.mem_sep.mp hj).2 Y hy h
  let A := ZFSet.sep (fun i ↦ P i X) I
  have ha : A ∈ powersetIn M I := (mem_powersetIn hi).mpr
    ⟨sep_mem_of_definable (by zfdef [hd]) hi, ZFSet.sep_subset⟩
  have sub : A ⊆ X := by
    intro i h
    obtain ⟨hi, hp⟩ := ZFSet.mem_sep.mp h
    exact ZFSet.mem_sep.mpr ⟨hi, fun Y hy hc ↦ hc i hi (mono hp (low Y hy hc))⟩
  have hxa := low A ha fun _ hi hh ↦ ZFSet.mem_sep.mpr ⟨hi, mono hh sub⟩
  exact ⟨_, (mem_powersetIn hi).mpr ⟨hm, ZFSet.sep_subset⟩, fun _ hi ↦
    ⟨fun hh ↦ (ZFSet.mem_sep.mp (hxa hh)).2, fun hp ↦ sub (ZFSet.mem_sep.mpr ⟨hi, hp⟩)⟩, low⟩

/-- A relation given by a positive inductive definition. -/
theorem fixed_relation {I A : ZFSet.{u}} (hi : I ∈ M) (ha : A ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 M P)
    (mono : ∀ {i a x y}, P i a x → x ⊆ y → P i a y) :
    ∃ R ∈ M, ∀ i ∈ I, ∀ a ∈ A, ZFSet.pair i a ∈ R ↔ P i a R := by
  obtain ⟨R, hr, he, _⟩ := least_fixed_subset (prod_mem hi ha)
    (P := fun z R ↦ P (pairLeft z) (pairRight z) R) (by zfdef [hd]) (fun hh hs ↦ mono hh hs)
  refine ⟨R, trans (powersetIn_mem (prod_mem hi ha)) hr, fun i hi a ha ↦ ?_⟩
  simpa only [pairLeft_pair, pairRight_pair] using he _ (ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩)

end TopologyByExample.Forcing
