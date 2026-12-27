/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.WeakPackets
public import TopologyByExample.Theorems.ConnectedCuts.CutMap
public import Mathlib.Logic.Relation

/-!
# Endpoint networks and simultaneous test potentials

Different points can represent a single vertex. Components are generated
by the prescribed identifications and the labelled edges. A simultaneous
test potential records a continuous binary potential for each full test,
constant on every set of representatives of the same vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

/-- Labelled edges and identifications of representatives. -/
structure Network (X I : Type*) where
  /-- Left endpoint. -/
  p : I → X
  /-- Right endpoint. -/
  q : I → X
  /-- Edge label. -/
  tag : I → V
  /-- Each label occurs on at most one edge. -/
  inj : Injective tag
  /-- Points representing the same vertex must have equal values. -/
  tie : X → X → Prop

namespace Network

variable (d : Network X I)

/-- A generating step of connectivity. -/
def step (x y : X) : Prop := d.tie x y ∨ ∃ i, x = d.p i ∧ y = d.q i

/-- Belonging to the same combinatorial component. -/
abbrev Linked := Relation.EqvGen d.step

theorem linked_edge (i : I) : d.Linked (d.p i) (d.q i) :=
  .rel _ _ (.inr ⟨i, rfl, rfl⟩)

/-- The component of a representative. -/
def part (x : X) : Set X := {y | d.Linked x y}

/-- The components selected by a set of root representatives. -/
def selected (R : Set X) : Set X := ⋃ r ∈ R, d.part r

/-- Labels of edges in the selected components. -/
def labels (R : Set X) : Set V := d.tag '' (d.p ⁻¹' d.selected R)

/-- A representative chosen in each component. -/
def root (x : X) : X := Quotient.out (Quotient.mk (Relation.EqvGen.setoid d.step) x)

theorem root_linked (x : X) : d.Linked (d.root x) x :=
  Quotient.mk_out (s := Relation.EqvGen.setoid d.step) x

theorem root_eq {x y : X} (h : d.Linked x y) : d.root x = d.root y :=
  congrArg Quotient.out (@Quotient.sound _ (Relation.EqvGen.setoid d.step) x y h)

/-- A potential respects prescribed vertex identifications. -/
def Agrees (g : X → Scalar) : Prop := ∀ x y, d.tie x y → g x = g y

/-- The cut of a potential, in the given edge enumeration. -/
def cuts (g : X → Scalar) (i : I) : Scalar := g (d.p i) + g (d.q i)

variable [TopologicalSpace X]

/-- The zero-cut kernel is constant among the continuous potentials. -/
def Kernel : Prop := ∀ g : X → Scalar, Continuous g → d.Agrees g →
  d.cuts g = 0 → ∀ x y, g x = g y

/-- Each test has a continuous binary potential realizing its edge labels. -/
def Carries : Prop := ∀ h ∈ fullSubgroup V, ∃ g : X → Scalar, Continuous g ∧
  d.Agrees g ∧ ∀ i, d.cuts g i = h (d.tag i)

/-- Simultaneous choice of all test potentials. -/
structure Potentials where
  /-- Values at a point, indexed by all tests. -/
  v : X → Responses
  /-- Continuity in the actual endpoint space. -/
  cont : Continuous v
  /-- Compatibility with identified representatives. -/
  agree : ∀ x y, d.tie x y → v x = v y
  /-- Edge equations. -/
  edge : ∀ i, v (d.p i) + v (d.q i) = reply (Finsupp.single (d.tag i) 1)

variable {d}

theorem Carries.potentials (h : d.Carries) : Nonempty d.Potentials := by
  choose g hg ha he using fun h' : ↥(fullSubgroup V) ↦ h h'.val h'.property
  refine ⟨⟨fun x u ↦ g u x, continuous_pi hg, fun x y h ↦ funext fun u ↦ ha u x y h,
    fun i ↦ ?_⟩⟩
  rw [reply_single]
  exact funext fun u ↦ he u i

end Network

end TopologyByExample.ConnectedCuts.Boolean
