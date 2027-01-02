/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.AllRows
public import TopologyByExample.Theorems.Transversal.Character
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# Network criteria for cofinite capture of every row

The local network need only work on the countable set of points
that occur in the rows together with their limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} [TopologicalSpace X] {x : X}

theorem allRowsAt_of_network
    (h : ∀ D : Set X, D.Countable → x ∈ D →
      ∃ L : Set (Set X), L.Countable ∧ NetworkOn x D L) :
    AllRowsAt x := by
  apply allRowsAt_iff_disjoint.mpr
  intro s hs hd ht
  obtain ⟨L, hl, hw⟩ := h _ ((countable_iUnion fun i ↦ (hs i).1).insert x)
    (mem_insert _ _)
  exact ht.of_network hs hd (fun i ↦ (subset_iUnion s i).trans (subset_insert _ _)) hl hw

theorem allRowsAt_of_countable_subspaces
    (h : ∀ D : Set X, D.Countable → CountableCsStar D) (x : X) :
    AllRowsAt x :=
  allRowsAt_of_network fun D hc hx ↦ networkOn_of_subspace hx (h D hc)

theorem allRowsAt_of_csStar (h : CountableCsStar X) (x : X) : AllRowsAt x := by
  obtain ⟨L, hl, hw⟩ := h x
  exact allRowsAt_of_network fun _ _ _ ↦
    ⟨L, hl, fun U hu hx A _ hi hc ↦ hw U hu hx A hi hc⟩

end TopologyByExample.Alpha.Transversal
