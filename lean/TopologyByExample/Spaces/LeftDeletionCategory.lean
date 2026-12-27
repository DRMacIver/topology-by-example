/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionBasic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.UniformSpace.Real

/-!
# Countable and meagre left deletions

The two category examples use ordinary countability and the meagre
ideal. In either case all nonempty real open sets are too large to
be deleted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

/-- Small sets contain no nonempty ordinary open set. -/
def Thin (I : Rule) : Prop :=
  ∀ {x F}, I.small x F → ∀ {U : Set ℝ}, IsOpen U → U ⊆ F → ¬U.Nonempty

theorem meagre_of_countable {F : Set ℝ} (h : F.Countable) : IsMeagre F := by
  have hs (x : ℝ) : IsMeagre ({x} : Set ℝ) :=
    (isClosed_isNowhereDense_iff_compl.mpr
      ⟨isOpen_compl_singleton, dense_compl_singleton x⟩).2.isMeagre
  exact (isMeagre_biUnion h (fun i _ ↦ hs i)).mono
    fun x hx ↦ mem_iUnion.mpr ⟨x, mem_iUnion.mpr ⟨hx, rfl⟩⟩

/-- The rule allowing relatively closed countable sets on the left. -/
def countable : Rule where
  small _ F := F.Countable
  mono e h := h.mono e
  union h k := h.union k
  countable h := h
  proper h k := not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr h) (meagre_of_countable k)
  transport hf h _ _ _ := hf.image h

/-- The rule allowing relatively closed meagre sets on the left. -/
def category : Rule where
  small _ F := IsMeagre F
  mono e h := h.mono e
  union h k := h.union k
  countable h := meagre_of_countable h
  proper h := not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr h)
  transport hf h _ _ _ := h.isEmbedding.isInducing.isMeagre_image hf

theorem thin_countable : Thin countable :=
  fun {_ _} hf {_} ho hs hn ↦ not_isMeagre_of_isOpen ho hn ((meagre_of_countable hf).mono hs)

theorem thin_category : Thin category :=
  fun {_ _} hf {_} ho hs hn ↦ not_isMeagre_of_isOpen ho hn ((show IsMeagre _ from hf).mono hs)

end TopologyByExample.LeftDeletion
