/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Space
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof

/-!
# Controlling closure on the set of centres

The union of the cells assigned to a neighbourhood of a centre is itself a
neighbourhood in the larger space. Disjoint sets of centres have disjoint
unions of cells, so taking closures on the larger side adds no new centres
over a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The union of cells assigned to a set of centres. -/
def region (U : Set X) : Set (Space T) := (ports T.leaf).region U

theorem region_disjoint {U V : Set X} (h : Disjoint U V) :
    Disjoint (region T U) (region T V) := (ports T.leaf).disjoint h

variable [TopologicalSpace X]

theorem region_nhds (h : Realizes T) {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    region T U ∈ 𝓝 (embed T x) := by
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp hu
  rw [nhds_eq]
  exact mem_of_superset ((supply T).track_mem x k)
    (((supply T).tiles x k).support.trans ((ports T.leaf).monotone hk))

theorem closure_region (h : Realizes T) (U : Set X) :
    embed T ⁻¹' closure (region T U) ⊆ closure U := by
  intro x hx
  by_contra hn
  have hd := region_disjoint T disjoint_compl_left (U := Uᶜ) (V := U)
  obtain ⟨y, hy, hyu⟩ := mem_closure_iff_nhds.mp hx _
    (region_nhds T h (mem_interior_iff_mem_nhds.mp (by rw [interior_compl]; exact hn)))
  exact disjoint_left.mp hd hy hyu

/-- Countable basic sets preclude almost hereditary Lindelöfness for an
uncountable input. -/
theorem countable_of_almost (h : Realizes T)
    (hs : ∀ x : X, ∃ U ∈ 𝓝 x, (closure U).Countable)
    (ha : AlmostHereditarilyLindelof (Space T)) : Countable X := by
  choose U hu hc using hs
  let W x := interior (region T (U x))
  have hw x : embed T x ∈ W x := mem_interior_iff_mem_nhds.mpr
    (region_nhds T h (hu x))
  obtain ⟨S, hs, hh⟩ := ha.elim W (fun _ ↦ isOpen_interior)
  refine countable_univ_iff.mp ((hs.biUnion fun i _ ↦ hc i).mono fun x _ ↦ ?_)
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hh (mem_iUnion.mpr ⟨x, hw x⟩))
  exact mem_iUnion₂.mpr ⟨i, hi, closure_region T h _ (closure_mono interior_subset hx)⟩

end TopologyByExample.HalfLineBridges
