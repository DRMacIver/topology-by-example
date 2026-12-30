/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchRows
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Baire.Lemmas

/-!
# Disjoint open sets along a binary tree

If a set of tips and the remaining tips have disjoint open neighbourhoods,
its set of codes is a Gδ in Cantor space. Hence the tree is not pseudonormal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Set Filter Topology

namespace TopologyByExample.BranchRows

open Space

/-- The row at level n depends only on the first n bits. -/
theorem row_eq {x y : ℕ → Bool} {n : ℕ} (h : ∀ i < n, y i = x i) : row y n = row x n := by
  have he : (fun i : Fin n ↦ y i) = fun i : Fin n ↦ x i :=
    funext fun i ↦ h i i.isLt
  funext k
  simp only [row, he]

/-- A set of tips that can be separated from the remaining tips by open
sets is a Gδ in the usual Cantor topology. -/
theorem isGδ_of_separated {D : Set (ℕ → Bool)}
    (h : SeparatedNhds (tip '' D) (tip '' Dᶜ)) : IsGδ D := by
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := h
  let T (n : ℕ) := {x : ℕ → Bool | ∀ᶠ k in atTop, row x n k ∈ U}
  have ho (n) : IsOpen (T n) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ Filter.mem_of_superset
      ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x n).mem_nhds (PiNat.self_mem_cylinder x n)) ?_
    intro y hy
    change ∀ᶠ k in atTop, row y n k ∈ U
    rw [row_eq (PiNat.mem_cylinder_iff.mp hy)]
    exact hx
  have he : D = ⋂ m, ⋃ n ≥ m, T n := by
    ext x
    constructor
    · intro hx
      have he := (isOpen_iff _).mp hu x (hU (mem_image_of_mem _ hx))
      refine mem_iInter.mpr fun m ↦ ?_
      obtain ⟨n, hn, hu'⟩ := ((eventually_ge_atTop m).and he).exists
      exact mem_iUnion₂.mpr ⟨n, hn, hu'⟩
    · intro hx
      by_contra hn
      obtain ⟨m, hm⟩ := eventually_atTop.mp
        ((isOpen_iff _).mp hv x (hV (mem_image_of_mem _ hn)))
      obtain ⟨n, hmn, hu'⟩ := mem_iUnion₂.mp (mem_iInter.mp hx m)
      obtain ⟨k, hk, hk'⟩ := (Eventually.and hu' (hm n hmn)).exists
      exact disjoint_left.mp hd hk hk'
  rw [he]
  exact IsGδ.iInter_of_isOpen fun m ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n

/-- A dense countable set of tips cannot be separated from its complement
among the tips. -/
theorem not_pseudonormal : ¬ PseudonormalSpace Space := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (ℕ → Bool)
  have hg := isGδ_of_separated (h.out (hc.image tip) (isClosed_tips D) (isClosed_tips Dᶜ)
    (disjoint_image_of_injective (show Function.Injective tip from fun _ _ ↦ tip.inj)
      disjoint_compl_right))
  have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
  have : Countable D := hc.to_subtype
  have hd' := hg.dense_iUnion_interior_of_closed hd
    (f := fun x : D ↦ ({x.val} : Set (ℕ → Bool))) (fun _ ↦ isClosed_singleton)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, rfl⟩)
  obtain ⟨_, hx⟩ := hd'.nonempty
  obtain ⟨x, hx⟩ := mem_iUnion.mp hx
  exact (interior_eq_empty_iff_dense_compl.mpr (dense_compl_singleton x.val)).subset hx

end TopologyByExample.BranchRows
