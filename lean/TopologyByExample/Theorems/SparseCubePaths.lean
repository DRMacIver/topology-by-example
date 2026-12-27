/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeFading

/-!
# Path connected cylinders in subspaces of countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    [PathConnectedSpace Y] (M : Model X D Y)

/-- Every nonempty cylinder with path connected factors is path connected. -/
theorem path_cylinder (F : Finset D) (V : D → Set Y)
    (h : ∀ i ∈ F, IsPathConnected (V i))
    (hn : (M.f ⁻¹' (F : Set D).pi V).Nonempty) :
    IsPathConnected (M.f ⁻¹' (F : Set D).pi V) := by
  classical
  obtain ⟨a, ha⟩ := hn
  let g := (F : Set D).indicator (M.f a)
  have hg : (support g).Finite :=
    F.finite_toSet.subset support_indicator_subset
  obtain ⟨z, he⟩ := M.finite g hg
  have hz : z ∈ M.f ⁻¹' (F : Set D).pi V := by
    intro i hi
    rw [he, show g i = M.f a i from indicator_of_mem hi _]
    exact ha i hi
  refine ⟨z, hz, fun x hx ↦ JoinedIn.symm ?_⟩
  let W (i : D) := if i ∈ F then V i else univ
  have hw (i) : JoinedIn (W i) (M.f x i) (M.f z i) := by
    by_cases hi : i ∈ F
    · rw [show W i = V i from ite_eq_left hi]
      exact (h _ hi).joinedIn _ (hx i hi) _ (hz i hi)
    rw [show W i = univ from ite_eq_right hi]
    exact joinedIn_univ.mpr (PathConnectedSpace.joined _ _)
  have hz' : (support (M.f z)).Finite := he.symm ▸ hg
  refine (M.to_finite hz' hw).mono ?_
  intro y hy i hi
  exact (show W i = V i from ite_eq_left hi) ▸ hy i

include M in
/-- A space between the finite and countable support products of a
path connected space is path connected. -/
theorem path_connected : PathConnectedSpace X := by
  obtain ⟨x, -⟩ := M.origin
  apply pathConnectedSpace_iff_univ.mpr
  have h := M.path_cylinder ∅ (fun _ ↦ Set.univ) (by simp) ⟨x, by simp⟩
  simpa using h

include M in
/-- Local path connectedness passes from a path connected factor to
every subspace between the finite and countable support products. -/
theorem locally_path_connected [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [Filter.hasBasis_self]
  intro U hu
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨T, ht, rfl⟩ := M.embedding.isInducing.isOpen_iff.mp ho
  obtain ⟨F, V, hv, he⟩ := isOpen_pi_iff.mp ht (M.f x) hx
  have hp (i : D) (hi : i ∈ F) : ∃ B : Set Y,
      (IsOpen B ∧ M.f x i ∈ B ∧ IsPathConnected B) ∧ B ⊆ V i :=
    (isOpen_isPathConnected_basis _).mem_iff.mp ((hv _ hi).1.mem_nhds (hv _ hi).2)
  choose! B hb hs using hp
  have hn : x ∈ M.f ⁻¹' (F : Set D).pi B := fun i hi ↦ (hb i hi).2.1
  have hO := (isOpen_set_pi F.finite_toSet (s := B)
    fun i hi ↦ (hb i hi).1).preimage M.embedding.continuous
  refine ⟨_, hO.mem_nhds hn, M.path_cylinder F B (fun i hi ↦
    (hb i hi).2.2) ⟨x, hn⟩, fun y hy ↦ hw (he ?_)⟩
  exact fun i hi ↦ hs i hi (hy i hi)

end Model

end TopologyByExample.SparseCube
