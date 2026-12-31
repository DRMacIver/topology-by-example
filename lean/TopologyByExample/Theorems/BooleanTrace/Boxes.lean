/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Basic
import Mathlib.Topology.Constructions

/-!
# Finite products of ultrafilter traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

namespace System

variable {A X : Type*} (s : System A X) {n : ℕ}

/-- A rectangle of tests on the original set. -/
def box (D : Fin n → Set A) : Set (Fin n → A) := univ.pi D

/-- The rectangle of traces. -/
def rectangle (D : Fin n → Set A) : Set (Fin n → s.Space) :=
  univ.pi (fun i ↦ s.trace (D i))

/-- Products of the trace bases form a basis of every finite power. -/
theorem exists_rectangle {W : Set (Fin n → s.Space)} (ho : IsOpen W)
    {t : Fin n → s.Space} (ht : t ∈ W) :
    ∃ D : Fin n → Set A, (∀ i, s.good (D i)) ∧ t ∈ s.rectangle D ∧ s.rectangle D ⊆ W := by
  obtain ⟨V, hv, hs⟩ := isOpen_pi_iff'.mp ho t ht
  choose D hg hm hd using fun i ↦ s.isOpen_iff.mp (hv i).1 _ (hv i).2
  exact ⟨D, hg, (fun i _ ↦ hm i), fun _ hy ↦ hs fun i hi ↦ hd i (hy i hi)⟩

/-- A family of open sets in a power can be indexed more finely by
the rectangles it contains, retaining the original labels. -/
def Labels {I : Type*} (U : I → Set (Fin n → s.Space)) :=
  {p : I × (Fin n → Set A) // (∀ i, s.good (p.2 i)) ∧ s.rectangle p.2 ⊆ U p.1}

variable {s : System A X} {I : Type*} {U : I → Set (Fin n → s.Space)}

/-- The original index for a rectangle. -/
def Labels.index (p : s.Labels U) : I := p.val.1

/-- The tests defining a rectangle. -/
def Labels.tests (p : s.Labels U) : Fin n → Set A := p.val.2

/-- Each side is an admissible test. -/
theorem Labels.good (p : s.Labels U) (i) : s.good (p.tests i) := p.property.1 i

/-- Passing to rectangles refines the family. -/
theorem Labels.subset (p : s.Labels U) : s.rectangle p.tests ⊆ U p.index := p.property.2

/-- This refinement covers the same points as the original open family. -/
theorem exists_label (ho : ∀ i, IsOpen (U i)) {t : Fin n → s.Space} (ht : ∃ i, t ∈ U i) :
    ∃ p : s.Labels U, t ∈ s.rectangle p.tests := by
  obtain ⟨i, hi⟩ := ht
  obtain ⟨D, hg, hm, hs⟩ := s.exists_rectangle (ho i) hi
  exact ⟨⟨(i, D), hg, hs⟩, hm⟩

end System

end TopologyByExample.BooleanTrace
