/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic
public import Mathlib.Topology.Separation.Basic

/-!
# Basic neighbourhoods of weak products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem cylinder {x : Space b} {U : Set (Space b)} (h : U ∈ 𝓝 x) :
    ∃ S : Set I, S.Finite ∧ ∃ V : ∀ i, Set (X i), (∀ i, IsOpen (V i)) ∧
      (∀ i, x.val i ∈ V i) ∧ ∀ y : Space b, (∀ i ∈ S, y.val i ∈ V i) → y ∈ U := by
  rw [nhds_subtype_eq_comap, nhds_pi, mem_comap] at h
  obtain ⟨W, hw, hs⟩ := h
  obtain ⟨S, hf, V, hv, ht⟩ := Filter.mem_pi.mp hw
  refine ⟨S, hf, fun i ↦ interior (V i), fun _ ↦ isOpen_interior,
    fun i ↦ mem_interior_iff_mem_nhds.mpr (hv i), fun y hy ↦ hs ?_⟩
  exact ht (show y.val ∈ S.pi V from fun i hi ↦ interior_subset (hy i hi))

theorem preserve_support [∀ i, T1Space (X i)] (x : Space b) :
    ∀ᶠ y in 𝓝 x, supp x ⊆ supp y := by
  apply (eventually_all_finite (supp_finite x)).mpr
  exact fun i hi ↦ (continuous_coord (b := b) i).continuousAt.preimage_mem_nhds
    (isClosed_singleton.isOpen_compl.mem_nhds hi)

theorem eventually_box {S : Set I} (hf : S.Finite) (x : Space b) (V : ∀ i, Set (X i))
    (hv : ∀ i ∈ S, V i ∈ 𝓝 (x.val i)) :
    ∀ᶠ y in 𝓝 x, ∀ i ∈ S, y.val i ∈ V i :=
  (eventually_all_finite hf).mpr fun i hi ↦
    (continuous_coord (b := b) i).continuousAt.preimage_mem_nhds (hv i hi)

end TopologyByExample.WeakProduct
