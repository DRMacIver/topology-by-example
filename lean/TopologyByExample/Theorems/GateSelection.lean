/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateBoundary
public import TopologyByExample.Theorems.GateCharts

/-!
# The obstruction to compatible crossing labels

On a sufficiently fine finite grid, a nonzero incidence gives an exact
crossing with the indicated labels. A zero block in the coordinates at
a lower face forces the next active label to have bounded index. This
is the move rule needed for the reversible pebble invariant. Together
with the boundary values it contradicts the finite grid obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Finset Filter Topology Function
open scoped NNReal unitInterval

noncomputable section

namespace TopologyByExample.Gate.Labels

open CubicalParity

variable {L : Labels} {B : ℕ → ℕ} {M N n : ℕ}

private theorem box_bound {x : Vertex} {D : Finset ℕ}
    (hx : x ∈ box (fun _ ↦ N * n) D) (i : ℕ) : x i ≤ N * n := by
  by_cases hi : i ∈ D
  · exact ((mem_box.mp hx).1 i hi).le
  · rw [(mem_box.mp hx).2 i hi]
    exact Nat.zero_le _

private theorem positive {a : ℝ} (h : 1 / 2 ≤ a) : 0 < a := lt_of_lt_of_le (by norm_num) h

private theorem stop_labels {j : ℕ} (hj : j < M) {S D : Finset ℕ} (hs : S ⊆ range j)
    {x : Vertex} {w : Parameters × I} (hr : L.Reading M N n x D w)
    (ht : (L.tests M n).Trace S j x D) (hz : VariesFrom ((L.tests M n).flag j) x D 0) :
    ∀ i ∈ insert j S, 1 / 2 ≤ L.p i w := by
  intro i hi
  rcases mem_insert.mp hi with rfl | hm
  · exact hr.on _ hj hz
  · have hij := mem_range.mp (hs hm)
    exact hr.on _ (hij.trans hj) (ht.on i hm hij)

private theorem cover_cube (ha : L.Adapted M N n)
    (hc : ∀ w, L.z w = 1 / 2 → (∀ i, w.1 i ≤ N) → ∃ i < M, 1 / 2 < L.p i w)
    (S D : Finset ℕ) (x : Vertex) (hx : x ∈ box (fun _ ↦ N * n) (frame M D)) :
    (L.tests M n).scan S M x (frame M D) = 0 := by
  by_contra hn
  have ht := (L.tests M n).trace (S := S) (j := M) (x := x) (D := frame M D)
    ⟨_, Subset.rfl, hn⟩
  obtain ⟨w, hr⟩ := ha.read (box_bound hx) ht.cross
  obtain ⟨i, hi, hp⟩ := hc w hr.level hr.bound
  exact hp.not_ge (hr.off i hi (ht.off i hi))

private theorem upper_cube (ha : L.Adapted M N n) {j : ℕ} (hj : j < M) (hn : j < N)
    {S : Finset ℕ} (hs : S ⊆ range j) {i : ℕ} (hi : i ∈ insert M S)
    (x : Vertex) (hx : x ∈ box (fun _ ↦ N * n) ((frame M S).erase i)) :
    (L.tests M n).stop S j (update x i (N * n)) ((frame M S).erase i) = 0 := by
  by_contra hne
  obtain ⟨ht, hz⟩ := (L.tests M n).stop_trace hne
  have hb (q : ℕ) : update x i (N * n) q ≤ N * n := by
    by_cases he : q = i
    · subst q; simp
    · rw [update_of_ne he]
      exact box_bound hx q
  obtain ⟨w, hr⟩ := ha.read hb ht.cross
  have hu : ((j + 1 : ℕ) : ℝ≥0) ≤ N := by exact_mod_cast hn
  have hp := positive (hr.on j hj hz)
  rcases mem_insert.mp hi with rfl | hi
  · have h := L.base w hr.level j hp
    rw [hr.base (update_self ..)] at h
    exact h.not_ge hu
  · have hij := mem_range.mp (hs hi)
    have h := L.pair w hr.level i j hij
      (positive (hr.on i (hij.trans hj) (ht.on i hi hij))) hp
    rw [hr.high i (hij.trans hj) (update_self ..)] at h
    exact h.not_ge hu

private theorem lower_cube (ha : L.Adapted M N n)
    (hb : ∀ q w, L.z w = 1 / 2 → (∀ i ≤ q, w.1 i < (q + 1 : ℕ)) →
      (∀ i, q < i → i ≤ B q → w.1 i = 0) → ∃ i ≤ B q, 1 / 2 < L.p i w)
    {j : ℕ} (hj : j < M) {S : Finset ℕ} (hs : S ⊆ range j) {q : ℕ} (hq : q ∈ S)
    (x : Vertex) (hx : x ∈ box (fun _ ↦ N * n) (frame M (S.erase q)))
    (hne : (L.tests M n).stop S j x (frame M (S.erase q)) ≠ 0) :
    L.possible (insert j S) ∧ ∃ r ∈ insert j S, q < r ∧ r ≤ B q := by
  obtain ⟨ht, hz⟩ := (L.tests M n).stop_trace hne
  obtain ⟨w, hr⟩ := ha.read (box_bound hx) ht.cross
  have hp := stop_labels hj hs hr ht hz
  have zero (i : ℕ) (hi : i < M) (he : i ∉ S.erase q) : w.1 (i + 1) = 0 := by
    apply hr.low i hi
    exact (mem_box.mp hx).2 _ (by simp [frame, he, hi.ne, (hi.trans (Nat.lt_succ_self _)).ne])
  have small (k : ℕ) (hk : k ∈ insert j S) (i : ℕ) (hi : i ≤ k) :
      w.1 i < (k + 1 : ℕ) := by
    have hkM : k < M := by
      rcases mem_insert.mp hk with rfl | h
      · exact hj
      · exact (mem_range.mp (hs h)).trans hj
    cases i with
    | zero => exact L.base w hr.level k (positive (hp k hk))
    | succ i =>
      have hik : i < k := hi
      by_cases he : i ∈ S.erase q
      · exact L.pair w hr.level i k hik
          (positive (hp i (mem_insert_of_mem (mem_of_mem_erase he)))) (positive (hp k hk))
      · rw [zero i (hik.trans hkM) he]
        exact_mod_cast Nat.succ_pos k
  refine ⟨⟨w, hr.level, fun i hi ↦ ⟨hp i hi, small i hi⟩⟩, ?_⟩
  by_contra! h
  have hqj := mem_range.mp (hs hq)
  have hbj := h j (mem_insert_self ..) hqj
  have hz (i : ℕ) (hqi : q < i) (hib : i ≤ B q) : w.1 i = 0 := by
    cases i with
    | zero => exact (Nat.not_lt_zero _ hqi).elim
    | succ i =>
      refine zero i (by omega) ?_
      intro hi
      obtain ⟨hi', hi⟩ := mem_erase.mp hi
      have hu := h i (mem_insert_of_mem hi) (by omega)
      omega
  obtain ⟨i, hi, hpi⟩ := hb q w hr.level (small _ (mem_insert_of_mem hq)) hz
  have hij := hi.trans_lt hbj
  exact hpi.not_ge (hr.off i (hij.trans hj) (ht.off i hij))

/-- Compatible threshold labels cannot cover the crossing set of a
continuous level function separating the two ends of this cylinder. -/
theorem impossible (L : Labels) : False := by
  choose B hb using L.gap
  obtain ⟨g, hg, hs⟩ := L.family.detector B 0
  obtain ⟨N, hn⟩ := hg.finite
  obtain ⟨M, hm, hc⟩ := L.bounded_cover (N + 1)
  obtain ⟨n, ha⟩ := L.adapted M (N + 1)
  have grid : Grid L.possible B M (N + 1) (fun _ ↦ (N + 1) * n) (L.tests M n) := by
    refine ⟨fun _ ↦ L.tests_base _, fun _ ↦ L.tests_start _,
      fun _ ↦ L.tests_finish ha.pos (Nat.succ_pos _), ?_, ?_, ?_⟩
    · exact fun S D _ ↦ cover_cube ha hc S D
    · exact fun _ hj hj' _ hs _ hi ↦ upper_cube ha hj hj' hs hi
    · exact fun _ hj _ hs _ hq ↦ lower_cube ha hb hj hs hq
  exact grid.impossible hm L.family hg (hs _ L.first_possible (mem_singleton_self _))
    (fun A q hq ↦ hn A q (Nat.le_of_succ_le hq))

end TopologyByExample.Gate.Labels

namespace TopologyByExample.Gate

/-- A crossing of the cylinder over all nonnegative parameter sequences
cannot be covered by pointwise finite threshold labels `i > 1` with
`i > max (x 0) (x 1)` and `j > x i` whenever labels `i < j` occur together. -/
theorem no_crossing_of_pointwise_finite (z : Parameters × I → ℝ)
    (p : ℕ → Parameters × I → ℝ) (hz : Continuous z)
    (h0 : ∀ x, z (x, 0) = 0) (h1 : ∀ x, z (x, 1) = 1)
    (hp : ∀ w, z w = 1 / 2 → ∀ i, ContinuousAt (p i) w)
    (hcov : ∀ w, z w = 1 / 2 → ∃ i, p i w = 1)
    (hfin : ∀ w, z w = 1 / 2 → ∃ N : ℕ, ∀ i ≥ N, p i w = 0)
    (hbase : ∀ w, z w = 1 / 2 → ∀ i, 0 < p i w → 1 < i ∧ w.1 0 < i ∧ w.1 1 < i)
    (hpair : ∀ w, z w = 1 / 2 → ∀ i j, i < j → 0 < p i w → 0 < p j w → w.1 i < j) :
    False := by
  let q (i : ℕ) (w : Parameters × I) :=
    if i = 0 then 1 - (w.1 0 : ℝ) else 2 * (w.1 0 : ℝ) * p (i + 1) w
  have hq (w : Parameters × I) (i : ℕ) (hi : i ≠ 0) (h : 0 < q i w) :
      0 < p (i + 1) w := by
    rw [show q i w = _ from ite_eq_right hi] at h
    exact pos_of_mul_pos_right h (mul_nonneg zero_le_two (w.1 0).property)
  refine Labels.impossible ⟨z, q, hz, h0, h1, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro w hw i
    have hc : ContinuousAt (fun v : Parameters × I ↦ (v.1 0 : ℝ)) w :=
      (NNReal.continuous_coe.comp ((continuous_apply 0).comp continuous_fst)).continuousAt
    by_cases hi : i = 0
    · simp only [q, hi, ↓reduceIte]
      exact continuousAt_const.sub hc
    · simp only [q, hi, ↓reduceIte]
      exact (continuousAt_const.mul hc).mul (hp w hw _)
  · intro w hw
    by_cases hl : (w.1 0 : ℝ) < 1 / 2
    · exact ⟨0, by simp only [q, ↓reduceIte]; linarith⟩
    obtain ⟨i, he⟩ := hcov w hw
    have hi := (hbase w hw i (he ▸ zero_lt_one)).1
    cases i with
    | zero => omega
    | succ i =>
      have hn : i ≠ 0 := by omega
      exact ⟨i, by simp only [q, hn, he, ↓reduceIte]; linarith⟩
  · intro w hw
    obtain ⟨N, hN⟩ := hfin w hw
    refine ⟨N + 1, fun i hi ↦ ?_⟩
    have hn : i ≠ 0 := by omega
    simp [q, hn, hN (i + 1) (by omega)]
  · intro w hw j hj
    by_cases he : j = 0
    · subst j
      simp only [q, ↓reduceIte, sub_pos] at hj
      simpa using hj
    · exact (hbase w hw _ (hq _ _ he hj)).2.1
  · intro w hw i j hij hi hj
    have hj' := hq _ _ (Nat.zero_le i |>.trans_lt hij).ne' hj
    by_cases he : i = 0
    · subst i
      exact (hbase w hw _ hj').2.2
    · exact hpair w hw (i + 1) (j + 1) (Nat.succ_lt_succ hij) (hq _ _ he hi) hj'
  · intro w hw
    simp [q, hw]

/-- Even with a free choice of crossing time, no locally finite system
of labels with the indicated simultaneous-positivity constraints exists. -/
theorem no_crossing (z : Parameters × I → ℝ) (p : ℕ → Parameters × I → ℝ)
    (hz : Continuous z) (h0 : ∀ x, z (x, 0) = 0) (h1 : ∀ x, z (x, 1) = 1)
    (hp : ∀ w, z w = 1 / 2 → ∀ i, ContinuousAt (p i) w)
    (hcov : ∀ w, z w = 1 / 2 → ∃ i, p i w = 1)
    (hfin : ∀ w, z w = 1 / 2 → ∃ N : ℕ, ∀ᶠ v in 𝓝 w, ∀ i ≥ N, p i v = 0)
    (hbase : ∀ w, z w = 1 / 2 → ∀ i, 0 < p i w → 1 < i ∧ w.1 0 < i ∧ w.1 1 < i)
    (hpair : ∀ w, z w = 1 / 2 → ∀ i j, i < j → 0 < p i w → 0 < p j w → w.1 i < j) :
    False := by
  refine no_crossing_of_pointwise_finite z p hz h0 h1 hp hcov ?_ hbase hpair
  intro w hw
  obtain ⟨N, hN⟩ := hfin w hw
  exact ⟨N, hN.self_of_nhds⟩

end TopologyByExample.Gate
