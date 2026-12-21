/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Incidences between three kinds of points

The last two kinds of points can be used in pairs to detect any open set
of the original space. A real line's worth of isolated points is attached
to every incident triple. Countably many isolated points can always be
discarded from an open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.TripleSpace

variable (X : Type) [TopologicalSpace X]

/-- A homeomorphism and a subset of its domain. -/
abbrev Mark := (X ≃ₜ X) × Set X

/-- A copy of a triple on which the two membership tests agree. -/
structure Edge where
  /-- The endpoint in the original space. -/
  x : X
  /-- The marker consisting of a homeomorphism and a subset. -/
  p : Mark X
  /-- The second marker. -/
  q : Set X
  /-- The index distinguishing copies of the same triple. -/
  t : ℝ
  /-- The two membership tests agree at the pullback of the endpoint. -/
  rel : p.1.symm x ∈ p.2 ↔ p.1.symm x ∈ q

/-- The original copy, two families of markers, and isolated copies of incidences. -/
inductive Space where
  | old (x : X)
  | left (p : Mark X)
  | right (q : Set X)
  | edge (a : Edge X)

open Space

variable {X}

/-- Incidences touching a point of a given set. -/
def hits (s : Set (Space X)) (a : Edge X) : Prop :=
  old a.x ∈ s ∨ left a.p ∈ s ∨ right a.q ∈ s

/-- Edges missing from a neighbourhood of at least one endpoint. -/
def missed (s : Set (Space X)) := {a : Edge X | hits s a ∧ edge a ∉ s}

/-- A basic open set omits only countably many edges at its endpoints. -/
def Basic (s : Set (Space X)) : Prop := IsOpen (old ⁻¹' s) ∧ (missed s).Countable

theorem Basic.inter {s u : Set (Space X)} (hs : Basic s) (hu : Basic u) : Basic (s ∩ u) := by
  refine ⟨hs.1.inter hu.1, (hs.2.union hu.2).mono ?_⟩
  rintro a ⟨ha, h⟩
  by_cases he : edge a ∈ s
  · exact Or.inr ⟨ha.imp And.right (Or.imp And.right And.right), fun hx ↦ h ⟨he, hx⟩⟩
  exact Or.inl ⟨ha.imp And.left (Or.imp And.left And.left), he⟩

instance : TopologicalSpace (Space X) where
  IsOpen s := ∀ y ∈ s, ∃ u, Basic u ∧ y ∈ u ∧ u ⊆ s
  isOpen_univ y hy := ⟨univ, ⟨isOpen_univ, by simp [missed]⟩, hy, subset_rfl⟩
  isOpen_inter s u hs hu y hy := by
    obtain ⟨A, hA, ha, hAs⟩ := hs y hy.1
    obtain ⟨B, hB, hb, hBu⟩ := hu y hy.2
    exact ⟨A ∩ B, hA.inter hB, ⟨ha, hb⟩, inter_subset_inter hAs hBu⟩
  isOpen_sUnion S hS y hy := by
    obtain ⟨s, hs, h⟩ := mem_sUnion.mp hy
    obtain ⟨A, hA, ha, hAs⟩ := hS s hs y h
    exact ⟨A, hA, ha, hAs.trans (subset_sUnion_of_mem hs)⟩

theorem Basic.isOpen {s : Set (Space X)} (hs : Basic s) : IsOpen s :=
  fun _ hy ↦ ⟨s, hs, hy, subset_rfl⟩

theorem basis {s : Set (Space X)} (hs : IsOpen s) {y : Space X} (hy : y ∈ s) :
    ∃ u, Basic u ∧ y ∈ u ∧ u ⊆ s := hs _ hy

end TopologyByExample.TripleSpace
