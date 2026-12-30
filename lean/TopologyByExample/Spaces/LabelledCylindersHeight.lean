/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A continuous height with no clopen separator for its endpoint fibres

Each height has countably many representatives among words with a fixed suffix. A
clopen set must eventually have constant membership on every sequence of distinct
representatives whose heights converge. It therefore gives a locally constant colour
on the unit interval, so it cannot separate the two endpoint levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat
open scoped unitInterval

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

open Space

/-- The height of a word and the limiting height along an added row. -/
def level : Space ι → I
  | ordinary d => height d
  | added r => (family_valid r).choose

private theorem control (x : Space ι) {V : Set I} (h : V ∈ 𝓝 (level x)) :
    ∃ n, traceAt x n ⊆ height ⁻¹' V := by
  cases x with
  | ordinary d =>
    refine ⟨2, fun e he ↦ ?_⟩
    change height e ∈ V
    rw [height_eq he]
    exact mem_of_mem_nhds h
  | added r => exact (family_valid r).choose_spec _ h

/-- Controlling the trace in a closed neighbourhood controls all the added points. -/
theorem continuous_level : Continuous (level (ι := ι)) := by
  refine continuous_iff_continuousAt.mpr fun x V hv ↦ ?_
  obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
  obtain ⟨n, hn⟩ := control x hw
  apply mem_nhds_iff.mpr
  refine ⟨n, fun y hy ↦ hs ?_⟩
  by_contra h
  obtain ⟨m, hm⟩ := control y (hc.isOpen_compl.mem_nhds h)
  have hd : Disjoint (traceAt x n) (traceAt y m) :=
    disjoint_left.mpr fun _ ha hb ↦ hm hb (hn ha)
  exact disjoint_left.mp (enlarge_disjoint hd) hy (self_mem_basic y m)

/-- A word of the default first letter and the reserved suffix. -/
def centre (a : Letter ι) : Word ι := fun i ↦
  if i = 0 then default else if i = 1 then a else label ι (Row.spareRow ι)

/-- Countably many representatives at each height. -/
def point (ι : Type) [Infinite ι] (p : I × ℕ) : Space ι :=
  ordinary (centre (code ι p))

/-- These representatives have the prescribed heights. -/
theorem level_point (ι : Type) [Infinite ι] (p : I × ℕ) : level (point ι p) = p.1 := by
  change height (centre (code ι p)) = p.1
  rw [height, ite_eq_left (by rfl), show centre (code ι p) 1 = code ι p by rfl,
    (code ι).injective.extend_apply]

private theorem stable {C : Set (Space ι)} (hc : IsClopen C) (x : Space ι) :
    ∃ k, ∀ y ∈ basic x k, y ∈ C ↔ x ∈ C := by
  by_cases hx : x ∈ C
  · obtain ⟨k, hk⟩ := mem_nhds_iff.mp (hc.isOpen.mem_nhds hx)
    exact ⟨k, fun _ hy ↦ iff_of_true (hk hy) hx⟩
  · obtain ⟨k, hk⟩ := mem_nhds_iff.mp (hc.isClosed.isOpen_compl.mem_nhds hx)
    exact ⟨k, fun _ hy ↦ iff_of_false (hk hy) hx⟩

/-- The test rows rule out oscillation of a clopen colouring on distinct representatives
with convergent heights. -/
theorem eventually_same {C : Set (Space ι)} (hc : IsClopen C) {p : ℕ → I × ℕ} (hp : Injective p)
    {t : I} (ht : Tendsto (Prod.fst ∘ p) atTop (𝓝 t)) :
    ∃ b : Prop, ∀ᶠ n in atTop, point ι (p n) ∈ C ↔ b := by
  choose l hl using fun n ↦ stable hc (point ι (p n))
  let r : Row ι := {
    split := 1
    word := fun n ↦ centre (code ι (p n))
    len := fun n ↦ max 2 (l n)
    common := by
      intro n i hi
      obtain rfl : i = 0 := by omega
      rfl
    distinct := (code ι).injective.comp hp
    lt_len := fun n ↦ le_max_left 2 (l n)
  }
  have hr : r.Test := by
    refine ⟨rfl, ?_, Row.valid_of_tendsto (t := t) (fun _ ↦ le_max_left _ _) ?_⟩
    · intro n i hi
      change centre _ i = _
      rw [centre, ite_eq_right (by omega), ite_eq_right (by omega)]
    · exact ht.congr fun n ↦ (level_point ι (p n)).symm
  let s : family ι := ⟨r, test_mem hr⟩
  obtain ⟨k, hk⟩ := stable hc (added s)
  refine ⟨added s ∈ C, (eventually_ge_atTop k).mono fun n hn ↦ ?_⟩
  obtain ⟨w, hw⟩ := r.cell_nonempty n
  have he : ordinary w ∈ basic (point ι (p n)) (l n) :=
    cylinder_anti _ (le_max_right _ _) (r.cell_subset _ hw)
  exact (hl n _ he).symm.trans (hk (ordinary w) ⟨n, hn, hw⟩)

private def region (C : Set (Space ι)) : Set I :=
  {t | ∃ k : ℕ, ∀ᶠ s in 𝓝 t, ∀ j ≥ k, point ι (s, j) ∈ C}

private theorem region_open (C : Set (Space ι)) : IsOpen (region C) := by
  refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  obtain ⟨k, hk⟩ := ht
  exact (eventually_eventually_nhds.mpr hk).mono fun _ hs ↦ ⟨k, hs⟩

private theorem region_point {C : Set (Space ι)} {t : I} (h : t ∈ region C) :
    ∀ᶠ n in atTop, point ι (t, n) ∈ C := by
  obtain ⟨k, hk⟩ := h
  exact eventually_atTop.mpr ⟨k, hk.self_of_nhds⟩

private theorem region_cover {C : Set (Space ι)} (hc : IsClopen C) :
    univ ⊆ region C ∪ region Cᶜ := by
  intro t _
  by_contra ht
  have pick {D : Set (Space ι)} (hd : t ∉ region D) (n k : ℕ) :
      ∃ p : I × ℕ, k ≤ p.2 ∧ dist p.1 t < 1 / (n + 1 : ℝ) ∧ point ι p ∉ D := by
    by_contra! hn
    apply hd
    refine ⟨k, ?_⟩
    have hb := Metric.ball_mem_nhds t (one_div_pos.mpr (Nat.cast_add_one_pos n : 0 < (n : ℝ) + 1))
    exact mem_of_superset hb fun s hs j hj ↦ hn (s, j) hj hs
  have hex (n k : ℕ) :
      ∃ p : I × ℕ, k ≤ p.2 ∧ dist p.1 t < 1 / (n + 1 : ℝ) ∧ (point ι p ∈ C ↔ n % 2 = 0) := by
    by_cases h : n % 2 = 0
    · obtain ⟨p, hp, hs, hmem⟩ := pick (fun h ↦ ht (Or.inr h)) n k
      exact ⟨p, hp, hs, iff_of_true (not_not.mp hmem) h⟩
    · obtain ⟨p, hp, hs, hmem⟩ := pick (fun h ↦ ht (Or.inl h)) n k
      exact ⟨p, hp, hs, iff_of_false hmem h⟩
  choose p hp using hex
  let b := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun i k ↦ (p i k).2 + 1)
  let q (n : ℕ) := p n (b n)
  have hmono : StrictMono fun n ↦ (q n).2 :=
    strictMono_nat_of_lt_succ fun n ↦ (hp (n + 1) (b (n + 1))).1
  have hi : Injective q := fun _ _ h ↦ hmono.injective (congrArg Prod.snd h)
  have hlim : Tendsto (Prod.fst ∘ q) atTop (𝓝 t) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ (hp n (b n)).2.1.le)
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  obtain ⟨a, ha⟩ := eventually_same hc hi hlim
  obtain ⟨k, hk⟩ := eventually_atTop.mp ha
  have h (n : ℕ) (hn : k ≤ n) : n % 2 = 0 ↔ a := (hp n (b n)).2.2.symm.trans (hk n hn)
  exact (show (2 * k + 1) % 2 ≠ 0 by omega)
    ((h (2 * k + 1) (by omega)).mpr ((h (2 * k) (by omega)).mp (by omega)))

/-- No clopen set separates the level sets at the two endpoints. -/
theorem inseparable_levels : ¬ ∃ C : Set (Space ι), IsClopen C ∧
    level ⁻¹' {0} ⊆ C ∧ level ⁻¹' {1} ⊆ Cᶜ := by
  rintro ⟨C, hc, h0, h1⟩
  have hz : (0 : I) ∈ region C := by
    rcases region_cover hc (mem_univ 0) with h | h
    · exact h
    obtain ⟨n, hn⟩ := (region_point h).exists
    exact (hn (h0 (level_point ι (0, n)))).elim
  have ho : (1 : I) ∈ region Cᶜ := by
    rcases region_cover hc (mem_univ 1) with h | h
    · obtain ⟨n, hn⟩ := (region_point h).exists
      exact (h1 (level_point ι (1, n)) hn).elim
    exact h
  obtain ⟨t, _, hr, hb⟩ := isPreconnected_univ (region C) (region Cᶜ)
    (region_open _) (region_open _) (region_cover hc) ⟨0, mem_univ _, hz⟩ ⟨1, mem_univ _, ho⟩
  obtain ⟨n, hn, hn'⟩ := ((region_point hr).and (region_point hb)).exists
  exact hn' hn

end TopologyByExample.LabelledCylinders
