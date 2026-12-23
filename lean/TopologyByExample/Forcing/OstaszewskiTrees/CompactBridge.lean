/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Bridge
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import all TopologyByExample.Forcing.SubOstaszewski.Bridge

/-!
# Countably compact dense systems in the universe

A dense system of neighbourhoods on `ω₁` in which every sequence has a cluster point gives a
countably compact sub-Ostaszewski space. The notion in the sense of the universe as a transitive
model agrees with the external one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample

/-- There is a dense system of neighbourhoods on `ω₁` in which every sequence has a cluster
point. -/
@[expose] def ExistsCompactDenseSystem : Prop :=
  ∃ N : (Ordinal.omega.{0} 1).ToType → ℕ → Set (Ordinal.omega.{0} 1).ToType,
    NeighbourhoodSystem.IsDenseSystem N ∧
      ∀ f : ℕ → (Ordinal.omega.{0} 1).ToType, ∃ x, ∀ n k : ℕ, ∃ i > k, f i ∈ N x n

/-- A countably compact dense system is a dense system. -/
theorem ExistsCompactDenseSystem.existsDenseSystem (h : ExistsCompactDenseSystem) :
    ExistsDenseSystem :=
  h.imp fun _ h ↦ h.1

/-- A countably compact dense system gives a countably compact sub-Ostaszewski space. -/
theorem ExistsCompactDenseSystem.existsCountablyCompactSubOstaszewskiSpace
    (h : ExistsCompactDenseSystem) : ExistsCountablyCompactSubOstaszewskiSpace := by
  obtain ⟨N, hN, hc⟩ := h
  have := uncountable
  let _ := NeighbourhoodSystem.topology N hN.1
  refine ⟨_, inferInstance, inferInstance, hN.isSubOstaszewski countable_Iio,
    ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun f _ ↦ ?_⟩⟩
  obtain ⟨x, hx⟩ := hc f
  refine ⟨x, mem_univ x, mapClusterPt_iff_frequently.mpr fun s hs ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := (hN.1.hasBasis x).mem_iff.mp hs
  refine Filter.frequently_atTop.mpr fun k ↦ ?_
  obtain ⟨i, hi, hfi⟩ := hx n k
  exact ⟨i, hi.le, hn hfi⟩

namespace Forcing.SubOstaszewski

open NeighbourhoodSystem TransitiveModel

/-- The model `M` contains a dense system of neighbourhoods on its `ω₁` in which every sequence of
`M` has a cluster point. -/
@[expose] def ExistsCompactDenseSystemIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, IsDenseSystemIn M T ∧ IsCompactIn M T

/-- A countably compact dense system in a model is a dense system there. -/
theorem ExistsCompactDenseSystemIn.existsDenseSystemIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : ExistsCompactDenseSystemIn M) : ExistsDenseSystemIn M :=
  h.imp fun _ h ↦ ⟨h.1, h.2.1⟩

private theorem compact_of_code {T : ZFSet.{0}} (hc : IsCompactIn U T) (f : ℕ → W) :
    ∃ x, ∀ n k : ℕ, ∃ i > k, f i ∈ val ⁻¹' sys T (val x) n := by
  let g := ZFSet.sep (fun p ↦ ∃ i, p = ZFSet.pair (zfNat i) (val (f i)).toZFSet)
    (ZFSet.prod ZFSet.omega.{0} (aleph1In U))
  have hg {i : ℕ} {z : ZFSet.{0}} : ZFSet.pair (zfNat i) z ∈ g ↔ z = (val (f i)).toZFSet := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j, hj⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hj
      rw [zfNat_injective h₁, h₂]
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, val_mem _⟩, i, rfl⟩
  have hgf : ZFSet.IsFunc ZFSet.omega.{0} (aleph1In U) g := by
    refine ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨_, hg.mpr rfl, fun y hy ↦ hg.mp hy⟩
  obtain ⟨x, hx, h⟩ := hc g (mem_univ _) hgf
  obtain ⟨x, rfl⟩ := exists_val hx
  refine ⟨x, fun n k ↦ ?_⟩
  obtain ⟨i, hi, hki, b, hb, hn⟩ := h _ (zfNat_mem_omega n) _ (zfNat_mem_omega k)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact ⟨i, zfNat_mem_iff.mp hki, Or.inr (hg.mp hb ▸ hn)⟩

private theorem compact_code {N : W → ℕ → Set W}
    (hc : ∀ f : ℕ → W, ∃ x, ∀ n k : ℕ, ∃ i > k, f i ∈ N x n) : IsCompactIn U (code N) := by
  intro f _ hf
  have hval (i : ℕ) : ∃ x : W, ZFSet.pair (zfNat i) (val x).toZFSet ∈ f := by
    obtain ⟨z, hz, -⟩ := hf.2 _ (zfNat_mem_omega i)
    obtain ⟨x, rfl⟩ := exists_val (ZFSet.pair_mem_prod.mp (hf.1 hz)).2
    exact ⟨x, hz⟩
  choose g hg using hval
  obtain ⟨x, hx⟩ := hc g
  refine ⟨_, val_mem x, fun n hn k hk ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨i, hki, hi⟩ := hx n k
  exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hki, _, hg i, nb_code.mpr hi⟩

/-- The internal notion of a countably compact dense system agrees in the universe with the external
one. -/
theorem existsCompactDenseSystemIn_univ_iff :
    ExistsCompactDenseSystemIn (Set.univ : Set ZFSet.{0}) ↔ ExistsCompactDenseSystem := by
  constructor
  · rintro ⟨T, -, ⟨-, hself, hT, hd⟩, hcc⟩
    refine ⟨_, ⟨system_of_code hT, fun Y hY ↦ ?_⟩, compact_of_code hcc⟩
    let y := ZFSet.sep (fun z ↦ ∃ a ∈ Y, z = (val a).toZFSet) (aleph1In U)
    have hy (a : W) : (val a).toZFSet ∈ y ↔ a ∈ Y := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ha ↦ ⟨val_mem a, a, ha, rfl⟩⟩
      rintro ⟨-, b, hb, he⟩
      rwa [val_injective (Ordinal.toZFSet_injective he)]
    obtain ⟨c, hc, h⟩ := hd y (mem_univ _) ZFSet.sep_subset (by
      rw [countable_iff ZFSet.sep_subset]
      rwa [show {a : W | (val a).toZFSet ∈ y} = Y from Set.ext hy])
    obtain ⟨c, rfl⟩ := exists_val hc
    refine ⟨c, fun a ha n ↦ ?_⟩
    obtain ⟨b, hb, hab⟩ := h _ (val_mem a) (Ordinal.toZFSet_mem_toZFSet_iff.mpr (val_lt.mpr ha)) _
      (zfNat_mem_omega n)
    obtain ⟨b, rfl⟩ := exists_val (ZFSet.sep_subset hb)
    exact ⟨b, Or.inr hab, (hy b).mp hb⟩
  · rintro ⟨N, ⟨hN, hd⟩, hcc⟩
    refine ⟨code N, mem_univ _, ⟨isFunc_code N, fun a ha n hn ↦ ?_, system_code hN,
      fun Y _ hYs hY ↦ ?_⟩, compact_code hcc⟩
    · obtain ⟨a, rfl⟩ := exists_val ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact nb_code.mpr ((hN a).mem n)
    rw [countable_iff hYs] at hY
    obtain ⟨c, hc⟩ := hd _ hY
    refine ⟨_, val_mem c, fun a ha hca n hn ↦ ?_⟩
    obtain ⟨a, rfl⟩ := exists_val ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, hb, hbY⟩ := hc a (val_lt.mp (Ordinal.toZFSet_mem_toZFSet_iff.mp hca)) n
    exact ⟨_, hbY, nb_code.mpr hb⟩

end Forcing.SubOstaszewski

end TopologyByExample
