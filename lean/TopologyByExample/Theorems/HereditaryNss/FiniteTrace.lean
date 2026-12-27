/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Test
public import TopologyByExample.Theorems.HereditaryNss.Clopen
public import TopologyByExample.Theorems.HereditaryNss.Component
import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.GroupTheory.Subgroup.Center

/-!
# Finite intersections with the central kernel

Inside a compact central subgroup with trivial identity component every
neighbourhood contains an open subgroup. It is closed and normal in the
ambient group, so the local test isolates the identity in the intersection
with a closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [T2Space G] {K : Subgroup G}

/-- When a subgroup misses a profinite central kernel, its closure can
meet it only in a finite group. -/
theorem finite_trace (h : LocalTest G) (hk : IsCompact (K : Set G))
    (he : component K = ⊥) (hc : K ≤ Subgroup.center G) (D : Subgroup G)
    (hd : ∀ y ∈ D, y ∈ K → y = 1) :
    ((K : Set G) ∩ (D.topologicalClosure : Set G)).Finite := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨U, hu, ht⟩ := h D
  obtain ⟨V, hv, ho, h₁⟩ := mem_nhds_iff.mp hu
  have hsub : connectedComponent (1 : K) ⊆ K.subtype ⁻¹' V := by
    intro x hx
    have hy : (x : G) ∈ component K := ⟨x, hx, rfl⟩
    rw [he, Subgroup.mem_bot] at hy
    exact (show (x : G) ∈ V by rwa [hy])
  obtain ⟨L, hl⟩ := open_subgroup_inside (ho.preimage continuous_subtypeVal) hsub
  let N := L.toSubgroup.map K.subtype
  have hn : N ≤ K := by rintro _ ⟨x, -, rfl⟩; exact x.property
  have hnc : IsClosed (N : Set G) :=
    (L.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hnu : (N : Set G) ⊆ U := by
    rintro _ ⟨x, hx, rfl⟩
    exact hv (hl hx)
  have hi := ht N (Subgroup.normal_of_le_center (hn.trans hc)) hnc hnu
    (fun y hy hD ↦ hd y hD (hn hy))
  let P := K ⊓ D.topologicalClosure
  let f : P →* K := Subgroup.inclusion inf_le_left
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have hp : f ⁻¹' (L : Set K) = {(1 : P)} := by
    ext y
    constructor
    · exact fun hy ↦ Subtype.ext (hi y ⟨f y, hy, rfl⟩ y.property.2)
    · rintro rfl
      simp
  have hd : DiscreteTopology P := discreteTopology_of_isOpen_singleton_one
    (hp ▸ L.isOpen.preimage hf)
  have : CompactSpace P :=
    isCompact_iff_compactSpace.mp (hk.inter_right D.isClosed_topologicalClosure)
  have : Finite P := finite_of_compact_of_discrete
  exact Set.toFinite (P : Set G)

end TopologyByExample.HereditaryNss
