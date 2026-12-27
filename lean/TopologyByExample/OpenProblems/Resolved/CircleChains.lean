/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TopologyByExample.OpenProblems.Resolved.CpCircleMaps

/-!
# An infinite family of plane continua none of which embeds into another

A chain of circles consists of the unit circles with centres `0, 2, 4, …, 2N + 2`, where neighbours
are tangent, and of two circles of radius `1/2` through the first and the last of the points where
the circles touch. So exactly these two points belong to three circles. Every injective continuous
map of a circle into such a chain is onto one of its circles. Counting circles, and looking at the
points on three circles, we see that a chain does not embed into another one if the lengths are
`5 n + 1` for different numbers `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric Complex

namespace TopologyByExample.OpenProblems.Resolved.CircleChains

/-- The centre of a circle of the chain. -/
private noncomputable def cen (N : ℕ) : ℕ ⊕ Bool → ℝ
  | .inl j => 2 * j
  | .inr false => 1 / 2
  | .inr true => 2 * N + 3 / 2

private noncomputable def rad : ℕ ⊕ Bool → ℝ
  | .inl _ => 1
  | .inr _ => 1 / 2

private theorem rad_pos (s : ℕ ⊕ Bool) : 0 < rad s := by
  rcases s with j | b <;> norm_num [rad]

private noncomputable def circ (N : ℕ) (s : ℕ ⊕ Bool) : Set ℂ := sphere (cen N s : ℂ) (rad s)

private theorem mem_circ {N : ℕ} {s : ℕ ⊕ Bool} {z : ℂ} :
    z ∈ circ N s ↔ (z.re - cen N s) ^ 2 + z.im ^ 2 = rad s ^ 2 := by
  rw [circ, mem_sphere, dist_eq_norm, ← sq_eq_sq₀ (norm_nonneg _) (rad_pos s).le, Complex.sq_norm,
    normSq_apply]
  simp [sq]

private def idx (N : ℕ) : Finset (ℕ ⊕ Bool) := (Finset.range (N + 2)).disjSum Finset.univ

private theorem mem_idx_inl {N j : ℕ} : .inl j ∈ idx N ↔ j < N + 2 := by simp [idx]

private theorem mem_idx_inr {N : ℕ} (b : Bool) : .inr b ∈ idx N := by simp [idx]

private theorem card_idx (N : ℕ) : (idx N).card = N + 4 := by
  simp [idx, Finset.card_disjSum]

/-- The chain of circles. -/
private noncomputable def chain (N : ℕ) : Set ℂ := ⋃ s ∈ idx N, circ N s

private theorem abs_re_le {N : ℕ} {s : ℕ ⊕ Bool} {z : ℂ} (h : z ∈ circ N s) :
    |z.re - cen N s| ≤ rad s := by
  have h1 := mem_circ.1 h
  exact abs_le_of_sq_le_sq (by nlinarith [sq_nonneg z.im]) (rad_pos s).le

private theorem mem_of_end {N : ℕ} {s : ℕ ⊕ Bool} {z : ℂ} (h : (z.re - cen N s) ^ 2 = rad s ^ 2)
    (hz : z.im = 0) : z ∈ circ N s := by
  rw [mem_circ, h, hz]
  ring

private theorem im_eq_zero {N : ℕ} {s : ℕ ⊕ Bool} {z : ℂ} (h : z ∈ circ N s)
    (h' : rad s ^ 2 ≤ (z.re - cen N s) ^ 2) : z.im = 0 := by
  have h1 := mem_circ.1 h
  exact pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm (by linarith) (sq_nonneg _))

private theorem re_bounds {N : ℕ} {s : ℕ ⊕ Bool} {z : ℂ} (h : z ∈ circ N s) :
    cen N s - rad s ≤ z.re ∧ z.re ≤ cen N s + rad s := by
  have := abs_le.1 (abs_re_le h)
  constructor <;> linarith

/-- The chain meets the line through a point of contact in this point only. -/
private theorem im_of_node {N j : ℕ} (hj : j ≤ N) {z : ℂ} (h : z ∈ chain N)
    (hz : z.re = 2 * j + 1) : z.im = 0 := by
  obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 h
  refine im_eq_zero hzs ?_
  have h1 := re_bounds hzs
  have hj' : (j : ℝ) ≤ N := Nat.cast_le.2 hj
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  rcases s with i | b | b
  · simp only [cen, rad] at h1 ⊢
    rcases lt_or_ge i (j + 1) with h2 | h2
    · have h3 : (i : ℝ) ≤ j := Nat.cast_le.2 (Nat.lt_succ_iff.1 h2)
      nlinarith
    · have h3 : (j : ℝ) + 1 ≤ i := by exact_mod_cast h2
      nlinarith
  · simp only [cen, rad] at h1 ⊢
    have : (j : ℝ) = 0 := by linarith
    rw [hz, this]
    norm_num
  · simp only [cen, rad] at h1 ⊢
    have : (j : ℝ) = N := by linarith
    rw [hz, this]
    ring_nf
    norm_num

private theorem isClosed_chain (N : ℕ) : IsClosed (chain N) :=
  isClosed_biUnion_finset fun _ _ ↦ isClosed_sphere

private noncomputable def node (j : ℕ) : ℂ := ((2 * j + 1 : ℝ) : ℂ)

private theorem node_re (j : ℕ) : (node j).re = 2 * j + 1 := ofReal_re _

private theorem node_im (j : ℕ) : (node j).im = 0 := ofReal_im _

private theorem eq_node {j : ℕ} {z : ℂ} (h : z.re = 2 * j + 1) (h' : z.im = 0) : z = node j :=
  Complex.ext (h.trans (node_re j).symm) (h'.trans (node_im j).symm)

private theorem node_mem_inl (N j : ℕ) : node j ∈ circ N (.inl j) :=
  mem_of_end (by simp [node_re, cen, rad]) (node_im j)

private theorem node_mem_inl' (N j : ℕ) : node j ∈ circ N (.inl (j + 1)) :=
  mem_of_end (by simp only [node_re, cen, rad]; push_cast; ring) (node_im j)

private theorem node_mem_first (N : ℕ) : node 0 ∈ circ N (.inr false) :=
  mem_of_end (by simp only [node_re, cen, rad]; norm_num) (node_im 0)

private theorem node_mem_last (N : ℕ) : node N ∈ circ N (.inr true) :=
  mem_of_end (by simp only [node_re, cen, rad]; ring) (node_im N)

/-- An injective image of a circle lies in one of the circles. -/
private theorem exists_circle {c : ℂ} {r : ℝ} (hr : 0 < r) {M : ℕ} {f : ℂ → ℂ}
    (hf : ContinuousOn f (sphere c r)) (hfi : InjOn f (sphere c r))
    (hfM : MapsTo f (sphere c r) (chain M)) : ∃ s ∈ idx M, MapsTo f (sphere c r) (circ M s) := by
  have hside (j : ℕ) (hj : j ≤ M) : (∀ z ∈ sphere c r, (f z).re ≤ 2 * j + 1) ∨
      ∀ z ∈ sphere c r, 2 * j + 1 ≤ (f z).re :=
    mapsTo_or_mapsTo hr hf hfi (A := {z | z.re ≤ 2 * j + 1}) (B := {z | 2 * j + 1 ≤ z.re})
      (isClosed_le continuous_re continuous_const) (isClosed_le continuous_const continuous_re)
      (fun z _ ↦ le_total (f z).re _) (p := node j) (node_re j).le (node_re j).ge
      fun z hz h1 h2 ↦ eq_node (le_antisymm h1 h2) (im_of_node hj (hfM hz) (le_antisymm h1 h2))
  have htwo {s t : ℕ ⊕ Bool} (hs : s ∈ idx M) (ht : t ∈ idx M) {j : ℕ}
      (h1 : node j ∈ circ M s) (h2 : node j ∈ circ M t)
      (h : ∀ z ∈ sphere c r, f z ∈ circ M s ∨ f z ∈ circ M t)
      (h' : ∀ z, z ∈ circ M s → z ∈ circ M t → z = node j) :
      ∃ s ∈ idx M, MapsTo f (sphere c r) (circ M s) := by
    rcases mapsTo_or_mapsTo hr hf hfi isClosed_sphere isClosed_sphere h h1 h2
      fun z _ ↦ h' _ with h3 | h3
    · exact ⟨s, hs, h3⟩
    · exact ⟨t, ht, h3⟩
  have hM0 : (0 : ℝ) ≤ M := Nat.cast_nonneg M
  by_cases h0 : ∀ z ∈ sphere c r, (f z).re ≤ 1
  · refine htwo (s := .inl 0) (t := .inr false) (mem_idx_inl.2 (by omega)) (mem_idx_inr _) (j := 0)
      (node_mem_inl M 0) (node_mem_first M) (fun z hz ↦ ?_) fun z h1 h2 ↦ ?_
    · have h1 := h0 z hz
      obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hfM hz)
      have h2 := re_bounds hzs
      rcases s with i | b | b
      · rcases Nat.eq_zero_or_pos i with rfl | hi
        · exact .inl hzs
        · have h3 : (1 : ℝ) ≤ i := by exact_mod_cast hi
          simp only [cen, rad] at h2
          have h4 : (f z).re = 2 * (0 : ℕ) + 1 := by
            push_cast
            linarith
          left
          rw [eq_node h4 (im_of_node (Nat.zero_le M) (hfM hz) h4)]
          exact node_mem_inl M 0
      · exact .inr hzs
      · simp only [cen, rad] at h2
        have h4 : (f z).re = 2 * (0 : ℕ) + 1 := by
          push_cast
          linarith
        left
        rw [eq_node h4 (im_of_node (Nat.zero_le M) (hfM hz) h4)]
        exact node_mem_inl M 0
    · have h3 := mem_circ.1 h1
      have h4 := mem_circ.1 h2
      simp only [cen, rad] at h3 h4
      push_cast at h3
      have h5 : z.re = 1 := by linarith
      rw [h5] at h3
      exact eq_node (by push_cast; linarith) (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))
  by_cases hM : ∀ z ∈ sphere c r, 2 * M + 1 ≤ (f z).re
  · refine htwo (s := .inl (M + 1)) (t := .inr true) (mem_idx_inl.2 (by omega)) (mem_idx_inr _)
      (j := M) (node_mem_inl' M M) (node_mem_last M) (fun z hz ↦ ?_) fun z h1 h2 ↦ ?_
    · have h1 := hM z hz
      obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hfM hz)
      have h2 := re_bounds hzs
      rcases s with i | b | b
      · rcases (Nat.lt_succ_iff.1 (mem_idx_inl.1 hs)).eq_or_lt with rfl | hi
        · exact .inl hzs
        · have h3 : (i : ℝ) ≤ M := Nat.cast_le.2 (Nat.lt_succ_iff.1 hi)
          simp only [cen, rad] at h2
          have h4 : (f z).re = 2 * M + 1 := by linarith
          left
          rw [eq_node h4 (im_of_node le_rfl (hfM hz) h4)]
          exact node_mem_inl' M M
      · simp only [cen, rad] at h2
        have h4 : (f z).re = 2 * M + 1 := by linarith
        left
        rw [eq_node h4 (im_of_node le_rfl (hfM hz) h4)]
        exact node_mem_inl' M M
      · exact .inr hzs
    · have h3 := mem_circ.1 h1
      have h4 := mem_circ.1 h2
      simp only [cen, rad] at h3 h4
      push_cast at h3
      have h5 : z.re = 2 * M + 1 := by linarith
      rw [h5] at h3
      exact eq_node h5 (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))
  -- otherwise the image lies between two neighbouring points of contact
  have hex : ∃ j, j ≤ M ∧ ∀ z ∈ sphere c r, (f z).re ≤ 2 * j + 1 :=
    ⟨M, le_rfl, (hside M le_rfl).resolve_right hM⟩
  classical
  obtain ⟨hj, hj'⟩ := Nat.find_spec hex
  obtain ⟨j, hj1⟩ : ∃ j, Nat.find hex = j + 1 := Nat.exists_eq_succ_of_ne_zero fun h ↦
    h0 fun z hz ↦ (hj' z hz).trans_eq (by rw [h]; norm_num)
  rw [hj1] at hj hj'
  have hlow := (hside j (by omega)).resolve_left fun h ↦
    Nat.find_min hex (show j < Nat.find hex by omega) ⟨by omega, h⟩
  refine ⟨.inl (j + 1), mem_idx_inl.2 (by omega), fun z hz ↦ ?_⟩
  have h1 := hlow z hz
  have h2 := hj' z hz
  push_cast at h2
  have hjM : (j : ℝ) + 1 ≤ M := by exact_mod_cast hj
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
  have hleft (h : (f z).re = 2 * j + 1) : f z ∈ circ M (.inl (j + 1)) := by
    rw [eq_node h (im_of_node (by omega) (hfM hz) h)]
    exact node_mem_inl' M j
  have hright (h : (f z).re = 2 * j + 3) : f z ∈ circ M (.inl (j + 1)) := by
    have h' : (f z).re = 2 * (j + 1 : ℕ) + 1 := by push_cast; linarith
    rw [eq_node h' (im_of_node hj (hfM hz) h')]
    exact node_mem_inl M (j + 1)
  obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hfM hz)
  have h3 := re_bounds hzs
  rcases s with i | b | b
  · simp only [cen, rad] at h3
    rcases lt_trichotomy i (j + 1) with hi | rfl | hi
    · have h4 : (i : ℝ) ≤ j := Nat.cast_le.2 (Nat.lt_succ_iff.1 hi)
      exact hleft (by linarith)
    · exact hzs
    · have h4 : (j : ℝ) + 2 ≤ i := by exact_mod_cast hi
      exact hright (by linarith)
  · simp only [cen, rad] at h3
    exact hleft (by linarith)
  · simp only [cen, rad] at h3
    exact hright (by linarith)

private theorem circ_injective {N : ℕ} {s t : ℕ ⊕ Bool} (h : circ N s = circ N t) : s = t := by
  have key {s t : ℕ ⊕ Bool} (h : circ N s = circ N t) :
      cen N t - rad t ≤ cen N s - rad s ∧ cen N s + rad s ≤ cen N t + rad t := by
    have h1 : ((cen N s - rad s : ℝ) : ℂ) ∈ circ N t := h ▸
      mem_of_end (by rw [ofReal_re]; ring) (ofReal_im _)
    have h2 : ((cen N s + rad s : ℝ) : ℂ) ∈ circ N t := h ▸
      mem_of_end (by rw [ofReal_re]; ring) (ofReal_im _)
    have h3 := re_bounds h1
    have h4 := re_bounds h2
    rw [ofReal_re] at h3 h4
    exact ⟨h3.1, h4.2⟩
  have h1 := key h
  have h2 := key h.symm
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  rcases s with i | b | b <;> rcases t with j | b' | b' <;> simp only [cen, rad] at h1 h2
  · have : (i : ℝ) = j := by linarith
    rw [Nat.cast_injective this]
  all_goals first
    | rfl
    | (exfalso; linarith)

/-- Only two points belong to three circles. -/
private theorem eq_node_of_three {M : ℕ} (hM : 1 ≤ M) {s t u : ℕ ⊕ Bool} (hst : s ≠ t)
    (hsu : s ≠ u) (htu : t ≠ u) {z : ℂ} (hs : s ∈ idx M) (ht : t ∈ idx M) (hu : u ∈ idx M)
    (hzs : z ∈ circ M s) (hzt : z ∈ circ M t) (hzu : z ∈ circ M u) : z = node 0 ∨ z = node M := by
  have hM' : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hz : z ∈ chain M := mem_iUnion₂.2 ⟨s, hs, hzs⟩
  have hfirst (h : 1 ≤ z.re) (h' : z.re ≤ 1) : z = node 0 := by
    have h1 : z.re = 2 * (0 : ℕ) + 1 := by push_cast; linarith
    exact eq_node h1 (im_of_node (Nat.zero_le M) hz h1)
  have hlast (h : 2 * M + 1 ≤ z.re) (h' : z.re ≤ 2 * M + 1) : z = node M := by
    have h1 : z.re = 2 * M + 1 := le_antisymm h' h
    exact eq_node h1 (im_of_node le_rfl hz h1)
  have hbb : z ∈ circ M (.inr false) → z ∉ circ M (.inr true) := fun h1 h2 ↦ by
    have h3 := re_bounds h1
    have h4 := re_bounds h2
    simp only [cen, rad] at h3 h4
    linarith
  have h0 {i : ℕ} (h1 : z ∈ circ M (.inr false)) (h2 : z ∈ circ M (.inl i)) : z = node 0 := by
    have h3 := re_bounds h1
    have h4 := re_bounds h2
    simp only [cen, rad] at h3 h4
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · have h5 := mem_circ.1 h1
      have h6 := mem_circ.1 h2
      simp only [cen, rad] at h5 h6
      push_cast at h6
      exact hfirst (by linarith) (by linarith)
    · have h5 : (1 : ℝ) ≤ i := by exact_mod_cast hi
      exact hfirst (by linarith) (by linarith)
  have h1 {i : ℕ} (hi : .inl i ∈ idx M) (h1 : z ∈ circ M (.inr true)) (h2 : z ∈ circ M (.inl i)) :
      z = node M := by
    have h3 := re_bounds h1
    have h4 := re_bounds h2
    simp only [cen, rad] at h3 h4
    rcases (Nat.lt_succ_iff.1 (mem_idx_inl.1 hi)).eq_or_lt with rfl | hi
    · have h5 := mem_circ.1 h1
      have h6 := mem_circ.1 h2
      simp only [cen, rad] at h5 h6
      push_cast at h6
      exact hlast (by linarith) (by linarith)
    · have h5 : (i : ℝ) ≤ M := Nat.cast_le.2 (Nat.lt_succ_iff.1 hi)
      exact hlast (by linarith) (by linarith)
  have hclose {i j : ℕ} (hi : z ∈ circ M (.inl i)) (hj : z ∈ circ M (.inl j)) : i ≤ j + 1 := by
    have h3 := re_bounds hi
    have h4 := re_bounds hj
    simp only [cen, rad] at h3 h4
    have : (i : ℝ) ≤ j + 1 := by linarith
    exact_mod_cast this
  rcases s with i | b | b <;> rcases t with j | b' | b' <;> rcases u with k | b'' | b'' <;>
    first
    | exact absurd rfl hst
    | exact absurd rfl hsu
    | exact absurd rfl htu
    | exact absurd hzt (hbb hzs)
    | exact absurd hzu (hbb hzs)
    | exact absurd hzu (hbb hzt)
    | exact absurd hzs (hbb hzt)
    | exact absurd hzs (hbb hzu)
    | exact absurd hzt (hbb hzu)
    | exact .inl (h0 hzs hzt)
    | exact .inl (h0 hzt hzs)
    | exact .inl (h0 hzu hzs)
    | exact .inr (h1 ht hzs hzt)
    | exact .inr (h1 hs hzt hzs)
    | exact .inr (h1 hs hzu hzs)
    | (exfalso
       have a1 := hclose hzs hzt
       have a2 := hclose hzt hzs
       have a3 := hclose hzs hzu
       have a4 := hclose hzu hzs
       have a5 := hclose hzt hzu
       have a6 := hclose hzu hzt
       have b1 : i ≠ j := fun h ↦ hst (by rw [h])
       have b2 : i ≠ k := fun h ↦ hsu (by rw [h])
       have b3 : j ≠ k := fun h ↦ htu (by rw [h])
       omega)

private theorem isConnected_chain (N : ℕ) : IsConnected (chain N) := by
  have hc (s : ℕ ⊕ Bool) : IsConnected (circ N s) :=
    isConnected_sphere (by simp) _ (rad_pos s).le
  have h1 : IsConnected (⋃ j ∈ Iio (N + 2), circ N (.inl j)) :=
    IsConnected.biUnion_of_chain ⟨0, by simp⟩ ordConnected_Iio (fun j _ ↦ hc _) fun j _ _ ↦
      ⟨node j, node_mem_inl N j, node_mem_inl' N j⟩
  have h2 := (h1.union ⟨node 0, mem_biUnion (x := 0) (by simp) (node_mem_inl N 0),
    node_mem_first N⟩ (hc _)).union ⟨node N, Or.inl (mem_biUnion (x := N) (by simp)
      (node_mem_inl N N)), node_mem_last N⟩ (hc _)
  convert h2 using 1
  ext z
  simp only [chain, mem_iUnion₂, mem_union, mem_Iio]
  constructor
  · rintro ⟨j | b | b, hs, hz⟩
    · exact .inl (.inl ⟨j, mem_idx_inl.1 hs, hz⟩)
    · exact .inl (.inr hz)
    · exact .inr hz
  · rintro ((⟨j, hj, hz⟩ | hz) | hz)
    · exact ⟨_, mem_idx_inl.2 hj, hz⟩
    · exact ⟨_, mem_idx_inr _, hz⟩
    · exact ⟨_, mem_idx_inr _, hz⟩

private theorem length_bounds {N M : ℕ} (hN : 1 ≤ N) (hM : 1 ≤ M) {f : ℂ → ℂ}
    (hf : ContinuousOn f (chain N)) (hfi : InjOn f (chain N)) (hfM : MapsTo f (chain N) (chain M)) :
    N ≤ M ∧ M ≤ N + 4 := by
  classical
  have hsub {s : ℕ ⊕ Bool} (hs : s ∈ idx N) : circ N s ⊆ chain N := fun z hz ↦
    mem_iUnion₂.2 ⟨s, hs, hz⟩
  have h1 (s : ℕ ⊕ Bool) : ∃ t, s ∈ idx N → t ∈ idx M ∧ f '' circ N s = circ M t := by
    by_cases hs : s ∈ idx N
    · obtain ⟨t, ht, h⟩ := exists_circle (rad_pos s) (hf.mono (hsub hs)) (hfi.mono (hsub hs))
        (hfM.mono_left (hsub hs))
      exact ⟨t, fun _ ↦ ⟨ht, image_sphere_eq (rad_pos s) (rad_pos t) (hf.mono (hsub hs))
        (hfi.mono (hsub hs)) h⟩⟩
    · exact ⟨s, fun h ↦ absurd h hs⟩
  choose σ hσ using h1
  have hσi : InjOn σ (idx N) := fun s hs t ht hst ↦ circ_injective
    ((hfi.image_eq_image_iff (hsub hs) (hsub ht)).1
      ((hσ s hs).2.trans ((congrArg _ hst).trans (hσ t ht).2.symm)))
  constructor
  · have h2 := Finset.card_le_card_of_injOn σ (fun s hs ↦ (hσ s hs).1) hσi
    rw [card_idx, card_idx] at h2
    omega
  · have hthree {s t u : ℕ ⊕ Bool} (hs : s ∈ idx N) (ht : t ∈ idx N) (hu : u ∈ idx N)
        (hst : s ≠ t) (hsu : s ≠ u) (htu : t ≠ u) {z : ℂ} (hzs : z ∈ circ N s)
        (hzt : z ∈ circ N t) (hzu : z ∈ circ N u) : f z = node 0 ∨ f z = node M :=
      eq_node_of_three hM (hσi.ne hs ht hst) (hσi.ne hs hu hsu) (hσi.ne ht hu htu) (hσ s hs).1
        (hσ t ht).1 (hσ u hu).1 ((hσ s hs).2 ▸ mem_image_of_mem f hzs)
        ((hσ t ht).2 ▸ mem_image_of_mem f hzt) ((hσ u hu).2 ▸ mem_image_of_mem f hzu)
    have h2 := hthree (s := .inl 0) (t := .inl 1) (u := .inr false) (mem_idx_inl.2 (by omega))
      (mem_idx_inl.2 (by omega)) (mem_idx_inr _) (by simp) (by simp) (by simp)
      (node_mem_inl N 0) (node_mem_inl' N 0) (node_mem_first N)
    have h3 := hthree (s := .inl N) (t := .inl (N + 1)) (u := .inr true) (mem_idx_inl.2 (by omega))
      (mem_idx_inl.2 (by omega)) (mem_idx_inr _) (by simp) (by simp) (by simp)
      (node_mem_inl N N) (node_mem_inl' N N) (node_mem_last N)
    have hm0 : node 0 ∈ chain N := hsub (mem_idx_inl.2 (by omega)) (node_mem_inl N 0)
    have hmN : node N ∈ chain N := hsub (mem_idx_inl.2 (by omega)) (node_mem_inl N N)
    have hne : f (node 0) ≠ f (node N) := fun h ↦ by
      have h4 := congrArg re (hfi hm0 hmN h)
      rw [node_re, node_re] at h4
      have h5 : (1 : ℝ) ≤ N := by exact_mod_cast hN
      push_cast at h4
      linarith
    have hconn : IsPreconnected ((fun z ↦ (f z).re) '' chain N) :=
      (isConnected_chain N).isPreconnected.image _ (continuous_re.comp_continuousOn hf)
    have hends : (1 : ℝ) ∈ (fun z ↦ (f z).re) '' chain N ∧
        (2 * M + 1 : ℝ) ∈ (fun z ↦ (f z).re) '' chain N := by
      have h0 : (node 0).re = 1 := by rw [node_re]; norm_num
      rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3
      · exact absurd (h2.trans h3.symm) hne
      · exact ⟨⟨_, hm0, (congrArg re h2).trans h0⟩, ⟨_, hmN, (congrArg re h3).trans (node_re M)⟩⟩
      · exact ⟨⟨_, hmN, (congrArg re h3).trans h0⟩, ⟨_, hm0, (congrArg re h2).trans (node_re M)⟩⟩
      · exact absurd (h2.trans h3.symm) hne
    have hhit : (Finset.Icc 1 M).image .inl ⊆ (idx N).image σ := by
      intro t ht
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 ht
      obtain ⟨hj1, hjM⟩ := Finset.mem_Icc.1 hj
      have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
      have hjM' : (j : ℝ) ≤ M := Nat.cast_le.2 hjM
      obtain ⟨z, hz, hzj⟩ := hconn.ordConnected.out hends.1 hends.2
        (show (2 * j : ℝ) ∈ Icc (1 : ℝ) (2 * M + 1) from ⟨by linarith, by linarith⟩)
      have hzj : (f z).re = 2 * j := hzj
      obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 hz
      refine Finset.mem_image.2 ⟨s, hs, ?_⟩
      have h4 : f z ∈ circ M (σ s) := (hσ s hs).2 ▸ mem_image_of_mem f hzs
      have h5 := re_bounds h4
      rw [hzj] at h5
      generalize σ s = t at h5 ⊢
      rcases t with i | b | b <;> simp only [cen, rad] at h5
      · have h6 : i < j + 1 := by
          have : (i : ℝ) < j + 1 := by linarith
          exact_mod_cast this
        have h7 : j < i + 1 := by
          have : (j : ℝ) < i + 1 := by linarith
          exact_mod_cast this
        rw [show i = j by omega]
      · linarith
      · linarith
    have h4 := (Finset.card_le_card hhit).trans Finset.card_image_le
    rw [Finset.card_image_of_injective _ Sum.inl_injective, card_idx, Nat.card_Icc] at h4
    omega

/-- The continua. -/
noncomputable def continuum (n : ℕ) : Set ℂ := chain (5 * n + 1)

theorem isCompact_continuum (n : ℕ) : IsCompact (continuum n) :=
  (idx _).isCompact_biUnion fun _ _ ↦ isCompact_sphere _ _

theorem isConnected_continuum (n : ℕ) : IsConnected (continuum n) := isConnected_chain _

theorem nontrivial_continuum (n : ℕ) : (continuum n).Nontrivial := by
  have h (j : ℕ) (hj : j < 5 * n + 3) : node j ∈ continuum n :=
    mem_iUnion₂.2 ⟨_, mem_idx_inl.2 hj, node_mem_inl _ j⟩
  refine ⟨node 0, h 0 (by omega), node 1, h 1 (by omega), fun h ↦ ?_⟩
  have := congrArg re h
  rw [node_re, node_re] at this
  norm_num at this

/-- The continua do not embed into each other. -/
theorem eq_of_injective {n m : ℕ} {f : continuum n → continuum m} (hf : Continuous f)
    (hfi : Function.Injective f) : n = m := by
  classical
  let F (z : ℂ) : ℂ := if h : z ∈ continuum n then f ⟨z, h⟩ else 0
  have hF {z : ℂ} (h : z ∈ continuum n) : F z = f ⟨z, h⟩ := dite_eq_left h
  have h1 : ContinuousOn F (continuum n) := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtypeVal.comp hf).congr fun z ↦ (hF z.property).symm
  have h2 := length_bounds (N := 5 * n + 1) (M := 5 * m + 1) (by omega) (by omega) h1
    (fun z hz w hw h ↦ by
      rw [hF hz, hF hw] at h
      exact congrArg Subtype.val (hfi (Subtype.val_injective h)))
    fun z hz ↦ by
      rw [hF hz]
      exact (f ⟨z, hz⟩).property
  omega

end TopologyByExample.OpenProblems.Resolved.CircleChains

end
