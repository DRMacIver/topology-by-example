/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Lifts
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Linarith

/-!
# A bounded lift forces visits to labelled spokes

Track a fixed value of the difference of two lifts while the radius is at most
one half. The corresponding set is closed, including against escape towards height
zero. If the radius never reaches one half there, the set is also open. Late turn
midpoints make this impossible. The bound on the lift then controls which spoke
is reached.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

variable {A : Type*} {g : A → X} {F : A → ℝ}

/-- Closed form of a level set of the difference of lifts below radius one half. -/
private def zone (g : A → X) (F : A → ℝ) (c : ℝ) :=
  {x | radius (g x) ≤ 1 / 2 ∧
    1 - radius (g x) = height (g x) * (1 + F x + c)}

private lemma mem_zone {c : ℝ} {x : A} :
    x ∈ zone g F c ↔
      radius (g x) ≤ 1 / 2 ∧ height (g x) ≠ 0 ∧ turnTime (g x) - F x = c := by
  change _ ∧ _ ↔ _
  refine and_congr_right fun hr => ?_
  constructor
  · intro he
    have h : height (g x) ≠ 0 := by
      intro h
      rw [h, zero_mul] at he
      linarith
    refine ⟨h, ?_⟩
    have he' : (1 - radius (g x)) / height (g x) = 1 + F x + c :=
      (div_eq_iff h).mpr (he.trans (mul_comm _ _))
    rw [turnTime, he']
    ring
  rintro ⟨hh, he⟩
  rw [mul_comm, ← div_eq_iff hh]
  rw [turnTime] at he
  linarith

variable [TopologicalSpace A] [PreconnectedSpace A]

/-- Escape from a nonempty level set must cross the middle of a spoke. -/
private lemma exit_zone (hg : Continuous g) (hF : Continuous F)
    (e : ∀ y, (F y : Phase) = phase (g y)) {c M : ℝ}
    (hb : ∀ y, |F y| ≤ M) (hlate : ∀ᶠ n : ℕ in atTop, centre n ∞ ∈ range g)
    (hne : (zone g F c).Nonempty) :
    ∃ y : A, radius (g y) = 1 / 2 ∧ height (g y) ≠ 0 ∧ turnTime (g y) - F y = c := by
  by_contra hn
  have hc : IsClopen (zone g F c) := by
    have hr := continuous_radius.comp hg
    have hh := continuous_height.comp hg
    refine ⟨(isClosed_le hr continuous_const).inter (isClosed_eq
      (continuous_const.sub hr) (hh.mul ((continuous_const.add hF).add continuous_const))), ?_⟩
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨hrx, hhx, hex⟩ := mem_zone.mp hx
    have hl : radius (g x) < 1 / 2 :=
      hrx.lt_of_ne (fun he => hn ⟨x, he, hhx, hex⟩)
    have h₁ : ∀ᶠ y in 𝓝 x, radius (g y) < 1 / 2 :=
      (isOpen_lt hr continuous_const).mem_nhds hl
    have h₂ : ∀ᶠ y in 𝓝 x, height (g y) ≠ 0 :=
      (isOpen_ne_fun hh continuous_const).mem_nhds hhx
    filter_upwards [h₁, h₂, time_locally_constant hg hF e hhx] with y hy hyv hy'
    exact mem_zone.mpr ⟨hy.le, hyv, hy'.trans hex⟩
  obtain ⟨k, hk⟩ := exists_nat_gt (M + c)
  obtain ⟨m, hm, x, hx⟩ := ((eventually_ge_atTop k).and hlate).exists
  have hx' : x ∈ zone g F c := by rw [hc.eq_univ hne]; trivial
  have he := (mem_zone.mp hx').2.2
  rw [hx, centre, time_turn] at he
  change (m : ℝ) + 1 / 2 - F x = c at he
  have hm' : (k : ℝ) ≤ m := by exact_mod_cast hm
  linarith [(abs_le.mp (hb x)).2]

/-- When the image contains every sufficiently late spiral midpoint, a bounded lift
forces the image to meet spoke midpoints with every label of the dense sequence. -/
theorem forced_labels (hg : Continuous g) (hF : Continuous F)
    (e : ∀ y, (F y : Phase) = phase (g y)) {M : ℝ} (hb : ∀ y, |F y| ≤ M)
    (hlate : ∀ᶠ n : ℕ in atTop, centre n ∞ ∈ range g) (k : ℕ) :
    ∃ n, label n = denseSeq I k ∧ spoke (finiteSlot n) half ∈ range g := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 hlate
  obtain ⟨n, hn, hblock⟩ := label_block (2 * M) N k
  obtain ⟨x, hx⟩ := hN n hn
  let c := (n : ℝ) + 1 / 2 - F x
  have hzone : x ∈ zone g F c := by
    rw [mem_zone, hx, centre, time_turn]
    exact ⟨by norm_num, height_turn_ne _ _ _, rfl⟩
  obtain ⟨y, hr, hh, he⟩ := exit_zone hg hF e hb hlate ⟨x, hzone⟩
  obtain ⟨j, hj, ht⟩ := spoke_middle hh hr
  rw [ht] at he
  unfold c at he
  refine ⟨j, hblock j ?_, y, hj⟩
  obtain ⟨h1, h2⟩ := abs_le.mp (hb x)
  obtain ⟨h3, h4⟩ := abs_le.mp (hb y)
  rw [abs_le]
  constructor <;> linarith

end TopologyByExample.UniformPaths
