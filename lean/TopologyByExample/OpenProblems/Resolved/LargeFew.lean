/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeExtract
public import Mathlib.Order.Preorder.Finite

/-!
# Asymmetric distribution of separations

Let d be a family of continuous functions from a compact space K to [0, 1]. We say that K is
asymmetric in the direction of d if the following holds. Let f₀, f₁, … be continuous functions with
values in [0, 1] and pairwise disjoint supports, and for every index ξ of the family let Uₙ(ξ) be
nonempty open sets on which all the functions fₘ vanish, and let a choice between d(ξ) and 1 - d(ξ)
be given for every n. Then there are indices η₀, η₁, … and a set M of natural numbers such that
the products of fₙ with the chosen one of d(ηₙ) and 1 - d(ηₙ), for n ∈ M, have a common continuous
extension carried by the closure of the union of the supports, while the sets Uₙ(ηₙ) for n ∈ M and
for n ∉ M are not separated.

If K is asymmetric then T fₙ (xₙ) tends to 0 for every bounded operator T, all functions fₙ with
pairwise disjoint supports and values in [0, 1], and all points xₙ with fₙ(xₙ) = 0. This is a
version of a theorem of Koszmider, Shelah and Świętek.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K]

/-- One of the numbers t and 1 - t. -/
def dir (b : Bool) (t : ℝ) : ℝ := bif b then t else 1 - t

theorem dir_nonneg {b : Bool} {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : 0 ≤ dir b t := by
  cases b
  · exact sub_nonneg.mpr h1
  · exact h0

theorem dir_le_one {b : Bool} {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : dir b t ≤ 1 := by
  cases b
  · exact sub_le_self _ h0
  · exact h1

theorem continuous_dir (b : Bool) : Continuous (dir b) := by
  cases b
  · exact continuous_const.sub continuous_id
  · exact continuous_id

/-- The truncation of a function to the interval [0, 1]. -/
def clip (p : C(K, ℝ)) : C(K, ℝ) := ⟨fun x => max 0 (min 1 (p x)), by fun_prop⟩

/-- Asymmetric distribution of separations in the direction of a family of functions, for functions
which are truncations of members of a given set. -/
def Asymmetric {Ω : Type} (d : Ω → C(K, ℝ)) (D : Set C(K, ℝ)) : Prop :=
  ∀ (p : ℕ → C(K, ℝ)) (U : Ω → ℕ → Set K) (ν : Ω → ℕ → Bool), (∀ n, p n ∈ D) →
    Disj (fun n => clip (p n)) → (∀ ξ n, IsOpen (U ξ n) ∧ (U ξ n).Nonempty) →
    (∀ ξ n m, ∀ x ∈ U ξ n, clip (p m) x = 0) →
    ∃ (η : ℕ → Ω) (M : Set ℕ) (G : C(K, ℝ)),
      (∀ n ∈ M, ∀ x, clip (p n) x ≠ 0 → G x = clip (p n) x * dir (ν (η n) n) (d (η n) x)) ∧
      (∀ x, G x ≠ 0 → x ∈ closure (⋃ n ∈ M, {x | clip (p n) x ≠ 0})) ∧
      (closure (⋃ n ∈ M, U (η n) n) ∩ closure (⋃ n ∈ Mᶜ, U (η n) n)).Nonempty

/-- A function without fixed points has an infinite set which is disjoint from its image. -/
theorem exists_free (c : ℕ → ℕ) (hc : ∀ n, c n ≠ n) :
    ∃ N : Set ℕ, N.Infinite ∧ ∀ m ∈ N, c m ∉ N := by
  classical
  by_cases h : ∃ k, (c ⁻¹' {k}).Infinite
  · obtain ⟨k, hk⟩ := h
    refine ⟨c ⁻¹' {k} \ {k}, hk.sdiff (finite_singleton k), fun m hm h => ?_⟩
    exact h.2 hm.1
  · push Not at h
    obtain ⟨g, -, hg⟩ := exists_seq_of_forall_finset_exists (P := fun _ : ℕ => True)
      (r := fun a b => a ≠ b ∧ c a ≠ b ∧ c b ≠ a) fun s _ => by
        have hfin : ((s : Set ℕ) ∪ c '' s ∪ ⋃ a ∈ s, c ⁻¹' {a}).Finite :=
          (s.finite_toSet.union (s.finite_toSet.image c)).union
            (s.finite_toSet.biUnion fun a _ => h a)
        obtain ⟨y, hy⟩ := hfin.exists_notMem
        simp only [mem_union, not_or, mem_image, mem_iUnion, not_exists, Finset.mem_coe,
          mem_preimage, mem_singleton_iff, not_and] at hy
        exact ⟨y, trivial, fun a ha => ⟨fun h => hy.1.1 (h ▸ ha), hy.1.2 a ha, hy.2 a ha⟩⟩
    have hg' (m n : ℕ) (hmn : m ≠ n) : g m ≠ g n ∧ c (g m) ≠ g n := by
      rcases hmn.lt_or_gt with h1 | h1
      · exact ⟨(hg m n h1).1, (hg m n h1).2.1⟩
      · exact ⟨(hg n m h1).1.symm, (hg n m h1).2.2⟩
    refine ⟨range g, infinite_range_of_injective fun m n h => ?_, ?_⟩
    · by_contra h1
      exact (hg' m n h1).1 h
    · rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
      by_cases h1 : m = n
      · exact hc (g m) (by rw [← hn, h1])
      · exact (hg' m n h1).2 hn.symm

theorem Below.image {f : ℕ → C(K, ℝ)} {e : ℕ → ℕ} {M : Set ℕ} {G : C(K, ℝ)}
    (h : Below (fun n => f (e n)) M G) : Below f (e '' M) G := by
  refine ⟨fun x hx => ?_, ?_⟩
  · rw [biUnion_image]
    exact h.carried x hx
  · rintro _ ⟨n, hn, rfl⟩ x hx
    exact h.bounded n hn x hx

/-- The remainder of a function after the removal of one of its pieces. -/
theorem Below.remove {f : ℕ → C(K, ℝ)} (hf : Disj f) {M : Set ℕ} {G : C(K, ℝ)}
    (hG : Below f M G) {n : ℕ} {g : C(K, ℝ)} (hg : ∀ x, f n x ≠ 0 → G x = g x)
    (hg' : ∀ x, f n x = 0 → g x = 0) : Below f (M \ {n}) (G - g) := by
  have h1 (x : K) (hx : (G - g) x ≠ 0) : f n x = 0 := by
    by_contra h
    exact hx (by simp [hg x h])
  refine ⟨fun x hx => ?_, fun m hm x hx => ?_⟩
  · have h2 : G x ≠ 0 := fun h => hx (by simp [h, hg' x (h1 x hx)])
    rw [mem_closure_iff]
    intro V hV hxV
    obtain ⟨y, ⟨hy, hy'⟩, hy''⟩ := mem_closure_iff.mp (hG.carried x h2) _
      (hV.inter (isOpen_ne_zero (G - g))) ⟨hxV, hx⟩
    simp only [mem_iUnion] at hy''
    obtain ⟨m, hm, hy''⟩ := hy''
    refine ⟨y, hy, mem_biUnion (x := m) ⟨hm, ?_⟩ hy''⟩
    rintro rfl
    exact hy'' (h1 y hy')
  · have h2 : f n x = 0 := (hf n m (fun h => hm.2 h.symm) x).resolve_right hx
    rw [ContinuousMap.sub_apply, hg' x h2, sub_zero]
    exact hG.bounded m hm.1 x hx

variable [CompactSpace K] {Ω : Type} {d : Ω → C(K, ℝ)} {D : Set C(K, ℝ)}

/-- The conclusion for functions and open sets in general position. -/
theorem Asymmetric.false_of_open (hA : Asymmetric d D) (hd0 : ∀ ξ x, 0 ≤ d ξ x)
    (hd1 : ∀ ξ x, d ξ x ≤ 1) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) {p : ℕ → C(K, ℝ)} (hp : ∀ n, p n ∈ D)
    (hf : Disj fun n => clip (p n)) {N : Set ℕ} (hN : N.Infinite) {U : ℕ → Set K}
    (hU : ∀ n ∈ N, IsOpen (U n) ∧ (U n).Nonempty)
    (hUf : ∀ n ∈ N, ∀ m ∈ N, ∀ x ∈ U n, clip (p m) x = 0) {ε : ℝ} (hε : 0 < ε)
    (hT : ∀ n ∈ N, ∀ x ∈ U n, 8 * ε < T (clip (p n)) x) : False := by
  let f : ℕ → C(K, ℝ) := fun n => clip (p n)
  have h0 (n : ℕ) (x : K) : 0 ≤ f n x := le_max_left _ _
  have h1 (n : ℕ) (x : K) : f n x ≤ 1 := max_le zero_le_one (min_le_left _ _)
  obtain ⟨N', hN', hN'i, V, hV⟩ := exists_extract T (f := f) hf h0 h1 hε hN hU
  have := hN'i.to_subtype
  let e' := Nat.Subtype.orderIsoOfNat N'
  let e : ℕ → ℕ := fun n => (e' n).val
  have he (n : ℕ) : e n ∈ N' := (e' n).property
  have he' : Function.Injective e := fun a b h => e'.injective (Subtype.ext h)
  let pr (b : Bool) (ξ : Ω) (n : ℕ) : C(K, ℝ) :=
    ⟨fun x => f (e n) x * dir b (d ξ x), (f (e n)).continuous.mul
      ((continuous_dir b).comp (d ξ).continuous)⟩
  have h2 (ξ : Ω) (n : ℕ) : ∃ b, ∃ x ∈ V (e n), 4 * ε < T (pr b ξ n) x := by
    obtain ⟨h3, ⟨x, hx⟩, h4, -⟩ := hV (e n) (he n)
    have h5 := hT (e n) (hN' (he n)) x (h4 hx)
    have h6 : clip (p (e n)) = pr true ξ n + pr false ξ n := by
      ext y
      change f (e n) y = f (e n) y * d ξ y + f (e n) y * (1 - d ξ y)
      ring
    rw [h6, map_add, ContinuousMap.add_apply] at h5
    by_contra! h7
    linarith [h7 true x hx, h7 false x hx]
  choose ν x hx hxT using h2
  let W : Ω → ℕ → Set K := fun ξ n => V (e n) ∩ {x | 4 * ε < T (pr (ν ξ n) ξ n) x}
  obtain ⟨η, M, G, hG1, hG2, z, hz, hz'⟩ := hA (fun n => p (e n)) W ν (fun n => hp _)
    (fun n m hnm => hf _ _ fun h => hnm (he' h))
    (fun ξ n => ⟨(hV (e n) (he n)).1.inter (isOpen_lt continuous_const (by fun_prop)),
      x ξ n, hx ξ n, hxT ξ n⟩)
    (fun ξ n m y hy => hUf (e n) (hN' (he n)) (e m) (hN' (he m)) y ((hV (e n) (he n)).2.2.1 hy.1))
  have hd (b : Bool) (ξ : Ω) (y : K) : |dir b (d ξ y)| ≤ 1 := by
    rw [abs_of_nonneg (dir_nonneg (hd0 ξ y) (hd1 ξ y))]
    exact dir_le_one (hd0 ξ y) (hd1 ξ y)
  have hG : Below (fun n => f (e n)) M G := by
    refine ⟨hG2, fun n hn y hy => ?_⟩
    rw [hG1 n hn y hy, abs_mul, abs_of_nonneg (h0 _ y)]
    exact mul_le_of_le_one_right (h0 _ y) (hd _ _ y)
  have hin : ∀ y ∈ closure (⋃ n ∈ M, W (η n) n), 3 * ε ≤ T G y := by
    have hc : IsClosed {y | 3 * ε ≤ T G y} := isClosed_le continuous_const (by fun_prop)
    refine closure_minimal ?_ hc
    simp only [iUnion_subset_iff]
    intro n hn y hy
    have h3 : Below f (N' \ {e n}) (G - pr (ν (η n) n) (η n) n) := by
      have h4 : Disj fun n => f (e n) := fun n m hnm => hf _ _ fun h => hnm (he' h)
      have h5 := (hG.remove h4 (n := n) (g := pr (ν (η n) n) (η n) n)
        (fun x hx => hG1 n hn x hx) (fun x hx => mul_eq_zero_of_left hx _)).image
      refine h5.mono hf h0 ?_
      rintro _ ⟨m, hm, rfl⟩
      exact ⟨he m, fun h => hm.2 (he' h)⟩
    have h4 := (abs_le.mp ((hV (e n) (he n)).2.2.2 y hy.1 _ h3)).1
    have h5 : 4 * ε < T (pr (ν (η n) n) (η n) n) y := hy.2
    rw [map_sub, ContinuousMap.sub_apply] at h4
    change 3 * ε ≤ T G y
    linarith
  have hout : ∀ y ∈ closure (⋃ n ∈ Mᶜ, W (η n) n), T G y ≤ ε := by
    have hc : IsClosed {y | T G y ≤ ε} := isClosed_le (by fun_prop) continuous_const
    refine closure_minimal ?_ hc
    simp only [iUnion_subset_iff]
    intro n hn y hy
    refine (abs_le.mp ((hV (e n) (he n)).2.2.2 y hy.1 G (hG.image.mono hf h0 ?_))).2
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨he m, fun h => hn (he' h ▸ hm)⟩
  linarith [hin z hz, hout z hz']

/-- The conclusion for a sequence of points at which the values of the operator are not small. -/
theorem Asymmetric.false_of_lt (hA : Asymmetric d D) (hD : Dense D) (hd0 : ∀ ξ x, 0 ≤ d ξ x)
    (hd1 : ∀ ξ x, d ξ x ≤ 1) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) {f : ℕ → C(K, ℝ)}
    (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1) (hf : Disj f) {x : ℕ → K}
    (hx : ∀ n, f n (x n) = 0) {ε : ℝ} (hε : 0 < ε) (hT : ∀ n, 16 * ε < T (f n) (x n)) : False := by
  have hT0 := norm_nonneg T
  obtain ⟨δ, hδ, hδ'⟩ : ∃ δ > 0, ‖T‖ * (3 * δ) ≤ ε := by
    refine ⟨ε / (3 * (‖T‖ + 1)), by positivity, ?_⟩
    rw [show ‖T‖ * (3 * (ε / (3 * (‖T‖ + 1)))) = ‖T‖ * ε / (‖T‖ + 1) by field_simp,
      div_le_iff₀ (by positivity)]
    nlinarith
  choose p hp hpf using fun n => hD.exists_dist_lt (f n - ContinuousMap.const K (2 * δ)) hδ
  have hpf' (n : ℕ) (y : K) : f n y - 3 * δ < p n y ∧ p n y < f n y - δ := by
    have h2 := (ContinuousMap.dist_apply_le_dist y).trans_lt (hpf n)
    rw [Real.dist_eq, abs_lt] at h2
    simp only [ContinuousMap.sub_apply, ContinuousMap.const_apply] at h2
    constructor <;> linarith [h2.1, h2.2]
  have hO (n : ℕ) (y : K) (h : clip (p n) y ≠ 0) : δ < f n y := by
    by_contra! h2
    refine h (max_eq_left ((min_le_right _ _).trans ?_))
    linarith [(hpf' n y).2]
  have hfd : Disj fun n => clip (p n) := fun n m hnm y => by
    by_contra! h
    rcases hf n m hnm y with h2 | h2
    · linarith [hO n y h.1]
    · linarith [hO m y h.2]
  have hclip (n : ℕ) : ‖clip (p n) - f n‖ ≤ 3 * δ := by
    refine (ContinuousMap.norm_le _ (by positivity)).mpr fun y => ?_
    rw [Real.norm_eq_abs, abs_le]
    change -(3 * δ) ≤ max 0 (min 1 (p n y)) - f n y ∧ max 0 (min 1 (p n y)) - f n y ≤ 3 * δ
    have h2 := hpf' n y
    have h3 := h1 n y
    rw [min_eq_right (by linarith)]
    rcases le_total 0 (p n y) with h4 | h4
    · rw [max_eq_right h4]
      constructor <;> linarith
    · rw [max_eq_left h4]
      constructor <;> linarith [h0 n y]
  let U : ℕ → Set K := fun n => {y | f n y < δ} ∩ {y | 8 * ε < T (clip (p n)) y}
  have hUo (n : ℕ) : IsOpen (U n) :=
    (isOpen_lt (by fun_prop) continuous_const).inter (isOpen_lt continuous_const (by fun_prop))
  have hUx (n : ℕ) : x n ∈ U n := by
    refine ⟨(hx n).trans_lt hδ, ?_⟩
    have h2 : |T (clip (p n) - f n) (x n)| ≤ ε := by
      refine ((T _).norm_coe_le_norm (x n)).trans ((T.le_opNorm _).trans ?_)
      exact (mul_le_mul_of_nonneg_left (hclip n) hT0).trans hδ'
    rw [map_sub, ContinuousMap.sub_apply, abs_le] at h2
    change 8 * ε < _
    linarith [h2.1, hT n]
  have hU0 (n : ℕ) (y : K) (hy : y ∈ U n) : clip (p n) y = 0 := by
    by_contra h
    exact lt_asymm hy.1 (hO n y h)
  have h2 (m : ℕ) : ∃ V : Set K, ∃ c : ℕ, c ≠ m ∧ IsOpen V ∧ V.Nonempty ∧ V ⊆ U m ∧
      ∀ n ≠ c, ∀ y ∈ V, clip (p n) y = 0 := by
    by_cases h : ∃ c, ∃ y ∈ U m, clip (p c) y ≠ 0
    · obtain ⟨c, y, hy, hyc⟩ := h
      refine ⟨U m ∩ {y | clip (p c) y ≠ 0}, c, ?_, (hUo m).inter (isOpen_ne_zero _), ⟨y, hy, hyc⟩,
        inter_subset_left, fun n hn z hz => (hfd n c hn z).resolve_right hz.2⟩
      rintro rfl
      exact hyc (hU0 c y hy)
    · push Not at h
      exact ⟨U m, m + 1, m.succ_ne_self, hUo m, ⟨x m, hUx m⟩, subset_rfl, fun n _ y hy => h n y hy⟩
  choose V c hc hVo hVn hVU hVc using h2
  obtain ⟨N, hN, hNc⟩ := exists_free c hc
  refine hA.false_of_open hd0 hd1 T hp hfd hN (U := V) (fun n _ => ⟨hVo n, hVn n⟩)
    (fun n hn m hm y hy => hVc n m (fun h => hNc n hn (h ▸ hm)) y hy) hε
    fun n _ y hy => (hVU n hy).2

/-- In an asymmetric space the values of an operator on functions with disjoint supports tend to 0
at points at which the functions vanish. -/
theorem Asymmetric.tendsto (hA : Asymmetric d D) (hD : Dense D) (hd0 : ∀ ξ x, 0 ≤ d ξ x)
    (hd1 : ∀ ξ x, d ξ x ≤ 1) (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) {f : ℕ → C(K, ℝ)}
    (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1) (hf : Disj f) {x : ℕ → K}
    (hx : ∀ n, f n (x n) = 0) : Tendsto (fun n => T (f n) (x n)) atTop (𝓝 0) := by
  have key (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (ε : ℝ) (hε : 0 < ε) :
      ∀ᶠ n in atTop, T (f n) (x n) < ε := by
    by_contra h
    rw [not_eventually] at h
    obtain ⟨φ, hφ, hφ'⟩ := extraction_of_frequently_atTop h
    refine hA.false_of_lt hD hd0 hd1 T (f := fun n => f (φ n)) (fun n => h0 _) (fun n => h1 _)
      (fun n m hnm => hf _ _ fun h => hnm (hφ.injective h)) (x := fun n => x (φ n))
      (fun n => hx _) (ε := ε / 32) (by positivity) fun n => ?_
    linarith [not_lt.mp (hφ' n)]
  rw [Metric.tendsto_nhds]
  intro ε hε
  refine ((key T ε hε).and (key (-T) ε hε)).mono fun n hn => ?_
  rw [Real.dist_eq, sub_zero, abs_lt]
  have h2 : -T (f n) (x n) < ε := hn.2
  exact ⟨by linarith, hn.1⟩

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
