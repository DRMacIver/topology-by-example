/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.MidsetSets
import Mathlib.Analysis.Real.Cardinality

/-!
# A boundary point in general position

Let `S` be a set of fewer than `𝔠` points of `ℓ²` whose supports, up to finitely many coordinates,
are contained in members of an almost disjoint family of size `𝔠`. A new point of `S` must avoid
fewer than `𝔠` hyperplanes. Their normal vectors have supports that are almost disjoint from an
infinite set `I` of coordinates. We find a point on the boundary of a given open set by changing the
coordinates in `I` one after the other, so that each hyperplane is avoided after finitely many
steps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped InnerProductSpace

namespace TopologyByExample.OpenProblems.Resolved.UniqueMidsets

variable {J : Type} {A : J → Set ℕ}

private theorem sub_apply (a b : E) (i : ℕ) : (a - b) i = a i - b i := rfl

private theorem add_apply (a b : E) (i : ℕ) : (a + b) i = a i + b i := rfl

private theorem continuous_single (i : ℕ) : Continuous fun t : ℝ ↦ (lp.single 2 i t : E) :=
  (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).continuous

private theorem dist_single (a : E) (i : ℕ) (s t : ℝ) :
    dist (a + lp.single 2 i s) (a + lp.single 2 i t) = |s - t| := by
  rw [dist_add_left, (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).dist_eq, Real.dist_eq]

/-- Moving one coordinate towards the complement of an open bounded set. -/
private theorem exists_step {U : Set E} (hU : IsOpen U) {x₀ : E} (hb : U ⊆ Metric.ball x₀ 1)
    {Λ : Type} (hΛ : #Λ < 𝔠) (n : Λ → E) (c : Λ → ℝ) (i m : ℕ) {a : E} (ha : a ∈ U) :
    ∃ t : ℝ, a + lp.single 2 m t ∈ U ∧
      (∃ b ∉ U, dist (a + lp.single 2 m t) b < 1 / ((i : ℝ) + 1)) ∧
      ∀ l, n l m ≠ 0 → ⟪a + lp.single 2 m t, n l⟫_ℝ ≠ c l := by
  let D : Set ℝ := {t | 0 ≤ t ∧ a + lp.single 2 m t ∉ U}
  have hcont : Continuous fun t : ℝ ↦ a + (lp.single 2 m t : E) :=
    continuous_const.add (continuous_single m)
  have hDc : IsClosed D := isClosed_Ici.inter (hU.isClosed_compl.preimage hcont)
  have hDn : D.Nonempty := by
    refine ⟨2, zero_le_two, fun h ↦ ?_⟩
    have h1 : dist (a + (lp.single 2 m (2 : ℝ) : E)) (a + lp.single 2 m (0 : ℝ)) = 2 := by
      rw [dist_single]
      norm_num
    rw [lp.single_zero, add_zero] at h1
    have h2 := Metric.mem_ball.mp (hb h)
    have h3 := Metric.mem_ball.mp (hb ha)
    have h4 := dist_triangle_right (a + (lp.single 2 m (2 : ℝ) : E)) a x₀
    linarith
  have hDb : BddBelow D := ⟨0, fun t ht ↦ ht.1⟩
  have hT : sInf D ∈ D := hDc.csInf_mem hDn hDb
  have hT0 : 0 < sInf D := by
    refine hT.1.lt_of_ne fun h0 ↦ hT.2 ?_
    rwa [← h0, lp.single_zero, add_zero]
  have hi : 0 < 1 / ((i : ℝ) + 1) := by positivity
  have hZ : #(⋃ l, {t : ℝ | n l m ≠ 0 ∧ ⟪a + lp.single 2 m t, n l⟫_ℝ = c l} : Set ℝ) < 𝔠 := by
    refine mk_iUnion_lt hΛ fun l ↦ ?_
    refine (finite_singleton ((c l - ⟪a, n l⟫_ℝ) / n l m)).subset ?_
    rintro t ⟨ht, h⟩
    rw [inner_add_left, inner_single] at h
    exact mem_singleton_iff.mpr (eq_div_of_mul_eq ht (by linarith))
  obtain ⟨t, ⟨ht1, ht2⟩, htZ⟩ := exists_Ioo_notMem
    (max_lt hT0 (show sInf D - 1 / ((i : ℝ) + 1) < sInf D by linarith)) hZ
  have ht0 : 0 ≤ t := (le_max_left _ _).trans ht1.le
  refine ⟨t, ?_, ⟨_, hT.2, ?_⟩, fun l hl h ↦ htZ (mem_iUnion.mpr ⟨l, hl, h⟩)⟩
  · by_contra h
    exact (csInf_le hDb ⟨ht0, h⟩).not_gt ht2
  · rw [dist_single, abs_sub_comm, abs_of_pos (by linarith)]
    linarith [(le_max_right 0 (sInf D - 1 / ((i : ℝ) + 1))).trans_lt ht1]

/-- The limit of the points obtained by moving infinitely many coordinates. -/
private theorem exists_limit {U : Set E} (hU : IsOpen U) {x₀ : E} (hb : U ⊆ Metric.ball x₀ 1)
    {Λ : Type} (hΛ : #Λ < 𝔠) (n : Λ → E) (c : Λ → ℝ) {I : Set ℕ} (hI : I.Infinite)
    (hfin : ∀ l, {i ∈ I | n l (i + 4) ≠ 0}.Finite) {a₀ : E} (ha₀ : a₀ ∈ U)
    (hc : ∀ l, ⟪a₀, n l⟫_ℝ ≠ c l) :
    ∃ z, z ∈ closure U ∧ z ∉ U ∧ (∀ l, ⟪z, n l⟫_ℝ ≠ c l) ∧ (∀ i < 4, z i = a₀ i) ∧
      ∀ i ∉ I, z (i + 4) = a₀ (i + 4) := by
  classical
  have hstep (i : ℕ) (a : E) : ∃ t : ℝ, a ∈ U → a + lp.single 2 (i + 4) t ∈ U ∧ (i ∉ I → t = 0) ∧
      (i ∈ I → (∃ b ∉ U, dist (a + lp.single 2 (i + 4) t) b < 1 / ((i : ℝ) + 1)) ∧
        ∀ l, n l (i + 4) ≠ 0 → ⟪a + lp.single 2 (i + 4) t, n l⟫_ℝ ≠ c l) := by
    by_cases ha : a ∈ U
    · by_cases hi : i ∈ I
      · obtain ⟨t, h1, h2⟩ := exists_step hU hb hΛ n c i (i + 4) ha
        exact ⟨t, fun _ ↦ ⟨h1, fun h ↦ (h hi).elim, fun _ ↦ h2⟩⟩
      · refine ⟨0, fun _ ↦ ⟨?_, fun _ ↦ rfl, fun h ↦ (hi h).elim⟩⟩
        rwa [lp.single_zero, add_zero]
    · exact ⟨0, fun h ↦ (ha h).elim⟩
  choose t ht using hstep
  obtain ⟨a, ha0, ha1'⟩ : ∃ a : ℕ → E, a 0 = a₀ ∧
      ∀ k, a (k + 1) = a k + lp.single 2 (k + 4) (t k (a k)) :=
    ⟨fun k ↦ Nat.rec a₀ (fun i a ↦ a + lp.single 2 (i + 4) (t i a)) k, rfl, fun _ ↦ rfl⟩
  obtain ⟨s, hs⟩ : ∃ s : ℕ → ℝ, ∀ i, s i = t i (a i) := ⟨_, fun _ ↦ rfl⟩
  have ha1 (k : ℕ) : a (k + 1) = a k + lp.single 2 (k + 4) (s k) := by rw [ha1', hs]
  have haU (k : ℕ) : a k ∈ U := by
    induction k with
    | zero => exact ha0 ▸ ha₀
    | succ k ih => exact ha1' k ▸ (ht k (a k) ih).1
  have hs0 (i : ℕ) (hi : i ∉ I) : s i = 0 := (hs i).trans ((ht i (a i) (haU i)).2.1 hi)
  have hsI (i : ℕ) (hi : i ∈ I) : (∃ b ∉ U, dist (a (i + 1)) b < 1 / ((i : ℝ) + 1)) ∧
      ∀ l, n l (i + 4) ≠ 0 → ⟪a (i + 1), n l⟫_ℝ ≠ c l := by
    rw [ha1' i]
    exact (ht i (a i) (haU i)).2.2 hi
  -- the sum of the changes
  let f : ℕ → ℝ := fun m ↦ if m < 4 then 0 else s (m - 4)
  have hf (i : ℕ) : f (i + 4) = s i := by simp [f]
  have hf0 (i : ℕ) (hi : i < 4) : f i = 0 := ite_eq_left hi
  have hsum (k : ℕ) : ∑ m ∈ Finset.range (k + 4), (lp.single 2 m (f m) : E) = a k - a₀ := by
    induction k with
    | zero =>
      rw [ha0, sub_self]
      refine Finset.sum_eq_zero fun m hm ↦ ?_
      rw [hf0 m (by simpa using hm), lp.single_zero]
    | succ k ih =>
      rw [show k + 1 + 4 = k + 4 + 1 by omega, Finset.sum_range_succ, ih, hf, ha1]
      abel
  have hmem : Memℓp f 2 := by
    refine memℓp_gen' (C := 2 ^ (2 : ENNReal).toReal) fun F ↦ ?_
    obtain ⟨k, hk⟩ : ∃ k, F ⊆ Finset.range (k + 4) := by
      obtain ⟨k, hk⟩ := F.exists_nat_subset_range
      exact ⟨k, hk.trans (Finset.range_subset_range.mpr (Nat.le_add_right k 4))⟩
    refine (Finset.sum_le_sum_of_subset_of_nonneg hk fun _ _ _ ↦ by positivity).trans ?_
    rw [← lp.norm_sum_single (E := fun _ : ℕ ↦ ℝ) (by norm_num) f, hsum]
    refine Real.rpow_le_rpow (norm_nonneg _) ?_ (by norm_num)
    have h1 := Metric.mem_ball.mp (hb (haU k))
    have h2 := Metric.mem_ball.mp (hb ha₀)
    rw [← dist_eq_norm]
    linarith [dist_triangle_right (a k) a₀ x₀]
  let y : E := ⟨f, hmem⟩
  have hlim : Tendsto a atTop (𝓝 (a₀ + y)) := by
    have h1 := (lp.hasSum_single (E := fun _ : ℕ ↦ ℝ) (p := 2) (by norm_num) y).tendsto_sum_nat
    have h2 := ((h1.comp (tendsto_add_atTop_nat 4))).const_add a₀
    refine h2.congr fun k ↦ ?_
    change a₀ + ∑ m ∈ Finset.range (k + 4), (lp.single 2 m (f m) : E) = a k
    rw [hsum, add_sub_cancel]
  refine ⟨a₀ + y, mem_closure_of_tendsto hlim (.of_forall haU), fun hz ↦ ?_, fun l ↦ ?_,
    fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.mp hU _ hz
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hlim (ε / 2) (half_pos hε)
    obtain ⟨M, hM⟩ := exists_nat_one_div_lt (half_pos hε)
    obtain ⟨i, hi, hNi⟩ := hI.exists_gt (max N M)
    obtain ⟨⟨b, hbU, hbd⟩, -⟩ := hsI i hi
    refine hbU (hεU (Metric.mem_ball.mpr ?_))
    have h1 : dist (a (i + 1)) (a₀ + y) < ε / 2 := hN _ (by omega)
    have h2 : dist (a (i + 1)) b < ε / 2 := by
      refine lt_trans hbd (lt_of_le_of_lt ?_ hM)
      refine one_div_le_one_div_of_le (by positivity) ?_
      have : (M : ℝ) ≤ i := by exact_mod_cast (le_max_right N M).trans hNi.le
      linarith
    linarith [dist_triangle_left b (a₀ + y) (a (i + 1))]
  · -- the inner products are constant from some point on
    obtain ⟨K, hK, hKc⟩ : ∃ K, (∀ i ≥ K, s i * n l (i + 4) = 0) ∧ ⟪a K, n l⟫_ℝ ≠ c l := by
      have hz (i : ℕ) (hi : i ∉ {i ∈ I | n l (i + 4) ≠ 0}) : s i * n l (i + 4) = 0 := by
        by_cases hiI : i ∈ I
        · have : n l (i + 4) = 0 := not_not.mp fun h ↦ hi ⟨hiI, h⟩
          rw [this, mul_zero]
        · rw [hs0 i hiI, zero_mul]
      rcases {i ∈ I | n l (i + 4) ≠ 0}.eq_empty_or_nonempty with he | hne
      · exact ⟨0, fun i _ ↦ hz i (he ▸ notMem_empty i), ha0 ▸ hc l⟩
      · obtain ⟨j, hj, hjm⟩ := exists_max_image _ id (hfin l) hne
        refine ⟨j + 1, fun i hi ↦ hz i fun h ↦ ?_, (hsI j hj.1).2 l hj.2⟩
        have h' : i ≤ j := hjm i h
        omega
    have hconst (k : ℕ) (hk : K ≤ k) : ⟪a k, n l⟫_ℝ = ⟪a K, n l⟫_ℝ := by
      induction k, hk using Nat.le_induction with
      | base => rfl
      | succ k hk ih => rw [ha1, inner_add_left, inner_single, hK k hk, ih, add_zero]
    have h1 : Tendsto (fun k ↦ ⟪a k, n l⟫_ℝ) atTop (𝓝 ⟪a₀ + y, n l⟫_ℝ) :=
      hlim.inner tendsto_const_nhds
    have h2 : ⟪a₀ + y, n l⟫_ℝ = ⟪a K, n l⟫_ℝ := tendsto_nhds_unique h1
      (tendsto_const_nhds.congr' (eventually_atTop.mpr ⟨K, fun k hk ↦ (hconst k hk).symm⟩))
    rwa [h2]
  · change a₀ i + f i = a₀ i
    rw [hf0 i hi, add_zero]
  · change a₀ (i + 4) + f (i + 4) = a₀ (i + 4)
    rw [hf, hs0 i hi, add_zero]

private theorem continuous_v_left : Continuous fun θ ↦ v θ 0 :=
  (((continuous_single 0).add ((continuous_single 1).comp (continuous_pow 2))).add
    ((continuous_single 2).comp (continuous_pow 3))).add continuous_const

private theorem continuous_v_right (θ : ℝ) : Continuous fun r ↦ v θ r :=
  continuous_const.add (continuous_single 3)

/-- A good set can be extended by a point on a given boundary. -/
public theorem exists_boundary_point {S : Set E} (h : Good A S) (hS : #S < 𝔠) (hJ : #J = 𝔠)
    (hA : ∀ j, (A j).Infinite) (hAd : ∀ i j, i ≠ j → (A i ∩ A j).Finite) {θ₀ : ℝ} {U : Set E}
    (hU : IsOpen U) (hθ₀ : v θ₀ 0 ∈ U) (hb : U ⊆ Metric.ball (v θ₀ 0) 1) :
    ∃ z, Good A (insert z S) ∧ z ∈ closure U ∧ z ∉ U := by
  choose jS hjS using fun x : S ↦ h.1.supp x.val x.property
  obtain ⟨j, hj⟩ : ∃ j, j ∉ range jS := by
    by_contra! hall
    have h1 : #J ≤ #S := by
      rw [← mk_univ, ← eq_univ_of_forall hall]
      exact mk_range_le
    exact (hJ ▸ h1).not_gt hS
  let Λ : Type := {i : S × S × S // i.1 ≠ i.2.1}
  have hΛ : #Λ < 𝔠 := (mk_subtype_le _).trans_lt (mk_triples hS)
  let n (l : Λ) : E := l.val.1.val - l.val.2.1.val
  let c (l : Λ) : ℝ := ⟪l.val.2.2.val, n l⟫_ℝ
  have hfin (l : Λ) : {i ∈ A j | n l (i + 4) ≠ 0}.Finite := by
    have hd (x : S) : (A j ∩ A (jS x)).Finite := hAd _ _ fun h ↦ hj ⟨x, h.symm⟩
    refine ((hd l.val.1).union (hd l.val.2.1)).subset ?_
    rintro i ⟨hi, hni⟩
    by_cases h1 : l.val.1.val (i + 4) = 0
    · refine .inr ⟨hi, hjS _ fun h2 ↦ hni ?_⟩
      rw [sub_apply, h1, h2, sub_zero]
    · exact .inl ⟨hi, hjS _ h1⟩
  -- the first parameter
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.mp (hU.preimage continuous_v_left) θ₀ hθ₀
  have h1 : #(⋃ x : S, {θ : ℝ | θ = x.val 0} : Set ℝ) < 𝔠 := mk_iUnion_lt hS fun x ↦
    (finite_singleton (x.val 0)).subset fun θ hθ ↦ hθ
  have h2 : #(range ((↑) : ℚ → ℝ)) < 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (countable_range _)).trans_lt aleph0_lt_continuum
  obtain ⟨θ, hθε, hθ⟩ := exists_Ioo_notMem (show θ₀ < θ₀ + ε by linarith) (mk_union_lt h1 h2)
  have hθU : v θ 0 ∈ U := hεU (by
    rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (by linarith [hθε.1])]
    linarith [hθε.2])
  simp only [mem_union, not_or, mem_iUnion, not_exists] at hθ
  -- the second parameter
  obtain ⟨δ, hδ, hδU⟩ := Metric.isOpen_iff.mp (hU.preimage (continuous_v_right θ)) 0 hθU
  have h3 : #(⋃ x : S, {r : ℝ | r = x.val 3} : Set ℝ) < 𝔠 := mk_iUnion_lt hS fun x ↦
    (finite_singleton (x.val 3)).subset fun θ hθ ↦ hθ
  have h4 : #(⋃ l : Λ, {r : ℝ | ⟪v θ r, n l⟫_ℝ = c l} : Set ℝ) < 𝔠 := by
    refine mk_iUnion_lt hΛ fun l ↦ ?_
    have hn : n l 3 ≠ 0 := sub_ne_zero.mpr fun h3 ↦ l.property
      (Subtype.ext (h.1.inj₃ _ l.val.1.property _ l.val.2.1.property h3))
    refine (finite_singleton
      ((c l - (θ * n l 0 + θ ^ 2 * n l 1 + θ ^ 3 * n l 2)) / n l 3)).subset fun r hr ↦ ?_
    have hr : ⟪v θ r, n l⟫_ℝ = c l := hr
    rw [inner_v] at hr
    exact mem_singleton_iff.mpr (eq_div_of_mul_eq hn (by linarith))
  obtain ⟨r, hrδ, hr⟩ := exists_Ioo_notMem hδ (mk_union_lt h3 h4)
  have hrU : v θ r ∈ U := hδU (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hrδ.1]
    exact hrδ.2)
  simp only [mem_union, not_or, mem_iUnion, not_exists] at hr
  obtain ⟨z, hz, hzU, hza, hz4, hzI⟩ := exists_limit hU hb hΛ n c (hA j) hfin hrU hr.2
  obtain ⟨v0, v1, v2, v3, v4⟩ := v_apply θ r
  have z0 : z 0 = θ := (hz4 0 (by norm_num)).trans v0
  have z1 : z 1 = θ ^ 2 := (hz4 1 (by norm_num)).trans v1
  have z2 : z 2 = θ ^ 3 := (hz4 2 (by norm_num)).trans v2
  have z3 : z 3 = r := (hz4 3 (by norm_num)).trans v3
  refine ⟨z, h.extend ?_ ?_ ?_ ?_ ⟨j, fun i hi ↦ ?_⟩ ?_, hz, hzU⟩
  · rw [z0]
    exact fun ⟨a, ha⟩ ↦ hθ.2 (mem_range.mpr ⟨a, ha⟩)
  · rw [z0, z1, z2]
    exact ⟨rfl, rfl⟩
  · intro x hx hx0
    exact hθ.1 ⟨x, hx⟩ (z0.symm.trans hx0.symm)
  · intro x hx hx3
    exact hr.1 ⟨x, hx⟩ (z3.symm.trans hx3.symm)
  · by_contra hij
    exact hi ((hzI i hij).trans (v4 i))
  · exact fun p hp q hq hpq x hx ↦
      hza ⟨⟨⟨p, hp⟩, ⟨q, hq⟩, ⟨x, hx⟩⟩, fun h ↦ hpq (congrArg Subtype.val h)⟩

end TopologyByExample.OpenProblems.Resolved.UniqueMidsets
