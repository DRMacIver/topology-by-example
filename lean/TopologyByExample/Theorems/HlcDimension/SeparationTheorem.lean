/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.LocalCuts
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.TypeStar

/-!
# Countable separators in hereditarily locally connected spaces

Combine the simultaneous deletion argument with the local cut theorem.
This gives the separation theorem of Nishiura and Tymchatyn in the
form of an open set with countable frontier separating the two
closed connected sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

variable [MetrizableSpace X] [SecondCountableTopology X] [LocallyConnectedSpace X]

/-- A pair of disjoint closed connected sets in a second-countable
metrizable locally connected space whose connected subspaces are
all locally connected admits a countable closed separator. -/
theorem Hereditary.separate (h : Hereditary X) (ha : IsConnected A)
    (hb : IsConnected B) (ha' : IsClosed A) (hb' : IsClosed B) (hd : Disjoint A B) :
    ∃ U : Set X, OpenSide U ∧ A ⊆ U ∧ Disjoint (closure U) B := by
  let _ := metrizableSpaceMetric X
  by_contra hn
  obtain ⟨T, hc, ht, hp⟩ := h.no_cuts_of_failure ha hb ha' hb' hd hn
  have : ConnectedSpace T := isConnected_iff_connectedSpace.mp hc
  have : Nontrivial T := ht.coe_sort
  exact (h.subspace T).local_cut hp

/-- The family of all closed connected sets witnesses the countable
separation property. -/
theorem Hereditary.basis (h : Hereditary X) :
    SeparatorBasis {K : Set X | IsClosed K ∧ IsConnected K} := by
  refine ⟨fun _ hk ↦ hk.1, ?_, fun _ ha _ hb ↦ h.separate ha.2 hb.2 ha.1 hb.1⟩
  intro x V hv hx
  obtain ⟨U, hu, hc, hs, he⟩ := shrink_point hv hx
  exact ⟨closure U, ⟨isClosed_closure, hc.closure⟩, interior_maximal subset_closure hu hs, he⟩

end TopologyByExample.HlcDimension
