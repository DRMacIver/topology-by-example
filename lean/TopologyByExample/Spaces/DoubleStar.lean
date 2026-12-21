/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Basic.Real.Basic

/-!
# A star with terminal points and doubled fibres

Each arm has its own terminal point in addition to the edge to the centre.
Every point has two indistinguishable copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DoubleStar

/-- The four kinds of positions in the star. -/
inductive Point
  /-- The central vertex. -/
  | hub
  /-- An outer vertex. -/
  | leaf (r : ℝ)
  /-- An edge between the centre and an outer vertex. -/
  | edge (r : ℝ)
  /-- A point attached only to the corresponding outer vertex. -/
  | tip (r : ℝ)

open Point

/-- A position and a choice of copy. -/
structure Space where
  /-- The position. -/
  val : Point
  /-- Which copy. -/
  copy : Bool

instance : Nonempty Space := ⟨⟨hub, false⟩⟩

/-- The upward relation, including equality. -/
def Above : Point → Point → Prop
  | hub, edge _ => True
  | leaf r, edge s | leaf r, tip s => r = s
  | p, q => p = q

theorem above_refl (p : Point) : Above p p := by cases p <;> simp [Above]

theorem above_trans {p q r : Point} (h : Above p q) (g : Above q r) : Above p r := by
  cases p <;> cases q <;> cases r <;> simp_all [Above]

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ y : Space, Above x.val y.val → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hv x hx y h := ⟨hu x hx.1 y h, hv x hx.2 y h⟩
  isOpen_sUnion _ hs x hx y h := by
    obtain ⟨U, hu, hx⟩ := hx
    exact ⟨U, hu, hs U hu x hx y h⟩

instance : AlexandrovDiscrete Space where
  isOpen_sInter _ hs x hx y h U hu := hs U hu x (hx U hu) y h

/-- The least neighbourhood of either copy of a position. -/
def star (p : Point) : Set Space := {x | Above p x.val}

theorem star_open (p : Point) : IsOpen (star p) :=
  fun _ h _ g ↦ above_trans h g

theorem mem_star (x : Space) : x ∈ star x.val := above_refl _

theorem star_sub {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    star x.val ⊆ U := fun y h ↦ hu x hx y h

theorem spec_iff {x y : Space} : y ⤳ x ↔ Above x.val y.val :=
  ⟨fun h ↦ h.mem_open (star_open _) (mem_star x),
    fun h ↦ specializes_iff_forall_open.mpr fun _ hu hx ↦ hu x hx y h⟩

end TopologyByExample.DoubleStar
