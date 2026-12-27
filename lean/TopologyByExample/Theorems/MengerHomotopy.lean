/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.SparseTwin031
import all TopologyByExample.Theorems.CoverGames

/-!
# Prescribing a homotopy type without changing the Menger property

Adjoining a generic point to a space preserves point-cover games and
makes the extension contractible. Multiplying the result by a nonempty
compact space gives that compact space's homotopy type while retaining
the Menger property. This works for every memory restriction on the
second player, by lifting through a proper projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open ContinuousMap Set

namespace TopologyByExample.CoverGames

open SatX3

/-- A closed map with compact fibres lifts finite point-cover responses without
changing the information available to the second player. -/
theorem Wins.pullback_finite {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {m : Memory} (h : Wins .point .fin m Y) {p : X → Y} (hc : IsClosedMap p)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : Wins .point .fin m X := by
  classical
  obtain ⟨F, hF, hw⟩ := h.out
  let T (U : Set (Set X)) := {V : Set Y | IsOpen V ∧
    ∃ A ⊆ U, A.Finite ∧ p ⁻¹' V ⊆ ⋃₀ A}
  have ht (U : Set (Set X)) (hu : Legal .point U) : Legal .point (T U) := by
    obtain ⟨-, ho, hcov⟩ := legal_point_iff.mp hu
    refine legal_point_iff.mpr ⟨⟨∅, isOpen_empty, ∅, empty_subset _, finite_empty,
      by simp⟩, fun _ hv ↦ hv.1, fun y ↦ ?_⟩
    have hy : p ⁻¹' {y} ⊆ ⋃ u ∈ U, id u := by
      intro x _
      obtain ⟨u, hu, hx⟩ := hcov x
      exact mem_iUnion₂.mpr ⟨u, hu, hx⟩
    obtain ⟨A, ha, hf, hs⟩ := (hk y).elim_finite_subcover_image (c := id) ho hy
    have hs' : p ⁻¹' {y} ⊆ ⋃₀ A := by simpa only [id_eq, sUnion_eq_biUnion] using hs
    have hop : IsOpen (⋃₀ A) := isOpen_sUnion fun _ hu ↦ ho _ (ha hu)
    refine ⟨(p '' (⋃₀ A)ᶜ)ᶜ, ⟨(hc _ hop.isClosed_compl).isOpen_compl, A, ha, hf,
      fun x h ↦ not_not.mp fun hx ↦ h ⟨x, hx, rfl⟩⟩, ?_⟩
    rintro ⟨x, hx, he⟩
    exact hx (hs' he)
  let pick (U : Set (Set X)) (V : Set Y) := Classical.epsilon fun A ↦
    A ⊆ U ∧ A.Finite ∧ p ⁻¹' V ⊆ ⋃₀ A
  have hp (U : Set (Set X)) (V : Set Y) (hv : V ∈ T U) :
      pick U V ⊆ U ∧ (pick U V).Finite ∧ p ⁻¹' V ⊆ ⋃₀ pick U V :=
    Classical.epsilon_spec hv.2
  refine ⟨fun U n ↦ ⋃ V ∈ F (T ∘ U) n, pick (U n) V, ?_, ?_⟩
  · intro U V n h
    dsimp only
    rw [hF (T ∘ U) (T ∘ V) n (fun i hi ↦ congrArg T (h i hi)), h n (sees_self m n)]
  intro U hu
  obtain ⟨hf, hcov⟩ := hw (T ∘ U) fun n ↦ ht _ (hu n)
  refine ⟨fun n ↦ ⟨iUnion₂_subset fun V hv ↦ (hp _ V ((hf n).1 hv)).1,
    (show (F (T ∘ U) n).Finite from (hf n).2).biUnion fun V hv ↦ (hp _ V ((hf n).1 hv)).2.1⟩,
    covers_point_iff.mpr ?_⟩
  intro x
  obtain ⟨V, hv, hx⟩ := covers_point_iff.mp hcov (p x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp ((hp _ _ ((hf n).1 hn)).2.2 hx)
  exact ⟨u, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨V, hn, hu⟩⟩, hxu⟩

/-- A compact factor preserves even the specified memory restriction. -/
theorem Wins.prod_compact {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
    [CompactSpace K] {m : Memory} (h : Wins .point .fin m X) :
    Wins .point .fin m (X × K) :=
  h.pullback_finite isClosedMap_fst_of_compactSpace
    fun _ ↦ isProperMap_fst_of_compactSpace.isCompact_preimage isCompact_singleton

end TopologyByExample.CoverGames

namespace TopologyByExample.ClosedExtension

open CoverGames

universe u

variable {X K : Type u} [TopologicalSpace X] [TopologicalSpace K]

/-- The second projection from the product with the extension is a homotopy equivalence. -/
noncomputable def prodHomotopyEquiv : HomotopyEquiv (ClosedExtension X × K) K := by
  have := GapTransfers.contractibleSpace_closedExtension (X := X)
  exact (Homeomorph.prodComm _ _).toHomotopyEquiv.trans
    CWComplexes.prodHomotopyEquivOfContractibleRight

/-- Projection followed by restriction recovers the original cover game. -/
theorem wins_of_product [Nonempty K] {r : Size} {m : Memory}
    (h : Wins .point r m (ClosedExtension X × K)) : Wins .point r m X := by
  obtain ⟨k⟩ := ‹Nonempty K›
  exact SatX3.wins_of_closedExtension
    (SatX3.wins_of_surjective continuous_fst (fun x ↦ ⟨(x, k), rfl⟩) h)

/-- A nonempty compact factor leaves the Menger property unchanged. -/
theorem menger_product_iff [Nonempty K] [CompactSpace K] {m : Memory} :
    Wins .point .fin m (ClosedExtension X × K) ↔ Wins .point .fin m X :=
  ⟨wins_of_product, fun h ↦ (SatX3.wins_closedExtension h).prod_compact⟩

/-- The product with the extension keeps the Menger property of the original space
and has the homotopy type of the compact factor. -/
theorem menger_product_homotopy_type [Nonempty K] [CompactSpace K] {m : Memory} :
    (Wins .point .fin m (ClosedExtension X × K) ↔ Wins .point .fin m X) ∧
      Nonempty (HomotopyEquiv (ClosedExtension X × K) K) :=
  ⟨menger_product_iff, ⟨prodHomotopyEquiv⟩⟩

end TopologyByExample.ClosedExtension
