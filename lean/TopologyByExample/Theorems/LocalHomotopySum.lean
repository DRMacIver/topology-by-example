/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.TypeStar

/-!
# Local contractions and simple connectivity in disjoint sums

Each summand is open. The local conditions at a point can therefore be tested
inside its summand, including the conditions on inclusions of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set hiding inclusion
open Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- An open embedding transports bases of open neighbourhoods for corresponding set predicates. -/
theorem basisAt_iff_of_isOpenEmbedding (hf : IsOpenEmbedding f)
    {p : Set X → Prop} {q : Set Y → Prop}
    (he : ∀ s, p s ↔ q (f '' s)) (x : X) :
    (∀ u ∈ 𝓝 (f x), ∃ s ∈ 𝓝 (f x), IsOpen s ∧ s ⊆ u ∧ q s) ↔
    (∀ u ∈ 𝓝 x, ∃ s ∈ 𝓝 x, IsOpen s ∧ s ⊆ u ∧ p s) := by
  constructor
  · intro h u hu
    obtain ⟨s, hs, ho, hsu, hq⟩ := h _ (hf.isOpenMap.image_mem_nhds hu)
    refine ⟨f ⁻¹' s, hf.continuous.continuousAt.preimage_mem_nhds hs, ho.preimage hf.continuous,
      preimage_subset hsu hf.injective.injOn, (he _).mpr ?_⟩
    rwa [image_preimage_eq_of_subset (hsu.trans (image_subset_range _ _))]
  · intro h u hu
    obtain ⟨s, hs, ho, hsu, hp⟩ := h _ (hf.continuous.continuousAt.preimage_mem_nhds hu)
    exact ⟨f '' s, hf.isOpenMap.image_mem_nhds hs, hf.isOpenMap _ ho,
      image_subset_iff.mpr hsu, (he _).mp hp⟩

private theorem sum_basis_iff {p : Set X → Prop} {q : Set Y → Prop} {r : Set (X ⊕ Y) → Prop}
    (hp : ∀ s, p s ↔ r (Sum.inl '' s)) (hq : ∀ s, q s ↔ r (Sum.inr '' s)) :
    Basis r ↔ Basis p ∧ Basis q := by
  unfold Basis
  rw [Sum.forall]
  exact and_congr (forall_congr' (basisAt_iff_of_isOpenEmbedding .inl hp))
    (forall_congr' (basisAt_iff_of_isOpenEmbedding .inr hq))

/-- A disjoint sum has a basis of contractible open sets iff both summands do. -/
theorem sum_localContractible_iff :
    LocalContractible (X ⊕ Y) ↔ LocalContractible X ∧ LocalContractible Y :=
  sum_basis_iff (fun s ↦ (IsEmbedding.inl.homeomorphImage s).contractibleSpace_iff)
    (fun s ↦ (IsEmbedding.inr.homeomorphImage s).contractibleSpace_iff)

/-- A disjoint sum has a basis of simply connected open sets iff both summands do. -/
theorem sum_localSimple_iff : LocalSimple (X ⊕ Y) ↔ LocalSimple X ∧ LocalSimple Y :=
  sum_basis_iff
    (fun s ↦ (IsEmbedding.inl.homeomorphImage s).toHomotopyEquiv.simplyConnectedSpace_iff)
    (fun s ↦ (IsEmbedding.inr.homeomorphImage s).toHomotopyEquiv.simplyConnectedSpace_iff)

private theorem lcAt_iff (hf : IsOpenEmbedding f) (x : X) :
    (∀ u ∈ 𝓝 (f x), ∃ (s : Set Y) (h : s ⊆ u), s ∈ 𝓝 (f x) ∧ (inclusion h).Nullhomotopic) ↔
    (∀ u ∈ 𝓝 x, ∃ (s : Set X) (h : s ⊆ u), s ∈ 𝓝 x ∧ (inclusion h).Nullhomotopic) := by
  constructor
  · intro h u hu
    obtain ⟨s, hsu, hs, hc⟩ := h _ (hf.isOpenMap.image_mem_nhds hu)
    have hpre := preimage_subset hsu hf.injective.injOn
    refine ⟨f ⁻¹' s, hpre, hf.continuous.continuousAt.preimage_mem_nhds hs, ?_⟩
    let e := hf.isEmbedding.homeomorphOfSubsetRange (hsu.trans (image_subset_range _ _))
    let d := hf.isEmbedding.homeomorphImage u
    convert! (hc.comp_right d.symm.toContinuousMap).comp_left e.toContinuousMap using 1
    ext y
    exact (congrArg Subtype.val (d.symm_apply_apply ⟨y.val, hpre y.property⟩)).symm
  · intro h u hu
    obtain ⟨s, hsu, hs, hc⟩ := h _ (hf.continuous.continuousAt.preimage_mem_nhds hu)
    refine ⟨f '' s, image_subset_iff.mpr hsu, hf.isOpenMap.image_mem_nhds hs, ?_⟩
    let e := hf.isEmbedding.homeomorphImage s
    let g := (⟨f, hf.continuous⟩ : C(X, Y)).restrictPreimage u
    convert! (hc.comp_right g).comp_left e.symm.toContinuousMap using 1
    ext y
    exact (congrArg Subtype.val (e.apply_symm_apply y)).symm

/-- Small neighbourhoods contract in larger ones in a sum iff they do in both summands. -/
theorem sum_lc_iff :
    LocallyContractibleSpace (X ⊕ Y) ↔
      LocallyContractibleSpace X ∧ LocallyContractibleSpace Y := by
  unfold LocallyContractibleSpace
  rw [Sum.forall]
  exact and_congr (forall_congr' (lcAt_iff .inl)) (forall_congr' (lcAt_iff .inr))

private theorem lcOneAt_iff (hf : IsOpenEmbedding f) (x : X) :
    (∀ u ∈ 𝓝 (f x), ∃ (s : Set Y) (h : s ⊆ u), s ∈ 𝓝 (f x) ∧ IsPathConnected s ∧
      KillsLoops (inclusion h)) ↔
    (∀ u ∈ 𝓝 x, ∃ (s : Set X) (h : s ⊆ u), s ∈ 𝓝 x ∧ IsPathConnected s ∧
      KillsLoops (inclusion h)) := by
  constructor
  · intro h u hu
    obtain ⟨s, hsu, hs, hp, hc⟩ := h _ (hf.isOpenMap.image_mem_nhds hu)
    have hpre := preimage_subset hsu hf.injective.injOn
    have hsub := hsu.trans (image_subset_range _ _)
    refine ⟨f ⁻¹' s, hpre, hf.continuous.continuousAt.preimage_mem_nhds hs, ?_, ?_⟩
    · rwa [hf.isPathConnected_iff, image_preimage_eq_of_subset hsub]
    let e := hf.isEmbedding.homeomorphOfSubsetRange hsub
    let d := hf.isEmbedding.homeomorphImage u
    convert! hc.comp e.toContinuousMap d.symm.toContinuousMap using 1
    ext y
    exact (congrArg Subtype.val (d.symm_apply_apply ⟨y.val, hpre y.property⟩)).symm
  · intro h u hu
    obtain ⟨s, hsu, hs, hp, hc⟩ := h _ (hf.continuous.continuousAt.preimage_mem_nhds hu)
    refine ⟨f '' s, image_subset_iff.mpr hsu, hf.isOpenMap.image_mem_nhds hs,
      hp.image hf.continuous, ?_⟩
    let e := hf.isEmbedding.homeomorphImage s
    let g := (⟨f, hf.continuous⟩ : C(X, Y)).restrictPreimage u
    convert! hc.comp e.symm.toContinuousMap g using 1
    ext y
    exact (congrArg Subtype.val (e.apply_symm_apply y)).symm

/-- A disjoint sum is `LC¹` iff both summands are. -/
theorem sum_lcOne_iff : LCOne (X ⊕ Y) ↔ LCOne X ∧ LCOne Y := by
  unfold LCOne
  rw [Sum.forall]
  exact and_congr (forall_congr' (lcOneAt_iff .inl)) (forall_congr' (lcOneAt_iff .inr))

end TopologyByExample.LocalHomotopy
