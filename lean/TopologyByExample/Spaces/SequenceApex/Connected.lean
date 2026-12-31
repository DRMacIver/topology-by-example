/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Image
public import TopologyByExample.Spaces.SequenceApex.Boundary
public import TopologyByExample.Theorems.DispersionPoint

/-!
# No separation of the graph from the apex

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Space

private theorem side {U V : Set Ambient} (hu : IsOpen U) (hv : IsOpen V)
    (hs : Disjoint (j ⁻¹' U) (j ⁻¹' V)) : Disjoint U V := by
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  obtain ⟨x, hx, hx'⟩ := dense.exists_mem_open (hu.inter hv) ⟨z, hz, hz'⟩
  exact disjoint_left.mp hs hx hx'

theorem clopen_apex {A : Set Space} (ha : IsClopen A) (h0 : apex ∈ A) : A = univ := by
  apply eq_univ_iff_forall.mpr
  intro w
  by_contra hw
  obtain ⟨U, hu, hs, htu⟩ := trace.ambient ha.isOpen
  obtain ⟨V, hv, hs', htv⟩ := trace.ambient ha.isClosed.isOpen_compl
  have dis := side hu hv (disjoint_compl_right.mono hs hs')
  have cov : ∀ z, z ∈ closure U ∪ closure V := by
    have sub : range j ⊆ closure U ∪ closure V := by
      rintro _ ⟨x, rfl⟩
      by_cases hx : x ∈ A
      · exact Or.inl (mem_closure_of_tendsto (trace.tend x true) (htu x hx true))
      exact Or.inr (mem_closure_of_tendsto (trace.tend x true) (htv x hx true))
    exact fun z ↦ closure_minimal sub (isClosed_closure.union isClosed_closure) (dense z)
  have du : Dense (patch U) := dense_patch (htu apex h0 true)
  have nv : (patch V).Nonempty := by
    obtain ⟨n, hn⟩ := (htv w hw true).exists
    obtain ⟨b, hb⟩ := e_dense.exists_mem_open hv ⟨_, hn⟩
    exact ⟨b.1, b, hb, rfl⟩
  obtain ⟨p, hp, hp'⟩ := du.exists_mem_open (open_patch hv) nv
  obtain ⟨i, hi⟩ := boundary hu hv cov ⟨p, hp, hp'⟩
  by_cases hm : node i ∈ A
  · obtain ⟨n, hn⟩ := (htu _ hm false).exists
    exact disjoint_left.mp dis hn (hi n).2
  obtain ⟨n, hn⟩ := (htv _ hm true).exists
  exact disjoint_left.mp dis (hi n).1 hn

instance : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun A ha ↦ ?_
  by_cases h0 : apex ∈ A
  · exact Or.inr (clopen_apex ha h0)
  left
  exact eq_empty_iff_forall_notMem.mpr (eq_univ_iff_forall.mp (clopen_apex ha.compl h0))

theorem dispersion : HasDispersionPoint Space where
  exists_point := ⟨apex, separated.isTotallyDisconnected⟩

end TopologyByExample.SequenceApex
