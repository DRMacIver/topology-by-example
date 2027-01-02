/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# A double diagonal for the second α-property

The terms of a sequence of limits can each receive countably
many rows. Choose one point from every row. At each fixed term
the chosen points should converge to that term. As the terms
approach their limit the entire chosen sets should approach it
uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {z : ℕ → X}

/-- A diagonal at each term with uniform control over the later terms. -/
@[expose] def DoubleDiagonal (x : X) (z : ℕ → X) : Prop :=
  ∀ s : ℕ → ℕ → ℕ → X, (∀ i n, Tendsto (s i n) atTop (𝓝 (z i))) →
    ∃ g : ℕ → ℕ → ℕ, (∀ i, Tendsto (fun n ↦ s i n (g i n)) atTop (𝓝 (z i))) ∧
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, ∀ n, s i n (g i n) ∈ U

/-- Choose beyond prescribed cutoffs with only finitely many
exceptions per neighbourhood over the entire grid. -/
theorem Selects.grid (h : Selects .two y) {s : ℕ → ℕ → ℕ → Y}
    (hs : ∀ i n, Tendsto (s i n) atTop (𝓝 y)) (d : ℕ → ℕ → ℕ) :
    ∃ g : ℕ → ℕ → ℕ, (∀ i n, d i n ≤ g i n) ∧
      ∀ W ∈ 𝓝 y, ∃ N : ℕ, ∀ i n, N ≤ Nat.pair i n → s i n (g i n) ∈ W := by
  let a (p j : ℕ) := s p.unpair.1 p.unpair.2 (d p.unpair.1 p.unpair.2 + j)
  have ha (p) : Tendsto (a p) atTop (𝓝 y) :=
    (hs _ _).comp (tendsto_atTop_mono (show id ≤ (d p.unpair.1 p.unpair.2 + ·) from
      fun _ ↦ Nat.le_add_left _ _) tendsto_id)
  obtain ⟨b, hb⟩ := two_iff_diagonal.mp h a ha
  refine ⟨fun i n ↦ d i n + b (Nat.pair i n), fun _ _ ↦ Nat.le_add_right _ _, fun W hw ↦ ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hb.eventually hw)
  refine ⟨N, fun i n hi ↦ ?_⟩
  have he : a (Nat.pair i n) (b (Nat.pair i n)) ∈ W := hn _ hi
  simpa only [a, Nat.unpair_pair] using he

/-- The second property in the image forces double diagonals for
arbitrary converging lists of limits in a single fibre. -/
theorem FirstFibres.double [T2Space X] {f : X → Y} (h : FirstFibres f)
    (ho : Selects .two y) (hx : f x = y) (he : ∀ i, f (z i) = y)
    (hz : Tendsto z atTop (𝓝 x)) : DoubleDiagonal x z := by
  intro s hs
  subst y
  obtain ⟨d, hd⟩ := h.trim_many hz hs
  choose c hc using fun i ↦ h.trim (z := fun _ ↦ z i) tendsto_const_nhds (hs i)
  have ht (i n) : Tendsto (f ∘ s i n) atTop (𝓝 (f x)) := by
    rw [← he i]
    exact (h.proper.continuous.tendsto _).comp (hs i n)
  obtain ⟨g, hg, hu⟩ := ho.grid ht (fun i n ↦ max (c i n) (d i n))
  refine ⟨g, fun i ↦ tendsto_def.mpr fun U hU ↦ ?_, fun U hU ↦ ?_⟩
  · obtain ⟨W, hw, hh⟩ := hc i U hU
    rw [he i] at hw
    obtain ⟨N, hn⟩ := hu _ hw
    filter_upwards [hh, eventually_ge_atTop N] with n hi hn'
    exact hi _ ((le_max_left _ _).trans (hg _ _)) (hn i n (hn'.trans (Nat.right_le_pair _ _)))
  obtain ⟨W, hw, hh⟩ := hd U hU
  obtain ⟨N, hn⟩ := hu _ hw
  filter_upwards [hh, eventually_ge_atTop N] with i hi hi' n
  exact hi n _ ((le_max_right _ _).trans (hg _ _)) (hn i n (hi'.trans (Nat.left_le_pair _ _)))

end TopologyByExample.Alpha
