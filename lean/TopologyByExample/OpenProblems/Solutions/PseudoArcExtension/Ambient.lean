/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Separation.Regular

/-!
# Paths near a connected set and compactness in an ambient product

An open set containing a preconnected set contains paths between its points when
the ambient space is locally path connected. Compactness also allows coordinate
constraints in open neighborhoods to pass to a closed set simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Two points of a preconnected set in an open neighborhood can be joined by an ambient path
inside that neighborhood. -/
theorem nearby_path {Y : Type*} [TopologicalSpace Y] [LocallyPathConnectedSpace Y]
    {K V : Set Y} (hk : IsPreconnected K) (hv : IsOpen V) (hkv : K ⊆ V)
    {a b : Y} (ha : a ∈ K) (hb : b ∈ K) :
    ∃ γ : C(unitInterval, Y), γ 0 = a ∧ γ 1 = b ∧ ∀ t, γ t ∈ V := by
  let : LocallyPathConnectedSpace V := hv.locallyPathConnectedSpace
  have hcomp := hk.subset_connectedComponentIn ha hkv hb
  rw [connectedComponentIn_eq_image (hkv ha)] at hcomp
  obtain ⟨b', hb', hbb'⟩ := hcomp
  have hsub : b' = (⟨b, hkv hb⟩ : V) := Subtype.ext hbb'
  have hp : (⟨b, hkv hb⟩ : V) ∈ pathComponent (⟨a, hkv ha⟩ : V) := by
    rw [pathComponent_eq_connectedComponent]
    exact hsub ▸ hb'
  obtain ⟨γ, hγ⟩ := (joinedIn_iff_joined (hkv ha) (hkv hb)).mpr (mem_pathComponent_iff.mp hp)
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

/-- A closed set of sequences that meets the sequences in each open neighborhood of a closed
set contains a sequence with every term in that closed set. -/
theorem product_adherence {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {K : Set Y} (hk : IsClosed K) {Z : Set (ℕ → Y)} (hz : IsClosed Z)
    (hne : ∀ V : Set Y, IsOpen V → K ⊆ V → ∃ y ∈ Z, ∀ i, y i ∈ V) :
    ∃ y ∈ Z, ∀ i, y i ∈ K := by
  let I := {V : Set Y // IsOpen V ∧ K ⊆ V}
  let U : I := ⟨univ, isOpen_univ, subset_univ _⟩
  let : Nonempty I := ⟨U⟩
  let F (V : I) : Set (ℕ → Y) := Z ∩ ⋂ i : ℕ, (fun y ↦ y i) ⁻¹' closure (V : Set Y)
  have hClosed (V : I) : IsClosed (F V) :=
    hz.inter (isClosed_iInter fun i ↦ isClosed_closure.preimage (continuous_apply i))
  have hNonempty (V : I) : (F V).Nonempty := by
    obtain ⟨y, hy, hyV⟩ := hne V V.property.1 V.property.2
    exact ⟨y, hy, mem_iInter.mpr fun i ↦ subset_closure (hyV i)⟩
  have hDirected : Directed (· ⊇ ·) F := by
    intro V W
    refine ⟨⟨(V : Set Y) ∩ (W : Set Y), V.property.1.inter W.property.1,
      fun _ hx ↦ ⟨V.property.2 hx, W.property.2 hx⟩⟩, ?_, ?_⟩
    · intro y hy
      exact ⟨hy.1, mem_iInter.mpr fun i ↦ closure_mono inter_subset_left (mem_iInter.mp hy.2 i)⟩
    · intro y hy
      exact ⟨hy.1, mem_iInter.mpr fun i ↦ closure_mono inter_subset_right (mem_iInter.mp hy.2 i)⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hDirected hNonempty (fun V ↦ (hClosed V).isCompact) hClosed
  refine ⟨y, (mem_iInter.mp hy U).1, fun i ↦ ?_⟩
  by_contra hi
  have hsub : K ⊆ ({y i} : Set Y)ᶜ := fun _ hx hxi ↦ hi (mem_singleton_iff.mp hxi ▸ hx)
  obtain ⟨V, hv, hKV, hcV⟩ := normal_exists_closure_subset hk isClosed_singleton.isOpen_compl hsub
  have hyV : y i ∈ closure V := mem_iInter.mp (mem_iInter.mp hy ⟨V, hv, hKV⟩).2 i
  exact hcV hyV (mem_singleton _)

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
