/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Truncate
public import TopologyByExample.Theorems.MinimalPowers.Capture
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Baire.Lemmas

/-!
# Simultaneous bounds for sequences of primary elements

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

/-- A common power takes a tail of the sequence into G. -/
theorem Vanishing.captured {z : ℕ → K} (hz : Vanishing z) (hp : p.Prime)
    (hc : IsCountablyCompact (G : Set K)) (he : Essential G) (hv : ∀ n, Primary p (z n)) :
    ∃ k : ℕ, ∀ᶠ n in atTop, z n ^ (p ^ k) ∈ G := by
  obtain ⟨f, hf, hr, hs⟩ := hz.products hv
  let A (k : ℕ) := {b | f b ^ (p ^ k) ∈ G}
  have hA (k) : IsClosed (A k) := by
    refine IsSeqClosed.isClosed (fun s x h h' ↦ ?_)
    exact seq_closed hc h ((hf.pow (p ^ k)).continuousAt.tendsto.comp h')
  have hu : ⋃ k, A k = univ := eq_univ_of_forall fun b ↦
    mem_iUnion.mpr ((hr b).captured hp hc he)
  obtain ⟨k, b, hb⟩ := nonempty_interior_of_iUnion_of_closed hA hu
  have h (c) : ∀ᶠ n in atTop, f (stop b c n) ^ (p ^ k) ∈ G :=
    tendsto_stop b c (mem_interior_iff_mem_nhds.mp hb)
  refine ⟨k, ?_⟩
  filter_upwards [h false, h true] with n hl hr
  simp only [hs, Bool.false_eq_true, ↓reduceIte, mul_one, mul_pow] at hl hr
  exact (G.mul_mem_cancel_left hl).mp hr

/-- If the p-orders of the points are bounded at each character then some
element in position n lands in G after raising it to the power p^(2n). -/
theorem diagonal_power (hp : p.Prime) (hc : IsCountablyCompact (G : Set K))
    (he : Essential G) (x : ℕ → K) (hx : ∀ i, Primary p (x i))
    (hb : ∀ χ : Chars K, ∃ d : ℕ, ∀ i, χ (x i) ^ (p ^ d) = 1) :
    ∃ n : ℕ, x n ^ (p ^ (n + n)) ∈ G := by
  let z (n : ℕ) := x n ^ (p ^ n)
  have hz : Vanishing z := by
    intro χ
    obtain ⟨d, hd⟩ := hb χ
    filter_upwards [eventually_ge_atTop d] with i hi
    exact (map_pow χ (x i) _).trans (later_pow (hd i) hi)
  have hv (n) : Primary p (z n) := by
    intro χ
    obtain ⟨d, hd⟩ := hx n χ
    exact ⟨d, by rw [show z n = x n ^ (p ^ n) from rfl, map_pow, ← pow_mul, mul_comm,
      pow_mul, hd, one_pow]⟩
  obtain ⟨k, hk⟩ := hz.captured hp hc he hv
  obtain ⟨n, hn, hl⟩ := (hk.and (eventually_ge_atTop k)).exists
  obtain ⟨i, hi⟩ := Nat.exists_eq_add_of_le hl
  refine ⟨n, ?_⟩
  rw [pow_add, pow_mul]
  change z n ^ (p ^ n) ∈ G
  nth_rw 2 [hi]
  rw [pow_add, pow_mul]
  exact G.pow_mem hn _

end TopologyByExample.MinimalPowers
