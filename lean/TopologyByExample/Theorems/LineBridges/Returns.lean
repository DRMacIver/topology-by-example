/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Images

/-!
# Visits to neighbourhoods along the sequence of marks and bridges

An unbounded walk with forward steps of size at most one
must spend at least a block's length of consecutive steps
inside the block when crossing it for the first time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- Each neighbourhood of the point meets every sufficiently late
block of consecutive vertices of length one more than the given bound. -/
def Returns (i : I) (x : D.Space) (L : ℕ) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ N, ∀ n ≥ N, ∃ k, n ≤ k ∧ k ≤ n + L ∧ D.vertex i k ∈ U

private theorem block {p : ℕ → ℕ} (hs : ∀ n, p (n + 1) ≤ p n + 1)
    (hu : ¬ ∃ k, ∀ n, p n < k) (N L n : ℕ) (hn : p N ≤ n) :
    ∃ m ≥ N, ∀ k, m ≤ k → k ≤ m + L → n ≤ p k ∧ p k ≤ n + L := by
  classical
  have inc (k t : ℕ) (h : k ≤ t) : p t ≤ p k + (t - k) := by
    induction t, h using Nat.le_induction with
    | base => simp
    | succ i hi ih =>
      have := hs i
      omega
  have h : ∃ t, N ≤ t ∧ n + L < p t := by
    obtain ⟨b, hb⟩ := ((finite_Iio N).image p).bddAbove
    by_contra! he
    apply hu
    refine ⟨b + n + L + 1, fun i ↦ ?_⟩
    rcases lt_or_ge i N with hi | hi
    · have := hb (mem_image_of_mem p hi)
      omega
    have := he i hi
    omega
  let t := Nat.find h
  have ht : N ≤ t ∧ n + L < p t := Nat.find_spec h
  have := inc N t ht.1
  refine ⟨t - (L + 1), by omega, fun k hk hk' ↦ ?_⟩
  have := inc k t (by omega)
  have hsmall : ¬ (N ≤ k ∧ n + L < p k) := Nat.find_min h (show k < t by omega)
  omega

variable [T2Space Y]

/-- A nonconstant map preserves the bound on gaps between visits. -/
theorem returns_image {X J : Type} [TopologicalSpace X] [T2Space X] (E : Rows X J)
    {i : I} (hd : D.DenseRow i) {f : D.Space → E.Space} (hf : Continuous f)
    (hn : ¬ ∀ x y, f x = f y) :
    ∃ j : J, ∀ x L, D.Returns i x L → E.Returns j (f x) L := by
  rcases D.image_walk E hd hf with h | ⟨j, p, hp, hs, hu⟩
  · exact (hn h).elim
  refine ⟨j, fun x L h U hU ↦ ?_⟩
  obtain ⟨N, hN⟩ := h _ (hf.tendsto x hU)
  refine ⟨p N, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hk⟩ := block hs hu N L n hn
  obtain ⟨k, hmk, hkm, hx⟩ := hN m hm
  exact ⟨p k, (hk k hmk hkm).1, (hk k hmk hkm).2, hp k ▸ (show f (D.vertex i k) ∈ U from hx)⟩

end Rows

end TopologyByExample.LineBridges
