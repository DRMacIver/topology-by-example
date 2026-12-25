/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.KillingLetters

/-!
# A criterion for the paracompactness of spaces of words

This file contains the recursion on the number of points for spaces of words in the sense of
`KillingLetters.Letters`. Let `φ` be a continuous function that is positive on the words with
letters over fewer than `k` points. For a set `𝒮` of `k` members of the base of the metric space,
consider the words `g` for which the mean value of `φ` is small if the letters outside of the
members of `𝒮` are deleted, and large if the letters outside of the members of a proper subset of
`𝒮` are deleted. Near a given word only those `𝒮` matter all of whose members contain one of the
finitely many points of the word. So these sets form locally finite families. They cover the words
over `k` points for which `φ` is zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter MeasureTheory
open scoped NNReal ENNReal

namespace TopologyByExample.OpenProblems.Resolved.KillingLetters.Letters

variable {M G : Type} [MetricSpace M] [TopologicalSpace G] (𝓛 : Letters M G)

/-- The function that is used to keep the letters over the members of `𝒮`. -/
noncomputable def lam (b : ℕ × M → M → ℝ) (c : ℕ) (𝒮 : Finset (ℕ × M)) (m : M) : ℝ :=
  c * ∑ P ∈ 𝒮, b P m

section Lam

variable {b : ℕ × M → M → ℝ} (hb : ∀ P, LipschitzWith 1 (b P)) (hb0 : ∀ P m, 0 ≤ b P m)

include hb in
theorem lipschitzWith_lam {c k : ℕ} {𝒮 : Finset (ℕ × M)} (h : 𝒮.card ≤ k) :
    LipschitzWith (c * k) (lam b c 𝒮) := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [Real.dist_eq, lam, lam, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul, Nat.abs_cast]
  push_cast
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg c)
  calc |∑ P ∈ 𝒮, (b P x - b P y)| ≤ ∑ P ∈ 𝒮, |b P x - b P y| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _P ∈ 𝒮, dist x y := Finset.sum_le_sum fun P _ ↦ by
        have := (hb P).dist_le_mul x y
        rwa [NNReal.coe_one, one_mul, Real.dist_eq] at this
    _ = 𝒮.card * dist x y := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ k * dist x y := by gcongr

include hb0 in
omit [MetricSpace M] in
theorem le_lam {c : ℕ} {𝒮 : Finset (ℕ × M)} {P : ℕ × M} (hP : P ∈ 𝒮) (m : M) :
    c * b P m ≤ lam b c 𝒮 m :=
  mul_le_mul_of_nonneg_left (Finset.single_le_sum (fun P _ ↦ hb0 P m) hP) (Nat.cast_nonneg c)

omit [MetricSpace M] in
theorem lam_eq_zero {c : ℕ} {𝒮 : Finset (ℕ × M)} {m : M} (h : ∀ P ∈ 𝒮, b P m = 0) :
    lam b c 𝒮 m = 0 := by
  rw [lam, Finset.sum_eq_zero h, mul_zero]

end Lam

/-- The families of functions that are used for the words over the members of `𝒮`. -/
def Gadget (b : ℕ × M → M → ℝ) (𝒰 : Set (Set G)) : Prop :=
  ∃ (β : Finset (ℕ × M) → Type) (w : ℕ → ℕ → ∀ 𝒮, β 𝒮 → G → ℝ),
    (∀ n c 𝒮 a, Continuous (w n c 𝒮 a) ∧ (∀ g, 0 ≤ w n c 𝒮 a g) ∧
      ∃ U ∈ 𝒰, ∀ g, 0 < w n c 𝒮 a g → g ∈ U) ∧
    (∀ n c 𝒮, LocallyFinite fun a ↦ support (w n c 𝒮 a)) ∧
    ∀ S g, 𝓛.Supp S g → ∃ n, ∃ V : M → Set M, (∀ m, V m ∈ 𝓝 m) ∧
      ∀ (c : ℕ) (𝒮 : Finset (ℕ × M)) (p : M → ℕ × M), (∀ m ∈ S, p m ∈ 𝒮) →
        (∀ P ∈ 𝒮, ∃ m ∈ S, p m = P) →
        (∀ m ∈ S, 1 ≤ c * b (p m) m ∧ ∀ m', 0 < b (p m) m' → m' ∈ V m) →
        (∀ m ∈ S, ∀ m' ∈ S, 0 < b (p m) m' → m = m') → ∃ a, 0 < w n c 𝒮 a g

/-- The words with letters over fewer than `k` points. -/
def level (k : ℕ) : Set G := {g | ∃ S : Finset M, S.card < k ∧ 𝓛.Supp S g}

variable {b : ℕ × M → M → ℝ} (hb : ∀ P, LipschitzWith 1 (b P)) (hb0 : ∀ P m, 0 ≤ b P m)
  (hbd : ∀ i s s' m, 0 < b (i, s) m → 0 < b (i, s') m → s = s')
  (hbV : ∀ m, ∀ V ∈ 𝓝 m, ∃ P, 0 < b P m ∧ ∀ m', 0 < b P m' → m' ∈ V)
  {φ : G → ℝ} (hφ : Continuous φ) (h01 : ∀ g, 0 ≤ φ g ∧ φ g ≤ 1)

open scoped Classical in
/-- The function that distinguishes the words with letters over all members of `𝒮`. -/
noncomputable def sel (b : ℕ × M → M → ℝ) (φ : G → ℝ) (ε : ℝ) (c : ℕ) (𝒮 : Finset (ℕ × M))
    (g : G) : ℝ :=
  max 0 (ε / 3 - 𝓛.mean φ (lam b c 𝒮) g) *
    ∏ ℛ ∈ 𝒮.powerset with ℛ ≠ 𝒮, max 0 (𝓛.mean φ (lam b c ℛ) g - ε / 2)

include hb hφ h01 in
theorem continuous_sel (ε : ℝ) (c : ℕ) (𝒮 : Finset (ℕ × M)) :
    Continuous (𝓛.sel b φ ε c 𝒮) := by
  have h (ℛ : Finset (ℕ × M)) : Continuous (𝓛.mean φ (lam b c ℛ)) :=
    𝓛.continuous_mean hφ h01 (lipschitzWith_lam hb le_rfl)
  exact (continuous_const.max (continuous_const.sub (h _))).mul
    (continuous_finsetProd _ fun ℛ _ ↦ continuous_const.max ((h ℛ).sub continuous_const))

theorem sel_nonneg (ε : ℝ) (c : ℕ) (𝒮 : Finset (ℕ × M)) (g : G) : 0 ≤ 𝓛.sel b φ ε c 𝒮 g :=
  mul_nonneg (le_max_left _ _) (Finset.prod_nonneg fun _ _ ↦ le_max_left _ _)

include hb hb0 hbd hφ h01 in
/-- Near a word only finitely many sets matter. -/
theorem locallyFinite_sel {ε : ℝ} (hε : 0 < ε) (c k N : ℕ) :
    LocallyFinite fun 𝒮 : {𝒮 : Finset (ℕ × M) // 𝒮.card ≤ k ∧ ∀ P ∈ 𝒮, P.1 < N} ↦
      support (𝓛.sel b φ ε c 𝒮.val) := by
  classical
  intro g
  obtain ⟨T, hT⟩ := 𝓛.exists_supp g
  obtain ⟨O, hO, hOg⟩ := 𝓛.exists_nhds_mean hφ h01 (c * k) g
    (show 0 < ε / 24 by positivity)
  let Q : Set (ℕ × M) := ⋃ i ∈ Finset.range N, ⋃ m ∈ T, {P | P.1 = i ∧ 0 < b P m}
  have hQ : Q.Finite := by
    refine (Finset.range N).finite_toSet.biUnion fun i _ ↦ T.finite_toSet.biUnion fun m _ ↦ ?_
    refine Set.Subsingleton.finite ?_
    rintro ⟨_, s⟩ ⟨rfl, hs⟩ ⟨_, s'⟩ ⟨rfl, hs'⟩
    rw [hbd _ s s' m hs hs']
  refine ⟨O, hO, Finite.of_finite_image (f := Subtype.val)
    (hQ.toFinset.powerset.finite_toSet.subset ?_) Subtype.val_injective.injOn⟩
  rintro _ ⟨⟨𝒮, hk, hN⟩, ⟨y, hy, hyO⟩, rfl⟩
  refine Finset.mem_coe.2 (Finset.mem_powerset.2 fun P hP ↦ hQ.mem_toFinset.2 ?_)
  by_contra hPQ
  have hPT : ∀ m ∈ T, b P m = 0 := fun m hm ↦ by
    by_contra h
    exact hPQ (mem_iUnion₂.2 ⟨P.1, Finset.mem_range.2 (hN P hP), mem_iUnion₂.2
      ⟨m, hm, rfl, (hb0 P m).lt_of_ne' h⟩⟩)
  have h1 : 𝓛.mean φ (lam b c 𝒮) g = 𝓛.mean φ (lam b c (𝒮.erase P)) g := by
    have h2 (m) (hm : m ∈ T) : lam b c 𝒮 m = lam b c (𝒮.erase P) m := by
      rw [lam, lam, Finset.sum_erase (f := fun P ↦ b P m) 𝒮 (hPT m hm)]
    have h3 (t : ℝ) : 𝓛.r {m | t < lam b c 𝒮 m} g = 𝓛.r {m | t < lam b c (𝒮.erase P) m} g :=
      𝓛.r_congr hT fun m hm ↦ by rw [mem_ofPred_eq, mem_ofPred_eq, h2 m hm]
    simp only [mean, h3]
  have h4 := abs_lt.1 (hOg y hyO _ (lipschitzWith_lam hb hk))
  have h5 := abs_lt.1 (hOg y hyO _ (lipschitzWith_lam hb
    ((Finset.card_erase_le (a := P)).trans hk)))
  have h6 : ε / 3 - 𝓛.mean φ (lam b c 𝒮) y > 0 := by
    by_contra! h
    exact hy (by rw [sel, max_eq_left h, zero_mul])
  have h7 : 𝓛.mean φ (lam b c (𝒮.erase P)) y - ε / 2 > 0 := by
    by_contra! h
    refine hy ?_
    refine mul_eq_zero_of_right _ (Finset.prod_eq_zero (i := 𝒮.erase P) ?_ (max_eq_left h))
    exact Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.erase_subset _ _),
      (Finset.erase_ssubset hP).ne⟩
  linarith [h4.1, h4.2, h5.1, h5.2]

include hb hb0 hbd hbV hφ h01 in
/-- The step of the recursion. -/
theorem good_level_succ {𝒰 : Set (Set G)} (h𝒰 : 𝓛.Gadget b 𝒰) {k : ℕ}
    (hφk : ∀ g ∈ 𝓛.level k, 0 < φ g) (hG : Good 𝒰 {g | 0 < φ g}) :
    Good 𝒰 (𝓛.level (k + 1)) := by
  classical
  obtain ⟨β, w, hw1, hw2, hw3⟩ := h𝒰
  let ε (e : ℕ) : ℝ := 1 / (e + 1)
  have hε (e) : 0 < ε e := Nat.one_div_pos_of_nat
  -- the sets for the types `(N, n, c, e)`
  let O (N n c e : ℕ) : Set G := {g | ∃ 𝒮 : Finset (ℕ × M), (𝒮.card ≤ k ∧ ∀ P ∈ 𝒮, P.1 < N) ∧
    ∃ a, 0 < 𝓛.sel b φ (ε e) c 𝒮 g * w n c 𝒮 a g}
  have hO (N n c e) : Good 𝒰 (O N n c e) := by
    refine ⟨fun _ ↦ Σ 𝒮 : {𝒮 : Finset (ℕ × M) // 𝒮.card ≤ k ∧ ∀ P ∈ 𝒮, P.1 < N}, β 𝒮.val,
      fun _ x g ↦ 𝓛.sel b φ (ε e) c x.1.val g * w n c x.1.val x.2 g, fun _ x ↦ ⟨?_, fun g ↦ ?_, ?_⟩,
      fun _ ↦ locallyFinite_sigma (𝓛.locallyFinite_sel hb hb0 hbd hφ h01 (hε e) c k N)
        fun 𝒮 ↦ hw2 n c 𝒮.val, ?_⟩
    · exact (𝓛.continuous_sel hb hφ h01 _ _ _).mul (hw1 _ _ _ _).1
    · exact mul_nonneg (𝓛.sel_nonneg _ _ _ _) ((hw1 _ _ _ _).2.1 g)
    · obtain ⟨U, hU, hwU⟩ := (hw1 n c x.1.val x.2).2.2
      refine ⟨U, hU, fun g hg ↦ hwU g ?_⟩
      exact pos_of_mul_pos_right hg (𝓛.sel_nonneg _ _ _ _)
    · rintro g ⟨𝒮, h𝒮, a, ha⟩
      exact ⟨0, ⟨⟨𝒮, h𝒮⟩, a⟩, ha⟩
  refine (Good.iUnion (O := fun j ↦ Nat.casesOn j {g | 0 < φ g} fun j ↦ ⋃ n, ⋃ c, ⋃ e, O j n c e)
    fun j ↦ ?_).mono fun g hg ↦ ?_
  · cases j with
    | zero => exact hG
    | succ j => exact Good.iUnion fun n ↦ Good.iUnion fun c ↦ Good.iUnion fun e ↦ hO _ _ _ _
  by_cases hφg : 0 < φ g
  · exact mem_iUnion.2 ⟨0, hφg⟩
  have hφ0 : φ g = 0 := le_antisymm (not_lt.1 hφg) (h01 g).1
  obtain ⟨S, hSk, hS⟩ := hg
  have hSk' : S.card = k := by
    refine le_antisymm (Nat.lt_succ_iff.1 hSk) (not_lt.1 fun h ↦ hφg (hφk g ⟨S, h, hS⟩))
  -- the number `ε`
  have he : ∃ e, ∀ R ∈ S.powerset.filter (· ≠ S), ε e / 2 < φ (𝓛.r ↑R g) := by
    have h1 : Tendsto (fun e ↦ ε e / 2) atTop (𝓝 0) := by
      have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).div_const 2
      rwa [zero_div] at this
    refine ((Finset.eventually_all _).2 fun R hR ↦ h1.eventually_lt_const (hφk _ ⟨R, ?_,
      ?_⟩)).exists
    · obtain ⟨hR1, hR2⟩ := Finset.mem_filter.1 hR
      exact (Finset.card_lt_card ((Finset.mem_powerset.1 hR1).ssubset_of_ne hR2)).trans_eq hSk'
    · exact 𝓛.supp_r hS fun m _ h ↦ h
  obtain ⟨e, he⟩ := he
  obtain ⟨n, V, hV, hn⟩ := hw3 S g hS
  obtain ⟨W, hW, hWd⟩ := S.finite_toSet.t2_separation
  choose p hp hpV using fun m ↦ hbV m (V m ∩ W m) (inter_mem (hV m) ((hW m).2.mem_nhds (hW m).1))
  have hpd (m) (hm : m ∈ S) (m') (hm' : m' ∈ S) (h : 0 < b (p m) m') : m = m' := by
    by_contra hne
    exact Set.disjoint_left.1 (hWd hm hm' hne) (hpV m m' h).2 (hW m').1
  have hc : ∃ c : ℕ, ∀ m ∈ S, 1 ≤ c * b (p m) m := by
    refine ((Finset.eventually_all S).2 fun m _ ↦ ?_).exists (f := atTop)
    exact (tendsto_natCast_atTop_atTop.atTop_mul_const (hp m)).eventually_ge_atTop 1
  obtain ⟨c, hc⟩ := hc
  let 𝒮 := S.image p
  have hinj : InjOn p S := fun m hm m' hm' h ↦ hpd m hm m' hm' (h ▸ hp m')
  have h𝒮 : 𝒮.card = k := (Finset.card_image_of_injOn hinj).trans hSk'
  obtain ⟨a, ha⟩ := hn c 𝒮 p (fun m hm ↦ Finset.mem_image_of_mem p hm)
    (fun P hP ↦ Finset.mem_image.1 hP) (fun m hm ↦ ⟨hc m hm, fun m' h ↦ (hpV m m' h).1⟩) hpd
  refine mem_iUnion.2 ⟨𝒮.sup Prod.fst + 1 + 1, mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨c, mem_iUnion.2
    ⟨e, 𝒮, ⟨h𝒮.le, fun P hP ↦ Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hP)⟩, a, ?_⟩⟩⟩⟩
  refine mul_pos (mul_pos (lt_max_of_lt_right ?_) (Finset.prod_pos fun ℛ hℛ ↦
    lt_max_of_lt_right ?_)) ha
  · rw [𝓛.mean_eq (g' := g) fun t ht ↦ 𝓛.r_eq_self hS fun m hm ↦ ?_, hφ0, sub_zero]
    · exact div_pos (hε e) three_pos
    · exact ht.2.trans_le ((hc m hm).trans (le_lam hb0 (Finset.mem_image_of_mem p hm) m))
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hℛ
    have h3 : ∀ t ∈ Ioo (0 : ℝ) 1,
        𝓛.r {m | t < lam b c ℛ m} g = 𝓛.r ↑(S.filter (p · ∈ ℛ)) g := fun t ht ↦ by
      refine 𝓛.r_congr hS fun m hm ↦ ?_
      rw [mem_ofPred_eq, Finset.mem_coe, Finset.mem_filter, and_iff_right hm]
      constructor
      · intro h
        by_contra hm'
        refine lt_irrefl t (h.trans ((lam_eq_zero fun P hP ↦ ?_).trans_lt ht.1))
        obtain ⟨m', hm'S, rfl⟩ := Finset.mem_image.1 (Finset.mem_powerset.1 h1 hP)
        by_contra h4
        have h5 := hpd m' hm'S m hm ((hb0 _ _).lt_of_ne' h4)
        exact hm' (h5 ▸ hP)
      · exact fun h ↦ ht.2.trans_le ((hc m hm).trans (le_lam hb0 h m))
    rw [𝓛.mean_eq h3, sub_pos]
    refine he _ (Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _), fun h ↦
      h2 ?_⟩)
    refine Finset.Subset.antisymm (Finset.mem_powerset.1 h1) fun P hP ↦ ?_
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hP
    rw [← h] at hm
    exact (Finset.mem_filter.1 hm).2

include hb hb0 hbd hbV in
/-- A criterion for paracompactness. -/
theorem paracompactSpace (h : ∀ 𝒰 : Set (Set G), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    𝓛.Gadget b 𝒰) : ParacompactSpace G := by
  refine paracompactSpace_of_good fun 𝒰 hU hcov ↦ ?_
  have key (k : ℕ) : Good 𝒰 (𝓛.level k) := by
    induction k with
    | zero => exact (good_empty 𝒰).mono fun g ⟨S, hS, _⟩ ↦ absurd hS (Nat.not_lt_zero _)
    | succ k ih =>
      obtain ⟨φ, hφ, h01, hφk, hG⟩ := ih.exists_continuous
      exact 𝓛.good_level_succ hb hb0 hbd hbV hφ h01 (h 𝒰 hU hcov) hφk hG
  refine (Good.iUnion key).mono fun g _ ↦ ?_
  obtain ⟨S, hS⟩ := 𝓛.exists_supp g
  exact mem_iUnion.2 ⟨S.card + 1, S, Nat.lt_succ_self _, hS⟩

end TopologyByExample.OpenProblems.Resolved.KillingLetters.Letters
