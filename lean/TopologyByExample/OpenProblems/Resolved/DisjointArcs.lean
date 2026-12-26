/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.SigmaConnected
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

/-!
# A connected complete space that is a countable union of disjoint arcs

For each `k` let `h k x = |sin (π x)| + (k - x) / 2 ^ k` for `0 ≤ x ≤ k`, and let `F k` be the arc
of all points `(x, (k ^ m * h k x)ₘ)` of `ℝ × ℝ^ℕ`. These arcs are pairwise disjoint, and a
convergent sequence of points of different arcs tends to one of the points `(n, 0)`. So the union
`Y` of the arcs is closed; it is connected, because the arc `F k` comes near to `(n, 0)` for large
`k`. Pulling the arcs apart gives a space `X`, whose connected subsets are intervals, and a perfect
map of `X` onto `Y` that is pseudo-confluent, as every continuum in `Y` lies in one of the arcs. So
perfect pseudo-confluent maps do not preserve hereditary `σ`-connectedness, if `X` is not assumed
to be connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DisjointArcs

open HoustonAndNadlerContinua

/-- The ambient space. -/
private abbrev W : Type := ℝ × (ℕ → ℝ)

private noncomputable def h (k : ℕ) (x : ℝ) : ℝ := |Real.sin (Real.pi * x)| + (k - x) * (1 / 2) ^ k

private noncomputable def P (k : ℕ) (x : ℝ) : W := (x, fun m ↦ (k : ℝ) ^ m * h k x)

private theorem continuous_P (k : ℕ) : Continuous (P k) := by unfold P h; fun_prop

private theorem h_nonneg {k : ℕ} {x : ℝ} (hx : x ≤ k) : 0 ≤ h k x :=
  add_nonneg (abs_nonneg _) (mul_nonneg (sub_nonneg.2 hx) (by positivity))

private theorem h_eq_zero {k : ℕ} {x : ℝ} (hx : x ≤ k) (h0 : h k x = 0) : x = k := by
  have h1 : 0 ≤ (k - x) * (1 / 2 : ℝ) ^ k := mul_nonneg (sub_nonneg.2 hx) (by positivity)
  have h2 : (k - x) * (1 / 2 : ℝ) ^ k = 0 := by
    unfold h at h0; linarith [abs_nonneg (Real.sin (Real.pi * x))]
  rcases mul_eq_zero.1 h2 with h3 | h3
  · linarith
  · exact absurd h3 (by positivity)

private theorem sin_nat (n : ℕ) : Real.sin (Real.pi * n) = 0 := by
  rw [mul_comm]; exact Real.sin_nat_mul_pi n

private theorem h_self (k : ℕ) : h k k = 0 := by simp [h, sin_nat]

/-- The arcs. -/
private noncomputable def F (k : ℕ) : Set W := P k '' Icc 0 k

private theorem isCompact_F (k : ℕ) : IsCompact (F k) := isCompact_Icc.image (continuous_P k)

private theorem isConnected_F (k : ℕ) : IsConnected (F k) :=
  (isConnected_Icc k.cast_nonneg).image _ (continuous_P k).continuousOn

private theorem self_mem (k : ℕ) : P k k ∈ F k := ⟨k, right_mem_Icc.2 k.cast_nonneg, rfl⟩

private theorem index_eq {k l : ℕ} {z : W} (hk : z ∈ F k) (hl : z ∈ F l) : k = l := by
  obtain ⟨x, hx, rfl⟩ := hk
  obtain ⟨y, hy, hxy⟩ := hl
  obtain rfl : y = x := congrArg Prod.fst hxy
  have h0 : h l y = h k y := by simpa [P] using congrFun (congrArg Prod.snd hxy) 0
  have h1 : l * h l y = k * h k y := by simpa [P] using congrFun (congrArg Prod.snd hxy) 1
  by_cases h2 : h k y = 0
  · have h3 := (h_eq_zero hx.2 h2).symm.trans (h_eq_zero hy.2 (h0.trans h2))
    exact_mod_cast h3
  · rw [h0] at h1
    have h3 := mul_right_cancel₀ h2 h1
    exact_mod_cast h3.symm

/-- Limits of points of different arcs. -/
private theorem limit {k : ℕ → ℕ} (hk : Tendsto k atTop atTop) {x : ℕ → ℝ}
    (hx : ∀ i, x i ∈ Icc (0 : ℝ) (k i)) {z : W}
    (hz : Tendsto (fun i ↦ P (k i) (x i)) atTop (𝓝 z)) : ∃ n : ℕ, z = P n n := by
  have h1 : Tendsto x atTop (𝓝 z.1) := (continuous_fst.tendsto z).comp hz
  have h2 (m : ℕ) : Tendsto (fun i ↦ (k i : ℝ) ^ m * h (k i) (x i)) atTop (𝓝 (z.2 m)) :=
    (((continuous_apply m).comp continuous_snd).tendsto z).comp hz
  have h3 (m : ℕ) : z.2 m = 0 := by
    have h4 : Tendsto (fun i ↦ (k i : ℝ)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp hk)
    have h5 := (h2 (m + 1)).mul h4
    rw [mul_zero] at h5
    refine tendsto_nhds_unique (h2 m) (h5.congr' ?_)
    filter_upwards [hk.eventually_gt_atTop 0] with i hi
    have : (k i : ℝ) ≠ 0 := by exact_mod_cast hi.ne'
    rw [pow_succ]; field_simp
  have h4 : Tendsto (fun i ↦ h (k i) (x i)) atTop (𝓝 0) := by
    have := h2 0
    simpa [h3] using this
  have h5 : Tendsto (fun i ↦ |Real.sin (Real.pi * x i)|) atTop (𝓝 0) := by
    refine squeeze_zero (fun i ↦ abs_nonneg _) (fun i ↦ ?_) h4
    have : 0 ≤ (k i - x i) * (1 / 2 : ℝ) ^ k i :=
      mul_nonneg (sub_nonneg.2 (hx i).2) (by positivity)
    unfold h; linarith
  have h6 : Tendsto (fun i ↦ |Real.sin (Real.pi * x i)|) atTop
      (𝓝 |Real.sin (Real.pi * z.1)|) :=
    ((by fun_prop : Continuous fun t : ℝ ↦ |Real.sin (Real.pi * t)|).tendsto _).comp h1
  have h7 := abs_eq_zero.1 (tendsto_nhds_unique h6 h5)
  obtain ⟨j, hj⟩ := Real.sin_eq_zero_iff.1 h7
  have h8 : (j : ℝ) = z.1 := by
    have : Real.pi ≠ 0 := Real.pi_ne_zero
    exact mul_left_cancel₀ this (by linarith)
  have h9 : (0 : ℝ) ≤ z.1 := ge_of_tendsto' h1 fun i ↦ (hx i).1
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ j by rw [← h8] at h9; exact_mod_cast h9)
  refine ⟨n, Prod.ext (by rw [← h8]; simp [P]) (funext fun m ↦ ?_)⟩
  rw [h3]; simp [P, h_self]

/-- The union of the arcs. -/
private noncomputable def Y : Set W := ⋃ k, F k

/-- Either infinitely many terms of a sequence of numbers are equal, or it tends to infinity. -/
private theorem frequently_or_tendsto (k : ℕ → ℕ) :
    (∃ l, ∃ᶠ i in atTop, k i = l) ∨ Tendsto k atTop atTop := by
  by_cases hcon : ∃ l, ∃ᶠ i in atTop, k i = l
  · exact Or.inl hcon
  · refine Or.inr ?_
    push Not at hcon
    refine tendsto_atTop.2 fun m ↦ ?_
    have h1 := (eventually_all_finset (Finset.range m)).2 fun l _ ↦ hcon l
    filter_upwards [h1] with i hi
    by_contra h2
    exact hi (k i) (Finset.mem_range.2 (not_le.1 h2)) rfl

private theorem isClosed_Y : IsClosed Y := by
  refine IsSeqClosed.isClosed fun z w hz hw ↦ ?_
  choose k hk using fun i ↦ mem_iUnion.1 (hz i)
  choose x hx hxz using hk
  rcases frequently_or_tendsto k with ⟨l, hl⟩ | hkt
  · exact mem_iUnion.2 ⟨l, (isCompact_F l).isClosed.mem_of_frequently_of_tendsto
      (hl.mono fun i hi ↦ hi ▸ ⟨x i, hx i, hxz i⟩) hw⟩
  · obtain ⟨n, rfl⟩ := limit hkt hx (hw.congr fun i ↦ (hxz i).symm)
    exact mem_iUnion.2 ⟨n, self_mem n⟩

/-- The arcs come near to the points `P n n`. -/
private theorem tendsto_near (n : ℕ) : Tendsto (fun k ↦ P k n) atTop (𝓝 (P n n)) := by
  refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun m ↦ ?_)
  simp only [h_self, mul_zero]
  have h1 := tendsto_pow_const_mul_const_pow_of_abs_lt_one (m + 1)
    (r := (1 / 2 : ℝ)) (by norm_num [abs_of_pos])
  refine squeeze_zero' ?_ ?_ h1
  · filter_upwards [eventually_ge_atTop n] with k hk
    exact mul_nonneg (by positivity) (h_nonneg (by exact_mod_cast hk))
  · filter_upwards with k
    rw [h, sin_nat, abs_zero, zero_add, pow_succ, mul_assoc]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right ?_ (by positivity))
      (by positivity)
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

private theorem isConnected_Y : IsConnected Y := by
  refine ⟨⟨_, mem_iUnion.2 ⟨0, self_mem 0⟩⟩, ?_⟩
  -- a relatively closed set that contains infinitely many arcs contains all of them
  have key (A B : Set W) (hA : IsClosed A) (hB : IsClosed B) (hAB : Y ⊆ A ∪ B)
      (hd : Y ∩ (A ∩ B) = ∅) (hinf : ∃ᶠ k in atTop, F k ⊆ A) : Y ⊆ A := by
    have hdich (k : ℕ) : F k ⊆ A ∨ F k ⊆ B := by
      have hk : F k ⊆ Y := subset_iUnion F k
      refine isPreconnected_iff_subset_of_disjoint_closed.1 (isConnected_F k).isPreconnected
        A B hA hB (hk.trans hAB) ?_
      exact eq_empty_of_subset (inter_subset_inter_left _ hk) hd
    refine iUnion_subset fun n ↦ ?_
    have hn : P n n ∈ A := by
      refine hA.mem_of_frequently_of_tendsto ?_ (tendsto_near n)
      refine (hinf.and_eventually (eventually_ge_atTop n)).mono fun k ⟨hk, hnk⟩ ↦ hk ?_
      exact ⟨n, ⟨n.cast_nonneg, by exact_mod_cast hnk⟩, rfl⟩
    refine (hdich n).resolve_right fun hB' ↦ ?_
    exact (hd ▸ ⟨mem_iUnion.2 ⟨n, self_mem n⟩, hn, hB' (self_mem n)⟩ : P n n ∈ (∅ : Set W))
  refine isPreconnected_iff_subset_of_disjoint_closed.2 fun A B hA hB hAB hd ↦ ?_
  by_cases hinf : ∃ᶠ k in atTop, F k ⊆ A
  · exact Or.inl (key A B hA hB hAB hd hinf)
  · refine Or.inr (key B A hB hA (by rwa [union_comm]) (by rwa [inter_comm B A]) ?_)
    refine (not_frequently.1 hinf).frequently.mono fun k hk ↦ ?_
    have hk' : F k ⊆ Y := subset_iUnion F k
    refine (isPreconnected_iff_subset_of_disjoint_closed.1 (isConnected_F k).isPreconnected
      A B hA hB (hk'.trans hAB) ?_).resolve_left hk
    exact eq_empty_of_subset (inter_subset_inter_left _ hk') hd

/-- The heights of the arcs in the space `X`. -/
private noncomputable def s (k : ℕ) : I :=
  ⟨1 / (k + 1), by positivity, by
    rw [div_le_one (by positivity)]; linarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]⟩

private theorem s_ne_zero (k : ℕ) : s k ≠ 0 := fun h ↦ by
  have : (1 / (k + 1) : ℝ) = 0 := congrArg Subtype.val h
  exact absurd this (by positivity)

private theorem s_injective : Injective s := fun k l h ↦ by
  have h1 : (1 / (k + 1) : ℝ) = 1 / (l + 1) := congrArg Subtype.val h
  have h2 : (k + 1 : ℝ) = l + 1 := by
    rw [div_eq_div_iff (by positivity) (by positivity)] at h1; linarith
  have h3 : (k : ℝ) = l := by linarith
  exact_mod_cast h3

private theorem tendsto_s : Tendsto s atTop (𝓝 0) :=
  tendsto_subtype_rng.2 tendsto_one_div_add_atTop_nhds_zero_nat

/-- The arcs pulled apart. -/
private noncomputable def X : Set (↥Y × I) :=
  {z | (∃ k, z.1.val ∈ F k ∧ z.2 = s k) ∨ (z.2 = 0 ∧ ∃ n : ℕ, z.1.val = P n n)}

private theorem isClosed_X : IsClosed X := by
  refine IsSeqClosed.isClosed fun z w hz hw ↦ ?_
  have hw1 : Tendsto (fun i ↦ (z i).1.val) atTop (𝓝 w.1.val) :=
    ((continuous_subtypeVal.comp continuous_fst).tendsto w).comp hw
  have hw2 : Tendsto (fun i ↦ (z i).2) atTop (𝓝 w.2) := (continuous_snd.tendsto w).comp hw
  -- the points `P n n` are the points of `Y` at height zero
  have hpt (y : W) (hy : y ∈ Y) (h0 : y.2 0 = 0) : ∃ n : ℕ, y = P n n := by
    obtain ⟨k, x, hx, rfl⟩ := mem_iUnion.1 hy
    refine ⟨k, congrArg (P k) (h_eq_zero hx.2 ?_)⟩
    simpa [P] using h0
  by_cases h0 : ∃ᶠ i in atTop, (z i).2 = 0 ∧ ∃ n : ℕ, (z i).1.val = P n n
  · refine Or.inr ⟨isClosed_singleton.mem_of_frequently_of_tendsto (h0.mono fun i hi ↦ hi.1) hw2,
      hpt _ w.1.property ?_⟩
    refine (isClosed_singleton (x := (0 : ℝ))).mem_of_frequently_of_tendsto
      (f := fun i ↦ (z i).1.val.2 0) (h0.mono fun i hi ↦ ?_)
      (((by fun_prop : Continuous fun y : W ↦ y.2 0).tendsto _).comp hw1)
    obtain ⟨-, n, hn⟩ := hi
    change (z i).1.val.2 0 = 0
    rw [hn]; simp [P, h_self]
  · have h1 : ∀ᶠ i in atTop, ∃ k, (z i).1.val ∈ F k ∧ (z i).2 = s k :=
      (not_frequently.1 h0).mono fun i hi ↦ (hz i).resolve_right hi
    obtain ⟨N, hN⟩ := eventually_atTop.1 h1
    choose k hk hks using fun i ↦ hN (i + N) (by omega)
    have hw1' := hw1.comp (tendsto_add_atTop_nat N)
    have hw2' := hw2.comp (tendsto_add_atTop_nat N)
    rcases frequently_or_tendsto k with ⟨l, hl⟩ | hkt
    · refine Or.inl ⟨l, (isCompact_F l).isClosed.mem_of_frequently_of_tendsto
        (hl.mono fun i hi ↦ hi ▸ hk i) hw1', ?_⟩
      exact isClosed_singleton.mem_of_frequently_of_tendsto
        (hl.mono fun i hi ↦ hi ▸ hks i) hw2'
    · choose x hx hxz using hk
      refine Or.inr ⟨tendsto_nhds_unique hw2' ?_, limit hkt hx (hw1'.congr fun i ↦ (hxz i).symm)⟩
      exact (tendsto_s.comp hkt).congr fun i ↦ (hks i).symm

/-- Sets with a continuous real parameter. -/
private theorem interval_like {Z : Type} [TopologicalSpace Z] [T2Space Z] {S : Set Z}
    (hS : IsConnected S) {g : Z → ℝ} (hg : Continuous g) {ψ : ℝ → Z} (hψ : Continuous ψ)
    (h : ∀ z ∈ S, ψ (g z) = z) : LocallyConnectedSpace ↥S ∧ IsSigmaConnected ↥S := by
  have hJ : (g '' S).OrdConnected := (hS.isPreconnected.image g hg.continuousOn).ordConnected
  constructor
  · let e : ↥S ≃ₜ ↥(g '' S) :=
      { toFun := fun z ↦ ⟨g z, mem_image_of_mem g z.property⟩
        invFun := fun x ↦ ⟨ψ x, by
          obtain ⟨z, hz, hx⟩ := x.property
          rw [← hx, h z hz]; exact hz⟩
        left_inv := fun z ↦ Subtype.ext (h z z.property)
        right_inv := fun x ↦ Subtype.ext (by
          obtain ⟨z, hz, hx⟩ := x.property
          change g (ψ x) = x
          rw [← hx, h z hz])
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    have := hJ.convex.locallyPathConnectedSpace
    exact e.isOpenEmbedding.locallyConnectedSpace
  · refine SigmaConnectedSemiContinua.isSigmaConnected_of_joined hS.nonempty fun x hx y hy ↦ ?_
    have hsub : uIcc (g x) (g y) ⊆ g '' S :=
      hJ.uIcc_subset (mem_image_of_mem g hx) (mem_image_of_mem g hy)
    refine ⟨ψ '' uIcc (g x) (g y), ?_, isCompact_uIcc.image hψ, ⟨nonempty_uIcc.image _,
      isPreconnected_uIcc.image _ hψ.continuousOn⟩, ⟨g x, left_mem_uIcc, h x hx⟩,
      ⟨g y, right_mem_uIcc, h y hy⟩⟩
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hsub ht
    rw [h z hz]; exact hz

/-- Connected subsets of `X` are intervals. -/
private theorem connected_subset {S : Set ↥X} (hS : IsConnected S) :
    LocallyConnectedSpace ↥S ∧ IsSigmaConnected ↥S := by
  have hsub {R : Set ℝ} (hR : R.Countable) {g : ↥X → ℝ} (hg : Continuous g)
      (hgR : ∀ z ∈ S, g z ∈ R) {a b : ↥X} (ha : a ∈ S) (hb : b ∈ S) : g a = g b :=
    hR.isTotallyDisconnected _ (by rintro _ ⟨z, hz, rfl⟩; exact hgR z hz)
      (hS.isPreconnected.image g hg.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
  have hlev {a b : ↥X} (ha : a ∈ S) (hb : b ∈ S) : a.val.2 = b.val.2 := by
    refine Subtype.ext (hsub (R := insert 0 (range fun k ↦ (s k : ℝ)))
      ((countable_range _).insert _) (g := fun z ↦ (z.val.2 : ℝ)) (by fun_prop)
      (fun z _ ↦ ?_) ha hb)
    rcases z.property with ⟨k, -, h⟩ | ⟨h, -⟩
    · exact Or.inr ⟨k, by rw [h]⟩
    · exact Or.inl (by rw [h]; rfl)
  obtain ⟨a, ha⟩ := hS.nonempty
  rcases a.property with ⟨k, hak, has⟩ | ⟨ha0, -⟩
  · have hmem (t : ℝ) : P k (projIcc 0 (k : ℝ) k.cast_nonneg t) ∈ F k :=
      ⟨_, (projIcc 0 (k : ℝ) k.cast_nonneg t).property, rfl⟩
    let ψ : ℝ → ↥X := fun t ↦ ⟨(⟨P k (projIcc 0 (k : ℝ) k.cast_nonneg t),
      mem_iUnion.2 ⟨k, hmem t⟩⟩, s k), Or.inl ⟨k, hmem t, rfl⟩⟩
    have hψ : Continuous ψ :=
      Continuous.subtype_mk ((Continuous.subtype_mk ((continuous_P k).comp
        (continuous_subtypeVal.comp continuous_projIcc)) _).prodMk continuous_const) _
    refine interval_like hS (g := fun z ↦ z.val.1.val.1) (by fun_prop) hψ fun z hz ↦ ?_
    have hzs : z.val.2 = s k := (hlev hz ha).trans has
    have hzk : z.val.1.val ∈ F k := by
      rcases z.property with ⟨l, hl, hl'⟩ | ⟨h0, -⟩
      · rwa [← s_injective (hl'.symm.trans hzs)]
      · exact absurd (hzs.symm.trans h0) (s_ne_zero k)
    refine Subtype.ext (Prod.ext (Subtype.ext ?_) hzs.symm)
    obtain ⟨x, hx, hxz⟩ := hzk
    change P k (projIcc 0 (k : ℝ) k.cast_nonneg z.val.1.val.1) = z.val.1.val
    rw [← hxz]
    change P k (projIcc 0 (k : ℝ) k.cast_nonneg x) = P k x
    rw [projIcc_of_mem _ hx]
  · have hpt {z : ↥X} (hz : z ∈ S) : ∃ n : ℕ, z.val.1.val = P n n := by
      rcases z.property with ⟨l, -, hl'⟩ | ⟨-, h⟩
      · exact absurd (hl'.symm.trans ((hlev hz ha).trans ha0)) (s_ne_zero l)
      · exact h
    refine interval_like hS (g := fun _ ↦ 0) continuous_const (ψ := fun _ ↦ a) continuous_const
      fun z hz ↦ ?_
    have h1 := hsub (countable_range ((↑) : ℕ → ℝ)) (g := fun z ↦ z.val.1.val.1) (by fun_prop)
      (fun z hz ↦ by
        obtain ⟨n, hn⟩ := hpt hz
        exact ⟨n, by simp only [hn]; rfl⟩) ha hz
    refine Subtype.ext (Prod.ext (Subtype.ext ?_) (hlev ha hz))
    obtain ⟨n, hn⟩ := hpt ha
    obtain ⟨m, hm⟩ := hpt hz
    have h2 : (n : ℝ) = m := by simp only [hn, hm] at h1; exact h1
    obtain rfl : n = m := by exact_mod_cast h2
    rw [hn, hm]

/-- The problem for spaces that are completely metrizable. -/
private theorem transfer (H : GrispolakisPerfectPseudoConfluentHereditarilySigmaConnected)
    (X Y : Type) [TopologicalSpace X] [t : TopologicalSpace Y] [hY : IsCompletelyMetrizableSpace Y]
    (f : X → Y) (h1 : T5Space X) (h2 : IsHereditarilyLocallyConnected X)
    (h3 : IsHereditarilySigmaConnected X) (h4 : IsPerfectMap f) (h5 : IsPseudoConfluentMap f) :
    IsHereditarilySigmaConnected Y := by
  obtain ⟨m, rfl, hc⟩ := hY.complete
  exact H X Y f h1 h2 h3 hc h4 h5

/-- **TBE-OP-4587.** Perfect pseudo-confluent maps from hereditarily normal, hereditarily locally
connected and hereditarily `σ`-connected spaces onto complete metric spaces need not preserve
hereditary `σ`-connectedness. -/
public theorem op4587 : ¬ GrispolakisPerfectPseudoConfluentHereditarilySigmaConnected := by
  intro H
  have hYc : IsCompletelyMetrizableSpace ↥Y :=
    isClosed_Y.isClosedEmbedding_subtypeVal.IsCompletelyMetrizableSpace
  let f : ↥X → ↥Y := fun z ↦ z.val.1
  have hf : Continuous f := by fun_prop
  have hemb := isClosed_X.isClosedEmbedding_subtypeVal
  have hfs : Surjective f := fun y ↦ by
    obtain ⟨k, hk⟩ := mem_iUnion.1 y.property
    exact ⟨⟨(y, s k), Or.inl ⟨k, hk, rfl⟩⟩, rfl⟩
  have hperf : IsPerfectMap f := by
    refine ⟨hf, isClosedMap_fst_of_compactSpace.comp hemb.isClosedMap, hfs, fun y ↦ ?_⟩
    have h1 := hemb.isCompact_preimage
      ((isCompact_singleton (x := y)).prod (isCompact_univ (X := I)))
    convert! h1 using 1
    ext z
    exact ⟨fun h ↦ ⟨h, trivial⟩, fun h ↦ h.1⟩
  have hpc : IsPseudoConfluentMap f := by
    refine ⟨hf, hfs, fun Q hQ hQc _ ↦ ?_⟩
    obtain ⟨y, hy⟩ := hQc.nonempty
    obtain ⟨k, hk⟩ := mem_iUnion.1 y.property
    have hQk : ∀ z ∈ Q, z.val ∈ F k := fun z hz ↦ by
      obtain ⟨l, hl⟩ := mem_iUnion.1 z.property
      have := hQc.isPreconnected.subsingleton_setOf_inter_nonempty
        (fun l ↦ (isCompact_F l).isClosed.preimage continuous_subtypeVal)
        (fun i j hij ↦ disjoint_left.2 fun w h1 h2 ↦ hij (index_eq h1 h2)) hQ
        (fun w _ ↦ by
          obtain ⟨i, hi⟩ := mem_iUnion.1 w.property
          exact mem_iUnion.2 ⟨i, hi⟩) ⟨z, hz, hl⟩ ⟨y, hy, hk⟩
      exact this ▸ hl
    let g : ↥Q → ↥X := fun z ↦ ⟨(z.val, s k), Or.inl ⟨k, hQk z z.property, rfl⟩⟩
    have hg : Continuous g := by fun_prop
    have : CompactSpace ↥Q := isCompact_iff_compactSpace.1 hQ
    have : ConnectedSpace ↥Q := isConnected_iff_connectedSpace.1 hQc
    refine ⟨range g, isCompact_range hg, isConnected_range hg, ?_⟩
    rw [← range_comp]
    exact Subtype.range_coe
  have hres := transfer H ↥X ↥Y f inferInstance (fun S hS ↦ (connected_subset hS).1)
    (fun S hS ↦ (connected_subset hS).2) hperf hpc
  have : ConnectedSpace ↥Y := isConnected_iff_connectedSpace.1 isConnected_Y
  obtain ⟨n, hn⟩ := (hres univ isConnected_univ).2 (fun k ↦ {z | z.val.val ∈ F k})
    (fun k ↦ (isCompact_F k).isClosed.preimage (by fun_prop))
    (fun i j hij ↦ disjoint_left.2 fun w h1 h2 ↦ hij (index_eq h1 h2))
    (eq_univ_of_forall fun w ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 w.val.property
      exact mem_iUnion.2 ⟨i, hi⟩)
  have hall (k : ℕ) : P k k ∈ F n := by
    have : (⟨⟨P k k, mem_iUnion.2 ⟨k, self_mem k⟩⟩, trivial⟩ : ↥(univ : Set ↥Y)) ∈
      {z : ↥(univ : Set ↥Y) | z.val.val ∈ F n} := hn ▸ mem_univ _
    exact this
  exact zero_ne_one ((index_eq (self_mem 0) (hall 0)).trans (index_eq (hall 1) (self_mem 1)))

end TopologyByExample.OpenProblems.Resolved.DisjointArcs
