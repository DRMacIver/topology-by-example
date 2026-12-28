/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LargePrivateExtension
public import TopologyByExample.Theorems.DeltaSetSpaceFibres
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle020

/-!
# Discrete covers of large private extensions

Interleaving the leaves with the layers they project onto keeps all
finite initial unions closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LargePrivateExtension

open Space

variable {X : Type*} [TopologicalSpace X]

/-- The complement of the original copy consists of isolated points. -/
theorem outside (p : Space X) (hp : p ∉ range root) : IsOpen ({p} : Set (Space X)) := by
  rcases p with x | ⟨x, d⟩
  · exact (hp (mem_range_self _)).elim
  exact open_leaf x d

/-- Every collection of leaves is a discrete subspace. -/
theorem discrete_leaves {D : Set (Space X)} (h : D ⊆ (range root)ᶜ) : IsDiscrete D :=
  isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦
    ⟨_, outside p (h hp), inter_eq_left.mpr (singleton_subset_iff.mpr hp)⟩

/-- Countable dimension is unchanged by the discrete remainder. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (Space X) ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_discrete_remainder embedding.isEmbedding
    (discrete_leaves Subset.rfl) (fun _ ↦ (em _).symm)

/-- The original copy is a retract with isolated complement. -/
theorem delta_iff : DeltaSetSpace (Space X) ↔ DeltaSetSpace X :=
  DeltaSetSpace.iff_isolated_retract embedding.isEmbedding continuous_proj (fun _ ↦ rfl) outside

/-- A Cantor copy cannot meet the leaves. -/
theorem cantor_iff : ContainsCantorSet (Space X) ↔ ContainsCantorSet X :=
  ContainsCantorSet.iff_isolated_complement embedding.isEmbedding outside

/-- Adding one discrete layer of leaves preserves σ-discreteness. -/
theorem sigmaDiscrete_iff : SigmaDiscreteSpace (Space X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, he, hd⟩ := h.out
  let E : ℕ → Set (Space X)
    | 0 => (range root)ᶜ
    | n + 1 => root '' D n
  refine ⟨E, eq_univ_of_forall fun p ↦ ?_, ?_⟩
  · rcases p with x | ⟨x, d⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
      exact mem_iUnion.mpr ⟨n + 1, mem_image_of_mem _ hn⟩
    exact mem_iUnion.mpr ⟨0, by simp [E]⟩
  rintro (_ | n)
  · exact discrete_leaves Subset.rfl
  exact (hd n).image embedding.isEmbedding.isInducing

/-- Interleave each discrete layer with the layer of leaves above it. -/
theorem weaklySigmaDiscrete_iff :
    WeaklySigmaDiscreteSpace (Space X) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ WeaklySigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, hd, hc, he⟩ := h.out
  let E (n : ℕ) : ℕ → Set (Space X)
    | 0 => root '' D n
    | _ + 1 => (range root)ᶜ ∩ proj ⁻¹' D n
  have cover (p : Space X) (n : ℕ) (hp : proj p ∈ D n) : ∃ j ≤ 1, p ∈ E n j := by
    rcases p with x | ⟨x, d⟩
    · exact ⟨0, Nat.zero_le _, mem_image_of_mem _ hp⟩
    exact ⟨1, le_rfl, by simp, hp⟩
  refine WeaklySigmaDiscreteSpace.of_layers E ?_ ?_ (eq_univ_of_forall fun p ↦ ?_)
  · rintro n (_ | j)
    · exact (hd n).image embedding.isEmbedding.isInducing
    exact discrete_leaves inter_subset_left
  · rintro n (_ | j) p hp
    · change p ∈ closure (root '' D n) at hp
      rw [embedding.closure_image_eq] at hp
      obtain ⟨x, hx, rfl⟩ := hp
      obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp
        (WeaklySigmaDiscreteSpace.initial_closed_iff D |>.mp hc n hx)
      exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨0, le_rfl, mem_image_of_mem _ hix⟩⟩
    have hl : proj p ∈ closure (D n) :=
      continuous_proj.closure_preimage_subset _ (closure_mono inter_subset_right hp)
    obtain ⟨i, hi, hip⟩ := mem_iUnion₂.mp
      (WeaklySigmaDiscreteSpace.initial_closed_iff D |>.mp hc n hl)
    obtain ⟨k, hk, hp⟩ := cover p i hip
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr
      ⟨k, hk.trans (Nat.succ_pos j), hp⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ (proj p)))
  obtain ⟨j, -, hj⟩ := cover p n hn
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, hj⟩⟩

end TopologyByExample.LargePrivateExtension
