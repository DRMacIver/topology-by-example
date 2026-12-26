/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DisjointLarge

/-!
# Pointwise null sequences of functionals and sign patterns

If functionals `φ n` on the space of bounded sequences are bounded in norm and tend to `0` at each
bounded sequence, then they do not attain all finite sign patterns at sequences with a common
bound. This is the main step in the proof of Grothendieck's theorem that the space of null sequences
is not a quotient of the space of bounded sequences.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

/-- Infinitely many indices whose functionals are small, by less than `ε`, on all subsets of `U`. -/
def Good (φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ) (ε : ℝ) (N U : Set ℕ) : Prop :=
  N.Infinite ∧ ∃ τ < ε, ∀ n ∈ N, ∀ G ⊆ U, |φ n (ind G)| ≤ τ

/-- In an infinite set of indices there are arbitrarily large finite sets of indices whose
functionals have large values at disjoint sets. -/
theorem exists_many_large {φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} {M γ : ℝ} (hM : 0 < M) (hγ : 0 < γ)
    (hφ : ∀ n, ‖φ n‖ ≤ M) (h : ∀ I : Finset ℕ, ∃ G : ℕ → Set ℕ, (I : Set ℕ).PairwiseDisjoint G ∧
      γ * I.card ≤ ∑ i ∈ I, |φ i (ind (G i))|) {N : Set ℕ} (hN : N.Infinite) (Q : ℕ) :
    ∃ (J : Finset ℕ) (G : ℕ → Set ℕ), (J : Set ℕ) ⊆ N ∧ Q ≤ J.card ∧
      (J : Set ℕ).PairwiseDisjoint G ∧ ∀ i ∈ J, γ / 2 ≤ |φ i (ind (G i))| := by
  classical
  obtain ⟨q, hq⟩ := exists_nat_ge (Q * (2 * M) / γ)
  obtain ⟨I, hIN, hIq⟩ := hN.exists_subset_card_eq q
  obtain ⟨G, hG, hsum⟩ := h I
  refine ⟨I.filter fun i ↦ γ / 2 ≤ |φ i (ind (G i))|, G,
    (Finset.coe_subset.2 (Finset.filter_subset _ _)).trans hIN, ?_,
    hG.subset (Finset.coe_subset.2 (Finset.filter_subset _ _)),
    fun i hi ↦ (Finset.mem_filter.1 hi).2⟩
  have h1 (i : ℕ) : |φ i (ind (G i))| ≤ M := by
    have h2 := sum_abs_le_norm (φ i) {i} G (by simp)
    rw [Finset.sum_singleton] at h2
    exact h2.trans (hφ i)
  have h2 := Finset.sum_filter_add_sum_filter_not I (fun i ↦ γ / 2 ≤ |φ i (ind (G i))|)
    (fun i ↦ |φ i (ind (G i))|)
  have h3 := Finset.sum_le_card_nsmul (I.filter fun i ↦ γ / 2 ≤ |φ i (ind (G i))|)
    (fun i ↦ |φ i (ind (G i))|) M fun i _ ↦ h1 i
  have h4 := Finset.sum_le_card_nsmul (I.filter fun i ↦ ¬ γ / 2 ≤ |φ i (ind (G i))|)
    (fun i ↦ |φ i (ind (G i))|) (γ / 2) fun i hi ↦ (not_le.1 (Finset.mem_filter.1 hi).2).le
  have h5 : ((I.filter fun i ↦ ¬ γ / 2 ≤ |φ i (ind (G i))|).card : ℝ) ≤ I.card :=
    Nat.cast_le.2 (Finset.card_filter_le _ _)
  rw [nsmul_eq_mul] at h3 h4
  have h6 := mul_le_mul_of_nonneg_right h5 (half_pos hγ).le
  rw [div_le_iff₀ hγ] at hq
  rw [hIq] at h6 hsum
  have h7 : (Q : ℝ) * (2 * M) ≤
      (I.filter fun i ↦ γ / 2 ≤ |φ i (ind (G i))|).card * (2 * M) := by linarith
  exact Nat.cast_le.1 (le_of_mul_le_mul_right h7 (by positivity))

theorem Good.exists_step {φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} {M ε : ℝ}
    (hφ : ∀ n, ‖φ n‖ ≤ M) (h : ∀ N : Set ℕ, N.Infinite → ∀ Q : ℕ,
      ∃ (J : Finset ℕ) (G : ℕ → Set ℕ), (J : Set ℕ) ⊆ N ∧ Q ≤ J.card ∧
      (J : Set ℕ).PairwiseDisjoint G ∧ ∀ i ∈ J, 4 * ε ≤ |φ i (ind (G i))|)
    {N U : Set ℕ} (hN : Good φ ε N U) :
    ∃ i ∈ N, ∃ E, Disjoint U E ∧ 3 * ε ≤ |φ i (ind E)| ∧ ∃ N', (∀ n ∈ N', i < n) ∧
      Good φ ε N' (U ∪ E) := by
  classical
  obtain ⟨hinf, τ, hτ, hU⟩ := hN
  let δ := (ε - τ) / 2
  have hδ : 0 < δ := half_pos (sub_pos.2 hτ)
  obtain ⟨Q, hQ⟩ := exists_nat_gt (M / δ)
  obtain ⟨J, G, hJ, hJQ, hG, hlarge⟩ := h N hinf Q
  have h1 (n : ℕ) : ∃ i ∈ J, ∀ F ⊆ G i, |φ n (ind F)| ≤ δ := by
    by_contra! hcon
    choose! F hF hFδ using hcon
    have h2 := sum_abs_le_norm (φ n) J F fun i hi j hj hij ↦
      (hG hi hj hij).mono (hF i hi) (hF j hj)
    have h3 := Finset.card_nsmul_le_sum J (fun i ↦ |φ n (ind (F i))|) δ fun i hi ↦ (hFδ i hi).le
    rw [nsmul_eq_mul] at h3
    have h4 : (Q : ℝ) ≤ J.card := Nat.cast_le.2 hJQ
    have h5 := mul_le_mul_of_nonneg_right h4 hδ.le
    rw [div_lt_iff₀ hδ] at hQ
    linarith [hφ n]
  obtain ⟨i, hi, hinf'⟩ : ∃ i ∈ J, {n ∈ N | ∀ F ⊆ G i, |φ n (ind F)| ≤ δ}.Infinite := by
    by_contra! hcon
    refine hinf ((J.finite_toSet.biUnion hcon).subset
      fun n hn ↦ ?_)
    obtain ⟨i, hi, h2⟩ := h1 n
    exact mem_iUnion₂.2 ⟨i, hi, hn, h2⟩
  refine ⟨i, hJ hi, G i \ U, disjoint_sdiff_right, ?_,
    {n ∈ N | ∀ F ⊆ G i, |φ n (ind F)| ≤ δ} \ Iic i,
    fun n hn ↦ not_le.1 hn.2, hinf'.sdiff (finite_Iic i), τ + δ, ?_, ?_⟩
  · have h2 : ind (G i) = ind (G i ∩ U) + ind (G i \ U) := by
      rw [← ind_union disjoint_sdiff_inter.symm, inter_union_sdiff]
    have h3 := hlarge i hi
    rw [h2, map_add] at h3
    have h4 := abs_add_le (φ i (ind (G i ∩ U))) (φ i (ind (G i \ U)))
    have h5 := hU i (hJ hi) (G i ∩ U) inter_subset_right
    linarith
  · simp only [δ]
    linarith
  · intro n hn F hF
    have h2 : ind F = ind (F ∩ U) + ind (F \ U) := by
      rw [← ind_union disjoint_sdiff_inter.symm, inter_union_sdiff]
    have h3 := hU n hn.1.1 (F ∩ U) inter_subset_right
    have h4 := hn.1.2 (F \ U) fun x hx ↦ ((hF hx.1).resolve_left hx.2).1
    rw [h2, map_add]
    exact (abs_add_le _ _).trans (add_le_add h3 h4)

/-- **Main step of Grothendieck's theorem.** A bounded sequence of functionals which attains all
finite sign patterns at sequences with a common bound is not pointwise null. -/
theorem not_pointwise_null {φ : ℕ → (ℕ →ᵇ ℝ) →L[ℝ] ℝ} {M C : ℝ} (hM : 0 < M) (hC : 0 < C)
    (hφ : ∀ n, ‖φ n‖ ≤ M) (hpat : ∀ ε : ℕ → Bool, ∀ I : Finset ℕ, ∃ f : ℕ →ᵇ ℝ,
      (∀ k, |f k| ≤ C) ∧ ∀ i ∈ I, φ i f = sg (ε i)) :
    ¬ ∀ f, Tendsto (fun n ↦ φ n f) atTop (𝓝 0) := by
  intro hnull
  let γ := 1 / (8 * M * C ^ 2)
  have hγ : 0 < γ := by positivity
  let ε := γ / 8
  have hε : 0 < ε := by positivity
  have hlarge (N : Set ℕ) (hN : N.Infinite) (Q : ℕ) :
      ∃ (J : Finset ℕ) (G : ℕ → Set ℕ), (J : Set ℕ) ⊆ N ∧ Q ≤ J.card ∧
      (J : Set ℕ).PairwiseDisjoint G ∧ ∀ i ∈ J, 4 * ε ≤ |φ i (ind (G i))| := by
    have h1 : 4 * ε = γ / 2 := by simp only [ε]; ring
    rw [h1]
    refine exists_many_large hM hγ hφ (fun I ↦ ?_) hN Q
    obtain ⟨G, hG, h2⟩ := exists_disjoint_large hM hC hφ hpat I
    refine ⟨G, hG, ?_⟩
    simp only [γ]
    rw [one_div, inv_mul_le_iff₀ (by positivity)]
    exact h2
  have h0 : Good φ ε univ ∅ := ⟨infinite_univ, 0, hε, fun n _ G hG ↦ by
    rw [subset_empty_iff.1 hG, ind_empty, map_zero, abs_zero]⟩
  let St := {p : Set ℕ × Set ℕ // Good φ ε p.1 p.2}
  choose i hi E hdisj hval N' hlt hgood using fun p : St ↦ p.property.exists_step hφ hlarge
  let s : ℕ → St := fun k ↦ Nat.rec ⟨(univ, ∅), h0⟩ (fun _ p ↦ ⟨(N' p, p.val.2 ∪ E p), hgood p⟩) k
  have hs (k) : (s (k + 1)).val = (N' (s k), (s k).val.2 ∪ E (s k)) := rfl
  have hsub {j k : ℕ} (hjk : j < k) : E (s j) ⊆ (s k).val.2 := by
    have hmono : Monotone fun k ↦ (s k).val.2 := monotone_nat_of_le_succ fun k ↦ by
      rw [hs]
      exact subset_union_left
    have h1 : E (s j) ⊆ (s (j + 1)).val.2 := by
      rw [hs]
      exact subset_union_right
    exact h1.trans (hmono (Nat.succ_le_of_lt hjk))
  have hE : Pairwise fun j k ↦ Disjoint (E (s j)) (E (s k)) := fun j k hjk ↦ by
    rcases lt_or_gt_of_ne hjk with h | h
    · exact (hdisj (s k)).mono_left (hsub h)
    · exact ((hdisj (s j)).mono_left (hsub h)).symm
  have himono : StrictMono fun k ↦ i (s k) := strictMono_nat_of_lt_succ fun k ↦ by
    refine hlt (s k) _ ?_
    have := hi (s (k + 1))
    rwa [hs] at this
  obtain ⟨A, hA⟩ := exists_hump (fun k ↦ φ (i (s k))) hE (fun _ ↦ 2 * ε) hε fun F ↦ by
    refine ⟨F.sup id + 1, fun k hk ↦ ?_⟩
    obtain ⟨-, τ, hτ, h1⟩ := (s k).property
    have h2 := h1 (i (s k)) (hi (s k)) (join (fun k ↦ E (s k)) F) (iUnion₂_subset fun j hj ↦
      hsub ((Nat.lt_succ_of_le (Finset.le_sup (f := id) (Finset.mem_coe.1 hj))).trans_le hk))
    have h3 := hval (s k)
    linarith
  obtain ⟨m, hm⟩ := ((Metric.tendsto_atTop.1 (hnull (ind A))) ε hε)
  obtain ⟨k, hk, h1⟩ := hA m
  have h2 := hm (i (s k)) (hk.trans himono.le_apply)
  rw [Real.dist_0_eq_abs] at h2
  linarith

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
