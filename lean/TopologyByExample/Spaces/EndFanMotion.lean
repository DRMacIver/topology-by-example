/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndFan
public import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLogExp
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Traversing the spine of the branched tree

At integer times visit the vertices, between them visit the intervening
edges, and at positive infinity reach the added end. At negative infinity
there is no initial vertex. Each individual point waits until the traversal
reaches it before moving.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval ENNReal

namespace TopologyByExample.EndFan

open Space

/-- A continuous change of parameter from the unit interval to the extended line. -/
def clock : Path (⊥ : EReal) ⊤ := by
  let p : Path (0 : ℝ≥0∞) 1 :=
    ⟨⟨fun t ↦ ENNReal.ofReal t.val, ENNReal.continuous_ofReal.comp continuous_subtypeVal⟩,
      by simp, by simp⟩
  let q : Path (1 : ℝ≥0∞) ∞ :=
    ⟨⟨fun t ↦ (p.symm t)⁻¹, p.symm.continuous.fun_inv⟩, by simp, by simp⟩
  exact ⟨⟨fun t ↦ ENNReal.log (p.trans q t), ENNReal.continuous_log.comp (p.trans q).continuous⟩,
    by simp, by simp⟩

/-- The time at which the traversal passes a spine vertex. -/
def moment (n : ℤ) : EReal := ((n : ℝ) : EReal)

theorem moment_mono : StrictMono moment := by
  intro i j h
  simpa [moment] using h

theorem moment_lt (n : ℤ) : moment n < moment (n + 1) := moment_mono (by omega)

/-- The value at negative infinity is never used. -/
def walk (t : EReal) : Space :=
  if t = ⊤ then tip else
    let n := ⌊t.toReal⌋
    if t.toReal = n then v n else e n

@[simp] theorem walk_moment (n : ℤ) : walk (moment n) = v n := by
  simp [walk, moment]

theorem walk_edge {t : EReal} {n : ℤ} (h : moment n < t) (k : t < moment (n + 1)) :
    walk t = e n := by
  induction t using EReal.rec with
  | bot => exact (not_lt_bot h).elim
  | top => exact (not_top_lt k).elim
  | coe x =>
    have hx : (n : ℝ) < x := EReal.coe_lt_coe_iff.mp h
    have h' : x < (n : ℝ) + 1 := by
      simpa using (show x < ((n + 1 : ℤ) : ℝ) from EReal.coe_lt_coe_iff.mp k)
    simp [walk, Int.floor_eq_iff.mpr ⟨hx.le, h'⟩, hx.ne']

private theorem walk_vertex {n : ℤ} {t : EReal}
    (h : moment (n - 1) < t) (k : t < moment (n + 1)) : walk t ∈ near (v n) := by
  rcases lt_trichotomy t (moment n) with ht | rfl | ht
  · rw [walk_edge h (by simpa using ht)]
    simp [near]
  · simp
  · rw [walk_edge ht k]
    simp [near]

theorem walk_tail {n : ℤ} {t : EReal} (h : moment n ≤ t) : walk t ∈ tail n := by
  induction t using EReal.rec with
  | bot => exact (not_le.mpr (EReal.bot_lt_coe _) h).elim
  | top => simp [walk]
  | coe x =>
    have hx : n ≤ ⌊x⌋ := Int.le_floor.mpr (EReal.coe_le_coe_iff.mp h)
    simp only [walk, EReal.coe_ne_top, ↓reduceIte]
    split
    · simpa only [EReal.toReal_coe] using (show v ⌊x⌋ ∈ tail n from hx)
    simp only [EReal.toReal_coe]
    exact show n ≤ ⌊x⌋ + 1 from by omega

theorem walk_continuousAt {t : EReal} (ht : t ≠ ⊥) : ContinuousAt walk t := by
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  induction t using EReal.rec with
  | bot => exact (ht rfl).elim
  | top =>
    obtain ⟨n, hn⟩ := ho.2 (by simpa [walk] using hu)
    filter_upwards [Ioi_mem_nhds (show moment n < ⊤ from EReal.coe_lt_top _)] with y hy
    exact hn (walk_tail (le_of_lt hy))
  | coe x =>
    let n := ⌊x⌋
    have hlo : moment n ≤ x := EReal.coe_le_coe_iff.mpr (Int.floor_le _)
    have hhi : (x : EReal) < moment (n + 1) := by
      apply EReal.coe_lt_coe_iff.mpr
      simpa only [Int.cast_add, Int.cast_one] using Int.lt_floor_add_one x
    rcases hlo.eq_or_lt with he | he
    · rw [← he, walk_moment] at hu
      have hprev : moment (n - 1) < x := (moment_mono (by omega : n - 1 < n)).trans_eq he
      filter_upwards [Ioo_mem_nhds hprev hhi] with y hy
      exact near_sub ho hu (walk_vertex hy.1 hy.2)
    · rw [walk_edge he hhi] at hu
      filter_upwards [Ioo_mem_nhds he hhi] with y hy
      simpa only [mem_preimage, walk_edge hy.1 hy.2] using hu

/-- A point just before or at the vertex at time `n` waits for that time. -/
def waitUntil (n : ℤ) (z : Space) (t : EReal) : Space :=
  if t < moment n then z else walk t

theorem continuous_waitUntil {n : ℤ} {z : Space} (hz : z ∈ near (v n)) :
    Continuous (waitUntil n z) := by
  refine continuous_iff_continuousAt.mpr fun t ↦ tendsto_nhds.mpr fun U ho hu ↦ ?_
  rcases lt_trichotomy t (moment n) with ht | rfl | ht
  · filter_upwards [Iio_mem_nhds ht] with y hy
    simpa [waitUntil, ht, show y < moment n from hy] using hu
  · have hv : v n ∈ U := by simpa [waitUntil] using hu
    have hc := walk_continuousAt (t := moment n) (EReal.coe_ne_bot _)
    filter_upwards [hc (ho.mem_nhds (show walk (moment n) ∈ U by simpa))] with y hy
    change (if y < moment n then z else walk y) ∈ U
    split
    · exact near_sub ho hv hz
    exact hy
  · have hw : walk t ∈ U := by simpa [waitUntil, ht.not_gt] using hu
    have hc := walk_continuousAt ((EReal.bot_lt_coe _).trans ht).ne'
    filter_upwards [Ioi_mem_nhds ht, hc (ho.mem_nhds hw)] with y hy hy'
    simpa [waitUntil, (show moment n < y from hy).not_gt] using hy'

end TopologyByExample.EndFan
