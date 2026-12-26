/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.StageCompression
public import TopologyByExample.Forcing.CaptureSmall.StagePools

/-!
# Computing a pool from a predicted interval

The pool read at a row uses only the guessed order and the number
assigned to the current stage. When the relations are correct it
agrees with the pool obtained by restricting to the stages in the
elementary model. The computation does not need the model as a
parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel CaptureVertices Germ DiamondTable

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S w e d p b i δ α β A : ZFSet.{u}}

/-- Base variables and all variables tagged using a number in the
predicted upper interval. -/
def predictedPool (S w d p δ α : ZFSet.{u}) := ZFSet.sep (fun z ↦ z ∈ ZFSet.omega ∨
  ∃ β ∈ δ, later d p δ α β ∧ ∃ g ∈ S, HasTag (ZFSet.pair (apply w β) g) z) S

theorem Compression.pool (h : Compression d p b δ e A) (hi : i ∈ A) :
    predictedPool S w d p δ (apply e i) = stagePool S w e A i := by
  ext z
  rw [predictedPool, ZFSet.mem_sep, stagePool, mem_tagPool]
  refine and_congr_right fun _ ↦ or_congr_right ?_
  constructor
  · rintro ⟨β, hb, he, ht⟩
    obtain ⟨l, hl, hn, rfl⟩ := (h.interval _ hi _ hb).mp he
    exact ⟨_, ZFSet.mem_sdiff.mpr ⟨hl, hn⟩, ht⟩
  rintro ⟨l, hl, ht⟩
  obtain ⟨hl, hn⟩ := ZFSet.mem_sdiff.mp hl
  have hr := h.range _ hl
  exact ⟨_, hr, (h.interval _ hi _ hr).mpr ⟨l, hl, hn, rfl⟩, ht⟩

/-- Require the prescribed tag exactly when the lookup is unambiguous. -/
def assigned (d p b i δ α : ZFSet.{u}) :=
  numbered d p b δ i α ∧ ∀ β ∈ δ, numbered d p b δ i β → β = α

theorem Compression.assigned (h : Compression d p b δ e A) (hi : i ∈ A) :
    assigned d p b i δ (apply e i) :=
  ⟨(h.lookup _ hi _ (h.range _ hi)).mpr rfl, fun _ hb ↦ (h.lookup _ hi _ hb).mp⟩

variable (hd : d ∈ V) (hp : p ∈ V)
include hd hp

theorem def_later : Definable3 V (later d p) := by
  have h₁ := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  unfold later entry DiamondTable.code
  zfdef [def_app, app_mem]

theorem def_assigned (hb : b ∈ V) : Definable3 V (assigned d p b) := by
  have hn : Definable3 V (numbered d p b) := by
    unfold numbered entry DiamondTable.code
    zfdef [def_later hd hp, def_app, app_mem]
  unfold assigned
  zfdef [hn]

variable (hs : S ∈ V) (hw : w ∈ V)
include hs hw

theorem predictedPool.mem : ∀ δ ∈ V, ∀ α ∈ V, predictedPool S w d p δ α ∈ V := by
  intro δ hδ α hα
  have hω := omega_mem (M := V)
  unfold predictedPool
  exact sep_mem_of_definable (by zfdef [def_later hd hp, def_hasTag, def_app, app_mem]) hs

theorem predictedPool.defn : Definable3 V fun y δ α ↦ y = predictedPool S w d p δ α := by
  have hω := omega_mem (M := V)
  apply definable_op₂ _ (predictedPool.mem hd hp hs hw)
  simp only [predictedPool, ZFSet.mem_sep]
  zfdef [def_later hd hp, def_hasTag, def_app, app_mem]

end TopologyByExample.Forcing.CaptureSmall
