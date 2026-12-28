/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeAtom
public import TopologyByExample.OpenProblems.Resolved.LargeFinite
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Separation.Connected

/-!
# Projections on spaces of continuous functions with few operators

Let K be a connected compact Hausdorff space on which every operator is a multiplication up to a
part which is small on functions with disjoint supports, and suppose that the closures of two
disjoint open sets have either no or infinitely many common points. The multiplier g of a projection
satisfies |g² - g| ≤ δ off a finite set, for every δ > 0, and it has small oscillation off a finite
set. Since K stays connected after the removal of a finite set, g is close to 0 or close to 1 off a
finite set, and then the projection or its complement is small on functions with disjoint supports.
Hence the range of one of them has finite dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {P : C(K, ℝ) →L[ℝ] C(K, ℝ)} {g : K → ℝ}

/-- The multiplier of a projection is almost idempotent at all but finitely many points. -/
theorem Multiplier.finite_idem (hK : Few K) (hg : Multiplier P g) (hP : ∀ f, P (P f) = P f)
    {δ : ℝ} (hδ : 0 < δ) : {x | δ < |g x ^ 2 - g x|}.Finite := by
  by_contra hD
  obtain ⟨b, hb, hbd⟩ := exists_disj_of_infinite (Z := {x | δ < |g x ^ 2 - g x|}) hD
    (Q := fun b => (∀ y, |b y| ≤ 1) ∧ ∃ x, b x = 1 ∧ δ < |g x ^ 2 - g x|) fun x hx U hU => by
      obtain ⟨b, hb, -⟩ := exists_bump hU
      refine ⟨b, ⟨fun y => ?_, x, hb.one, hx⟩, hb.supp⟩
      rw [abs_of_nonneg (hb.nonneg y)]
      exact hb.le_one y
  have hN := norm_nonneg P
  set N := ‖P‖ with hNdef
  let ε := δ / (3 * N + 3)
  have hε : 0 < ε := by positivity
  have hεδ : (3 * N + 3) * ε = δ := mul_div_cancel₀ _ (by positivity)
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.mp (hg.eventually hK (fun n => (hb n).1) hbd hε)
  let k : ℕ → C(K, ℝ) := fun n => shrink ε (P (b (n₀ + n)))
  have hk0 (n : ℕ) (y : K) (hy : k n y ≠ 0) : b (n₀ + n) y ≠ 0 := by
    intro h
    have h1 := hn₀ (n₀ + n) (Nat.le_add_right _ _) y
    rw [h, mul_zero, sub_zero] at h1
    exact hy (shrink_eq_zero h1)
  have hkb (n : ℕ) (y : K) : |k n y| ≤ N := by
    refine (abs_shrink_le hε.le _ y).trans (((P _).norm_coe_le_norm y).trans
      ((P.le_opNorm _).trans (mul_le_of_le_one_right hN ?_)))
    exact (ContinuousMap.norm_le _ zero_le_one).mpr (hb _).1
  obtain ⟨n, hn⟩ := (hg.eventually hK (h := fun n => (N + 1)⁻¹ • k n) (fun n y => by
      rw [ContinuousMap.smul_apply, smul_eq_mul, abs_mul, abs_inv, abs_of_pos (by positivity),
        inv_mul_le_iff₀ (by positivity)]
      linarith [hkb n y]) (fun n m hnm y => by
      rcases hbd (n₀ + n) (n₀ + m) (by lia) y with h | h
      · refine .inl ?_
        rw [ContinuousMap.smul_apply, not_not.mp (mt (hk0 n y) (not_not.mpr h)), smul_zero]
      · refine .inr ?_
        rw [ContinuousMap.smul_apply, not_not.mp (mt (hk0 m y) (not_not.mpr h)), smul_zero])
      (ε := (N + 1)⁻¹ * ε) (by positivity)).exists
  obtain ⟨-, x, hx, hxδ⟩ := hb (n₀ + n)
  have h1 := hn₀ (n₀ + n) (Nat.le_add_right _ _) x
  rw [hx, mul_one] at h1
  have h2 := hn x
  rw [map_smul, ContinuousMap.smul_apply, ContinuousMap.smul_apply, smul_eq_mul, smul_eq_mul,
    mul_left_comm, ← mul_sub, abs_mul, abs_of_pos (by positivity : 0 < (N + 1)⁻¹)] at h2
  replace h2 := le_of_mul_le_mul_left h2 (by positivity)
  set h := P (b (n₀ + n)) with hh
  have h3 : |k n x - h x| ≤ ε := abs_shrink_sub_le hε.le _ x
  have h4 : |P (k n) x - h x| ≤ N * ε := by
    have h5 : |P (k n - h) x| ≤ N * ε := by
      refine ((P _).norm_coe_le_norm x).trans ((P.le_opNorm _).trans ?_)
      exact mul_le_mul_of_nonneg_left ((ContinuousMap.norm_le _ hε.le).mpr fun y =>
        abs_shrink_sub_le hε.le _ y) hN
    rwa [map_sub, ContinuousMap.sub_apply, hP] at h5
  have hgx := hg.bound x
  have h5 : g x ^ 2 - g x = (P (k n) x - h x) - (P (k n) x - g x * k n x) -
      g x * (k n x - h x) + (1 - g x) * (h x - g x) := by ring
  have h6 : |g x * (k n x - h x)| ≤ N * ε := by
    rw [abs_mul]
    exact mul_le_mul hgx h3 (abs_nonneg _) hN
  have h7 : |(1 - g x) * (h x - g x)| ≤ (1 + N) * ε := by
    rw [abs_mul]
    refine mul_le_mul ((abs_sub _ _).trans ?_) h1 (abs_nonneg _) (by positivity)
    rw [abs_one]
    linarith
  have h8 : |g x ^ 2 - g x| ≤ (3 * N + 2) * ε := by
    rw [h5]
    rw [abs_le] at h2 h4 h6 h7 ⊢
    constructor <;> nlinarith [h2.1, h2.2, h4.1, h4.2, h6.1, h6.2, h7.1, h7.2]
  linarith

omit [CompactSpace K] [T2Space K] in
theorem Disj.eventually {h : ℕ → C(K, ℝ)} (hd : Disj h) {F : Set K} (hF : F.Finite) :
    ∀ᶠ n in atTop, ∀ x ∈ F, h n x = 0 := by
  refine (eventually_all_finite hF).mpr fun x _ => ?_
  by_cases hx : ∃ n, h n x ≠ 0
  · obtain ⟨n, hn⟩ := hx
    filter_upwards [eventually_gt_atTop n] with m hm
    exact (hd n m hm.ne x).resolve_left hn
  · push Not at hx
    exact .of_forall hx

omit [T2Space K] in
omit [CompactSpace K] in
/-- An operator with a multiplier which tends to 0 is small on functions with disjoint supports. -/
theorem smallOnDisjoint_of_finite {T : C(K, ℝ) →L[ℝ] C(K, ℝ)}
    (h1 : ∀ h : ℕ → C(K, ℝ), (∀ n x, |h n x| ≤ 1) → Disj h → ∀ ε > 0,
      ∀ᶠ n in atTop, ∀ x, |T (h n) x - g x * h n x| ≤ ε)
    (h2 : ∀ δ > 0, {x | δ < |g x|}.Finite) : SmallOnDisjoint T := by
  intro h hh hd ε hε
  filter_upwards [h1 h hh hd (ε / 2) (half_pos hε), hd.eventually (h2 (ε / 2) (half_pos hε))]
    with n hn hn' x
  have h3 : |g x * h n x| ≤ ε / 2 := by
    by_cases hx : ε / 2 < |g x|
    · rw [hn' x hx, mul_zero, abs_zero]
      positivity
    · rw [abs_mul]
      exact (mul_le_of_le_one_right (abs_nonneg _) (hh n x)).trans (not_lt.mp hx)
  have h4 := hn x
  rw [abs_le] at h3 h4 ⊢
  constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]

/-- The closures of two disjoint open sets have no or infinitely many common points. -/
def NoButterfly (K : Type) [TopologicalSpace K] : Prop :=
  ∀ U V : Set K, IsOpen U → IsOpen V → Disjoint U V → (closure U ∩ closure V).Finite →
    closure U ∩ closure V = ∅

omit [CompactSpace K] in
/-- The space stays connected after the removal of finitely many points. -/
theorem NoButterfly.eq_empty [ConnectedSpace K] [Nontrivial K] (hB : NoButterfly K) {A B F : Set K}
    (hA : IsOpen A) (hB' : IsOpen B) (hAB : Disjoint A B) (hF : F.Finite) (h : A ∪ B = Fᶜ) :
    A = ∅ ∨ B = ∅ := by
  by_contra! H
  have h1 : closure A ∪ closure B = univ := by
    rw [← closure_union, h, compl_eq_univ_sdiff]
    exact (dense_univ.sdiff_finite hF).closure_eq
  have h2 : closure A ∩ closure B ⊆ F := by
    intro x hx
    by_contra hxF
    have hx' : x ∈ A ∪ B := h ▸ hxF
    rcases hx' with hx' | hx'
    · obtain ⟨y, hy⟩ := mem_closure_iff.mp hx.2 A hA hx'
      exact disjoint_left.mp hAB hy.1 hy.2
    · obtain ⟨y, hy⟩ := mem_closure_iff.mp hx.1 B hB' hx'
      exact disjoint_left.mp hAB hy.2 hy.1
  have h3 := hB A B hA hB' hAB (hF.subset h2)
  obtain ⟨x, -, hx⟩ := isPreconnected_closed_iff.mp (isPreconnected_univ (α := K)) _ _
    isClosed_closure isClosed_closure h1.ge
    (by simpa using H.1.mono subset_closure) (by simpa using H.2.mono subset_closure)
  rw [h3] at hx
  exact hx

/-- A projection or its complement is small on functions with disjoint supports. -/
theorem smallOnDisjoint_or [ConnectedSpace K] [Nontrivial K] (hK : Few K) (hB : NoButterfly K)
    (hP : ∀ f, P (P f) = P f) :
    SmallOnDisjoint P ∨ SmallOnDisjoint (ContinuousLinearMap.id ℝ _ - P) := by
  obtain ⟨g, hg⟩ := hK.exists_multiplier P
  obtain ⟨F, hF, hF'⟩ := hg.finite_osc hK (ε := 1 / 8) (by norm_num)
  have hE {δ : ℝ} (hδ : 0 < δ) := hg.finite_idem hK hP hδ
  have hF0 := hF.union (hE (δ := 1 / 8) (by norm_num))
  set F₀ := F ∪ {x | 1 / 8 < |g x ^ 2 - g x|} with hF₀
  have h1 {x : K} (hx : x ∉ F₀) : |g x ^ 2 - g x| ≤ 1 / 8 := not_lt.mp fun h => hx (.inr h)
  have hlow {x : K} (hx : x ∉ F₀) (h : g x < 1 / 2) : g x ≤ 1 / 4 := by
    have := abs_le.mp (h1 hx)
    nlinarith [this.1, this.2]
  have hhigh {x : K} (hx : x ∉ F₀) (h : 1 / 2 < g x) : 3 / 4 ≤ g x := by
    have := abs_le.mp (h1 hx)
    nlinarith [this.1, this.2]
  have hosc {x : K} (hx : x ∉ F₀) : ∀ᶠ y in 𝓝 x, y ∉ F₀ ∧ |g y - g x| ≤ 1 / 8 :=
    Filter.Eventually.and (hF0.isClosed.isOpen_compl.mem_nhds hx) (hF' x fun h => hx (.inl h))
  have hAo : IsOpen {x | x ∉ F₀ ∧ g x < 1 / 2} := by
    rw [isOpen_iff_mem_nhds]
    rintro x ⟨hx, hx'⟩
    filter_upwards [hosc hx] with y hy
    exact ⟨hy.1, by linarith [(abs_le.mp hy.2).2, hlow hx hx']⟩
  have hBo : IsOpen {x | x ∉ F₀ ∧ 1 / 2 < g x} := by
    rw [isOpen_iff_mem_nhds]
    rintro x ⟨hx, hx'⟩
    filter_upwards [hosc hx] with y hy
    exact ⟨hy.1, by linarith [(abs_le.mp hy.2).1, hhigh hx hx']⟩
  have hevent := fun (h : ℕ → C(K, ℝ)) (h1 : ∀ n x, |h n x| ≤ 1) (hd : Disj h) (ε : ℝ)
    (hε : ε > 0) => hg.eventually hK h1 hd hε
  rcases hB.eq_empty hAo hBo (disjoint_left.mpr fun x h h' => lt_asymm h.2 h'.2) hF0 (by
    ext x
    refine ⟨fun h => h.elim And.left And.left, fun hx => ?_⟩
    rcases lt_trichotomy (g x) (1 / 2) with h | h | h
    · exact .inl ⟨hx, h⟩
    · have := h1 hx
      rw [h] at this
      norm_num at this
    · exact .inr ⟨hx, h⟩) with h | h
  · refine .inr (smallOnDisjoint_of_finite (g := fun x => 1 - g x) (fun k hk hd ε hε => ?_)
      fun δ hδ => (hF0.union (hE (half_pos hδ))).subset fun x hx => ?_)
    · refine (hevent k hk hd ε hε).mono fun n hn x => ?_
      convert hn x using 1
      rw [sub_apply, ContinuousLinearMap.id_apply, ContinuousMap.sub_apply,
        ← abs_neg]
      congr 1
      ring
    · by_cases hx' : x ∈ F₀
      · exact .inl hx'
      · have h2 : 1 / 2 ≤ g x := by
          by_contra! h3
          exact (h ▸ (⟨hx', h3⟩ : x ∈ {x | x ∉ F₀ ∧ g x < 1 / 2}) : x ∈ (∅ : Set K))
        refine .inr ?_
        have h3 : δ < |1 - g x| := hx
        change δ / 2 < |g x ^ 2 - g x|
        rw [show g x ^ 2 - g x = -(g x * (1 - g x)) by ring, abs_neg, abs_mul,
          abs_of_nonneg (by linarith : 0 ≤ g x)]
        nlinarith
  · refine .inl (smallOnDisjoint_of_finite hevent fun δ hδ =>
      (hF0.union (hE (half_pos hδ))).subset fun x hx => ?_)
    by_cases hx' : x ∈ F₀
    · exact .inl hx'
    · have h2 : g x ≤ 1 / 2 := by
        by_contra! h3
        exact (h ▸ (⟨hx', h3⟩ : x ∈ {x | x ∉ F₀ ∧ 1 / 2 < g x}) : x ∈ (∅ : Set K))
      refine .inr ?_
      have h3 : δ < |g x| := hx
      change δ / 2 < |g x ^ 2 - g x|
      rw [show g x ^ 2 - g x = -((1 - g x) * g x) by ring, abs_neg, abs_mul,
        abs_of_nonneg (by linarith : 0 ≤ 1 - g x)]
      nlinarith [abs_nonneg (g x)]

/-- One of the ranges of a projection and of its complement has finite dimension. -/
theorem finite_or_finite [ConnectedSpace K] [Nontrivial K] (hK : Few K) (hB : NoButterfly K)
    (hP : ∀ f, P (P f) = P f) :
    Module.Finite ℝ (LinearMap.range (P : C(K, ℝ) →ₗ[ℝ] C(K, ℝ))) ∨
      Module.Finite ℝ (LinearMap.range
        ((ContinuousLinearMap.id ℝ _ - P : C(K, ℝ) →L[ℝ] C(K, ℝ)) : C(K, ℝ) →ₗ[ℝ] C(K, ℝ))) :=
  (smallOnDisjoint_or hK hB hP).imp (fun h => h.finite hP) fun h => h.finite fun f => by
    simp [hP]

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
