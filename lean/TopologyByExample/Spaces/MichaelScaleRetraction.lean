/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleChoice
public import TopologyByExample.Spaces.MichaelRetained
public import TopologyByExample.Theorems.RetractGames

/-!
# Reading the finite part of a stamped Michael scale

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open ScaleSets MichaelModification

/-- Spread a set out over the even positions. -/
def spread (x : ℕ → Bool) (n : ℕ) : Bool := if n % 2 = 0 then x (n / 2) else false

/-- Read even positions until the first occupied odd position. -/
def read (x : ℕ → Bool) (n : ℕ) : Bool :=
  if ∀ i ≤ n, x (2 * i + 1) = false then x (2 * n) else false

theorem continuous_spread : Continuous spread := by
  apply continuous_pi
  intro n
  unfold spread
  split_ifs
  · exact continuous_apply _
  · exact continuous_const

theorem continuous_read : Continuous read := by
  refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
  have h : ∀ᶠ y in 𝓝 x, ∀ i ∈ Finset.range (2 * n + 2), y i = x i := by
    refine (eventually_all_finset _).mpr fun i _ ↦ ?_
    exact (continuous_apply i).continuousAt.eventually
      ((isOpen_discrete {x i}).eventually_mem rfl)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [h] with y hy
  have he : (∀ i ≤ n, y (2 * i + 1) = false) ↔ ∀ i ≤ n, x (2 * i + 1) = false := by
    refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
    rw [hy _ (Finset.mem_range.mpr (by omega))]
  change read x n = read y n
  simp only [read, he, hy (2 * n) (Finset.mem_range.mpr (by omega))]

theorem mem_spread {x : ℕ → Bool} (hx : x ∈ finiteSupport) : spread x ∈ finiteSupport := by
  refine ((show (support x).Finite from hx).image (fun i ↦ 2 * i)).subset ?_
  intro n hn
  change spread x n = true at hn
  unfold spread at hn
  split at hn
  · exact ⟨n / 2, hn, by change 2 * (n / 2) = n; omega⟩
  · contradiction

theorem read_spread (x : ℕ → Bool) : read (spread x) = x := by
  funext n
  have h (i : ℕ) : spread x (2 * i + 1) = false := ite_eq_right (by omega)
  simp [read, h, show spread x (2 * n) = x n by simp [spread]]

theorem mem_read {s : Scale} (ho : ∀ x ∈ s.family.codes, ∃ i, x (2 * i + 1) = true)
    (p : s.Space) : read (out p) ∈ finiteSupport := by
  rcases MichaelModification.mem p with hp | hp
  · refine ((show (support (out p)).Finite from hp).image (fun n ↦ n / 2)).subset ?_
    intro n hn
    change read (out p) n = true at hn
    unfold read at hn
    split at hn
    · exact ⟨2 * n, hn, by change 2 * n / 2 = n; omega⟩
    · contradiction
  obtain ⟨i, hi⟩ := ho _ hp
  refine (finite_Iio i).subset fun n hn ↦ ?_
  change read (out p) n = true at hn
  change n < i
  by_contra! hin
  have h : ¬∀ j ≤ n, out p (2 * j + 1) = false := fun he ↦ by
    have := he i hin
    simp [hi] at this
  simp [read, h] at hn

end TopologyByExample.MichaelScale
