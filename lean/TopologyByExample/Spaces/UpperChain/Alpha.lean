/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Base
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Operators.AlphaTransfers

/-!
# Amalgamating convergent sets below a Scott chain

If infinitely many of the sets have infinite upper trace, take all
their upper points. Otherwise a tail has infinite lower traces, to
which we can apply the assumption on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.UpperChain

open Alpha

variable {K : Type} [TopologicalSpace K]

local notation "ι₀" => Point.lower (K := K)
local notation "ι₁" => Point.upper (K := K)

/-- The lower trace of a set converging at a lower point still converges there. -/
theorem lower_converges {x : K} {A : Set (Point K)} (h : Converges (ι₀ x) A) :
    Converges x (ι₀ ⁻¹' A) := by
  intro U hu
  rw [lowerEmbedding.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  exact ((h V hv).preimage lowerEmbedding.injective.injOn).subset
    (fun _ ha ↦ ⟨ha.1, fun hy ↦ ha.2 (hs hy)⟩)

/-- Adding a Scott chain preserves α₃. -/
theorem alphaThree (h : Space .three K) : Space .three (Point K) := by
  constructor
  rintro (x | x) s hs hp
  case upper =>
    exact Alpha.amalgamate upperEmbedding (two_three (one_two firstCountable)) x s hs hp
  by_cases hi : {n | (s n ∩ range ι₁).Infinite}.Infinite
  · let A := (⋃ n, s n) ∩ range ι₁
    have hsub (n) : s n ∩ range ι₁ ⊆ s n ∩ A :=
      fun z hz ↦ ⟨hz.1, mem_iUnion.mpr ⟨n, hz.1⟩, hz.2⟩
    obtain ⟨n, hn⟩ := hi.nonempty
    refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
      (show (s n ∩ range ι₁).Infinite from hn).mono ((hsub n).trans inter_subset_right), ?_,
      hi.mono (fun n hn ↦ Set.Infinite.mono (hsub n) hn)⟩
    intro U hu
    refine finite_empty.subset ?_
    rintro _ ⟨⟨_, y, rfl⟩, hy⟩
    exact (hy ((upper_specializes_lower y x).pure_le_nhds hu)).elim
  obtain ⟨m, hm⟩ := (not_infinite.mp hi).bddAbove
  let j (n : ℕ) := m + 1 + n
  let t (n : ℕ) := ι₀ ⁻¹' s (j n)
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges x (t n) := by
    refine ⟨(hs _).1.preimage lowerEmbedding.injective, ?_, lower_converges (hs _).2.2⟩
    intro hn
    have hfin : (s (j n) ∩ range ι₁).Finite := by
      by_contra hi'
      have : j n ≤ m := hm hi'
      unfold j at this
      omega
    apply (hs (j n)).2.1
    refine ((hn.image ι₀).union hfin).subset ?_
    rintro (y | y) hy
    · exact Or.inl ⟨y, hy, rfl⟩
    · exact Or.inr ⟨hy, mem_range_self y⟩
  obtain ⟨A, hA, hc, hiA, hu, hcap⟩ := h.out x t ht (by intro he; cases he)
  refine ⟨ι₀ '' A, ?_, hc.image _, hiA.image lowerEmbedding.injective.injOn, ?_, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hA hy)
    exact mem_iUnion.mpr ⟨j n, hn⟩
  · intro U hU
    refine ((hu _ (lowerEmbedding.continuous.continuousAt.preimage_mem_nhds hU)).image ι₀).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
    exact ⟨y, ⟨hy, hn⟩, rfl⟩
  · change {n | (t n ∩ A).Infinite}.Infinite at hcap
    have hj : Function.Injective j := fun _ _ he ↦ Nat.add_left_cancel he
    refine (hcap.image hj.injOn).mono ?_
    rintro _ ⟨n, hn, rfl⟩
    change (t n ∩ A).Infinite at hn
    change (s (j n) ∩ ι₀ '' A).Infinite
    rw [← image_preimage_inter]
    exact hn.image lowerEmbedding.injective.injOn

end TopologyByExample.UpperChain
