/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Tagged
import TopologyByExample.Forcing.ProperModels.Stem

/-!
# Tags for the variables at a proper cut

An injection of the cut into the first uncountable ordinal supplies
a distinct vertex for each stage. Pair it with a guide to obtain a
tag. The pool at each cut excludes exactly the variables tagged by an
earlier stage. The set of excluded stages can be any set, in particular
the trace of the cut on an elementary model.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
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

/-- Variables without the tag of any stage in the set A. -/
def FreshPool (S w e A : ZFSet.{u}) := ZFSet.sep (fun z ↦
  ∀ i ∈ A, ∀ g ∈ S, ¬ HasTag (tag w e i g) z) S

theorem mem_freshPool : z ∈ FreshPool S w e A ↔ z ∈ S ∧
    ∀ i ∈ A, ∀ g ∈ S, ¬ HasTag (tag w e i g) z := ZFSet.mem_sep

theorem FreshPool.anti (h : A ⊆ B) : FreshPool S w e B ⊆ FreshPool S w e A := fun _ hz ↦
  have ⟨hs, he⟩ := mem_freshPool.mp hz
  mem_freshPool.mpr ⟨hs, fun _ hi ↦ he _ (h hi)⟩

/-- No tag occurs on a base variable. -/
theorem FreshPool.naturals (h : ZFSet.omega ⊆ S) : ZFSet.omega ⊆ FreshPool S w e A :=
  fun _ hz ↦ mem_freshPool.mpr ⟨h hz, fun _ _ _ _ ⟨_, ht⟩ ↦
    ProperIteration.pair_notMem_omega (ht ▸ hz)⟩

/-- The variables at a cut carry no tag of an earlier stage. -/
abbrev stagePool (S w e i : ZFSet.{u}) := FreshPool S w e i

theorem stagePool.fresh (hg : g ∈ S) (hz : z ∈ stagePool S w e (insert i i)) :
    ¬ HasTag (tag w e i g) z :=
  (mem_freshPool.mp hz).2 _ (ZFSet.mem_insert _ _) _ hg

/-- A variable tagged by any guide at this stage is in the current pool. -/
theorem stagePool.here (hw : IsInjection Ω X w) (he : IsInjection D Ω e)
    (hD : i ⊆ D) (hi : i ∈ D) (hz : z ∈ S) (ht : HasTag (tag w e i g) z) :
    z ∈ stagePool S w e i := by
  refine mem_freshPool.mpr ⟨hz, fun l hl f _ hf ↦ ?_⟩
  obtain ⟨u, rfl⟩ := ht
  obtain ⟨v, hv⟩ := hf
  exact ZFSet.mem_irrefl i ((tag.inj hw he hi (hD hl) (ZFSet.pair_inj.mp hv).1).1.symm ▸ hl)

end TopologyByExample.Forcing.CaptureSmall
