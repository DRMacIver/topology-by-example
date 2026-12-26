/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.StageTags
import TopologyByExample.Forcing.CaptureFrame.Expressions
import TopologyByExample.Forcing.Internal.Selector

/-!
# Recording the pools together

The decreasing sequence of pools is present in the ground model
whenever the numbering, vertices and chosen set of stages are there.
In particular this applies to the trace on an internal elementary
submodel of the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureVertices CaptureFrame Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S w e A D i z : ZFSet.{u}}

/-- The second component is recovered internally. -/
theorem Germ.def_hasTag : Definable2 V HasTag := by
  have hd : Definable2 V fun k z ↦ ∃ t ∈ V, z = ZFSet.pair k t := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h⟩ ↦ ⟨_, h⟩, ?_⟩
  rintro ⟨t, ht⟩
  have hm := (unpack_mem (hρ 1)).2
  rw [ht, unpack_pair] at hm
  exact ⟨_, hm, ht⟩

namespace stagePool

variable (hs : S ∈ V) (hw : w ∈ V) (he : e ∈ V) (ha : A ∈ V)
include hs hw he ha

/-- Uniform definability of membership as a function of the cut. -/
theorem relation : Definable2 V fun i z ↦ z ∈ stagePool S w e A i := by
  have hω := omega_mem (M := V)
  have hd : Definable2 V fun i z ↦ z ∈ S ∧
      (z ∈ ZFSet.omega ∨ ∃ j ∈ A, j ∉ i ∧ ∃ g ∈ S, HasTag (tag w e j g) z) := by
    unfold tag
    zfdef [def_app, app_mem, def_hasTag]
  exact hd.of_iff fun _ _ ↦ by
    simp only [stagePool, mem_tagPool, ZFSet.mem_sdiff, and_assoc]

/-- The pool at an individual cut in the model. -/
theorem mem (hi : i ∈ V) : stagePool S w e A i ∈ V := by
  have hd : Definable1 V fun z ↦ z ∈ stagePool S w e A i := by
    zfdef [relation hs hw he ha]
  have heq : stagePool S w e A i = ZFSet.sep (fun z ↦ z ∈ stagePool S w e A i) S := by
    ext z
    rw [ZFSet.mem_sep]
    exact (and_iff_right_of_imp fun hz ↦ (mem_tagPool.mp hz).1).symm
  exact heq.symm ▸ sep_mem_of_definable hd hs

/-- One internal function on any set of cuts. -/
theorem table (hd : D ∈ V) :
    ∃ t ∈ V, ZFSet.IsFunc D (powersetIn V S) t ∧ ∀ i ∈ D, apply t i = stagePool S w e A i := by
  have hp : Definable2 V fun i y ↦ ∀ z ∈ V, z ∈ y ↔ z ∈ stagePool S w e A i := by
    zfdef [relation hs hw he ha]
  obtain ⟨t, ht, hf, h⟩ := exists_selector_of_definable hd (powersetIn_mem hs) hp
    fun i hi ↦ ⟨_, (mem_powersetIn hs).mpr ⟨mem hs hw he ha (trans hd hi),
        fun _ hz ↦ (mem_tagPool.mp hz).1⟩,
      fun _ _ ↦ Iff.rfl⟩
  refine ⟨t, ht, hf, fun i hi ↦ ZFSet.ext fun z ↦ ?_⟩
  exact ⟨fun hz ↦ (h _ hi _ (trans (apply_mem ht (trans hd hi)) hz)).mp hz,
    fun hz ↦ (h _ hi _ (trans hs (mem_tagPool.mp hz).1)).mpr hz⟩

end stagePool

end TopologyByExample.Forcing.CaptureSmall
