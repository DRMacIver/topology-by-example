/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Layout

/-!
# Countable compact neighbourhoods with a last point

This is the input to the construction of a basis by disjoint tails. Each
point has a countable compact open patch in which it has highest rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

/-- A compact open neighbourhood of each point, containing otherwise only
lower points of a well-founded relation. -/
structure Roots (X : Type) [TopologicalSpace X] where
  /-- Lower rank. -/
  lower : X → X → Prop
  /-- Well-foundedness of the chosen ranks. -/
  wf : WellFounded lower
  /-- The initial neighbourhoods. -/
  patch : X → Set X
  /-- A patch is a neighbourhood of its own point. -/
  mem : ∀ x, x ∈ patch x
  /-- Openness. -/
  open_patch : ∀ x, IsOpen (patch x)
  /-- Compactness. -/
  compact : ∀ x, IsCompact (patch x)
  /-- Countability. -/
  countable : ∀ x, (patch x).Countable
  /-- The remaining points have smaller rank. -/
  before : ∀ x, ∀ y ∈ patch x, y ≠ x → lower y x

namespace Roots

variable {X : Type} [TopologicalSpace X]

/-- An indexed neighbourhood basis consisting of compact open sets. -/
structure Row (x : X) where
  /-- Basic sets. -/
  K : ℕ → Set X
  /-- Membership of the central point. -/
  mem : ∀ n, x ∈ K n
  /-- Openness. -/
  opened : ∀ n, IsOpen (K n)
  /-- Compactness. -/
  compact : ∀ n, IsCompact (K n)
  /-- Refinement of every neighbourhood. -/
  refine : ∀ U ∈ 𝓝 x, ∃ n, K n ⊆ U

theorem Row.basis {x : X} (r : Row x) :
    (𝓝 x).HasBasis (fun _ : ℕ ↦ True) r.K := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨n, hn⟩ := r.refine U hu
    exact ⟨n, trivial, hn⟩
  rintro ⟨n, -, hn⟩
  exact mem_of_superset ((r.opened n).mem_nhds (r.mem n)) hn

/-- The isolated points will be the leaves. -/
def leaves (X : Type) [TopologicalSpace X] : Set X := {x | IsOpen ({x} : Set X)}

/-- Earlier basis data available at a stage. -/
abbrev Earlier (R : Roots X) (x : X) := ∀ y, R.lower y x → Row y

end Roots

end TopologyByExample.HalfLineBridges
