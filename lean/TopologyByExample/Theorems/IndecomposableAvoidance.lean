/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.TinyBundle008

/-!
# Subcontinua avoiding a prescribed subcontinuum

In an indecomposable metric continuum, two arbitrary nonempty open sets
can be joined by a subcontinuum disjoint from a prescribed proper
subcontinuum. Choose a point of the first open set outside the composant
containing the obstruction and then use density of its own composant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A preconnected Hausdorff space in which intersecting subcontinua
are nested cannot be covered by two proper subcontinua. -/
theorem HasNestedSubcontinua.indecomposable [PreconnectedSpace X]
    (h : HasNestedSubcontinua X) : IndecomposableSpace X := by
  intro A B hA hAc hB hBc he
  by_cases hd : Disjoint A B
  · have hc := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
      isPreconnected_univ A B hA.isClosed hB.isClosed he.ge hd
    exact hc.imp (fun hs => Subset.antisymm (subset_univ _) hs)
      (fun hs => Subset.antisymm (subset_univ _) hs)
  rcases h A B hA hAc hB hBc (not_disjoint_iff_nonempty_inter.mp hd) with hs | hs
  · exact Or.inr ((union_eq_right.mpr hs).symm.trans he)
  exact Or.inl ((union_eq_left.mpr hs).symm.trans he)

/-- A proper subcontinuum of an indecomposable metric continuum can
be avoided by a subcontinuum meeting two specified open sets. -/
theorem IndecomposableSpace.exists_avoiding_subcontinuum [CompactSpace X] [ConnectedSpace X]
    [SecondCountableTopology X] [Nontrivial X] (h : IndecomposableSpace X)
    {F U V : Set X} (hk : IsCompact F) (hc : IsPreconnected F) (hp : F ≠ univ)
    (hu : IsOpen U) (hv : IsOpen V) (hu' : U.Nonempty) (hv' : V.Nonempty) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ Disjoint K F ∧
      (K ∩ U).Nonempty ∧ (K ∩ V).Nonempty := by
  rcases F.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · exact ⟨univ, isCompact_univ, isPreconnected_univ, disjoint_empty _,
      by simpa, by simpa⟩
  obtain ⟨x, hxu, hxz⟩ := h.exists_new_composant (countable_singleton z) hu hu'
  obtain ⟨y, hyx, hyv⟩ := (dense_composant x).exists_mem_open hv hv'
  obtain ⟨K, hK, hKc, hkp, hx, hy⟩ := hyx
  refine ⟨K, hK, hKc, disjoint_left.mpr ?_, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩⟩
  intro w hw hw'
  exact hxz z rfl (h.mem_composant_trans (y := w) ⟨F, hk, hc, hp, hz, hw'⟩
    ⟨K, hK, hKc, hkp, hw, hx⟩)

/-- In a space with nested subcontinua, unless a given compact
connected set covers a nondegenerate metric continuum, it can be
avoided while crossing between two of the latter's open sets. -/
theorem HasNestedSubcontinua.avoiding [SecondCountableTopology X]
    (h : HasNestedSubcontinua X) {B F U V : Set X}
    (hb : IsCompact B) (hc : IsConnected B) (hn : B.Nontrivial)
    (hk : IsCompact F) (hf : IsPreconnected F) (hp : ¬B ⊆ F)
    (hu : IsOpen U) (hv : IsOpen V) (hu' : (B ∩ U).Nonempty) (hv' : (B ∩ V).Nonempty) :
    ∃ K : Set X, K ⊆ B ∧ IsCompact K ∧ IsPreconnected K ∧ Disjoint K F ∧
      (K ∩ U).Nonempty ∧ (K ∩ V).Nonempty := by
  by_cases hd : Disjoint B F
  · exact ⟨B, Subset.rfl, hb, hc.2, hd, hu', hv'⟩
  have hfb := (h B F hb hc.2 hk hf (not_disjoint_iff_nonempty_inter.mp hd)).resolve_left hp
  let i := (Subtype.val : B → X)
  have hi : Continuous i := continuous_subtypeVal
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb
  have : ConnectedSpace B := isConnected_iff_connectedSpace.mp hc
  have : Nontrivial B := hn.coe_sort
  have hF : IsPreconnected (i ⁻¹' F) := by
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    unfold i
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hfb]
  have hF' : i ⁻¹' F ≠ univ := by
    intro he
    exact hp (fun x hx => (show (⟨x, hx⟩ : B) ∈ i ⁻¹' F from he.ge (mem_univ _)))
  obtain ⟨x, hx, hxu⟩ := hu'
  obtain ⟨y, hy, hyv⟩ := hv'
  obtain ⟨K, hK, hKc, hkd, ⟨u, huk, huU⟩, v, hvk, hvV⟩ :=
    (h.of_injective hi Subtype.val_injective).indecomposable.exists_avoiding_subcontinuum
      (hk.isClosed.preimage hi).isCompact hF hF' (hu.preimage hi) (hv.preimage hi)
      ⟨⟨x, hx⟩, hxu⟩ ⟨⟨y, hy⟩, hyv⟩
  refine ⟨i '' K, ?_, hK.image hi, hKc.image i hi.continuousOn, ?_,
    ⟨i u, mem_image_of_mem _ huk, huU⟩, i v, mem_image_of_mem _ hvk, hvV⟩
  · rintro _ ⟨a, -, rfl⟩
    exact a.property
  · rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ h'
    exact disjoint_left.mp hkd ha h'

end TopologyByExample
