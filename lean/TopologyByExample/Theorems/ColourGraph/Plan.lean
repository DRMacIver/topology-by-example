/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Coordinates
public import Mathlib.Topology.GDelta.Basic

/-!
# Adjoining a clopen neighbourhood of a nowhere dense set

A bit can be made positive on a nowhere dense set and zero outside
a prescribed open neighbourhood. Elsewhere it retains a reserved
independent value. We use one bit per request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

/-- The available data at each stage of the construction. -/
structure Plan (I J X : Type) [LinearOrder J] where
  /-- A fixed initial family of tests. -/
  initial : I → X → Bool
  /-- The values reserved before imposing open set constraints. -/
  raw : J → X → Bool
  /-- The altered tests. -/
  bit : J → X → Bool
  /-- The open set in which this bit can be positive. -/
  region : J → Set X
  /-- The exceptional set on which the bit is forced to be positive. -/
  exceptional : J → Set X
  /-- Openness is tested in the earlier topology. -/
  open_region : ∀ j, IsOpen[stage initial bit (Iio j)] (region j)
  /-- The exception set is nowhere dense in that same topology. -/
  thin : ∀ j, @IsNowhereDense X (stage initial bit (Iio j)) (exceptional j)
  /-- Exceptional points are inside the specified open set. -/
  inside : ∀ j, exceptional j ⊆ region j
  /-- On the open set only exceptional points override the raw value. -/
  rule : ∀ j x, bit j x = true ↔ x ∈ exceptional j ∨ (x ∈ region j ∧ raw j x = true)

namespace Plan

variable (D : Plan I J X)

/-- The topology on any active set of tests. -/
@[instance_reducible] def topology (L : Set J) : TopologicalSpace X :=
  stage D.initial D.bit L

/-- A positive answer implies membership in the permitted region. -/
theorem mem_region {j : J} {x : X} (h : D.bit j x = true) : x ∈ D.region j :=
  ((D.rule j x).mp h).elim (fun he ↦ D.inside j he) And.left

/-- The reserved value is read correctly outside the exceptional set
as long as a positive answer is only requested inside the region. -/
theorem bit_eq {j : J} {x : X} (he : x ∉ D.exceptional j)
    (hr : D.raw j x = true → x ∈ D.region j) : D.bit j x = D.raw j x := by
  have hf : D.bit j x = true ↔ D.raw j x = true :=
    (D.rule j x).trans ⟨fun h ↦ (h.resolve_left he).2,fun h ↦ Or.inr ⟨hr h,h⟩⟩
  cases hb : D.raw j x
  · exact Bool.eq_false_iff.mpr fun h ↦ Bool.false_ne_true (hb.symm.trans (hf.mp h))
  exact hf.mpr hb

end Plan

/-- A request is eligible in a topology if it specifies a nowhere dense
set and an open neighbourhood of that set. -/
def Eligible (τ : TopologicalSpace X) (p : Set X × Set X) : Prop :=
  @IsNowhereDense X τ p.1 ∧ IsOpen[τ] p.2 ∧ p.1 ⊆ p.2

open scoped Classical in
/-- Before a request is eligible, its bit is left unchanged. -/
def requestAt (τ : TopologicalSpace X) (p : Set X × Set X) : Set X × Set X :=
  if Eligible τ p then p else (∅,univ)

/-- The replacement request meets the topological requirements. -/
theorem eligible_request (τ : TopologicalSpace X) (p : Set X × Set X) :
    Eligible τ (requestAt τ p) := by
  let := τ
  unfold requestAt
  split
  · assumption
  exact ⟨by simp [IsNowhereDense],isOpen_univ,empty_subset _⟩

end TopologyByExample.ColourGraph
