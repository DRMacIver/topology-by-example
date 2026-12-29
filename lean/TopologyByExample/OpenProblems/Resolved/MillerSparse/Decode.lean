/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Model
public import TopologyByExample.Forcing.FillingAxiom.Consistent

/-!
# Decoding the sparse family

Read the three lists as sequences indexed by the countable ordinals.
The third list, as a family of subsets of ℕ, meets any prescribed sequence
of infinite sets simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSparse

open TransitiveModel

open Set UniverseCode Filling
open MillerBridge (R U)

/-- Each sufficiently late gap in `x` contains at least two points of `y`. -/
def Spaced (x y : Set ℕ) : Prop :=
  ∃ k : ℕ, ∀ m ∈ x, ∀ n ∈ x, k < m → m < n →
    ∃ i ∈ y, ∃ j ∈ y, m < i ∧ i < j ∧ j < n

/-- A reaping list, a list of markers and a simultaneous hitting list. -/
structure Matrix where
  /-- A list reaping all sets of naturals. -/
  B : OmegaOne → Set ℕ
  /-- Markers serving as intermediate bounds. -/
  Y : OmegaOne → Set ℕ
  /-- The list that will define a space of reals. -/
  X : OmegaOne → Set ℕ
  /-- The dichotomy for a reaping family. -/
  reaps : ∀ A : Set ℕ, ∃ i, B i ⊆ A ∨ Disjoint (B i) A
  /-- The markers are spaced relative to the earlier reaping sets. -/
  left : ∀ i j, j ≤ i → Spaced (Y i) (B j)
  /-- The selectors are spaced relative to the earlier markers. -/
  right : ∀ i j, j ≤ i → Spaced (X i) (Y j)
  /-- Every sequence of infinite sets is hit infinitely often by one selector. -/
  hits : Alpha.OmegaHitting (range X)

private def decodeList (B : ZFSet.{0}) (i : OmegaOne) : Set ℕ :=
  nat.preim (apply B (pt i))

private theorem decoded {B : ZFSet.{0}} {i : OmegaOne}
    (h : IsInfiniteSubOmega (apply B (pt i))) :
    R.enc (decodeList B i) = apply B (pt i) := nat.subsetCode_preim h.1

private theorem spaced {x y : Set ℕ} (h : Thin (R.enc x) (R.enc y)) : Spaced x y := by
  obtain ⟨k, h⟩ := nat.ex_iff.mp h
  refine ⟨k, fun m hm n hn hkm hmn ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := nat.ex_subset_iff.mp
    (h _ (nat.enc_mem.mpr hm) _ (nat.enc_mem.mpr hn)
      (zfNat_mem_iff.mpr hkm) (zfNat_mem_iff.mpr hmn))
  obtain ⟨j, hj, hmi, hij, hjn⟩ := nat.ex_subset_iff.mp h
  exact ⟨i, hi, j, hj, zfNat_mem_iff.mp hmi, zfNat_mem_iff.mp hij, zfNat_mem_iff.mp hjn⟩

/-- The internal matrix gives a matrix of sets of naturals. -/
theorem matrix (h : MatrixIn U) : Nonempty Matrix := by
  obtain ⟨B, -, Y, -, X, -, hxf, hi, ht, hr, hh⟩ := h
  have hp (i : OmegaOne) : pt i ∈ aleph1In U := mem_aleph1.mpr ⟨i, rfl⟩
  have hj (i j : OmegaOne) (h : j ≤ i) : pt j ∈ insert (pt i) (pt i) :=
    ZFSet.mem_insert_iff.mpr (h.eq_or_lt.imp (congrArg pt) pt_mem_pt.mpr)
  have hb (i) := decoded (i := i) (hi _ (hp i)).1
  have hy (i) := decoded (i := i) (hi _ (hp i)).2.1
  have hx (i) := decoded (i := i) (hi _ (hp i)).2.2
  refine ⟨⟨decodeList B, decodeList Y, decodeList X, fun A ↦ ?_,
    fun i j h ↦ spaced ?_, fun i j h ↦ spaced ?_, ?_⟩⟩
  · obtain ⟨i, hi, h⟩ := hr _ (R.mem A)
    obtain ⟨i, rfl⟩ := mem_aleph1.mp hi
    rw [← hb i] at h
    refine ⟨i, h.imp MillerBridge.subset_iff.mp ?_⟩
    intro he
    refine disjoint_left.mpr fun n hn ha ↦ ZFSet.notMem_empty (nat.enc n) ?_
    rw [← he]
    exact ZFSet.mem_inter.mpr ⟨nat.enc_mem.mpr hn, nat.enc_mem.mpr ha⟩
  · rw [hy, hb]
    exact (ht _ (hp i) _ (hj i j h)).1
  · rw [hx, hy]
    exact (ht _ (hp i) _ (hj i j h)).2
  apply hitting_iff.mp
  have he : R.subsetCode (range (decodeList X)) = ran X := by
    ext z
    rw [R.mem_subsetCode, mem_ran]
    constructor
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩
      rw [hx]
      exact ⟨pt i, pair_apply_mem (isFunction_of_isFunc hxf)
        ((dom_eq_of_isFunc hxf).symm ▸ hp i)⟩
    rintro ⟨a, ha⟩
    obtain ⟨i, rfl⟩ := mem_aleph1.mp (ZFSet.pair_mem_prod.mp (hxf.1 ha)).1
    exact ⟨_, mem_range_self i, (hx i).trans (apply_eq_of_mem (isFunction_of_isFunc hxf) ha)⟩
  rw [he]
  exact hh

end TopologyByExample.Forcing.MillerSparse
