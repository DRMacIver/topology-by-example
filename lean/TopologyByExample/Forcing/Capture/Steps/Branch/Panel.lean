/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Family
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Requested
public import TopologyByExample.Forcing.Capture.Steps.Branch.Regions
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Indexing the guides for a tree

Guide η selects a node at level η and must also select the node
whose number is η, if there is one. To build it, choose an extension
of the latter node high enough to meet the first requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η k l n B D U S e : ZFSet.{u}}

open Capture.Trace (inhabited Large)

/-- The level filters stored in a record at index η. The rest of the
record can contain auxiliary data. -/
def guideAt (Ω U η : ZFSet.{u}) := restrict (apply U η) Ω

/-- Selecting a node forces selection of each of its predecessors. -/
theorem predecessor (L : Levels V Ω π) (A : Family V S B Ω π inhabited D)
    (hb : β ∈ Ω) (ha : α ∈ Ω) (hab : α ⊆ β) (hl : l ∈ ZFSet.omega)
    (hh : ({l} : ZFSet.{u}) ∈ apply D β) :
    ({down π β α l} : ZFSet.{u}) ∈ apply D α := by
  have hk := L.letter hb ha hab hl
  have hs : ({down π β α l} : ZFSet.{u}) ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨singleton_mem (trans omega_mem hk),
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hk⟩
  refine (A.lift_iff hb ha hab hs).mp ⟨_, hh, ?_⟩
  intro n hn
  rw [ZFSet.mem_singleton.mp hn]
  exact ZFSet.mem_singleton.mpr rfl

/-- Assign a distinct guide index to each node. -/
theorem exists_numbering (ho : Ω = aleph1In V) : HasInjectionIn V (nodes Ω) Ω := by
  subst Ω
  exact hasInjectionIn_infinite_ord_prod_omega aleph1In_mem isOrdinal_aleph1In
    omega_subset_aleph1In

/-- At index η the guide must select a node on level η and any node
numbered η. -/
def Selects (Ω e η D : ZFSet.{u}) :=
  (∃ k ∈ ZFSet.omega, ({k} : ZFSet.{u}) ∈ apply D η) ∧
    ∀ α ∈ Ω, ∀ l ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair α l) η ∈ e →
      ({l} : ZFSet.{u}) ∈ apply D α

/-- One prescribed node suffices to ensure both selection requirements. -/
theorem select_node (L : Levels V Ω π) (he : IsInjection (nodes Ω) Ω e) (hη : η ∈ Ω) :
    ∃ β ∈ Ω, ∃ l ∈ ZFSet.omega, ∀ D, Family V S B Ω π inhabited D →
      ({l} : ZFSet.{u}) ∈ apply D β → Selects Ω e η D := by
  by_cases h : ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair α k) η ∈ e
  · obtain ⟨α, ha, k, hk, hh⟩ := h
    obtain ⟨β, hb, hab, hηb⟩ := L.two ha hη
    obtain ⟨l, hl, hd⟩ := L.onto _ hb _ ha hab _ hk
    refine ⟨_, hb, _, hl, fun D A h' ↦ ⟨⟨_, L.letter hb hη hηb hl,
      predecessor L A hb hη hηb hl h'⟩, ?_⟩⟩
    intro γ hg n hn hx
    have h' := predecessor L A hb ha hab hl h'
    rw [hd] at h'
    have hm := he.apply_inj (node_iff.mpr ⟨ha, hk⟩) (node_iff.mpr ⟨hg, hn⟩)
      ((apply_eq_of_mem (isFunction_of_isFunc he.1) hh).trans
        (apply_eq_of_mem (isFunction_of_isFunc he.1) hx).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hm
    exact h'
  exact ⟨_, hη, _, ZFSet.omega_zero, fun _ _ hh ↦
    ⟨⟨_, ZFSet.omega_zero, hh⟩, fun _ ha _ hk he ↦ (h ⟨_, ha, _, hk, he⟩).elim⟩⟩

/-- The tree guides used to present the forcing. -/
structure Panel (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π S B U : ZFSet.{u}) : Prop where
  /-- The entire table is internal. -/
  mem : U ∈ V
  /-- Each record gives a coherent family. -/
  family : ∀ η ∈ Ω, Family V S B Ω π inhabited (guideAt Ω U η)
  /-- Each guide selects a node at its own level. -/
  principal : ∀ η ∈ Ω, ∃ k ∈ ZFSet.omega, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) η
  /-- All nodes are selected. -/
  covers : ∀ α ∈ Ω, ∀ k ∈ ZFSet.omega, ∃ η ∈ Ω, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) α

/-- Selection at each index gives coverage. -/
theorem panel_of (he : IsInjection (nodes Ω) Ω e) (hu : U ∈ V)
    (hf : ∀ η ∈ Ω, Family V S B Ω π inhabited (guideAt Ω U η))
    (hs : ∀ η ∈ Ω, Selects Ω e η (guideAt Ω U η)) : Panel V Ω π S B U := by
  refine ⟨hu, hf, fun _ h ↦ (hs _ h).1, ?_⟩
  intro α ha k hk
  have hn := node_iff.mpr ⟨ha, hk⟩
  have hη := apply_mem_codomain he.1 hn
  exact ⟨_, hη, (hs _ hη).2 _ ha _ hk (pair_apply_mem_of_isFunc he.1 hn)⟩

/-- A guide is principal at every level below its index. -/
theorem Panel.earlier (A : Panel V Ω π S B U) (L : Levels V Ω π)
    (hη : η ∈ Ω) (ha : α ∈ Ω) (hh : η ∉ α) :
    ∃ k ∈ ZFSet.omega, ({k} : ZFSet.{u}) ∈ apply (guideAt Ω U η) α := by
  have he : α ⊆ η := ((L.ord hη).mem_or_subset (L.ord ha)).resolve_left hh
  obtain ⟨l, hl, hs⟩ := A.principal _ hη
  exact ⟨_, L.letter hη ha he hl, predecessor L (A.family _ hη) hη ha he hl hs⟩

end TopologyByExample.Forcing.CaptureBranch
