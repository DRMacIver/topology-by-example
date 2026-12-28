/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HittingPrinciples
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Nth
import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Order.Filter.Cofinite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Small hitting families bound the size of sets of reals

A set of reals avoids sequences if for every sequence of points there are positive radii such that
each point of the set lies in only finitely many of the corresponding punctured intervals. If every
ω-hitting family contains an ω-hitting subfamily of size at most `ℵ₁`, then a set of reals that
avoids sequences has at most `ℵ₁` elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverSelections

open Alpha

/-- For every sequence of points there are positive radii such that every point of the set lies in
only finitely many of the punctured intervals with these centres and radii. -/
def Avoids (X : Set ℝ) : Prop :=
  ∀ z : ℕ → ℝ, ∃ ε : ℕ → ℝ, (∀ i, 0 < ε i) ∧ ∀ x ∈ X, ∀ᶠ i in atTop, x = z i ∨ ε i < |x - z i|

theorem Avoids.mono {X Y : Set ℝ} (h : Avoids X) (hY : Y ⊆ X) : Avoids Y := fun z ↦
  (h z).imp fun _ hε ↦ ⟨hε.1, fun x hx ↦ hε.2 x (hY hx)⟩

/-- Centres of intervals that cover `[a, a + 1]` infinitely often. -/
noncomputable def centre (a : ℝ) (n : ℕ) : ℝ := a + (n - n.sqrt * n.sqrt : ℕ) / (n.sqrt + 1)

/-- The radii of the intervals. -/
noncomputable def radius (n : ℕ) : ℝ := 1 / (n.sqrt + 1)

theorem tendsto_radius : Tendsto radius atTop (𝓝 0) := by
  have h : Tendsto Nat.sqrt atTop atTop := tendsto_atTop_atTop.mpr fun b ↦
    ⟨b * b, fun n hn ↦ Nat.le_sqrt.mpr hn⟩
  exact tendsto_one_div_add_atTop_nhds_zero_nat.comp h

theorem centre_mem (a : ℝ) (n : ℕ) : centre a n ∈ Icc a (a + 2) := by
  have h : (n - n.sqrt * n.sqrt : ℕ) ≤ 2 * (n.sqrt + 1) := by
    have := Nat.sqrt_le_add n
    omega
  have h' : ((n - n.sqrt * n.sqrt : ℕ) : ℝ) ≤ 2 * (n.sqrt + 1) := by exact_mod_cast h
  have hp : (0 : ℝ) < n.sqrt + 1 := by positivity
  refine ⟨le_add_of_nonneg_right (by positivity), ?_⟩
  unfold centre
  have := (div_le_iff₀ hp).mpr h'
  linarith

theorem infinite_covering {a x : ℝ} (hx : x ∈ Icc a (a + 1)) :
    {n | |x - centre a n| ≤ radius n}.Infinite := by
  refine infinite_of_not_bddAbove fun ⟨M, hM⟩ ↦ ?_
  let m := M + 1
  let j := ⌊(x - a) * (m + 1)⌋₊
  have hp : (0 : ℝ) < m + 1 := by positivity
  have h0 : 0 ≤ (x - a) * (m + 1) := mul_nonneg (by linarith [hx.1]) hp.le
  have hj : j ≤ m + 1 := by
    refine Nat.floor_le_of_le ?_
    push_cast
    nlinarith [hx.2]
  have hs : (m * m + j).sqrt = m := Nat.sqrt_add_eq m (by omega)
  have hn : |x - centre a (m * m + j)| ≤ radius (m * m + j) := by
    unfold centre radius
    rw [hs, Nat.add_sub_cancel_left]
    have h1 := Nat.floor_le h0
    have h2 := Nat.lt_floor_add_one ((x - a) * (m + 1))
    have he : x - (a + (j : ℝ) / (m + 1)) = ((x - a) * (m + 1) - j) / (m + 1) := by
      field_simp
      ring
    rw [he, abs_div, abs_of_pos hp]
    refine div_le_div_of_nonneg_right ?_ hp.le
    rw [abs_le]
    constructor <;> linarith
  have h3 : m * m + j ≤ M := hM hn
  have h4 : m ≤ m * m := Nat.le_mul_self m
  omega

/-- The indices of intervals that cover only few points of a set infinitely often. -/
def fewHits (X : Set ℝ) (a : ℝ) : Set (Set ℕ) :=
  {B | B.Infinite ∧ #{x ∈ X | {n ∈ B | |x - centre a n| ≤ radius n}.Infinite} ≤ ℵ₁}

/-- For a set that avoids sequences, the families of intervals with few hits are ω-hitting. -/
theorem omegaHitting_fewHits {X : Set ℝ} (h : Avoids X) (a : ℝ) : OmegaHitting (fewHits X a) := by
  intro A hA
  have hsub (i : ℕ) : ∃ (e : ℕ → ℕ) (z : ℝ), StrictMono e ∧ (∀ k, e k ∈ A i) ∧
      Tendsto (fun k ↦ centre a (e k)) atTop (𝓝 z) := by
    have hn := Nat.nth_strictMono (hA i)
    obtain ⟨z, -, φ, hφ, hz⟩ := (isCompact_Icc (a := a) (b := a + 2)).tendsto_subseq
      fun k ↦ centre_mem a (Nat.nth (· ∈ A i) k)
    exact ⟨_, z, hn.comp hφ, fun k ↦ Nat.nth_mem_of_infinite (hA i) _, hz⟩
  choose e z he heA hz using hsub
  obtain ⟨ε, hε, hX⟩ := h z
  have hr (i) : Tendsto (fun k ↦ radius (e i k)) atTop (𝓝 0) :=
    tendsto_radius.comp (he i).tendsto_atTop
  let B : Set ℕ := {n | ∃ i k, e i k = n ∧ radius n + |centre a n - z i| < ε i}
  have hev (i) : ∀ᶠ k in atTop, e i k ∈ B := by
    have h1 : Tendsto (fun k ↦ radius (e i k) + |centre a (e i k) - z i|) atTop (𝓝 0) := by
      have := (hr i).add ((hz i).sub_const (z i)).abs
      simpa using this
    filter_upwards [h1.eventually (gt_mem_nhds (hε i))] with k hk
    exact ⟨i, k, rfl, hk⟩
  have hhit (i) : (A i ∩ B).Infinite := by
    have h1 : {k | e i k ∈ B}.Infinite := Nat.frequently_atTop_iff_infinite.mp (hev i).frequently
    refine (h1.image (he i).injective.injOn).mono ?_
    rintro _ ⟨k, hk, rfl⟩
    exact ⟨heA i k, hk⟩
  refine ⟨B, ⟨(hhit 0).mono inter_subset_right, ?_⟩, hhit⟩
  have hsubset : {x ∈ X | {n ∈ B | |x - centre a n| ≤ radius n}.Infinite} ⊆ range z := by
    rintro x ⟨hxX, hx⟩
    by_contra hxz
    obtain ⟨I, hI⟩ := eventually_atTop.mp (hX x hxX)
    refine hx (((finite_Iio I).biUnion (t := fun i ↦
      e i '' {k | |x - centre a (e i k)| ≤ radius (e i k)}) fun i _ ↦ Finite.image _ ?_).subset ?_)
    · have h1 : Tendsto (fun k ↦ |x - centre a (e i k)| - radius (e i k)) atTop
          (𝓝 (|x - z i| - 0)) := ((tendsto_const_nhds.sub (hz i)).abs).sub (hr i)
      have h2 : 0 < |x - z i| - 0 := by
        rw [sub_zero, abs_pos, sub_ne_zero]
        exact fun hc ↦ hxz ⟨i, hc.symm⟩
      have h3 := h1.eventually (lt_mem_nhds h2)
      rw [← Nat.cofinite_eq_atTop] at h3
      exact h3.subset fun k hk hc ↦ absurd hc (not_lt.mpr (sub_nonpos.mpr hk))
    · rintro n ⟨⟨i, k, rfl, hlt⟩, hn⟩
      refine mem_iUnion₂.mpr ⟨i, ?_, k, hn, rfl⟩
      by_contra hi
      refine (hI i (not_lt.mp hi)).elim (fun hc ↦ hxz ⟨i, hc.symm⟩) fun hc ↦ ?_
      have := abs_sub_le x (centre a (e i k)) (z i)
      linarith
  exact (mk_le_mk_of_subset hsubset).trans
    ((mk_le_aleph0_iff.mpr (countable_range z).to_subtype).trans (aleph0_le_aleph 1))

/-- If small ω-hitting families exist, a set of reals that avoids sequences has at most `ℵ₁`
elements. -/
theorem Avoids.card_le {X : Set ℝ} (hp : SmallHitting) (h : Avoids X) : #X ≤ ℵ₁ := by
  have key (k : ℤ) : #(X ∩ Icc (k : ℝ) (k + 1) : Set ℝ) ≤ ℵ₁ := by
    obtain ⟨G, hG, hGc, hhit⟩ := hp (fewHits (X ∩ Icc (k : ℝ) (k + 1)) k)
      (fun B (hB : B ∈ fewHits (X ∩ Icc (k : ℝ) (k + 1)) k) ↦ hB.1)
      (omegaHitting_fewHits (h.mono inter_subset_left) (k : ℝ))
    have hsub : X ∩ Icc (k : ℝ) (k + 1) ⊆
        ⋃ B : G, {x ∈ X ∩ Icc (k : ℝ) (k + 1) |
          {n ∈ (B : Set ℕ) | |x - centre k n| ≤ radius n}.Infinite} := by
      intro x hx
      obtain ⟨B, hB, hi⟩ := hhit (fun _ ↦ {n | |x - centre k n| ≤ radius n})
        fun _ ↦ infinite_covering hx.2
      exact mem_iUnion.mpr ⟨⟨B, hB⟩, hx, (hi 0).mono
        fun n (hn : n ∈ {n | |x - centre k n| ≤ radius n} ∩ B) ↦ ⟨hn.2, hn.1⟩⟩
    refine (mk_le_mk_of_subset hsub).trans ((mk_iUnion_le _).trans ?_)
    refine (mul_le_mul' hGc (ciSup_le' fun B : G ↦ (hG B.property).2)).trans ?_
    exact (mul_eq_self (aleph0_le_aleph 1)).le
  have hX : X ⊆ ⋃ k : ℤ, X ∩ Icc (k : ℝ) (k + 1) := fun x hx ↦
    mem_iUnion.mpr ⟨⌊x⌋, hx, Int.floor_le x, (Int.lt_floor_add_one x).le⟩
  refine (mk_le_mk_of_subset hX).trans ((mk_iUnion_le _).trans ?_)
  refine (mul_le_mul' (mk_le_aleph0.trans (aleph0_le_aleph 1)) (ciSup_le' key)).trans ?_
  exact (mul_eq_self (aleph0_le_aleph 1)).le

end TopologyByExample.OpenProblems.Resolved.LaverSelections
