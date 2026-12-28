/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Topology.Connected.LocallyConnected

/-!
# A metric fan with a second limit

An extra point sees all the isolated points of the fan and has a
neighbourhood missing the vertex. The result is compact, superconnected
and submaximal. The fan remains open, so local connectedness fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MetricFanCap

open MetricFan

/-- The fan and one additional point. -/
inductive Space
  /-- The added limit. -/
  | apex
  /-- A point of the original fan. -/
  | base (x : MetricFan)
deriving Countable

open Space

instance : Nonempty Space := ⟨apex⟩

instance : Nontrivial Space := ⟨apex, base vertex, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (apex ∈ U → ∀ x ≠ vertex, base x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun h x hx ↦ ⟨hu.2 h.1 x hx, hv.2 h.2 x hx⟩⟩
  isOpen_sUnion _ hu := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion]
      exact isOpen_iUnion fun U ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun h ↦ (hu _ h).1
    intro h x hx
    obtain ⟨U, hU, ha⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨U, hU, (hu U hU).2 ha x hx⟩

theorem embedding : IsOpenEmbedding base := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (fun _ _ h ↦ base.inj h) fun V hv ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective base from fun _ _ h ↦ base.inj h)]
  simp

theorem open_nonvertex {x : MetricFan} (h : x ≠ vertex) : IsOpen ({x} : Set MetricFan) :=
  MetricFan.isOpen_iff.mpr fun hv ↦ (h (mem_singleton_iff.mp hv).symm).elim

theorem dense_points : Dense {x : MetricFan | IsOpen ({x} : Set MetricFan)} := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨x, hx⟩ := hn
  by_cases h : x = vertex
  · obtain ⟨N, hn⟩ := MetricFan.isOpen_iff.mp ho (h ▸ hx)
    exact ⟨_, hn N 0 le_rfl, isOpen_singleton_pt N 0⟩
  exact ⟨_, hx, open_nonvertex h⟩

theorem submaximal : SubmaximalSpace Space := by
  intro D hd
  have hm (x : MetricFan) (hx : x ≠ vertex) : base x ∈ D := by
    have ho := embedding.isOpenMap _ (open_nonvertex hx)
    rw [image_singleton] at ho
    obtain ⟨_, he, hv⟩ := hd.inter_open_nonempty _ ho (singleton_nonempty _)
    exact (mem_singleton_iff.mp he) ▸ hv
  exact ⟨MetricFan.isOpen_iff.mpr fun _ ↦ ⟨0, fun m n _ ↦ hm _ (pt_ne_vertex m n)⟩,
    fun _ ↦ hm⟩

theorem superconnected : SuperconnectedSpace Space := by
  refine ⟨fun S _ _ hs ↦ ⟨apex, fun U hu ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_⟩⟩
  obtain ⟨ho, hn⟩ := hs _ hu
  obtain ⟨_ | x, hy⟩ := hn
  · exact ⟨_, hx, hy⟩
  obtain ⟨y, hy, hm⟩ := dense_points.inter_open_nonempty _ ho.1 ⟨x, hy⟩
  have he : y ≠ vertex := fun e ↦ not_isOpen_singleton_vertex (e ▸ hm)
  exact ⟨_, hv.2 hx y he, hy⟩

theorem compact : CompactSpace Space := by
  classical
  constructor
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc (mem_univ apex))
  obtain ⟨v, hv⟩ := mem_iUnion.mp (hc (mem_univ (base vertex)))
  refine ⟨{a,v}, ?_⟩
  rintro (_ | x) _
  · exact mem_iUnion₂.mpr ⟨a, by simp, ha⟩
  by_cases h : x = vertex
  · exact mem_iUnion₂.mpr ⟨v, by simp, h.symm ▸ hv⟩
  exact mem_iUnion₂.mpr ⟨a, by simp, (ho a).2 ha x h⟩

theorem not_locallyConnected : ¬ LocallyConnectedSpace Space := by
  intro h
  have := embedding.locallyConnectedSpace
  have ho := isOpen_connectedComponent (x := vertex)
  obtain ⟨y, hy, hm⟩ := dense_points.inter_open_nonempty _ ho ⟨vertex, mem_connectedComponent⟩
  have he : y ≠ vertex := fun e ↦ not_isOpen_singleton_vertex (e ▸ hm)
  obtain ⟨_, _, hs, hn⟩ := (isPreconnected_connectedComponent (x := vertex))
    {y} {y}ᶜ hm isClosed_singleton.isOpen_compl
    (by simp) ⟨y, hy, rfl⟩ ⟨vertex, mem_connectedComponent, he.symm⟩
  exact hn hs

end TopologyByExample.MetricFanCap
