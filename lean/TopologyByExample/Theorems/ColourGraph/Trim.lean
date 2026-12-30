/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Rectangles
public import TopologyByExample.Theorems.ColourGraph.Stable
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Separation away from exceptional horizontal points

Order the two lists of rectangles alternately. From each rectangle
subtract the closed rectangles belonging to earlier entries on the
opposite side. This separates the two sides over the stable points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable {g} (s : g.Side A B) (t : g.Side B A)

namespace Side

/-- Close both factors of a rectangle. -/
def thick (n : ℕ) := g.rect (closure (s.H n)) (closure (s.K n))

/-- The enlarged rectangle is closed. -/
theorem closed_thick (n : ℕ) : IsClosed (s.thick n) :=
  g.rect_closed isClosed_closure isClosed_closure

/-- The enlarged rectangle contains the original. -/
theorem subset_thick {n : ℕ} : g.rect (s.H n) (s.K n) ⊆ s.thick n :=
  fun _ hx ↦ ⟨subset_closure hx.1,subset_closure hx.2⟩

/-- An open set on one side obtained by subtracting a finite list of
closed rectangles from each member of the cover. -/
def trim (F : ℕ → Set ℕ) :=
  ⋃ n, g.rect (s.H n) (s.K n) \ ⋃ m ∈ F n, t.thick m

/-- Finite subtraction preserves openness. -/
theorem trim_open {F : ℕ → Set ℕ} (hf : ∀ n, (F n).Finite) : IsOpen (s.trim t F) :=
  isOpen_iUnion fun n ↦ (g.rect_open (s.horizontal n) (s.vertical n)).sdiff
    ((hf n).isClosed_biUnion fun m _ ↦ t.closed_thick m)

/-- The trimmed cover contains the required points whenever the tests
on the opposite side are stable. -/
theorem trim_mem {x : X} (hx : x ∈ A) (h : g.base x ∈ stable t.H) (F : ℕ → Set ℕ) :
    x ∈ s.trim t F := by
  obtain ⟨n,hn⟩ := s.cover x hx
  refine mem_iUnion.mpr ⟨n,hn,fun he ↦ ?_⟩
  obtain ⟨m,-,hm⟩ := mem_iUnion₂.mp he
  exact t.avoid x hx m (stable.mem h m hm.1) hm.2

/-- Trimming in alternating order gives disjoint open sets. -/
theorem trim_disjoint : Disjoint (s.trim t Iio) (t.trim s Iic) := by
  refine disjoint_left.mpr fun x ha hb ↦ ?_
  obtain ⟨n,hn,hn'⟩ := mem_iUnion.mp ha
  obtain ⟨m,hm,hm'⟩ := mem_iUnion.mp hb
  rcases lt_or_ge m n with h | h
  · exact hn' (mem_iUnion₂.mpr ⟨m,h,t.subset_thick hm⟩)
  exact hm' (mem_iUnion₂.mpr ⟨n,h,s.subset_thick hn⟩)

end Side

end GraphMap

end TopologyByExample.ColourGraph
