/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.FreeBranches.Tags
public import TopologyByExample.Forcing.Orbit.Flips
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Combining the relations on a family of finite changes of a branch

A vertex records the level and all bits through that level. On coinciding
vertices the two relations must agree on predecessors and on the existence
of common upper bounds for finite sets of earlier or current levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitFree

open TransitiveModel Orbit

/-- The label assigned by the ground numbering to one node of a shifted branch. -/
@[expose] def vertex (A j g ξ : ZFSet.{u}) : ZFSet.{u} :=
  apply j (ZFSet.pair ξ (add A g ∩ insert ξ ξ))

/-- The test at the largest level of a finite list. -/
abbrev Upper := FreeBranches.Bound.{u}

/-- The union of the copies of the relations carried by the permitted shifts. -/
@[expose] def amalgam (V : Set ZFSet.{u}) [TransitiveModel V] (A C j S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C ∧
    ∃ α ∈ aleph1In V, ∃ β ∈ aleph1In V,
      x = vertex A j g α ∧ y = vertex A j g β ∧ ZFSet.pair α β ∈ apply S g)
    (aleph1In V) (aleph1In V)

/-- The graph of a single branch in the numbered tree. -/
@[expose] def embedding (V : Set ZFSet.{u}) [TransitiveModel V] (A j g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun α x ↦ x = vertex A j g α) (aleph1In V) (aleph1In V)

/-- Hypotheses on the numbering and on the tests of the assigned relations. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] (A C j S : ZFSet.{u}) : Prop where
  /-- The reference branch. -/
  branch : A ∈ V
  /-- The allowed positions for changes. -/
  club : C ∈ V
  /-- The numbering. -/
  code : j ∈ V
  /-- The family of relations. -/
  rel : S ∈ V
  /-- All vertices have labels in the prescribed set. -/
  value : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ α ∈ aleph1In V, vertex A j g α ∈ aleph1In V
  /-- The label determines the whole node. -/
  inj : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ h ∈ finSubsetsIn V (aleph1In V),
    ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, vertex A j g α = vertex A j h β →
      ZFSet.pair α (add A g ∩ insert α α) = ZFSet.pair β (add A h ∩ insert β β)
  /-- Labels increase along branches. -/
  inc : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β →
    vertex A j g α ∈ vertex A j g β
  /-- Each permitted shift carries a thin relation. -/
  thin : ∀ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C → FreePoset.Thin V (apply S g)
  /-- The incoming edges are determined by the common prefix. -/
  edge : ∀ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C → ∀ h ∈ finSubsetsIn V (aleph1In V), h ⊆ C →
    ∀ β ∈ aleph1In V, ZFSet.pair β (add A g ∩ insert β β) = ZFSet.pair β (add A h ∩ insert β β) →
      ∀ α ∈ β, ZFSet.pair α β ∈ apply S g → ZFSet.pair α β ∈ apply S h
  /-- The existence of an upper bound, even one beyond the common prefix, agrees. -/
  upper : ∀ g ∈ finSubsetsIn V (aleph1In V), g ⊆ C → ∀ h ∈ finSubsetsIn V (aleph1In V), h ⊆ C →
    ∀ β ∈ aleph1In V, ZFSet.pair β (add A g ∩ insert β β) = ZFSet.pair β (add A h ∩ insert β β) →
      ∀ t ∈ finSubsetsIn V (aleph1In V), t ⊆ insert β β →
        Upper (aleph1In V) (apply S g) t → Upper (aleph1In V) (apply S h) t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C j S g : ZFSet.{u}}

theorem amalgam_mem (ha : A ∈ V) (hc : C ∈ V) (hj : j ∈ V) (hs : S ∈ V) :
    amalgam V A C j S ∈ V := by
  have hw := aleph1In_mem (M := V)
  have hf := finSubsetsIn_mem hw
  refine pairSep_mem ?_ hw hw
  unfold vertex add
  zfdef [LabelCovers.def_sdiff (V := V)] <;> exact LabelCovers.closed_sdiff

theorem embedding_mem (ha : A ∈ V) (hj : j ∈ V) (hg : g ∈ V) :
    embedding V A j g ∈ V := by
  refine pairSep_mem ?_ aleph1In_mem aleph1In_mem
  have h := add_mem ha hg
  unfold vertex
  zfdef

end TopologyByExample.Forcing.OrbitFree
