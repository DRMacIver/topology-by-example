/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeMass
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.ClusterPt
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The multiplier part of an operator

Let K be a compact Hausdorff space such that T fₙ (xₙ) tends to 0 for every bounded operator T on
the continuous functions, all functions fₙ with pairwise disjoint supports and values in [0, 1], and
all points xₙ with fₙ(xₙ) = 0. Then every operator T has a multiplier g, a bounded function on K
such that T b (x) is close to g(x) for every function b with b(x) = 1 and support near x. The
functions T h - g h tend to 0 uniformly on bounded sequences of functions h with pairwise disjoint
supports, and for every ε the oscillation of g is at most ε at all but finitely many points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K]

/-! ### Sequences with disjoint supports -/

/-- A property which holds for functions with supports arbitrarily close to a point, but not
containing it, holds for a sequence of functions with disjoint supports. -/
theorem exists_disj_of_nhds {x : K} {Q : C(K, ℝ) → Prop}
    (H : ∀ U ∈ 𝓝 x, ∃ h, Q h ∧ (∀ y, h y ≠ 0 → y ∈ U) ∧ ∀ᶠ y in 𝓝 x, h y = 0) :
    ∃ h : ℕ → C(K, ℝ), (∀ n, Q (h n)) ∧ Disj h := by
  obtain ⟨h, h1, h2⟩ := exists_seq_of_forall_finset_exists
    (P := fun h : C(K, ℝ) => Q h ∧ ∀ᶠ y in 𝓝 x, h y = 0)
    (r := fun h h' : C(K, ℝ) => ∀ y, h y = 0 ∨ h' y = 0) fun s hs => by
      obtain ⟨h', h3, h4, h5⟩ := H {y | ∀ h ∈ s, h y = 0}
        ((Finset.eventually_all s).mpr fun h hh => (hs h hh).2)
      refine ⟨h', ⟨h3, h5⟩, fun h hh y => ?_⟩
      by_cases h6 : h' y = 0
      · exact .inr h6
      · exact .inl (h4 y h6 h hh)
  refine ⟨h, fun n => (h1 n).1, fun n m hnm y => ?_⟩
  rcases hnm.lt_or_gt with h3 | h3
  · exact h2 n m h3 y
  · exact (h2 m n h3 y).symm

/-- A property which holds for functions with supports arbitrarily close to each point of an
infinite set holds for a sequence of functions with disjoint supports. -/
theorem exists_disj_of_infinite [CompactSpace K] [T2Space K] {Z : Set K} (hZ : Z.Infinite)
    {Q : C(K, ℝ) → Prop} (H : ∀ x ∈ Z, ∀ U ∈ 𝓝 x, ∃ h, Q h ∧ ∀ y, h y ≠ 0 → y ∈ U) :
    ∃ h : ℕ → C(K, ℝ), (∀ n, Q (h n)) ∧ Disj h := by
  obtain ⟨z, -, hz⟩ := hZ.exists_accPt_of_subset_isCompact isCompact_univ (subset_univ Z)
  refine exists_disj_of_nhds (x := z) fun U hU => ?_
  obtain ⟨x, ⟨hxU, hxZ⟩, hxz⟩ := accPt_iff_nhds.mp hz (interior U) (interior_mem_nhds.mpr hU)
  obtain ⟨A, B, hA, hB, hxA, hzB, hAB⟩ := t2_separation hxz
  obtain ⟨h, h1, h2⟩ := H x hxZ (interior U ∩ A)
    ((isOpen_interior.inter hA).mem_nhds ⟨hxU, hxA⟩)
  refine ⟨h, h1, fun y hy => interior_subset (h2 y hy).1, ?_⟩
  filter_upwards [hB.mem_nhds hzB] with y hy
  by_contra h3
  exact disjoint_left.mp hAB (h2 y h3).2 hy

/-! ### Bumps -/

/-- A function with values in [0, 1] and support in U which has the value 1 at x. -/
structure Bump (x : K) (U : Set K) (b : C(K, ℝ)) : Prop where
  one : b x = 1
  nonneg : ∀ y, 0 ≤ b y
  le_one : ∀ y, b y ≤ 1
  supp : ∀ y, b y ≠ 0 → y ∈ U

theorem Bump.mono {x : K} {U V : Set K} {b : C(K, ℝ)} (h : Bump x U b) (hUV : U ⊆ V) :
    Bump x V b := ⟨h.one, h.nonneg, h.le_one, fun y hy => hUV (h.supp y hy)⟩

theorem exists_bump [CompactSpace K] [T2Space K] {x : K} {U : Set K} (hU : U ∈ 𝓝 x) :
    ∃ b, Bump x U b ∧ ∀ᶠ y in 𝓝 x, b y = 1 := by
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hU)
  obtain ⟨b, h1, h2, h3⟩ := exists_continuous_zero_one_of_isClosed (s := (interior U)ᶜ) (t := C)
    isOpen_interior.isClosed_compl hCc
    (disjoint_left.mpr fun y hy hy' => hy (hCU hy'))
  refine ⟨b, ⟨h2 (mem_of_mem_nhds hC), fun y => (h3 y).1, fun y => (h3 y).2, fun y hy => ?_⟩,
    mem_of_superset hC fun y hy => h2 hy⟩
  by_contra h4
  exact hy (h1 fun h => h4 (interior_subset h))

/-- The part of a function above a threshold in absolute value. -/
def shrink (δ : ℝ) (h : C(K, ℝ)) : C(K, ℝ) :=
  ⟨fun x => h x - max (-δ) (min δ (h x)), by fun_prop⟩

theorem abs_shrink_sub_le {δ : ℝ} (hδ : 0 ≤ δ) (h : C(K, ℝ)) (x : K) :
    |shrink δ h x - h x| ≤ δ := by
  change |h x - max (-δ) (min δ (h x)) - h x| ≤ δ
  rw [sub_sub_cancel_left, abs_neg, abs_le]
  exact ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

theorem shrink_eq_zero {δ : ℝ} {h : C(K, ℝ)} {x : K} (hx : |h x| ≤ δ) : shrink δ h x = 0 := by
  change h x - max (-δ) (min δ (h x)) = 0
  rw [abs_le] at hx
  rw [min_eq_right hx.2, max_eq_right hx.1, sub_self]

theorem abs_shrink_le {δ : ℝ} (hδ : 0 ≤ δ) (h : C(K, ℝ)) (x : K) : |shrink δ h x| ≤ |h x| := by
  change |h x - max (-δ) (min δ (h x))| ≤ |h x|
  rcases le_total (h x) δ with h1 | h1
  · rw [min_eq_right h1]
    rcases le_total (-δ) (h x) with h2 | h2
    · rw [max_eq_right h2, sub_self, abs_zero]
      exact abs_nonneg _
    · rw [max_eq_left h2, abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]
      linarith
  · rw [min_eq_left h1, max_eq_right (by linarith), abs_of_nonneg (by linarith),
      abs_of_nonneg (by linarith)]
    linarith

/-! ### The multiplier -/

variable [CompactSpace K]

/-- Operators are small at points where the functions of a sequence with disjoint supports
vanish. -/
def Few (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (f : ℕ → C(K, ℝ)) (x : ℕ → K), (∀ n x, 0 ≤ f n x) →
    (∀ n x, f n x ≤ 1) → Disj f → (∀ n, f n (x n) = 0) →
    Tendsto (fun n => T (f n) (x n)) atTop (𝓝 0)

omit [CompactSpace K] in
theorem Few.tendsto (hK : Few K) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) {h : ℕ → C(K, ℝ)} {x : ℕ → K}
    (h1 : ∀ n x, |h n x| ≤ 1) (hd : Disj h) (hx : ∀ n, h n (x n) = 0) :
    Tendsto (fun n => T (h n) (x n)) atTop (𝓝 0) := by
  let pos (h : C(K, ℝ)) : C(K, ℝ) := ⟨fun x => max (h x) 0, by fun_prop⟩
  have key (h : ℕ → C(K, ℝ)) (h1 : ∀ n x, |h n x| ≤ 1) (hd : Disj h) (hx : ∀ n, h n (x n) = 0) :
      Tendsto (fun n => T (pos (h n)) (x n)) atTop (𝓝 0) := by
    refine hK T _ x (fun n y => le_max_right _ _) (fun n y => max_le
      ((le_abs_self _).trans (h1 n y)) zero_le_one) (fun n m hnm y => (hd n m hnm y).imp
      (fun h => ?_) fun h => ?_) fun n => ?_
    · change max _ _ = _
      rw [h, max_self]
    · change max _ _ = _
      rw [h, max_self]
    · change max _ _ = _
      rw [hx n, max_self]
  have h2 := (key h h1 hd hx).sub (key (fun n => -h n) (fun n y => by simpa using h1 n y)
    (fun n m hnm y => by simpa using hd n m hnm y) fun n => by simp [hx n])
  rw [sub_zero] at h2
  refine h2.congr fun n => ?_
  rw [← ContinuousMap.sub_apply, ← map_sub]
  congr 2
  ext y
  change max (h n y) 0 - max (-h n y) 0 = h n y
  rcases le_total 0 (h n y) with h3 | h3
  · rw [max_eq_left h3, max_eq_right (by linarith), sub_zero]
  · rw [max_eq_right h3, max_eq_left (by linarith)]
    ring

/-- The multiplier at a point. -/
theorem Few.exists_atom [T2Space K] (hK : Few K) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (x : K) :
    ∃ c, |c| ≤ ‖T‖ ∧ ∀ ε > 0, ∃ U ∈ 𝓝 x, ∀ b, Bump x U b → |T b x - c| ≤ ε := by
  have hT0 := norm_nonneg T
  have h1 (ε : ℝ) (hε : 0 < ε) : ∃ U ∈ 𝓝 x, ∀ h : C(K, ℝ), (∀ y, |h y| ≤ 1) → h x = 0 →
      (∀ y, h y ≠ 0 → y ∈ U) → |T h x| ≤ ε := by
    by_contra! H
    obtain ⟨δ, hδ, hδ'⟩ : ∃ δ > 0, ‖T‖ * δ ≤ ε / 2 := by
      refine ⟨ε / (2 * (‖T‖ + 1)), by positivity, ?_⟩
      rw [mul_div_assoc', div_le_div_iff₀ (by positivity) two_pos]
      nlinarith
    obtain ⟨h, h2, h3⟩ := exists_disj_of_nhds (x := x)
      (Q := fun h => (∀ y, |h y| ≤ 1) ∧ h x = 0 ∧ ε / 2 < |T h x|) fun U hU => by
        obtain ⟨h, h2, h3, h4, h5⟩ := H U hU
        have h6 (y : K) (hy : |h y| ≤ δ) : shrink δ h y = 0 := shrink_eq_zero hy
        refine ⟨shrink δ h, ⟨fun y => (abs_shrink_le hδ.le h y).trans (h2 y),
          h6 x (by simpa [h3] using hδ.le), ?_⟩, fun y hy => h4 y fun h7 => hy (h6 y ?_), ?_⟩
        · have h7 : |T (shrink δ h - h) x| ≤ ε / 2 := by
            refine ((T _).norm_coe_le_norm x).trans ((T.le_opNorm _).trans ?_)
            refine (mul_le_mul_of_nonneg_left ?_ hT0).trans hδ'
            exact (ContinuousMap.norm_le _ hδ.le).mpr fun y => abs_shrink_sub_le hδ.le h y
          rw [map_sub, ContinuousMap.sub_apply] at h7
          have := abs_sub_abs_le_abs_sub (T h x) (T (shrink δ h) x)
          rw [abs_sub_comm] at h7
          linarith
        · simpa [h7] using hδ.le
        · have h7 : Tendsto (fun y => |h y|) (𝓝 x) (𝓝 0) := by
            have := (h.continuous.abs).tendsto x
            rwa [h3, abs_zero] at this
          exact (h7.eventually_le_const hδ).mono h6
    have h4 := hK.tendsto T (x := fun _ => x) (fun n => (h2 n).1) h3 fun n => (h2 n).2.1
    have h5 := (h4.abs).eventually_lt_const (u := ε / 2) (by simpa using half_pos hε)
    obtain ⟨n, hn⟩ := h5.exists
    exact lt_asymm hn (h2 n).2.2
  choose U hU hUh using fun n : ℕ => h1 (1 / ((n : ℝ) + 1)) Nat.one_div_pos_of_nat
  let V : ℕ → Set K := fun n => ⋂ i ∈ Finset.range (n + 1), U i
  have hV (n : ℕ) : V n ∈ 𝓝 x := (Finset.iInter_mem_sets _).mpr fun i _ => hU i
  have hVU (i n : ℕ) (hin : i ≤ n) : V n ⊆ U i :=
    biInter_subset_of_mem (Finset.mem_coe.mpr (Finset.mem_range.mpr (by lia)))
  have h2 (n : ℕ) (b b' : C(K, ℝ)) (hb : Bump x (U n) b) (hb' : Bump x (U n) b') :
      |T b x - T b' x| ≤ 1 / ((n : ℝ) + 1) := by
    rw [← ContinuousMap.sub_apply, ← map_sub]
    refine hUh n _ (fun y => ?_) (by simp [hb.one, hb'.one]) fun y hy => ?_
    · rw [ContinuousMap.sub_apply, abs_le]
      constructor <;> linarith [hb.nonneg y, hb.le_one y, hb'.nonneg y, hb'.le_one y]
    · by_contra h
      refine hy ?_
      have h3 : b y = 0 := by_contra fun h' => h (hb.supp y h')
      have h4 : b' y = 0 := by_contra fun h' => h (hb'.supp y h')
      simp [h3, h4]
  choose b hb using fun n => (exists_bump (hV n)).imp fun b h => h.1
  have hlim : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have h3 : CauchySeq fun n => T (b n) x := by
    refine cauchySeq_of_le_tendsto_0 (fun n : ℕ => 1 / ((n : ℝ) + 1)) (fun n m N hn hm => ?_) hlim
    exact h2 N _ _ ((hb n).mono (hVU N n hn)) ((hb m).mono (hVU N m hm))
  obtain ⟨c, hc⟩ := cauchySeq_tendsto_of_complete h3
  refine ⟨c, le_of_tendsto hc.abs (.of_forall fun n => ?_), fun ε hε => ?_⟩
  · refine ((T _).norm_coe_le_norm x).trans ((T.le_opNorm _).trans
      (mul_le_of_le_one_right hT0 ?_))
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun y => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg ((hb n).nonneg y)]
    exact (hb n).le_one y
  · obtain ⟨n, hn⟩ := (hlim.eventually_lt_const hε).exists
    refine ⟨U n, hU n, fun b' hb' => le_trans ?_ hn.le⟩
    refine le_of_tendsto (hc.const_sub _).abs ((eventually_ge_atTop n).mono fun m hm => ?_)
    exact h2 n _ _ hb' ((hb m).mono (hVU n m hm))

/-- A multiplier of an operator. -/
structure Multiplier (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (g : K → ℝ) : Prop where
  bound : ∀ x, |g x| ≤ ‖T‖
  bump : ∀ x, ∀ ε > 0, ∃ U ∈ 𝓝 x, ∀ b, Bump x U b → |T b x - g x| ≤ ε

theorem Few.exists_multiplier [T2Space K] (hK : Few K) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) :
    ∃ g, Multiplier T g := by
  choose g h1 h2 using hK.exists_atom T
  exact ⟨g, h1, h2⟩

variable {T : C(K, ℝ) →L[ℝ] C(K, ℝ)} {g : K → ℝ}

/-- The remainder of the operator is small on sequences with disjoint supports. -/
theorem Multiplier.eventually [T2Space K] (hK : Few K) (hg : Multiplier T g) {h : ℕ → C(K, ℝ)}
    (h1 : ∀ n x, |h n x| ≤ 1) (hd : Disj h) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x, |T (h n) x - g x * h n x| ≤ ε := by
  by_contra H
  rw [not_eventually] at H
  obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop H
  push Not at hφ'
  choose x hx using hφ'
  have h2 (n : ℕ) : ∃ b : C(K, ℝ), Bump (x n) univ b ∧ |T b (x n) - g (x n)| ≤ ε / 4 ∧
      ∀ y, h (φ n) (x n) * b y ≠ 0 → h (φ n) y ≠ 0 := by
    obtain ⟨U, hU, hUb⟩ := hg.bump (x n) (ε / 4) (by positivity)
    by_cases h3 : h (φ n) (x n) = 0
    · obtain ⟨b, hb, -⟩ := exists_bump hU
      exact ⟨b, hb.mono (subset_univ _), hUb b hb, fun y hy => (hy (by simp [h3])).elim⟩
    · obtain ⟨b, hb, -⟩ := exists_bump (inter_mem hU
        ((isOpen_ne_fun (h (φ n)).continuous continuous_const).mem_nhds h3))
      exact ⟨b, hb.mono (subset_univ _), hUb b (hb.mono inter_subset_left), fun y hy =>
        (hb.supp y (right_ne_zero_of_mul hy)).2⟩
  choose b hb hbT hbs using h2
  let k : ℕ → C(K, ℝ) := fun n => (1 / 2 : ℝ) • (h (φ n) - h (φ n) (x n) • b n)
  have hk (n : ℕ) (y : K) : k n y = 1 / 2 * (h (φ n) y - h (φ n) (x n) * b n y) := rfl
  have hk0 (n : ℕ) (y : K) (hy : k n y ≠ 0) : h (φ n) y ≠ 0 := by
    intro h3
    rw [hk, h3] at hy
    refine hbs n y (fun h4 => hy (by rw [h4]; norm_num)) h3
  have h3 := hK.tendsto T (h := k) (x := x) (fun n y => ?_) (fun n m hnm y => ?_) fun n => ?_
  · obtain ⟨n, hn⟩ := ((h3.abs).eventually_lt_const (u := ε / 4)
      (by simpa using by positivity)).exists
    have h4 : T (h (φ n)) (x n) - g (x n) * h (φ n) (x n) =
        2 * T (k n) (x n) + h (φ n) (x n) * (T (b n) (x n) - g (x n)) := by
      simp only [k, map_smul, map_sub, ContinuousMap.smul_apply, ContinuousMap.sub_apply,
        smul_eq_mul]
      ring
    have h5 := hx n
    rw [h4] at h5
    have h6 := abs_add_le (2 * T (k n) (x n)) (h (φ n) (x n) * (T (b n) (x n) - g (x n)))
    rw [abs_mul, abs_mul, abs_two] at h6
    have h7 := mul_le_mul (h1 (φ n) (x n)) (hbT n) (abs_nonneg _) zero_le_one
    linarith
  · rw [hk, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
    have h4 := abs_sub (h (φ n) y) (h (φ n) (x n) * b n y)
    rw [abs_mul] at h4
    have h5 := h1 (φ n) y
    have h6 : |b n y| ≤ 1 := by
      rw [abs_of_nonneg ((hb n).nonneg y)]
      exact (hb n).le_one y
    have h7 := mul_le_mul (h1 (φ n) (x n)) h6 (abs_nonneg _) zero_le_one
    linarith
  · by_contra! h4
    rcases hd _ _ (fun h5 => hnm (hφ.injective h5)) y with h5 | h5
    · exact hk0 n y h4.1 h5
    · exact hk0 m y h4.2 h5
  · rw [hk, (hb n).one]
    ring

/-- The oscillation of the multiplier is small at all but finitely many points. -/
theorem Multiplier.finite_osc [T2Space K] (hK : Few K) (hg : Multiplier T g) {ε : ℝ}
    (hε : 0 < ε) : ∃ F : Set K, F.Finite ∧ ∀ x ∉ F, ∀ᶠ y in 𝓝 x, |g y - g x| ≤ ε := by
  let D : Set K := {x | ∀ U ∈ 𝓝 x, ∃ b, Bump x U b ∧ ∃ y, ε / 4 < |T b y - g y * b y|}
  refine ⟨D, ?_, fun x hx => ?_⟩
  · by_contra hD
    obtain ⟨h, h1, h2⟩ := exists_disj_of_infinite (Z := D) hD
      (Q := fun b => (∀ y, |b y| ≤ 1) ∧ ∃ y, ε / 4 < |T b y - g y * b y|) fun x hx U hU => by
        obtain ⟨b, hb, h1⟩ := hx U hU
        refine ⟨b, ⟨fun y => ?_, h1⟩, hb.supp⟩
        rw [abs_of_nonneg (hb.nonneg y)]
        exact hb.le_one y
    obtain ⟨n, hn⟩ := (hg.eventually hK (fun n => (h1 n).1) h2 (ε := ε / 4) (by positivity)).exists
    obtain ⟨y, hy⟩ := (h1 n).2
    exact absurd (hn y) (not_le.mpr hy)
  · simp only [D, mem_ofPred_eq, not_forall, not_exists, not_and, not_lt] at hx
    obtain ⟨U, hU, hUb⟩ := hx
    obtain ⟨b, hb, hb'⟩ := exists_bump hU
    have h1 : Tendsto (fun y => |T b y - T b x|) (𝓝 x) (𝓝 0) := by
      have := (((T b).continuous.tendsto x).sub_const (T b x)).abs
      rwa [sub_self, abs_zero] at this
    filter_upwards [hb', h1.eventually_le_const (u := ε / 4) (by positivity)] with y hy hy'
    have h2 := hUb b hb y
    have h3 := hUb b hb x
    rw [hy, mul_one] at h2
    rw [hb.one, mul_one] at h3
    rw [abs_le] at h2 h3 hy' ⊢
    constructor <;> linarith [h2.1, h2.2, h3.1, h3.2, hy'.1, hy'.2]

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
