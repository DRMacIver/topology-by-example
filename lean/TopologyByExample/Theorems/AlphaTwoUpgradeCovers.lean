/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeWeight
public import TopologyByExample.Theorems.AlphaTwoUpgradeSubgroup
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Weakly Lindelöf groups of pointwise countable type

A compact subgroup with countable outer character lets us work with countably
many translates at each scale. The translates approximate a compact set
inside any open set containing its product with the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.Alpha.CompactGroup

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [WeaklyLindelofSpace G]

private theorem translate_family (K : Subgroup G)
    (hb : (𝓝ˢ (K : Set G)).IsCountablyGenerated) :
    ∃ L : Set (Set G), L.Countable ∧ (∀ A ∈ L, IsOpen A) ∧
      ∀ W ∈ 𝓝ˢ (K : Set G), ∀ x : G, ∃ A ∈ L, x ∈ A ∧ ∀ y ∈ A, x⁻¹ * y ∈ W := by
  obtain ⟨U, hu⟩ := (𝓝ˢ (K : Set G)).exists_antitone_basis
  have hU (n) : U n ∈ 𝓝 (1 : G) :=
    mem_nhdsSet_iff_forall.mp (hu.mem n) _ K.one_mem
  choose V hv _ hi hs using fun n ↦ exists_closed_nhds_one_inv_eq_mul_subset (hU n)
  choose D hd hD using fun n ↦
    countable_translates (continuous_id (X := G)) (interior_mem_nhds.mpr (hv n))
  let A (n : ℕ) (z : G) := {x : G | z⁻¹ * x ∈ interior (V n)}
  refine ⟨⋃ n, A n '' D n, countable_iUnion fun n ↦ (hd n).image _, ?_, ?_⟩
  · rintro _ h
    obtain ⟨n, z, _, rfl⟩ := mem_iUnion.mp h
    exact isOpen_interior.preimage (continuous_const.mul continuous_id)
  intro W hw x
  obtain ⟨n, hn⟩ := hu.mem_iff.mp hw
  obtain ⟨z, hz, hx⟩ := hD n x
  refine ⟨A n z, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz⟩, hx, ?_⟩
  intro y hy
  have hx' : (z⁻¹ * x)⁻¹ ∈ V n :=
    show z⁻¹ * x ∈ (V n)⁻¹ by rw [hi]; exact interior_subset hx
  have hy' : z⁻¹ * y ∈ V n := interior_subset hy
  simpa [mul_assoc] using hn (hs n (mul_mem_mul hx' hy'))

/-- In a weakly Lindelöf group of pointwise countable type, every open
k-cover has a countable k-subcover. -/
theorem k_lindelof (h : PointwiseCountableType G) : CoverGames.CountableSubcover .compact G := by
  obtain ⟨K, hc, hb⟩ := compact_subgroup h
  obtain ⟨L, hl, ho, he⟩ := translate_family K hb
  constructor
  intro U hu
  let D := {F : Set (Set G) | (F.Finite ∧ F ⊆ L) ∧ ∃ V ∈ U, ⋃₀ F ⊆ V}
  have hd : D.Countable := (countable_ofPred_finite_subset hl).mono fun _ h ↦ h.1
  have := hd.to_subtype
  choose V hv hs using fun F : D ↦ F.property.2
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, fun S hS ↦ ?_⟩
  change IsCompact S at hS
  obtain ⟨O, hO, hSO⟩ := hu.2.2.2 _ (hS.mul hc)
  obtain ⟨_, W, _, hw, hs', hkw, hw'⟩ := generalized_tube_lemma hS hc
    ((hu.2.1 _ hO).preimage continuous_mul) (fun _ hx ↦ hSO (mul_mem_mul hx.1 hx.2))
  let C := {A ∈ L | A ⊆ O}
  have hcov : S ⊆ ⋃ A ∈ C, A := by
    intro x hx
    obtain ⟨A, ha, hxa, hA⟩ := he _ (hw.mem_nhdsSet.mpr hkw) x
    refine mem_iUnion₂.mpr ⟨A, ⟨ha, ?_⟩, hxa⟩
    intro y hy
    have ht : x * (x⁻¹ * y) ∈ O := hw' (show (x, x⁻¹ * y) ∈ _ from ⟨hs' hx, hA y hy⟩)
    simpa using ht
  obtain ⟨F, hf, hfin, hsf⟩ := hS.elim_finite_subcover_image (b := C) (c := id)
    (fun A ha ↦ ho A ha.1) hcov
  let d : D := ⟨F, ⟨hfin, fun _ h ↦ (hf h).1⟩, O, hO, sUnion_subset fun _ h ↦ (hf h).2⟩
  refine ⟨V d, mem_range_self d, fun x hx ↦ hs d ?_⟩
  obtain ⟨A, ha, hxa⟩ := mem_iUnion₂.mp (hsf hx)
  exact mem_sUnion.mpr ⟨A, ha, hxa⟩

end TopologyByExample.Alpha.CompactGroup
