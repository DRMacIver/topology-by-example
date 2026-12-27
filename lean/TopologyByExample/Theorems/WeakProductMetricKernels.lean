/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductHereditary
public import TopologyByExample.Theorems.WeakProductPointedCovers
public import TopologyByExample.Theorems.WeakProductRefinement
public import TopologyByExample.Theorems.TinyBundle009

/-!
# Closed discrete kernels in all subspaces of weak products of metrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {Y : Type} [TopologicalSpace Y]

theorem networks_of_base [Nonempty Y] [SigmaLocallyFiniteBase Y] :
    CollinsRoscoe Y ∧ Pointed Y := by
  classical
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let N (x : Y) := {P ∈ ⋃ n, B n | x ∈ P}
  have hc (x : Y) : (N x).Countable := by
    apply (countable_iUnion fun n ↦ ((hf n).point_finite x).countable.image Subtype.val).mono
    rintro V ⟨hv, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact mem_iUnion.mpr ⟨n, ⟨V, hn⟩, hx, rfl⟩
  refine ⟨⟨N, hc, ?_⟩, pointed_iff.mpr ?_⟩
  · intro x U ho hm
    obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds hm)
    exact ⟨V, hb.isOpen hv, hx, hs, fun _ hy ↦ ⟨V, ⟨hv, hy⟩, hx, hs⟩⟩
  let d (V : Set Y) := if h : V.Nonempty then h.some else Classical.arbitrary Y
  refine ⟨fun x ↦ d '' N x, fun x ↦ (hc x).image _, ?_⟩
  intro x U ho hm
  obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds hm)
  have he : V.Nonempty := ⟨x, hx⟩
  refine ⟨d V, hs (by rw [show d V = he.some from dite_eq_left he]; exact he.some_mem), ?_⟩
  filter_upwards [(hb.isOpen hv).mem_nhds hx] with y hy
  exact mem_image_of_mem d (show V ∈ N y from ⟨hv, hy⟩)

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem metric_networks [∀ i, MetrizableSpace (X i)] :
    CollinsRoscoe (Space b) ∧ Pointed (Space b) ∧ MonotonicallyMonolithic (Space b) ∧
      ∀ S : Set (Space b), MetaLindelofSpace S ∧ VanDouwenDSpace S := by
  have h (i) : CollinsRoscoe (X i) ∧ Pointed (X i) := by
    have : Nonempty (X i) := ⟨b i⟩
    have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X i)
    exact networks_of_base
  have hc := collins_roscoe (b := b) fun i ↦ (h i).1
  exact ⟨hc, pointed (fun i ↦ (h i).2), hc.monolithic, fun S ↦
    ⟨(hc.subspace S).metaLindelof, hereditary_vanDouwen hc.monolithic S⟩⟩

end TopologyByExample.WeakProduct
