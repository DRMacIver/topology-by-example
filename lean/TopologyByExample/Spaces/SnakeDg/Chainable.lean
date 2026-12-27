/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Directed
public import Mathlib.Topology.Connected.Basic
import Mathlib.Tactic.TypeStar

/-!
# Chainability from a directed family of projections

Chainability and connectedness pass from the common target to a compact
space separated by a directed family of continuous surjections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter

/-- Every finite open cover has an open refinement indexed by a
nonempty finite chain, with consecutive links intersecting. -/
def Chainable (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
      ∀ i j : Fin m, (U i ∩ U j).Nonempty ↔ i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1

namespace System

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {ι : Type*} [Nonempty ι] [SemilatticeSup ι]
variable [CompactSpace X] [Nonempty X] [T2Space Y] {f : ι → C(X, Y)} (h : System f)

include h

theorem chainable (hc : Chainable Y) : Chainable X := by
  intro k W hw hwc
  obtain ⟨i, V, hv, hvc, hs⟩ := h.refine W hw hwc
  obtain ⟨m, U, hm, hu, huc, ht⟩ := hc k V hv hvc
  refine ⟨m, fun j ↦ f i ⁻¹' U j, hm, ?_, ?_, ?_⟩
  · intro j
    obtain ⟨ho, hn, a, ha⟩ := hu j
    exact ⟨ho.preimage (f i).continuous, hn.preimage (h.onto i),
      a, (preimage_mono ha).trans (hs a)⟩
  · rw [← preimage_iUnion, huc, preimage_univ]
  · intro j k
    rw [← preimage_inter, ← ht]
    exact ⟨fun ⟨x, hx⟩ ↦ ⟨f i x, hx⟩, fun e ↦ e.preimage (h.onto i)⟩

theorem connected [ConnectedSpace Y] : ConnectedSpace X := by
  apply connectedSpace_iff_univ.mpr
  refine ⟨univ_nonempty, isPreconnected_closed_iff.mpr ?_⟩
  rintro A B ha hb hs ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hn
  let W : Bool → Set X := fun i ↦ if i then Aᶜ else Bᶜ
  have hw (i) : IsOpen (W i) := by
    cases i
    · exact hb.isOpen_compl
    · exact ha.isOpen_compl
  have he : ⋃ i, W i = univ := by
    refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    by_cases hz : z ∈ A
    · exact ⟨false, fun h ↦ hn ⟨z, trivial, hz, h⟩⟩
    · exact ⟨true, hz⟩
  obtain ⟨i, hi⟩ := h.small W hw he
  obtain ⟨q, -, ⟨z, hz, hz'⟩, w, hw, hw'⟩ := isPreconnected_closed_iff.mp
    (isPreconnected_univ (α := Y)) _ _ ((f i).continuous.isClosedMap A ha)
      ((f i).continuous.isClosedMap B hb) (by
        intro t _
        obtain ⟨u, rfl⟩ := h.onto i t
        exact (hs (mem_univ u)).imp (fun hu ↦ ⟨u, hu, rfl⟩) (fun hu ↦ ⟨u, hu, rfl⟩))
      ⟨_, trivial, x, hx, rfl⟩ ⟨_, trivial, y, hy, rfl⟩
  obtain ⟨b, hq⟩ := hi q
  cases b
  · exact hq (a := w) hw' hw
  · exact hq (a := z) hz' hz

end System

end TopologyByExample.SnakeDg
