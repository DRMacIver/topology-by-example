/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Clopen refinements on Cantor subspaces

Take the shortest prefix around each point whose relative cylinder lies in
a member of the cover. The resulting cylinders form an open partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology PiNat

namespace TopologyByExample

/-- An open cover of a Cantor subspace has a clopen refinement indexed by
the same set, each member shrinking its original counterpart. -/
public theorem cantor_clopen_refinement {X : Set (ℕ → Bool)} {I : Type*}
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ) :
    ∃ V : I → Set X, (∀ i, IsClopen (V i) ∧ V i ⊆ U i) ∧ ⋃ i, V i = univ := by
  classical
  let B (x : X) (n : ℕ) : Set X := Subtype.val ⁻¹' cylinder x.val n
  have hb (x : X) : ∃ n, ∃ i, B x n ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ x)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    obtain ⟨_, ⟨z, n, rfl⟩, hz, hs⟩ :=
      (isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hi hw
    refine ⟨n, i, ?_⟩
    rw [← he]
    exact fun _ h ↦ hs ((mem_cylinder_iff_eq.mp hz) ▸ h)
  let n (x : X) := Nat.find (hb x)
  let P (x : X) := B x (n x)
  have hp (x : X) : P x ∈ 𝓝 x :=
    ((isOpen_cylinder (fun _ ↦ Bool) x.val (n x)).preimage continuous_subtypeVal).mem_nhds
      (self_mem_cylinder _ _)
  have he (x y : X) (hy : y ∈ P x) : P y = P x := by
    have ht (m : ℕ) (hm : m ≤ n x) : B y m = B x m := by
      unfold B
      rw [mem_cylinder_iff_eq.mp (cylinder_anti x.val hm hy)]
    have hle : n y ≤ n x := Nat.find_min' (hb y)
      (by rw [ht _ le_rfl]; exact Nat.find_spec (hb x))
    have hge : n x ≤ n y := Nat.find_min' (hb x)
      (by rw [← ht _ hle]; exact Nat.find_spec (hb y))
    unfold P
    rw [hle.antisymm hge, ht _ le_rfl]
  let V (i) := {x | P x ⊆ U i}
  have hc (i) : IsClopen (V i) := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset (hp x) fun y hy ↦ ?_
      change ¬ P y ⊆ U i
      rw [he x y hy]
      exact hx
    · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset (hp x) fun y hy ↦ ?_
      change P y ⊆ U i
      rw [he x y hy]
      exact hx
  exact ⟨V, fun i ↦ ⟨hc i, fun x hx ↦ hx (mem_of_mem_nhds (hp x))⟩,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (Nat.find_spec (hb x))⟩

end TopologyByExample
