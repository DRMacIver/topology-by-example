/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Data.Set.Card
public import Mathlib.Topology.UniformSpace.Pi
public import Mathlib.Topology.UniformSpace.Real
import TopologyByExample.OpenProblems.Resolved.RealScale
import TopologyByExample.OpenProblems.Resolved.SectionTower
import Mathlib.Tactic

/-!
# A uniform automorphism which exchanges sparse vectors and coordinate subspaces

For every `l` there is a uniform automorphism `Θ` of the space of real vectors of length `3 ^ l + 1`
with the following properties for `1 ≤ m ≤ l`. If at most `3 ^ (l - m)` coordinates of `u` exceed
`1 / m` in absolute value, then the coordinates of `Θ u` with an index `≥ 2 * 3 ^ (l - m)` do not
exceed `1 / m`. If `m < l` and the coordinates of `Θ u` with an index `≥ 2 * 3 ^ (l - m - 1)` do not
exceed `1 / (m + 1)`, then at most `3 ^ (l - m)` coordinates of `u` exceed `1 / m`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SparseCoordinates

open SparseShrink MomentProjection SectionTower

/-- The number of nonzero coordinates allowed at a step. -/
private def a (k : ℕ) : ℕ := 3 ^ k / 3

private theorem a_succ (k : ℕ) : a (k + 1) = 3 ^ k := by
  rw [a, pow_succ, Nat.mul_div_cancel _ (by norm_num)]

private theorem three_mul_a_le (k : ℕ) : 3 * a k ≤ 3 ^ k := Nat.mul_div_le _ _

private theorem a_mono : Monotone a := fun _ _ h ↦
  Nat.div_le_div_right (Nat.pow_le_pow_right (by norm_num) h)

private theorem two_mul_a_le {k l : ℕ} (h : k ≤ l) : 2 * a k ≤ 3 ^ l := by
  have h1 := three_mul_a_le k
  have h2 : 3 ^ k ≤ 3 ^ l := Nat.pow_le_pow_right (by norm_num) h
  omega

private theorem exists_tower (l : ℕ) : ∃ T : Tower (3 ^ l + 1), T.l = l ∧
    (∀ k ≤ l, T.d k = 2 * a k) ∧ (∀ k ≤ l, ∀ u ∈ Sparse _ (a k), T.σ k u = u) ∧
    ∀ k ≤ l, ∀ u, T.σ k u ∈ Sparse _ (3 ^ k) := by
  have h : ∀ k, ∃ σ : (Fin (3 ^ l + 1) → ℝ) → Fin (3 ^ l + 1) → ℝ, k ≤ l →
      (∃ K, LipschitzWith K σ) ∧ (∀ u, σ (proj (2 * a k) u) = σ u) ∧
      (∀ u, proj (2 * a k) (σ u) = proj (2 * a k) u) ∧
      (∀ u ∈ Sparse _ (a k), σ u = u) ∧ ∀ u, σ u ∈ Sparse _ (3 ^ k) := fun k ↦ by
    by_cases hk : k ≤ l
    · obtain ⟨σ, h1, h2, h3, h4, h5⟩ := exists_section (N := 3 ^ l + 1) (a := a k) le_rfl
        ((two_mul_a_le hk).trans (Nat.le_succ _))
      refine ⟨σ, fun _ ↦ ⟨h1, h2, h3, h4, fun u ↦ sparse_mono ?_ (h5 u)⟩⟩
      have := three_mul_a_le k
      omega
    · exact ⟨id, fun h ↦ (hk h).elim⟩
  choose σ hσ using h
  have hd : ∀ k ≤ l, (if k ≤ l then 2 * a k else 3 ^ l + 1) = 2 * a k := fun k hk ↦
    ite_eq_left hk
  refine ⟨⟨l, fun k ↦ if k ≤ l then 2 * a k else 3 ^ l + 1, σ, fun j k hjk ↦ ?_, ?_, ?_,
    fun k hk ↦ (hσ k hk).1, fun k hk u ↦ ?_, fun k hk u ↦ ?_⟩, rfl, hd,
    fun k hk ↦ (hσ k hk).2.2.2.1, fun k hk ↦ (hσ k hk).2.2.2.2⟩
  · beta_reduce
    by_cases hk : k ≤ l
    · rw [hd k hk, hd j (hjk.trans hk)]
      exact Nat.mul_le_mul_left 2 (a_mono hjk)
    · rw [ite_eq_right hk]
      split_ifs with hj
      · exact (two_mul_a_le hj).trans (Nat.le_succ _)
      · exact le_rfl
  · rw [hd 0 (Nat.zero_le l)]
    rfl
  · rw [ite_eq_right (by omega)]
  · rw [hd k hk]
    exact (hσ k hk).2.1 u
  · rw [hd k hk]
    exact (hσ k hk).2.2.1 u

private theorem exists_lipschitz_block (l : ℕ) :
    ∃ (Φ : (Fin (3 ^ l + 1) → ℝ) ≃ (Fin (3 ^ l + 1) → ℝ)) (L : ℝ), 1 ≤ L ∧
      UniformContinuous Φ ∧ UniformContinuous Φ.symm ∧ ∀ u, ∀ k ≤ l, ∀ ε, 0 ≤ ε →
        ({i | ε < |u i|}.encard ≤ a k → ∀ i, 2 * a k ≤ i.val → |Φ u i| ≤ L * ε) ∧
        ((∀ i, 2 * a k ≤ i.val → |Φ u i| ≤ ε) → {i | L * ε < |u i|}.encard ≤ (3 ^ k : ℕ)) := by
  obtain ⟨T, hTl, hd, hfix, hsp⟩ := exists_tower l
  obtain ⟨K, hK⟩ := T.exists_lipschitz_toFun
  obtain ⟨K', hK'⟩ := T.exists_lipschitz_invFun
  have h0 : (0 : ℝ) ≤ K := K.coe_nonneg
  have h0' : (0 : ℝ) ≤ K' := K'.coe_nonneg
  refine ⟨⟨T.toFun, T.invFun, T.invFun_toFun, T.toFun_invFun⟩, 1 + K + K', by linarith,
    hK.uniformContinuous, hK'.uniformContinuous, fun u k hk ε hε ↦ ⟨fun h i hi ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨z, hz, huz⟩ := exists_sparse hε h
    have h1 : T.toFun z i = 0 := T.toFun_eq_zero (k := k) (fun j hkj hj ↦
      hfix j (hj.trans_eq hTl) z (sparse_mono (a_mono hkj) hz)) (by rwa [hd k hk])
    have h2 := hK.dist_le_mul u z
    rw [dist_eq_norm, dist_eq_norm] at h2
    have h3 := norm_le_pi_norm (T.toFun u - T.toFun z) i
    rw [Pi.sub_apply, h1, sub_zero, Real.norm_eq_abs] at h3
    refine (h3.trans h2).trans ?_
    nlinarith
  · let w : Fin (3 ^ l + 1) → ℝ := fun i ↦ if 2 * a k ≤ i.val then 0 else T.toFun u i
    have h1 : ‖T.toFun u - w‖ ≤ ε := (pi_norm_le_iff_of_nonneg hε).2 fun i ↦ by
      rw [Pi.sub_apply]
      by_cases hi : 2 * a k ≤ i.val
      · simp only [w, hi, ite_true, sub_zero]
        exact h i hi
      · simp only [w, hi, ite_false, sub_self, norm_zero]
        exact hε
    have h2 : T.σ k (T.invFun w) = T.invFun w := by
      refine T.σ_eq_self (fun j hj u ↦ ?_) (hk.trans_eq hTl.symm) fun i hi ↦ ?_
      · refine hfix _ (by omega) _ ?_
        rw [a_succ]
        exact hsp j (by omega) u
      · rw [T.toFun_invFun]
        exact ite_eq_left (by rwa [hd k hk] at hi)
    have h3 := hK'.dist_le_mul (T.toFun u) w
    rw [T.invFun_toFun, dist_eq_norm, dist_eq_norm] at h3
    have h4 := hsp k hk (T.invFun w)
    rw [h2] at h4
    refine encard_lt_abs_le h4 (h3.trans ?_)
    nlinarith [norm_nonneg (T.toFun u - w)]

/-- A uniform automorphism which exchanges approximately sparse vectors and vectors which are
approximately supported on the first coordinates. -/
theorem exists_block (l : ℕ) :
    ∃ Θ : (Fin (3 ^ l + 1) → ℝ) ≃ (Fin (3 ^ l + 1) → ℝ),
      UniformContinuous Θ ∧ UniformContinuous Θ.symm ∧ ∀ u, ∀ m : ℕ, 1 ≤ m → m ≤ l →
        ({i | 1 / (m : ℝ) < |u i|}.encard ≤ (3 ^ (l - m) : ℕ) →
          ∀ i, 2 * 3 ^ (l - m) ≤ i.val → |Θ u i| ≤ 1 / m) ∧
        (m + 1 ≤ l → (∀ i, 2 * 3 ^ (l - (m + 1)) ≤ i.val → |Θ u i| ≤ 1 / (m + 1)) →
          {i | 1 / (m : ℝ) < |u i|}.encard ≤ (3 ^ (l - m) : ℕ)) := by
  obtain ⟨Φ, L, hL, hΦ, hΦ', h⟩ := exists_lipschitz_block l
  obtain ⟨p, hp, hp', habs, hpos, hdec⟩ := RealScale.exists_scale (L * L) l
  have hL0 : 0 < L := by linarith
  let P : (Fin (3 ^ l + 1) → ℝ) ≃ (Fin (3 ^ l + 1) → ℝ) := Equiv.piCongrRight fun _ ↦ p
  let q : ℝ ≃ ℝ := ⟨fun x ↦ L⁻¹ * x, fun x ↦ L * x, fun x ↦ mul_inv_cancel_left₀ hL0.ne' x,
    fun x ↦ inv_mul_cancel_left₀ hL0.ne' x⟩
  let M : (Fin (3 ^ l + 1) → ℝ) ≃ (Fin (3 ^ l + 1) → ℝ) := Equiv.piCongrRight fun _ ↦ q
  have hcoord : ∀ q : ℝ ≃ ℝ, UniformContinuous q →
      UniformContinuous (Equiv.piCongrRight fun _ : Fin (3 ^ l + 1) ↦ q) := fun q hq ↦
    uniformContinuous_pi.2 fun i ↦ hq.comp (Pi.uniformContinuous_proj _ i)
  have hmul : ∀ c : ℝ, UniformContinuous fun x : ℝ ↦ c * x := fun c ↦
    Real.uniformContinuous_const_mul
  have hsymm : ∀ q : ℝ ≃ ℝ, (Equiv.piCongrRight fun _ : Fin (3 ^ l + 1) ↦ q).symm =
      Equiv.piCongrRight fun _ ↦ q.symm := fun q ↦ rfl
  have hM : UniformContinuous M := hcoord _ (hmul _)
  have hM' : UniformContinuous M.symm := hsymm q ▸ hcoord q.symm (hmul _)
  let Θ := P.trans (Φ.trans (M.trans P.symm))
  have hΘ : ∀ u i, p (Θ u i) = L⁻¹ * Φ (P u) i := fun u i ↦ p.apply_symm_apply _
  have hiff : ∀ u i ε, |Θ u i| ≤ ε ↔ |Φ (P u) i| ≤ L * p ε := fun u i ε ↦ by
    rw [← habs, hΘ, abs_mul, abs_of_pos (inv_pos.2 hL0), inv_mul_le_iff₀ hL0]
  have hset : ∀ (u : Fin (3 ^ l + 1) → ℝ) ε, {i | ε < |u i|} = {i | p ε < |P u i|} :=
    fun u ε ↦ by
      ext i
      exact not_le.symm.trans ((not_congr (habs (u i) ε).symm).trans not_le)
  refine ⟨Θ, (hsymm p ▸ hcoord _ hp').comp (hM.comp (hΦ.comp (hcoord p hp))),
    (hsymm p ▸ hcoord _ hp').comp (hΦ'.comp (hM'.comp (hcoord p hp))), fun u m hm hml ↦
    ⟨fun hu i hi ↦ ?_, fun hml' hu ↦ ?_⟩⟩
  · have hk : a (l - m + 1) = 3 ^ (l - m) := a_succ _
    have hm0 : (0 : ℝ) < 1 / m := by
      have : (1 : ℝ) ≤ m := by exact_mod_cast hm
      positivity
    rw [hset] at hu
    exact (hiff u i _).2 ((h (P u) (l - m + 1) (by omega) _ (hpos _ hm0).le).1
      (by rwa [hk]) i (by rwa [hk]))
  · have hk : a (l - m) = 3 ^ (l - (m + 1)) := by
      rw [show l - m = l - (m + 1) + 1 by omega, a_succ]
    have hm0 : (0 : ℝ) < 1 / (m + 1) := by positivity
    have h1 := (h (P u) (l - m) (by omega) (L * p (1 / (m + 1)))
      (mul_nonneg hL0.le (hpos _ hm0).le)).2 fun i hi ↦ (hiff u i _).1 (hu i (by rwa [hk] at hi))
    rw [hset]
    refine (encard_le_encard fun i hi ↦ ?_).trans h1
    have h2 : p (1 / m) < |P u i| := hi
    have h3 := hdec m hm hml
    rw [mul_assoc] at h3
    exact h3.trans_lt h2

end TopologyByExample.OpenProblems.Resolved.SparseCoordinates

end
