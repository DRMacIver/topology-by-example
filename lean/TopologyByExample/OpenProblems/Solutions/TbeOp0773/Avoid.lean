/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0773.Template

/-!
# Avoiding horizontal translates of a nowhere dense compact set, uniformly

For a compact nowhere dense set `K` in the plane, the *obstruction* `obst a K c ε` is the set of
points `(x + p₁, p₂)` with `x ∈ band a c ε` and `p ∈ K`: the union of the horizontal translates of
`K` by the points of the band. The main result, `exists_avoid`, says that for every open ball `B`
and every `a` there are `ε > 0` and finitely many open balls inside `B` such that, whatever the
offset `c`, one of these balls misses `obst a K c ε`.

This is our arrangement of the compactness argument in Claim 2 of T. Weiss, *On meager additive
and null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull. Pol. Acad. Sci. Math. 57
(2009), 91–99 (read directly): Weiss obtains uniform interval sizes on the line; here, in the
plane, we keep a finite list of candidate balls instead, which is what the later recursion needs.
The offset ranges over a compact interval because bands are periodic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The union of the horizontal translates of `K` by the points of `band a c ε`. -/
def obst (a : ℕ) (K : Set (ℝ × ℝ)) (c ε : ℝ) : Set (ℝ × ℝ) :=
  {q | ∃ x ∈ band a c ε, ∃ p ∈ K, q = (x + p.1, p.2)}

/-- The obstruction grows with the width of the band. -/
lemma obst_mono {a : ℕ} {K : Set (ℝ × ℝ)} {c ε ε' : ℝ} (h : ε ≤ ε') :
    obst a K c ε ⊆ obst a K c ε' := by
  rintro q ⟨x, ⟨j, hj₁, hj₂⟩, p, hp, rfl⟩
  exact ⟨x, ⟨j, hj₁, by linarith⟩, p, hp, rfl⟩

/-- Shifting the offset by a lattice step does not change the band. -/
lemma band_add_lattice (a : ℕ) (c ε : ℝ) (m : ℤ) :
    band a (c + m / 2 ^ a) ε = band a c ε := by
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  ext x
  constructor
  · rintro ⟨j, h₁, h₂⟩
    refine ⟨j + m, ?_, ?_⟩ <;> push_cast <;> rw [add_div] <;> linarith
  · rintro ⟨j, h₁, h₂⟩
    refine ⟨j - m, ?_, ?_⟩ <;> push_cast <;> rw [sub_div] <;> linarith

/-- A finite family of positive reals has a positive lower bound. -/
lemma exists_pos_le_finset {ι : Type*} (t : Finset ι) (r : ι → ℝ) (hr : ∀ i ∈ t, 0 < r i) :
    ∃ ε > 0, ∀ i ∈ t, ε ≤ r i := by
  classical
  induction t using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert i t hi ih =>
    obtain ⟨ε, hε, hle⟩ := ih fun j hj => hr j (Finset.mem_insert_of_mem hj)
    refine ⟨min ε (r i), lt_min hε (hr i (Finset.mem_insert_self i t)), fun j hj => ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hle j hj)

/-- The horizontal translate of `K` by `v`. -/
def htrans (K : Set (ℝ × ℝ)) (v : ℝ) : Set (ℝ × ℝ) := {q | ∃ p ∈ K, q = (v + p.1, p.2)}

/-- A horizontal translate is the preimage under a translation of the plane. -/
lemma htrans_eq_preimage (K : Set (ℝ × ℝ)) (v : ℝ) :
    htrans K v = (Homeomorph.addRight ((-v, 0) : ℝ × ℝ)) ⁻¹' K := by
  ext q
  simp only [htrans, mem_preimage, Homeomorph.coe_addRight]
  constructor
  · rintro ⟨p, hp, rfl⟩
    convert hp using 1
    ext <;> simp
  · intro hq
    refine ⟨_, hq, ?_⟩
    ext <;> simp

/-- Horizontal translates of closed sets are closed. -/
lemma isClosed_htrans {K : Set (ℝ × ℝ)} (hK : IsClosed K) (v : ℝ) : IsClosed (htrans K v) := by
  rw [htrans_eq_preimage]; exact hK.preimage (Homeomorph.continuous _)

/-- Horizontal translates of nowhere dense sets are nowhere dense. -/
lemma isNowhereDense_htrans {K : Set (ℝ × ℝ)} (hK : IsNowhereDense K) (v : ℝ) :
    IsNowhereDense (htrans K v) := by
  rw [htrans_eq_preimage]
  have := (Homeomorph.addRight ((-v, 0) : ℝ × ℝ)).symm.isInducing.isNowhereDense_image hK
  rwa [Homeomorph.image_symm] at this

/-- One offset: a ball inside `B` whose triple lies off all translates of `K` by `c + 2^{-a} ℤ`
that can meet `B`. -/
lemma exists_ball_one {a : ℕ} {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKn : IsNowhereDense K)
    (z : ℝ × ℝ) {ρ : ℝ} (hρ : 0 < ρ) (c : ℝ) :
    ∃ w : ℝ × ℝ, ∃ r > 0, ball w (3 * r) ⊆ ball z ρ ∧
      ∀ q ∈ ball w (3 * r), ∀ j : ℤ, q ∉ htrans K (c + j / 2 ^ a) := by
  classical
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  set M : ℕ := ⌈(2 : ℝ) ^ a * (|z.1| + ρ + R + |c| + 1)⌉₊ with hM
  set F : Set (ℝ × ℝ) :=
    ⋃ j ∈ (Finset.Icc (-(M : ℤ)) M), htrans K (c + j / 2 ^ a) with hF
  have hFc : IsClosed F :=
    (Finset.Icc (-(M : ℤ)) M).finite_toSet.isClosed_biUnion fun j _ =>
      isClosed_htrans hK.isClosed _
  have hFn : IsNowhereDense F := IsNowhereDense.biUnion fun j _ => isNowhereDense_htrans hKn _
  -- every translate meeting `ball z ρ` is in `F`
  have hin : ∀ q ∈ ball z ρ, ∀ j : ℤ, q ∈ htrans K (c + j / 2 ^ a) → q ∈ F := by
    rintro q hq j ⟨p, hp, rfl⟩
    have hpR : dist p 0 ≤ R := hR hp
    have hp1 : |p.1| ≤ R := by
      rw [Prod.dist_eq] at hpR
      have h1 : dist p.1 (0 : ℝ × ℝ).1 ≤ R := (le_max_left _ _).trans hpR
      simpa [Real.dist_eq] using h1
    have hq1 : |c + j / 2 ^ a + p.1 - z.1| < ρ := by
      have h := mem_ball.1 hq
      rw [Prod.dist_eq] at h
      have h1 : dist (c + j / 2 ^ a + p.1) z.1 < ρ := (le_max_left _ _).trans_lt h
      simpa [Real.dist_eq] using h1
    have hj : |(j : ℝ)| ≤ (2 : ℝ) ^ a * (|z.1| + ρ + R + |c| + 1) := by
      have e : (j : ℝ) = 2 ^ a * (j / 2 ^ a) := by field_simp
      rw [e, abs_mul, abs_of_pos h2]
      refine mul_le_mul_of_nonneg_left ?_ h2.le
      have := abs_sub_abs_le_abs_sub (c + j / 2 ^ a + p.1) z.1
      have h4 := abs_add_le (c + j / 2 ^ a + p.1) (-(c + p.1))
      have h3 : |-(c + p.1)| ≤ |c| + R := by rw [abs_neg]; linarith [abs_add_le c p.1]
      have h5 : c + j / 2 ^ a + p.1 + -(c + p.1) = j / 2 ^ a := by ring
      rw [h5] at h4
      linarith
    have hjM : |(j : ℝ)| ≤ M := hj.trans (Nat.le_ceil _)
    rw [abs_le] at hjM
    refine mem_iUnion₂.2 ⟨j, Finset.mem_Icc.2 ⟨?_, ?_⟩, p, hp, rfl⟩
    · have : (-(M : ℝ)) ≤ j := hjM.1
      exact_mod_cast this
    · exact_mod_cast hjM.2
  -- a point of `ball z ρ` off `F`
  have hint : interior F = ∅ := (hFc.isNowhereDense_iff).1 hFn
  obtain ⟨w, hwB, hwF⟩ : ∃ w ∈ ball z ρ, w ∉ F := by
    by_contra hcon
    push Not at hcon
    have : ball z ρ ⊆ interior F := interior_maximal hcon isOpen_ball
    rw [hint] at this
    exact this (mem_ball_self hρ)
  have hopen : IsOpen (ball z ρ ∩ Fᶜ) := isOpen_ball.inter hFc.isOpen_compl
  obtain ⟨s, hs, hsub⟩ := Metric.isOpen_iff.1 hopen w ⟨hwB, hwF⟩
  refine ⟨w, s / 3, by positivity, ?_, ?_⟩
  · rw [show 3 * (s / 3) = s by ring]
    exact fun q hq => (hsub hq).1
  · intro q hq j hqj
    rw [show 3 * (s / 3) = s by ring] at hq
    exact (hsub hq).2 (hin q (hsub hq).1 j hqj)

/-- **Uniform avoidance.** For a compact nowhere dense `K`, a level `a` and a ball `ball z ρ`, there
are `ε > 0` and finitely many balls inside `ball z ρ` such that for every offset `c` one of them
misses `obst a K c ε`. -/
theorem exists_avoid (a : ℕ) {K : Set (ℝ × ℝ)} (hK : IsCompact K) (hKn : IsNowhereDense K)
    (z : ℝ × ℝ) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ ε > 0, ∃ T : Finset ((ℝ × ℝ) × ℝ), (∀ b ∈ T, 0 < b.2 ∧ ball b.1 b.2 ⊆ ball z ρ) ∧
      ∀ c : ℝ, ∃ b ∈ T, Disjoint (ball b.1 b.2) (obst a K c ε) := by
  classical
  choose w r hr hsub hoff using fun c : ℝ => exists_ball_one (a := a) hK hKn z hρ c
  have h2 : (0 : ℝ) < 2 ^ a := by positivity
  set s : Set ℝ := Icc 0 (1 / 2 ^ a)
  obtain ⟨t, -, hst⟩ := (isCompact_Icc : IsCompact s).elim_nhds_subcover
    (fun c => ball c (r c)) (fun c _ => ball_mem_nhds c (hr c))
  obtain ⟨ε, hε, hεle⟩ := exists_pos_le_finset t r fun c _ => hr c
  refine ⟨ε, hε, t.image fun c => (w c, r c), ?_, ?_⟩
  · intro b hb
    obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hb
    refine ⟨hr c, (ball_subset_ball ?_).trans (hsub c)⟩
    linarith [hr c]
  · intro c''
    -- reduce the offset to `[0, 2^{-a})`
    set m : ℤ := ⌊c'' * 2 ^ a⌋
    set c' : ℝ := c'' - m / 2 ^ a
    have hc'' : c'' = c' + m / 2 ^ a := by ring
    have hc's : c' ∈ s := by
      have h₁ := Int.floor_le (c'' * 2 ^ a)
      have h₂ := Int.lt_floor_add_one (c'' * 2 ^ a)
      constructor
      · change 0 ≤ c'' - m / 2 ^ a
        rw [sub_nonneg, div_le_iff₀ h2]; linarith
      · change c'' - m / 2 ^ a ≤ 1 / 2 ^ a
        rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ h2]; linarith
    obtain ⟨c, hct, hcc⟩ := mem_iUnion₂.1 (hst hc's)
    refine ⟨(w c, r c), Finset.mem_image.2 ⟨c, hct, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro q hq ⟨x, hx, p, hp, rfl⟩
    have hx' : x ∈ band a c' ε := by
      have := band_add_lattice a c' ε m
      rw [← hc''] at this
      rwa [this] at hx
    obtain ⟨j, hj₁, hj₂⟩ := hx'
    have hcc' : |c' - c| < r c := by
      have := mem_ball.1 hcc; rwa [Real.dist_eq] at this
    -- the corresponding point of the translate by `c + j / 2 ^ a`
    have hq' : (c + j / 2 ^ a + p.1, p.2) ∈ ball (w c) (3 * r c) := by
      have hd : dist (c + j / 2 ^ a + p.1, p.2) (x + p.1, p.2) < 2 * r c := by
        rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero]
        refine max_lt ?_ (by linarith [hr c])
        have hεc := hεle c hct
        rw [abs_lt]; constructor <;>
          · have := abs_lt.1 hcc'; linarith
      have hq2 := mem_ball.1 hq
      rw [mem_ball]
      linarith [dist_triangle (c + j / 2 ^ a + p.1, p.2) (x + p.1, p.2) (w c)]
    exact hoff c _ hq' j ⟨p, hp, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0773
