/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.SparsePoint
public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.LeafBundle027

/-!
# Points of countable character in subspaces of W-groups

A compact set with countably generated neighbourhood filter allows us
to lift a Gδ point to the ambient space. For a subspace of a W-group
the compact set is Corson and therefore supplies the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] {K : Set X}

/-- Countable outer character gives a Gδ set in a T₁ space. -/
theorem gdelta_of_character [T1Space X] (hb : (𝓝ˢ K).IsCountablyGenerated) : IsGδ K := by
  obtain ⟨U, hu, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, fun n ↦ (hu n).1,
    Subset.antisymm (subset_iInter fun n ↦ (hu n).2) ?_⟩
  intro y hy
  by_contra hn
  obtain ⟨n, hs⟩ := hh.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr
    (subset_compl_singleton_iff.mpr hn))
  exact hs (mem_iInter.mp hy n) rfl

/-- A relative Gδ point of a Gδ subset is an ambient Gδ point. -/
theorem lift_gdelta_point (hK : IsGδ K) {x : K} (hx : IsGδ ({x} : Set K)) :
    IsGδ ({x.val} : Set X) := by
  obtain ⟨U, hu, he⟩ := hx.eq_iInter_nat
  choose V hv hvu using fun n ↦ isOpen_induced_iff.mp (hu n)
  have hm (y : K) : y = x ↔ y.val ∈ ⋂ n, V n := by
    rw [← mem_singleton_iff, he, mem_iInter, mem_iInter]
    exact forall_congr' fun n ↦ by rw [← hvu n]; rfl
  have heq : ({x.val} : Set X) = K ∩ ⋂ n, V n := by
    refine Subset.antisymm (singleton_subset_iff.mpr ⟨x.property, (hm x).mp rfl⟩) ?_
    rintro y ⟨hyk, hy⟩
    exact congrArg Subtype.val ((hm ⟨y, hyk⟩).mpr hy)
  exact heq.symm ▸ hK.inter (IsGδ.iInter_of_isOpen hv)

variable [T0Space X] [EmbedsInWGroup X]

/-- A nonempty compact set of countable character in a T₀ subspace of a
W-group contains an ambient Gδ point. -/
theorem wgroup_gdelta_point (hn : K.Nonempty) (hk : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) : ∃ x ∈ K, IsGδ ({x} : Set X) := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  have : Nonempty K := hn.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : EmbedsInWGroup K := EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal
  have : CorsonCompactSpace K := CorsonGames.group
  obtain ⟨x, hx⟩ := corson_gdelta (X := K)
  exact ⟨_, x.property, lift_gdelta_point (gdelta_of_character hb) hx⟩

/-- In a T₀ subspace of a W-group of pointwise countable type, every
nonempty Gδ set contains a point of countable character. -/
theorem wgroup_gdelta_dense (ht : PointwiseCountableType X)
    {s : Set X} (hs : IsGδ s) (hn : s.Nonempty) :
    ∃ x ∈ s, (𝓝 x).IsCountablyGenerated := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  have : EmbedsInWGroup s := EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal
  have hp : PointwiseCountableType s := ht.gδ IsEmbedding.subtypeVal
    (by rwa [Subtype.range_coe])
  obtain ⟨x, hx⟩ := hn
  obtain ⟨K, hxk, hk, hb⟩ := hp ⟨x, hx⟩
  obtain ⟨y, _, hy⟩ := wgroup_gdelta_point ⟨_, hxk⟩ hk hb
  exact ⟨_, y.property, HasCountableTypeAt.firstCountableAt (ht y) (lift_gdelta_point hs hy)⟩

end TopologyByExample.Independence
