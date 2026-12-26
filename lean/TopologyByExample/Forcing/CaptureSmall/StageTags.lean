/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.Tagged
import TopologyByExample.Forcing.ProperModels.Stem

/-!
# Tags for the variables at a proper cut

An injection of the cut into the first uncountable ordinal supplies
a distinct vertex for each stage. Pair it with a guide to obtain a
tag. The pool at each cut contains all base variables, together with
the variables tagged by the stages still to come. We allow restriction
to any set of stages, in particular those in an elementary model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Germ

variable {V : Set ZFSet.{u}}
  {A B Ω S X D w e i j k g f z v : ZFSet.{u}}

/-- Tag of a stage and a guide at that stage. -/
def tag (w e i g : ZFSet.{u}) := ZFSet.pair (apply w (apply e i)) g

theorem tag.mem (F : Frame V S X B) (hw : IsInjection Ω X w) (he : IsInjection D Ω e)
    (hi : i ∈ D) (hg : g ∈ S) : tag w e i g ∈ S :=
  F.alg.pair (F.vertex (apply_mem_codomain hw.1 (apply_mem_codomain he.1 hi))) hg

theorem tag.inj (hw : IsInjection Ω X w) (he : IsInjection D Ω e)
    (hi : i ∈ D) (hj : j ∈ D) (h : tag w e i g = tag w e j f) : i = j ∧ g = f :=
  ⟨he.apply_inj hi hj (hw.apply_inj (apply_mem_codomain he.1 hi)
    (apply_mem_codomain he.1 hj) (ZFSet.pair_inj.mp h).1), (ZFSet.pair_inj.mp h).2⟩

/-- Variables available at stages in the set A, including all base variables. -/
def TagPool (S w e A : ZFSet.{u}) := ZFSet.sep (fun z ↦ z ∈ ZFSet.omega ∨
  ∃ i ∈ A, ∃ g ∈ S, HasTag (tag w e i g) z) S

theorem mem_tagPool : z ∈ TagPool S w e A ↔ z ∈ S ∧
    (z ∈ ZFSet.omega ∨ ∃ i ∈ A, ∃ g ∈ S, HasTag (tag w e i g) z) := ZFSet.mem_sep

theorem TagPool.mono (h : A ⊆ B) : TagPool S w e A ⊆ TagPool S w e B := by
  intro z hz
  obtain ⟨hs, he⟩ := mem_tagPool.mp hz
  refine mem_tagPool.mpr ⟨hs, he.imp_right ?_⟩
  rintro ⟨i, hi, hg⟩
  exact ⟨_, h hi, hg⟩

theorem TagPool.naturals (h : ZFSet.omega ⊆ S) : ZFSet.omega ⊆ TagPool S w e A :=
  fun _ hz ↦ mem_tagPool.mpr ⟨h hz, .inl hz⟩

/-- A tag in a pool identifies one of the allowed stages. -/
theorem TagPool.stage (hw : IsInjection Ω X w) (he : IsInjection D Ω e)
    (ha : A ⊆ D) (hi : i ∈ D) (hz : z ∈ TagPool S w e A)
    (ht : HasTag (tag w e i g) z) : i ∈ A := by
  obtain ⟨v, rfl⟩ := ht
  obtain ⟨j, hj, f, -, u, hu⟩ :=
    (mem_tagPool.mp hz).2.resolve_left ProperIteration.pair_notMem_omega
  exact (tag.inj hw he hi (ha hj) (ZFSet.pair_inj.mp hu).1).1.symm ▸ hj

/-- Keep precisely the stages of A outside the initial segment i. -/
def stagePool (S w e A i : ZFSet.{u}) := TagPool S w e (A \ i)

theorem stagePool.anti (h : i ⊆ j) : stagePool S w e A j ⊆ stagePool S w e A i := by
  refine TagPool.mono ?_
  intro z hz
  rw [ZFSet.mem_sdiff] at hz ⊢
  exact ⟨hz.1, fun he ↦ hz.2 (h he)⟩

theorem stagePool.terminal (h : ZFSet.omega ⊆ S) (ha : A ⊆ D) :
    stagePool S w e A D = ZFSet.omega := by
  ext z
  refine ⟨fun hz ↦ ?_, fun hz ↦ TagPool.naturals h hz⟩
  exact (mem_tagPool.mp hz).2.resolve_right fun ⟨i, hi, _⟩ ↦
    (ZFSet.mem_sdiff.mp hi).2 (ha (ZFSet.mem_sdiff.mp hi).1)

theorem stagePool.fresh (hw : IsInjection Ω X w) (he : IsInjection D Ω e)
    (ha : A ⊆ D) (hi : i ∈ D) (hz : z ∈ stagePool S w e A (insert i i)) :
    ¬ HasTag (tag w e i g) z := by
  intro ht
  have h := TagPool.stage hw he (fun _ hz ↦ ha (ZFSet.mem_sdiff.mp hz).1) hi hz ht
  exact (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_insert _ _)

/-- A variable tagged by any guide at this stage is in the current pool. -/
theorem stagePool.here (hi : i ∈ A) (hg : g ∈ S) (hz : z ∈ S)
    (ht : HasTag (tag w e i g) z) : z ∈ stagePool S w e A i :=
  mem_tagPool.mpr ⟨hz, .inr ⟨i, ZFSet.mem_sdiff.mpr ⟨hi, ZFSet.mem_irrefl i⟩, g, hg, ht⟩⟩

end TopologyByExample.Forcing.CaptureSmall
