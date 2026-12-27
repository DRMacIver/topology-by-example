/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinNetwork
public import TopologyByExample.Spaces.LeptinRepresentatives

/-!
# Topological consequences of finitely many rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

theorem finite_p [Finite J] : PSpace (Power I J) where
  isOpen_of_isGδ U hu := by
    let := Fintype.ofFinite J
    obtain ⟨V, ho, rfl⟩ := hu.eq_iInter_nat
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    choose R A ha hs using fun n ↦ small ((ho n).mem_nhds (mem_iInter.mp hx n))
    refine mem_of_superset ((window_open x Finset.univ (countable_iUnion ha)).mem_nhds
      mem_window) ?_
    intro y hy
    exact mem_iInter.mpr fun n ↦ hs n fun j _ ↦
      (hy j (Finset.mem_univ _)).mono (subset_iUnion A n)

theorem compact_finite [Finite J] {K : Set (Power I J)} (hk : IsCompact K) : K.Finite := by
  have : PSpace (Power I J) := finite_p
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact Set.finite_coe_iff.mp PSpace.finite_of_countablyCompactSpace

theorem columns_countable [Finite J] {A : Set I} (ha : A.Countable) :
    (onColumns J A).Countable := by
  let := Fintype.ofFinite J
  obtain ⟨E, he, hs⟩ := sample (id : Power I J → Power I J) A
  apply ((he ha).image fun x j ↦ trim A (x j)).mono
  intro x hx
  obtain ⟨y, hy, h⟩ := hs x Finset.univ
  refine ⟨y, hy, funext fun j ↦ Row.ext (Set.ext fun i ↦ ?_)⟩
  exact ⟨fun hi ↦ (h j (Finset.mem_univ _) i hi.2).mp hi.1, fun hi ↦
    ⟨(h j (Finset.mem_univ _) i (hx j hi)).mpr hi, hx j hi⟩⟩

/-- Any finite collection of arrays using a union of increasingly
many columns is supported at some finite stage. -/
theorem stage_support [Finite J] {A : ℕ → Set I} (hm : Monotone A)
    {D : Set (Power I J)} (hd : D.Finite) (hs : D ⊆ onColumns J (⋃ n, A n)) :
    ∃ n, D ⊆ onColumns J (A n) := by
  let T := ⋃ x ∈ D, ⋃ j, (x j).val
  have ht : T.Finite := hd.biUnion fun x _ ↦ finite_iUnion fun j ↦ finite (x j)
  have he : T ⊆ ⋃ n, A n := by
    intro i hi
    obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp hi
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hs hx j hj
  obtain ⟨n, hn⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := ht.toFinset) (by rwa [ht.coe_toFinset])
  rw [ht.coe_toFinset] at hn
  exact ⟨n, fun x hx j i hi ↦ hn (mem_iUnion₂.mpr ⟨x, hx, mem_iUnion.mpr ⟨j, hi⟩⟩)⟩

end TopologyByExample.Leptin
