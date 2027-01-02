/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.SparseHalf
public import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Fewer than 𝔥 factors with α₁.₅ yield α₂ on the product

Pack infinitely many points from each of the first n rows into
the nth new row. Choose all points at once to ensure the new
rows have sparse projections in every factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- The α₁.₅ condition in each factor gives α₂ on the product
of fewer than 𝔥 spaces. No separation is assumed. -/
theorem two_pi_of_half_of_lt_distributivity (hi : #I < distributivityNumber)
    (h : ∀ i, Space .half (Y i)) : Space .two (∀ i, Y i) := by
  constructor
  intro x s hs _
  let e : ℕ × (ℕ × ℕ) ≃ ℕ := (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  have hs' : Rows x (fun k ↦ s (e.symm k).1) := fun _ ↦ hs _
  obtain ⟨f, hf, hfs, hfi⟩ := Fusion.avoid_collisions hs'
    (hi.trans_le distributivityNumber_le_boundingNumber) eval continuous_apply
  let b (i n : ℕ) := range fun k ↦ f (e (i, n, k))
  have hb (i n : ℕ) : b i n ⊆ s i := by
    rintro _ ⟨k, rfl⟩
    simpa only [Equiv.symm_apply_apply] using hfs (e (i, n, k))
  have hin (i n : ℕ) : (b i n).Infinite :=
    infinite_range_of_injective (fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj
      (e.injective (hf he))).2).2)
  let t (n) := ⋃ i ∈ Iic n, b i n
  have ht (n) : t n ⊆ ⋃ j, s j :=
    iUnion₂_subset fun i _ ↦ (hb i n).trans (subset_iUnion s i)
  have hsub : ⋃ n, t n ⊆ range f := by
    refine iUnion_subset fun n ↦ iUnion₂_subset fun i _ ↦ ?_
    rintro _ ⟨k, rfl⟩
    exact mem_range_self _
  have hr : Rows x t := by
    intro n
    refine ⟨(countable_iUnion (fun i ↦ (hs i).1)).mono (ht n),
      (hin n n).mono (subset_iUnion₂ n (mem_Iic.mpr le_rfl)), fun U hu ↦ ?_⟩
    refine ((finite_Iic n).biUnion (t := fun i ↦ s i \ U)
      (fun i _ ↦ (hs i).2.2 U hu)).subset ?_
    rintro z ⟨hz, hz'⟩
    obtain ⟨i, hin, hzi⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, hin, hb i n hzi, hz'⟩
  have hd : Pairwise (Disjoint on t) := by
    intro n m hnm
    apply disjoint_left.mpr
    intro z hzn hzm
    obtain ⟨i, _, k, rfl⟩ := mem_iUnion₂.mp hzn
    obtain ⟨j, _, l, he⟩ := mem_iUnion₂.mp hzm
    exact hnm ((Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).1.symm)
  have hp (i : I) : ∃ D : Set (∀ i, Y i), D.Finite ∧
      InjOn (eval i) (((⋃ n, t n) \ D) \ {z | ∀ U ∈ 𝓝 (x i), z i ∈ U}) := by
    obtain ⟨D, hD, hj⟩ := hfi i
    exact ⟨D, hD, hj.mono (sdiff_subset_sdiff
      (sdiff_subset_sdiff hsub Subset.rfl) Subset.rfl)⟩
  obtain ⟨A, ha, hc, hA⟩ := Fusion.sparse_half hr hd hi eval continuous_apply h hp
  change {n | (t n \ A).Finite}.Infinite at hA
  have hit (i) : (s i ∩ A).Infinite := by
    obtain ⟨n, hn, hin'⟩ := hA.exists_gt i
    refine ((hin i n).sdiff hn).mono fun z (hz : z ∈ b i n \ (t n \ A)) ↦ ⟨hb i n hz.1, ?_⟩
    exact by_contra fun hza ↦ hz.2 ⟨mem_iUnion₂.mpr ⟨i, hin'.le, hz.1⟩, hza⟩
  exact ⟨A, ha.trans (iUnion_subset ht), (countable_range f).mono (ha.trans hsub),
    (hit 0).mono inter_subset_right, converges_pi hc, hit⟩

end TopologyByExample.Alpha
