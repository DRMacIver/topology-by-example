/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeReduce
import TopologyByExample.OpenProblems.Resolved.CubeAbsorb
import TopologyByExample.OpenProblems.Resolved.CubeControl
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# A back and forth argument in the Hilbert cube

The coordinates of the Hilbert cube are divided into infinitely many infinite rows. Let `p` and
`p'` be two functions on the coordinates which agree with the number of the coordinate on all rows
but the first one. Then there is a homeomorphism of the Hilbert cube which takes the set `Good p` of
all interior points which tend to zero when `p` tends to infinity onto the set `Good p'`. The
homeomorphism is the limit of a sequence of homeomorphisms which are constructed back and forth. In
the `n`-th step the coordinates in the later rows are not changed. This is the method of absorbing
sets of M. Bestvina and J. Mogilski, in a simple case.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The number of the row of a coordinate. -/
@[expose] def row (j : ℕ) : ℕ := j.unpair.1

private theorem infinite_row (m : ℕ) : {j | row j = m}.Infinite :=
  (infinite_range_of_injective (f := fun l ↦ Nat.pair m l) fun a b h ↦
    (Nat.pair_eq_pair.1 h).2).mono (by
      rintro _ ⟨l, rfl⟩
      exact congrArg Prod.fst (Nat.unpair_pair m l))

section Step

/-- A partial solution. -/
private def Ok (p p' : ℕ → ℕ) (n : ℕ) (H : Cube ≃ₜ Cube) (C : Set Cube) : Prop :=
  IsCompact C ∧ C.Nonempty ∧ (∀ x ∈ C, x ∈ Good p ↔ H x ∈ Good p') ∧
    (∀ x j, n < row j → H x j = x j) ∧
    ∀ m > n, ∃ k, ∀ x ∈ C, ∀ j, row j = m → k ≤ j → Inner (x j)

private def Near (n : ℕ) (c : ℝ) (H H' : Cube ≃ₜ Cube) : Prop :=
  ∀ x, ∀ i < n, |(H' x i : ℝ) - H x i| ≤ c ∧ |(H'.symm x i : ℝ) - H.symm x i| ≤ c

private theorem Near.trans {n : ℕ} {c c' : ℝ} {H H' H'' : Cube ≃ₜ Cube} (h : Near n c H H')
    (h' : Near n c' H' H'') : Near n (c + c') H H'' := fun x i hi ↦
  ⟨(abs_sub_le _ (H' x i : ℝ) _).trans (by linarith [(h x i hi).1, (h' x i hi).1]),
    (abs_sub_le _ (H'.symm x i : ℝ) _).trans (by linarith [(h x i hi).2, (h' x i hi).2])⟩

/-- A continuous map almost depends on finitely many coordinates only. -/
private theorem exists_modulus (G : Cube ≃ₜ Cube) (n : ℕ) {c : ℝ} (hc : 0 < c) :
    ∃ N ≥ n, ∃ δ > 0, δ ≤ c ∧ ∀ x y : Cube, (∀ j < N, |(x j : ℝ) - y j| ≤ δ) →
      ∀ i < n, |(G x i : ℝ) - G y i| ≤ c := by
  by_contra! h
  choose x y hxy i hi hG using fun k : ℕ ↦ h (n + k) (Nat.le_add_right _ _) (c / (k + 1))
    (by positivity) (div_le_self hc.le (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]))
  have h1 : Tendsto (fun k ↦ (x k, y k)) atTop (uniformity Cube) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro j
    rw [tendsto_comap_iff]
    refine tendsto_uniformity_iff_dist_tendsto_zero.2 ?_
    have h2 : Tendsto (fun k : ℕ ↦ c / (k + 1)) atTop (𝓝 0) :=
      tendsto_const_div_atTop_nhds_zero_nat c |>.comp (tendsto_add_atTop_nat 1) |>.congr fun k ↦ by
        simp
    refine squeeze_zero' (.of_forall fun k ↦ dist_nonneg)
      ((eventually_gt_atTop j).mono fun k hk ↦ ?_) h2
    exact hxy k j (by omega)
  have h3 := CompactSpace.uniformContinuous_of_continuous G.continuous
  have h4 : ∀ᶠ k in atTop, ∀ i < n, |(G (x k) i : ℝ) - G (y k) i| < c := by
    refine (finite_lt_nat n).eventually_all.2 fun i _ ↦ ?_
    have h5 := (Pi.uniformContinuous_proj (fun _ : ℕ ↦ Seg) i).comp h3
    exact (Filter.Tendsto.comp h5 h1).eventually (Metric.dist_mem_uniformity hc)
  obtain ⟨k, hk⟩ := h4.exists
  exact (hG k).not_gt (hk _ (hi k))

variable {p p' : ℕ → ℕ}

private theorem half_step (hp : ∀ j, 1 ≤ row j → p j = j) (hp' : ∀ j, 1 ≤ row j → p' j = j)
    {n : ℕ} {H : Cube ≃ₜ Cube} {C K : Set Cube} (h : Ok p p' n H C) (hK : IsCompact K)
    (hK' : ∀ m ≥ 1, ∃ k, ∀ x ∈ K, ∀ j, row j = m → k ≤ j → Inner (x j)) (l : ℕ) {c : ℝ}
    (hc : 0 < c) : ∃ H' C', Ok p p' (n + 1) H' C' ∧ C ⊆ C' ∧ K ⊆ C' ∧ (∀ x ∈ C, H' x = H x) ∧
      Near l c H H' := by
  classical
  obtain ⟨hC, hne, hgood, hrow, htail⟩ := h
  obtain ⟨N, hN, δ, hδ, hδc, hmod⟩ := exists_modulus H.symm l hc
  obtain ⟨k₁, hk₁⟩ := htail (n + 1) (Nat.lt_succ_self n)
  obtain ⟨k₂, hk₂⟩ := hK' (n + 1) (Nat.succ_pos n)
  let R : Set ℕ := {j | n + 1 < row j}
  let P : Set ℕ := {j | row j = n + 1 ∧ max (max k₁ k₂) N ≤ j}
  have hP : P.Infinite := by
    refine ((infinite_row (n + 1)).sdiff (finite_lt_nat (max (max k₁ k₂) N))).mono ?_
    rintro j ⟨h1, h2⟩
    exact ⟨h1, not_lt.1 h2⟩
  have hRP : Disjoint R P := disjoint_left.2 fun j (h1 : n + 1 < row j) h2 ↦ h1.ne' h2.1
  obtain ⟨f, hf, hfD, hfR, hfε, hfi, hfg, hfin⟩ := exists_absorb (p := p) (p' := p') hP hRP
    (fun m ↦ (finite_le_nat m).subset fun j hj ↦ by
      have h1 := hp' j (by rw [hj.1.1]; exact Nat.succ_pos n)
      exact h1 ▸ hj.2)
    (fun j (hj : n + 1 < row j) ↦ (hp j (by omega)).trans (hp' j (by omega)).symm) hC hne H
    (fun x j (hj : n + 1 < row j) ↦ hrow x j (by omega)) hgood
    (ε := δ / 2 / (3 * 2 ^ N)) (by positivity)
  have hCK := hC.union hK
  have := isCompact_iff_compactSpace.1 hCK
  let F : Finset ℕ := (Finset.range N).filter (· ∉ R)
  have hin₁ (x : (C ∪ K : Set Cube)) (j : ℕ) (hj : j ∈ P) : Inner (H x j) := by
    rw [hrow _ j (by rw [hj.1]; exact Nat.lt_succ_self n)]
    rcases x.property with hx | hx
    · exact hk₁ x hx j hj.1 (((le_max_left _ _).trans (le_max_left _ _)).trans hj.2)
    · exact hk₂ x hx j hj.1 (((le_max_right _ _).trans (le_max_left _ _)).trans hj.2)
  obtain ⟨g, hg, hg', hgF⟩ := exists_control F (i₁ := fun x : (C ∪ K : Set Cube) ↦ H x)
    (i₂ := fun x : (C ∪ K : Set Cube) ↦ f x) (H.continuous.comp continuous_subtypeVal)
    (hf.comp continuous_subtypeVal) (H.injective.comp Subtype.val_injective)
    (hfi.comp Subtype.val_injective) hP hRP (fun j hj ↦ (Finset.mem_filter.1 hj).2)
    (fun j hj hjP ↦ by
      have h1 := Finset.mem_range.1 (Finset.mem_filter.1 hj).1
      have h2 := (le_max_right _ N).trans hjP.2
      omega) (fun x j hj ↦ (hfR x j hj).symm) hin₁
    (fun x j hj ↦ by
      by_cases hx : (x : Cube) ∈ C
      · rw [hfD x hx]
        exact hin₁ x j hj
      · exact hfin x hx j fun h ↦ disjoint_left.1 hRP h hj)
    (δ := δ / 2) (η := δ / 2) (by positivity) (by positivity) fun x j hj ↦ by
      rw [abs_sub_comm]
      refine (hfε x j).trans ?_
      have h1 : j ≤ N := (Finset.mem_range.1 (Finset.mem_filter.1 hj).1).le
      have h2 : (3 * 2 ^ j : ℝ) ≤ 3 * 2 ^ N :=
        mul_le_mul_of_nonneg_left (pow_le_pow_right₀ one_le_two h1) (by norm_num)
      refine (mul_le_mul_of_nonneg_right h2 (by positivity)).trans_eq ?_
      field_simp
  have hgN (x : Cube) (j : ℕ) (hj : j < N) : |(g x j : ℝ) - x j| ≤ δ := by
    by_cases hjR : j ∈ R
    · rw [hg x j hjR, sub_self, abs_zero]
      exact hδ.le
    · exact (hgF x j (Finset.mem_filter.2 ⟨Finset.mem_range.2 hj, hjR⟩)).trans_eq (add_halves δ)
  refine ⟨H.trans g, C ∪ K, ⟨hCK, hne.inl, fun x hx ↦ ?_, fun x j hj ↦ ?_, fun m hm ↦ ?_⟩,
    subset_union_left, subset_union_right, fun x hx ↦ (hg' ⟨x, .inl hx⟩).trans (hfD x hx),
    fun x i hi ↦ ⟨?_, ?_⟩⟩
  · rw [show H.trans g x = f x from hg' ⟨x, hx⟩]
    exact hfg x
  · exact (hg _ j hj).trans (hrow x j (by omega))
  · obtain ⟨a, ha⟩ := htail m (by omega)
    obtain ⟨b, hb⟩ := hK' m (by omega)
    refine ⟨max a b, ?_⟩
    rintro x (hx | hx) j hj hab
    · exact ha x hx j hj ((le_max_left _ _).trans hab)
    · exact hb x hx j hj ((le_max_right _ _).trans hab)
  · exact (hgN _ i (hi.trans_le hN)).trans hδc
  · refine hmod (g.symm x) x (fun j hj ↦ ?_) i hi
    have h1 := hgN (g.symm x) j hj
    rwa [g.apply_symm_apply, abs_sub_comm] at h1

private theorem Ok.swap {n : ℕ} {H : Cube ≃ₜ Cube} {C : Set Cube} (h : Ok p p' n H C) :
    Ok p' p n H.symm (H '' C) := by
  refine ⟨h.1.image H.continuous, h.2.1.image _, ?_, fun x j hj ↦ ?_, fun m hm ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [H.symm_apply_apply]
    exact (h.2.2.1 x hx).symm
  · have h1 := h.2.2.2.1 (H.symm x) j hj
    rw [H.apply_symm_apply] at h1
    exact h1.symm
  · obtain ⟨k, hk⟩ := h.2.2.2.2 m hm
    refine ⟨k, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ j hj hkj
    rw [h.2.2.2.1 x j (by omega)]
    exact hk x hx j hj hkj

private theorem Near.swap {n : ℕ} {c : ℝ} {H H' : Cube ≃ₜ Cube} (h : Near n c H.symm H') :
    Near n c H H'.symm := fun x i hi ↦ ⟨(h x i hi).2, (h x i hi).1⟩

private theorem full_step (hp : ∀ j, 1 ≤ row j → p j = j) (hp' : ∀ j, 1 ≤ row j → p' j = j)
    {n : ℕ} {H : Cube ≃ₜ Cube} {C K K' : Set Cube} (h : Ok p p' n H C) (hK : IsCompact K)
    (hKt : ∀ m ≥ 1, ∃ k, ∀ x ∈ K, ∀ j, row j = m → k ≤ j → Inner (x j)) (hK' : IsCompact K')
    (hKt' : ∀ m ≥ 1, ∃ k, ∀ x ∈ K', ∀ j, row j = m → k ≤ j → Inner (x j)) (l : ℕ) {c : ℝ}
    (hc : 0 < c) : ∃ H' C', Ok p p' (n + 2) H' C' ∧ C ⊆ C' ∧ K ⊆ C' ∧ K' ⊆ H' '' C' ∧
      (∀ x ∈ C, H' x = H x) ∧ Near l (2 * c) H H' := by
  obtain ⟨H₁, C₁, h₁, hC, hKC, heq, hn⟩ := half_step hp hp' h hK hKt l hc
  obtain ⟨G, C₂, h₂, hC₂, hK₂, heq₂, hn₂⟩ := half_step hp' hp h₁.swap hK' hKt' l hc
  have hsub : C₁ ⊆ G '' C₂ := fun x hx ↦
    ⟨H₁ x, hC₂ ⟨x, hx, rfl⟩, by rw [heq₂ _ ⟨x, hx, rfl⟩, H₁.symm_apply_apply]⟩
  refine ⟨G.symm, G '' C₂, h₂.swap, hC.trans hsub, hKC.trans hsub, fun x hx ↦
    ⟨G x, ⟨x, hK₂ hx, rfl⟩, G.symm_apply_apply x⟩, fun x hx ↦ ?_, ?_⟩
  · rw [← heq x hx, ← G.symm_apply_apply (H₁ x), heq₂ _ ⟨x, hC hx, rfl⟩, H₁.symm_apply_apply]
  · rw [two_mul]
    exact hn.trans hn₂.swap

end Step

section Limit

private theorem exists_limit_map {F : ℕ → Cube → Cube} (hF : ∀ n, Continuous (F n))
    (h : ∀ n x, ∀ i < n, |(F (n + 1) x i : ℝ) - F n x i| ≤ 2 * (1 / 2) ^ n) :
    ∃ L : Cube → Cube, Continuous L ∧
      ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop := by
  have h1 (i : ℕ) (x : Cube) (m : ℕ) :
      dist (F (m + (i + 1)) x i) (F (m + 1 + (i + 1)) x i) ≤ 2 * (1 / 2) ^ m := by
    rw [dist_comm, Subtype.dist_eq, Real.dist_eq, show m + 1 + (i + 1) = m + (i + 1) + 1 by ring]
    refine (h (m + (i + 1)) x i (by omega)).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ zero_le_two
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have h2 (i : ℕ) (x : Cube) : ∃ l, Tendsto (fun m ↦ F (m + (i + 1)) x i) atTop (𝓝 l) :=
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ (by norm_num) (h1 i x))
  choose L hL using h2
  have h3 (i : ℕ) : TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L i x) atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have h4 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m / (1 - 1 / 2)) atTop (𝓝 0) := by
      have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
        (by norm_num) (by norm_num)).const_mul 2).div_const (1 - 1 / 2)
      simpa only [mul_zero, zero_div] using this
    obtain ⟨M, hM⟩ := eventually_atTop.1 (h4.eventually_lt_const hε)
    refine eventually_atTop.2 ⟨M + (i + 1), fun n hn x ↦ ?_⟩
    obtain ⟨m, rfl⟩ : ∃ m, n = m + (i + 1) := ⟨n - (i + 1), by omega⟩
    rw [dist_comm]
    exact (dist_le_of_le_geometric_of_tendsto _ _ (by norm_num) (h1 i x) (hL i x) m).trans_lt
      (hM m (by omega))
  exact ⟨fun x i ↦ L i x, continuous_pi fun i ↦ (h3 i).continuous
    (.of_forall fun n ↦ (continuous_apply i).comp (hF n)), h3⟩

private theorem limit_inverse {F G : ℕ → Cube → Cube} {L L' : Cube → Cube}
    (hL : ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop)
    (hL' : ∀ i, TendstoUniformly (fun n x ↦ G n x i) (fun x ↦ L' x i) atTop)
    (hc : Continuous L) (hFG : ∀ n x, F n (G n x) = x) (x : Cube) : L (L' x) = x := by
  funext i
  have h1 : Tendsto (fun n ↦ G n x) atTop (𝓝 (L' x)) :=
    tendsto_pi_nhds.2 fun j ↦ (hL' j).tendsto_at x
  have h2 := (hL i).tendsto_comp ((continuous_apply i).comp hc).continuousAt h1
  simp only [hFG] at h2
  exact tendsto_nhds_unique h2 tendsto_const_nhds

end Limit

/-- The sets which exhaust the good points. -/
private def env (p : ℕ → ℕ) (n : ℕ) : Set Cube := {x | ∀ j, n ≤ p j → |(x j : ℝ)| ≤ 1 / 2}

private theorem isCompact_env (p : ℕ → ℕ) (n : ℕ) : IsCompact (env p n) := by
  refine IsClosed.isCompact ?_
  simp only [env, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_le
    (continuous_subtypeVal.comp (continuous_apply j)).abs continuous_const

private theorem env_tail {p : ℕ → ℕ} (hp : ∀ j, 1 ≤ row j → p j = j) (n : ℕ) :
    ∀ m ≥ 1, ∃ k, ∀ x ∈ env p n, ∀ j, row j = m → k ≤ j → Inner (x j) := fun m hm ↦
  ⟨n, fun x hx j hj hkj ↦ (hx j (by rw [hp j (by omega)]; exact hkj)).trans_lt (by norm_num)⟩

private theorem exists_env {p : ℕ → ℕ} {x : Cube} (hx : x ∈ Good p) : ∃ n, x ∈ env p n :=
  hx.2 (1 / 2) (by norm_num)

private theorem mid_good (p : ℕ → ℕ) : (fun _ ↦ mid) ∈ Good p :=
  ⟨fun _ ↦ inner_mid, fun ε hε ↦ ⟨0, fun j _ ↦ by simpa [mid] using hε.le⟩⟩

/-- Two sets of points which tend to zero, defined by functions which agree with the number of the
coordinate in all rows but the first, are exchanged by a homeomorphism of the Hilbert cube. -/
theorem exists_match {p p' : ℕ → ℕ} (hp : ∀ j, 1 ≤ row j → p j = j)
    (hp' : ∀ j, 1 ≤ row j → p' j = j) :
    ∃ H : Cube ≃ₜ Cube, ∀ x, x ∈ Good p ↔ H x ∈ Good p' := by
  let St := {q : ℕ × (Cube ≃ₜ Cube) × Set Cube // Ok p p' q.1 q.2.1 q.2.2}
  have hstep (n : ℕ) (q : St) : ∃ q' : St, q.val.2.2 ⊆ q'.val.2.2 ∧ env p n ⊆ q'.val.2.2 ∧
      env p' n ⊆ q'.val.2.1 '' q'.val.2.2 ∧ (∀ x ∈ q.val.2.2, q'.val.2.1 x = q.val.2.1 x) ∧
      Near n (2 * (1 / 2) ^ n) q.val.2.1 q'.val.2.1 := by
    obtain ⟨H', C', h1, h2⟩ := full_step hp hp' q.property (isCompact_env p n) (env_tail hp n)
      (isCompact_env p' n) (env_tail hp' n) n (c := (1 / 2) ^ n) (by positivity)
    exact ⟨⟨(_, H', C'), h1⟩, h2⟩
  choose nx h1 h2 h3 h4 h5 using hstep
  let q₀ : St := ⟨(0, .refl Cube, {fun _ ↦ mid}), isCompact_singleton, singleton_nonempty _, by
    rintro _ rfl
    exact iff_of_true (mid_good p) (mid_good p'), fun _ _ _ ↦ rfl, fun _ _ ↦ ⟨0, by
      rintro _ rfl j _ _
      exact inner_mid⟩⟩
  let q : ℕ → St := fun n ↦ Nat.rec q₀ (fun n s ↦ nx n s) n
  have hmono : Monotone fun n ↦ (q n).val.2.2 := monotone_nat_of_le_succ fun n ↦ h1 n (q n)
  have hsame (m k : ℕ) : ∀ x ∈ (q m).val.2.2, (q (m + k)).val.2.1 x = (q m).val.2.1 x := by
    induction k with
    | zero => exact fun _ _ ↦ rfl
    | succ k ih => exact fun x hx ↦
        (h4 (m + k) (q (m + k)) x (hmono (Nat.le_add_right m k) hx)).trans (ih x hx)
  obtain ⟨L, hL, hLt⟩ := exists_limit_map (F := fun n ↦ (q n).val.2.1)
    (fun n ↦ (q n).val.2.1.continuous) fun n x i hi ↦ (h5 n (q n) x i hi).1
  obtain ⟨L', hL', hLt'⟩ := exists_limit_map (F := fun n ↦ (q n).val.2.1.symm)
    (fun n ↦ (q n).val.2.1.symm.continuous) fun n x i hi ↦ (h5 n (q n) x i hi).2
  have hval (m : ℕ) (x : Cube) (hx : x ∈ (q m).val.2.2) : L x = (q m).val.2.1 x := by
    funext i
    refine tendsto_nhds_unique ((hLt i).tendsto_at x) (tendsto_atTop_of_eventually_const
      (i₀ := m) fun n hn ↦ ?_)
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [hsame m k x hx]
  let H : Cube ≃ₜ Cube :=
    { toFun := L
      invFun := L'
      left_inv := limit_inverse hLt' hLt hL' fun n x ↦ (q n).val.2.1.symm_apply_apply x
      right_inv := limit_inverse hLt hLt' hL fun n x ↦ (q n).val.2.1.apply_symm_apply x
      continuous_toFun := hL
      continuous_invFun := hL' }
  have hH (x : Cube) : H x = L x := rfl
  refine ⟨H, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · obtain ⟨n, hn⟩ := exists_env hx
    have hxC : x ∈ (q (n + 1)).val.2.2 := h2 n (q n) hn
    rw [hH, hval (n + 1) x hxC]
    exact ((q (n + 1)).property.2.2.1 x hxC).1 hx
  · obtain ⟨n, hn⟩ := exists_env hx
    obtain ⟨y, hy, hyx⟩ := h3 n (q n) hn
    have hyC : y ∈ (q (n + 1)).val.2.2 := hy
    have h6 : H y = H x := (hH y).trans ((hval (n + 1) y hyC).trans hyx)
    rw [← H.injective h6]
    refine ((q (n + 1)).property.2.2.1 y hyC).2 ?_
    rw [show (q (n + 1)).val.2.1 y = H x from hyx]
    exact hx

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
