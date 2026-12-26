/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Generic
public import TopologyByExample.Forcing.Capture.Frame.Events.Bound
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed

/-!
# Marked trees and the remaining pattern order

At a cut we work with a ccc forcing and a set of binary Souslin trees
which are still Souslin after this forcing. They supply the node
labels of the simultaneous antichain construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A set of nodes with tree labels from the specified family. -/
def Within (A s : ZFSet.{u}) : Prop :=
  ∀ c ∈ s, ∃ T ∈ A, ∃ x ∈ T, c = ZFSet.pair T x

/-- A finite family of nodes is concentrated at the given height. -/
def Level (s α : ZFSet.{u}) : Prop := ∀ c ∈ s, Lev c α

/-- The indicated ordinal bounds the heights of the marks. -/
def Bound (a α : ZFSet.{u}) : Prop := ∀ c ∈ a, LevLe c α

/-- A set of marks forms an antichain on each target tree. -/
def Apart (a : ZFSet.{u}) := ∀ c ∈ a, ∀ d ∈ a, NodeLe c d → c = d

/-- The labels of a family of nodes are first-order data. -/
theorem def_within : Definable2 V Within := by unfold Within; zfdef

/-- The node order is first-order. -/
theorem def_nodeLe : Definable2 V NodeLe := (pureDelta0_nodeLe 0 1).toDefinablePred

/-- The node height relation is first-order. -/
theorem def_lev : Definable2 V Lev := (pureDelta0_lev 0 1).toDefinablePred

/-- The node height bound is first-order. -/
theorem def_levLe : Definable2 V LevLe := (pureDelta0_levLe 0 1).toDefinablePred

/-- The refinement relation for sets of nodes is first-order. -/
theorem def_above : Definable2 V Above := (pureDelta0_above 0 1).toDefinablePred

/-- The condition on a set avoiding marked nodes is first-order. -/
theorem def_free : Definable2 V Free := (pureDelta0_free 0 1).toDefinablePred

/-- The common height relation is first-order. -/
theorem def_level : Definable2 V Level := by unfold Level; zfdef [def_lev]

/-- The common bound is first-order. -/
theorem def_bound : Definable2 V Bound := by unfold Bound; zfdef [def_levLe]

/-- The antichain property is first-order. -/
theorem def_apart : Definable1 V Apart := by unfold Apart; zfdef [def_nodeLe]

/-- The set of labels lies in the indicated family after refinement. -/
theorem Within.above (h : Within A s) (ht : t ⊆ nodes V) (hle : Above t s) : Within A t := by
  intro c hc
  obtain ⟨b, hb, hbc⟩ := hle _ hc
  obtain ⟨T, hT, x, _, rfl⟩ := h _ hb
  obtain ⟨S, _, y, hy, rfl⟩ := mem_nodes.mp (ht hc)
  obtain ⟨rfl, -⟩ := nodeLe_pair.mp hbc
  exact ⟨_, hT, _, hy, rfl⟩

/-- Tree labels from the designated family give nodes in any model
containing the family as Souslin trees. -/
theorem Within.nodes (h : Within A s) (ha : A ⊆ trees V) : s ⊆ TreePoset.nodes V := by
  intro c hc
  obtain ⟨T, hT, x, hx, rfl⟩ := h _ hc
  exact pair_mem_nodes.mpr ⟨ha hT, hx⟩

/-- A fixed finite set of nodes remains admissible. -/
theorem Within.finite (h : Within A s) (ha : A ⊆ trees W) (hs : s ∈ fins V) : s ∈ fins W :=
  mem_fins.mpr ⟨h.nodes ha, (mem_fins.mp hs).2⟩

/-- Bounds can be increased. -/
theorem Bound.raise (h : Bound a α) (hs : α ⊆ β) : Bound a β :=
  fun c hc ↦ (h c hc).mono hs

/-- A level is also a bound. -/
theorem Level.bound (h : Level a α) : Bound a α := fun c hc ↦ (h c hc).le

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The pattern forcing preserves the Souslin trees to be destroyed. -/
structure Sound (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : Prop where
  /-- The family is a set in the model. -/
  mem : A ∈ M.carrier
  /-- All targets are Souslin trees. -/
  trees : A ⊆ TreePoset.trees M.carrier
  /-- The pattern order is ccc. -/
  ccc : HasCCC M.carrier P
  /-- All the targets remain Souslin. -/
  survives : ∀ G, ∀ hg : IsGeneric P G, A ⊆ TreePoset.trees (M.extend _ hg).carrier

end TopologyByExample.Forcing.CaptureMarks
