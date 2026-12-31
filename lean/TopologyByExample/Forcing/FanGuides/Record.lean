/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.GuideExists
public import TopologyByExample.Forcing.LadderDiamond.Hull
public import TopologyByExample.Forcing.Capture.Signs.Elementary.DiamondTable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The part of a guide predicted by diamond

Two ordinal coordinates name a test and a word. Tag zero asks whether the word
is accepted by the test when the test is a dense set. The other tags code the
possible members of the value of a table at the word. Tags absent from the
model impose no constraint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise PPointLimit LadderDiamond

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A D W x t Y Φ X e d p K θ w u α β : ZFSet.{u}}

/-- A dense set of words. -/
@[expose] def WordDense (A Y : ZFSet.{u}) : Prop :=
  Y ⊆ finSeqs A ∧ ∀ s ∈ finSeqs A, ∃ t ∈ Y, s ⊆ t

/-- A table of some fixed width. -/
@[expose] def Narrow (V : Set ZFSet.{u}) (A W Φ : ZFSet.{u}) : Prop :=
  (∀ t ∈ V, ∀ X ∈ V, ∀ Y ∈ V, ZFSet.pair t X ∈ Φ → ZFSet.pair t Y ∈ Φ → X = Y) ∧
    ∃ j ∈ ZFSet.omega, ∀ t ∈ finSeqs A, ∃ X ∈ V, ZFSet.pair t X ∈ Φ ∧
      ZFSet.pair j (ZFSet.pair t X) ∈ W

theorem Narrow.unique (h : Narrow V A W Φ) (hΦ : Φ ∈ V)
    (hx : ZFSet.pair t X ∈ Φ) (hy : ZFSet.pair t Y ∈ Φ) : X = Y := by
  obtain ⟨ht, hX⟩ := pair_mem_parts (trans hΦ hx)
  exact h.1 t ht X hX Y (pair_mem_parts (trans hΦ hy)).2 hx hy

theorem Narrow.eval (h : Narrow V A W Φ) (hΦ : Φ ∈ V) (hy : ZFSet.pair t Y ∈ Φ) :
    apply Φ t = Y := by
  have he : ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ Φ) (ran Φ) = {Y} := by
    ext z
    rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, hz⟩ ↦ h.unique hΦ hz hy, fun hz ↦
      ⟨mem_ran.mpr ⟨t, hz ▸ hy⟩, hz ▸ hy⟩⟩
  rw [apply, he, ZFSet.sUnion_singleton]

theorem Narrow.value (h : Narrow V A W Φ) (hΦ : Φ ∈ V) (ht : t ∈ finSeqs A) :
    ∃ j ∈ ZFSet.omega, ZFSet.pair t (apply Φ t) ∈ Φ ∧
      ZFSet.pair j (ZFSet.pair t (apply Φ t)) ∈ W := by
  obtain ⟨j, hj, hj'⟩ := h.2
  obtain ⟨Y, -, hy, hw⟩ := hj' t ht
  have he := h.eval hΦ hy
  exact ⟨j, hj, he.symm ▸ hy, he.symm ▸ hw⟩

/-- The simultaneous code for the two kinds of test. -/
@[expose] def Record (V : Set ZFSet.{u}) (A D W w u X e n α β : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs A, apply w t = β ∧
    ((n = ∅ ∧ ∀ Y ∈ X, apply e Y = α → WordDense A Y → t ∈ Y) ∨
      ∃ x ∈ D, n = insert (apply u x) (apply u x) ∧
        ∃ Φ ∈ X, apply e Φ = α ∧ Narrow V A W Φ ∧ x ∈ apply Φ t)

theorem record_def (hA : A ∈ V) (hD : D ∈ V) (hW : W ∈ V)
    (hw : w ∈ V) (hu : u ∈ V) (hX : X ∈ V) (he : e ∈ V) :
    Definable3 V (Record V A D W w u X e) := by
  have hf := finSeqs_mem_of_mem hA
  unfold Record WordDense Narrow
  zfdef

/-- At this model the predictions are correct, and the word codes below its height
select exactly the words in the model. -/
structure RightAt (V : Set ZFSet.{u}) [TransitiveModel V] (A D W w u d p X e K : ZFSet.{u})
    extends Cut V X e K where
  /-- Restriction to the words of the submodel. -/
  word : ∀ t ∈ finSeqs A, apply w t ∈ Model.height V K ↔ t ∈ K
  /-- The code of each dense test. -/
  dense : ∀ α ∈ Model.height V K, ∀ t ∈ finSeqs A, t ∈ K →
    (DiamondTable.entry d p (Model.height V K) ∅ α (apply w t) ↔
      ∀ Y ∈ K, apply e Y = α → WordDense A Y → t ∈ Y)
  /-- The code of each possible value. -/
  value : ∀ α ∈ Model.height V K, ∀ t ∈ finSeqs A, t ∈ K → ∀ x ∈ D,
    (DiamondTable.entry d p (Model.height V K) (insert (apply u x) (apply u x)) α (apply w t) ↔
      ∃ Φ ∈ K, apply e Φ = α ∧ Narrow V A W Φ ∧ x ∈ apply Φ t)

/-- A word belongs to the submodel precisely when its code is below the height. -/
theorem word_mem_iff (hm : Model V θ K) (hf : finSeqs A ∈ K) (hw : w ∈ K)
    (hi : IsInjection (finSeqs A) (aleph1In V) w) (ht : t ∈ finSeqs A) :
    apply w t ∈ Model.height V K ↔ t ∈ K := by
  have hwt := pair_apply_mem_of_isFunc hi.1 ht
  constructor
  · intro hk
    set a := apply w t
    have ha := (ZFSet.mem_inter.mp hk).1
    have hne : ∃ a, a ∈ K := ⟨w, hw⟩
    have hB : ZFSet.sep (fun s ↦ ZFSet.pair s a ∈ w) (finSeqs A) ∈ K :=
      PartitionTight.sep_mem_model hm hf (by bdef hne)
    obtain ⟨s, hs, hs'⟩ := hm.pick hB ⟨t, ZFSet.mem_sep.mpr ⟨ht, hwt⟩⟩
    obtain ⟨hsf, hsw⟩ := ZFSet.mem_sep.mp hs'
    exact hi.2 s hsf t ht _ (apply_mem_codomain hi.1 ht) hsw hwt ▸ hs
  intro h
  exact ZFSet.mem_inter.mpr ⟨value_mem hm hw h hwt fun _ hy ↦
    (apply_eq_of_mem (isFunction_of_isFunc hi.1) hy).symm, apply_mem_codomain hi.1 ht⟩

end TopologyByExample.Forcing.FanIteration
