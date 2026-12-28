/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Compact covers with a prescribed countable network

In a regular space the network may be taken closed. If every countable
set is closed, each compact witness is itself a member of the network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.LindelofSigma

variable {X : Type*} [TopologicalSpace X]

/-- In regular spaces the equivalent closed-network formulation of the
Lindelöf Σ property holds. -/
theorem iff_closed [RegularSpace X] : LindelofSigma X ↔
    ∃ 𝒦 N : Set (Set X), (∀ K ∈ 𝒦, IsCompact K) ∧ ⋃₀ 𝒦 = univ ∧ N.Countable ∧
      (∀ V ∈ N, IsClosed V) ∧ ∀ K ∈ 𝒦, ∀ U : Set X, IsOpen U → K ⊆ U →
        ∃ V ∈ N, K ⊆ V ∧ V ⊆ U := by
  constructor
  · rintro ⟨N, hn, h⟩
    choose K hx hk hK using h
    refine ⟨range K, closure '' N, forall_mem_range.mpr hk,
      eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨K x, mem_range_self x, hx x⟩,
      hn.image _, forall_mem_image.mpr (fun _ _ ↦ isClosed_closure), ?_⟩
    rintro _ ⟨x, rfl⟩ U ho hs
    obtain ⟨W, hw, hkw, hc⟩ := (hk x).exists_isOpen_closure_subset (ho.mem_nhdsSet.mpr hs)
    obtain ⟨V, hv, hkv, hvw⟩ := hK x _ (hw.mem_nhdsSet.mpr hkw)
    exact ⟨_, mem_image_of_mem _ hv, hkv.trans subset_closure, (closure_mono hvw).trans hc⟩
  rintro ⟨𝒦, N, hk, he, hn, -, h⟩
  refine ⟨N, hn, fun x ↦ ?_⟩
  obtain ⟨K, hm, hx⟩ := mem_sUnion.mp (he.ge (mem_univ x))
  refine ⟨K, hx, hk K hm, fun U hu ↦ ?_⟩
  obtain ⟨W, hw, hs, ht⟩ := mem_nhdsSet_iff_exists.mp hu
  obtain ⟨V, hv, hkv, hvw⟩ := h K hm W hw hs
  exact ⟨V, hv, hkv, hvw.trans ht⟩

/-- All countable sets closed forces countability in Lindelöf Σ-spaces. -/
theorem countable [CountableSetsClosed X] (h : LindelofSigma X) : Countable X := by
  obtain ⟨N, hn, h⟩ := h
  let C := {V ∈ N | IsCompact V}
  have hc : C.Countable := hn.mono fun _ hv ↦ hv.1
  apply countable_univ_iff.mp
  refine (hc.sUnion fun _ hv ↦
    (CountableSetsClosed.finite hv.2.isCountablyCompact).countable).mono fun x _ ↦ ?_
  obtain ⟨K, hx, hk, hK⟩ := h x
  let A := {V ∈ N | ¬V ⊆ K}
  have : Countable A := hn.mono fun _ hv ↦ hv.1
  choose g hg hg' using fun V : A ↦ not_subset.mp V.property.2
  have hs : K ⊆ (range g)ᶜ := by
    rintro _ hy ⟨V, rfl⟩
    exact hg' V hy
  have ho := (CountableSetsClosed.out _ (countable_range g)).isOpen_compl
  obtain ⟨V, hv, hkv, hvg⟩ := hK _ (ho.mem_nhdsSet.mpr hs)
  have hvk : V ⊆ K := by
    by_contra hvk
    let v : A := ⟨V, hv, hvk⟩
    exact hvg (hg v) (mem_range_self v)
  exact mem_sUnion.mpr ⟨V, ⟨hv, (Subset.antisymm hkv hvk) ▸ hk⟩, hkv hx⟩

end TopologyByExample.LindelofSigma
