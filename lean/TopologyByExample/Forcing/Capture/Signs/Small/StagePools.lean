/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Capture.Signs.Small.StageTags
import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
import TopologyByExample.Forcing.Internal.Selector

/-!
# Recording the pools together

The decreasing sequence of pools is present in the ground model
whenever the numbering and the vertices are there. The same holds for
the pool that excludes the stages in the trace of an internal
elementary submodel.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace CaptureVertices CaptureFrame Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S w e D i z : ZFSet.{u}}

/-- At the guides in `D`, the entries of the table `Z` for graphs over `P` on the pool of the next
stage, with values in the pool of the stage `i`, are given by `φ`. -/
@[expose] def ReadsLabels (V : Set ZFSet.{u}) (D P S w e i Z : ZFSet.{u})
    (φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ k ∈ D, ∀ F ∈ V, F ⊆ ZFSet.prod P (stagePool S w e (insert i i)) → ∀ y ∈ stagePool S w e i,
    CaptureIteration.LabelAt Z k F y ↔ φ k F y

/-- The second component is recovered internally. -/
theorem Germ.def_hasTag : Definable2 V HasTag := by
  have hd : Definable2 V fun k z ↦ ∃ t ∈ V, z = ZFSet.pair k t := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h⟩ ↦ ⟨_, h⟩, ?_⟩
  rintro ⟨t, ht⟩
  have hm := (unpack_mem (hρ 1)).2
  rw [ht, unpack_pair] at hm
  exact ⟨_, hm, ht⟩

namespace FreshPool

variable (hs : S ∈ V) (hw : w ∈ V) (he : e ∈ V)
include hs hw he

/-- Uniform definability of membership as a function of the cut. -/
theorem relation : Definable2 V fun i z ↦ z ∈ FreshPool S w e i := by
  simp only [mem_freshPool]
  unfold tag
  zfdef [def_app, app_mem, def_hasTag]

/-- The pool at an individual cut in the model. -/
theorem mem (hi : i ∈ V) : FreshPool S w e i ∈ V := by
  have hd : Definable1 V fun z ↦ z ∈ FreshPool S w e i := by zfdef [relation hs hw he]
  have heq : FreshPool S w e i = ZFSet.sep (fun z ↦ z ∈ FreshPool S w e i) S := by
    ext z
    rw [ZFSet.mem_sep]
    exact (and_iff_right_of_imp fun hz ↦ (mem_freshPool.mp hz).1).symm
  exact heq.symm ▸ sep_mem_of_definable hd hs

/-- One internal function on any set of cuts. -/
theorem table (hd : D ∈ V) :
    ∃ t ∈ V, ZFSet.IsFunc D (powersetIn V S) t ∧ ∀ i ∈ D, apply t i = stagePool S w e i := by
  have hp : Definable2 V fun i y ↦ ∀ z ∈ V, z ∈ y ↔ z ∈ stagePool S w e i := by
    zfdef [relation hs hw he]
  obtain ⟨t, ht, hf, h⟩ := exists_selector_of_definable hd (powersetIn_mem hs) hp
    fun i hi ↦ ⟨_, (mem_powersetIn hs).mpr ⟨mem hs hw he (trans hd hi),
        fun _ hz ↦ (mem_freshPool.mp hz).1⟩, fun _ _ ↦ Iff.rfl⟩
  refine ⟨t, ht, hf, fun i hi ↦ ZFSet.ext fun z ↦ ?_⟩
  exact ⟨fun hz ↦ (h _ hi _ (trans (apply_mem ht (trans hd hi)) hz)).mp hz,
    fun hz ↦ (h _ hi _ (trans hs (mem_freshPool.mp hz).1)).mpr hz⟩

end FreshPool

end TopologyByExample.Forcing.CaptureSmall
