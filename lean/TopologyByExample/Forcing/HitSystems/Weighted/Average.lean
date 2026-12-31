/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Mixture
public import TopologyByExample.Forcing.MeasuredQSet.Params

/-!
# Averaging masses at the nodes of a tree

The approximate average of finitely many masses can be chosen with support in the union
of their supports. Use it at each node with an error proportional to the difference between
the successive tolerances. If the parent passes a test, the good children then occupy enough
of the labels to allow thinning with a loss of one unit in the exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows CreatureQSet MeasuredQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c F : ZFSet.{u}}
  {ι : Type*} {s : Finset ι} {f : ι → ZFSet.{u}} {ε : ℝ}

open Classical in
private theorem prob_atoms (hF : F ∈ masses V) {A : Finset ZFSet.{u}}
    (hA : ∀ x ∈ support F, x ∈ A) (P : ZFSet.{u} → Prop) :
    (∑ x ∈ A, if P x then prob F (· = x) else 0) = prob F P := by
  classical
  rw [← Finset.sum_filter]
  simp_rw [prob_sum hF]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun z hz ↦ ?_
  have hx := hA _ (support_fst hF ((Set.Finite.mem_toFinset _).mp hz))
  by_cases hp : P (fst z)
  · rw [Finset.sum_eq_single_of_mem (fst z) (Finset.mem_filter.mpr ⟨hx, hp⟩)]
    · simp [hp]
    · exact fun _ _ h ↦ ite_eq_right h.symm
  · rw [ite_eq_right hp]
    refine Finset.sum_eq_zero fun x hx' ↦ ite_eq_right ?_
    exact fun he ↦ hp (he.symm ▸ (Finset.mem_filter.mp hx').2)

/-- A mass approximating the average uniformly on all events, with no new support points. -/
theorem exists_average (hs : s.Nonempty) (hf : ∀ i ∈ s, f i ∈ masses V) (he : 0 < ε) :
    ∃ G ∈ masses V, (∀ x ∈ support G, ∃ i ∈ s, x ∈ support (f i)) ∧
      ∀ P : ZFSet.{u} → Prop, (∑ i ∈ s, prob (f i) P) ≤ (prob G P + ε) * s.card := by
  classical
  let S : Set ZFSet.{u} := ⋃ i ∈ (s : Set ι), {x | x ∈ support (f i)}
  have hS : S.Finite := s.finite_toSet.biUnion fun i hi ↦
    (mem_finSets.mp (support_mem (hf i hi))).2
  let A := hS.toFinset
  have hA (x) : x ∈ A ↔ ∃ i ∈ s, x ∈ support (f i) := by
    simp [A, S]
  have hAW (x) (hx : x ∈ A) : x ∈ aleph1In V := by
    obtain ⟨i, hi, hx⟩ := (hA x).mp hx
    exact (mem_finSets.mp (support_mem (hf _ hi))).1 hx
  have hne : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
  let w (x : ZFSet.{u}) := (∑ i ∈ s, prob (f i) (· = x)) / (s.card : ℝ)
  have hw (x) : 0 ≤ w x := div_nonneg
    (Finset.sum_nonneg fun _ _ ↦ prob_nonneg _ _) hne.le
  have hw' (P : ZFSet.{u} → Prop) :
      (∑ x ∈ A, if P x then w x else 0) = (∑ i ∈ s, prob (f i) P) / (s.card : ℝ) := by
    rw [← Finset.sum_filter]
    unfold w
    simp only [div_eq_mul_inv, ← Finset.sum_mul]
    rw [Finset.sum_comm]
    refine congrArg (· * (s.card : ℝ)⁻¹) (Finset.sum_congr rfl fun i hi ↦ ?_)
    rw [Finset.sum_filter]
    exact prob_atoms (hf i hi) (fun x hx ↦ (hA x).mpr ⟨i, hi, hx⟩) P
  have hsum : ∑ x ∈ A, w x ≤ 1 := by
    have hu := hw' (fun _ ↦ True)
    simp only [ite_true] at hu
    rw [hu, div_le_one hne]
    exact (Finset.sum_le_sum fun i hi ↦ prob_le_one (hf _ hi) _).trans (by simp)
  obtain ⟨i, hi⟩ := hs
  obtain ⟨z, hz⟩ := (mem_masses.mp (hf i hi)).2.2
  have hzA := (hA _).mpr ⟨i, hi, support_fst (hf i hi) hz⟩
  obtain ⟨G, hG, hGs, hGm⟩ := exists_mixture hAW (hAW _ hzA) w (fun _ _ ↦ hw _) hsum he
  refine ⟨G, hG, fun x hx ↦ (hA x).mp ?_, fun P ↦ (div_le_iff₀ hne).mp ?_⟩
  · rcases hGs x hx with rfl | h
    exacts [hzA, h.1]
  · rw [← hw']
    exact hGm P

/-- Allowed proportion of misses at level `j`, at final tolerance `t`. -/
@[expose] noncomputable def tolerance (t : ℝ) (j : ℕ) := t - t / 2 ^ (j + 1)

/-- The approximation error for one averaging at level `j`. -/
@[expose] noncomputable def loss (t : ℝ) (j : ℕ) := t / 2 ^ (j + 3)

theorem loss_pos {t : ℝ} (ht : 0 < t) (j : ℕ) : 0 < loss t j := by unfold loss; positivity

theorem tolerance_le {t : ℝ} (ht : 0 < t) (j : ℕ) : tolerance t j ≤ t :=
  sub_le_self _ (by positivity)

theorem half_le_tolerance {t : ℝ} (ht : 0 < t) (j : ℕ) : t / 2 ≤ tolerance t j := by
  have h : t / 2 ^ (j + 1) ≤ t / 2 := div_le_div_of_nonneg_left ht.le (by norm_num)
    (by rw [pow_succ]; linarith [show (1 : ℝ) ≤ 2 ^ j from one_le_pow₀ (by norm_num)])
  unfold tolerance
  linarith

private theorem tolerance_step (t : ℝ) (j : ℕ) :
    tolerance t (j + 1) = tolerance t j + 2 * loss t j := by
  simp only [tolerance, loss, pow_succ]
  field_simp
  ring

open Classical in
/-- If the averaged mass passes a test, enough children pass at the next tolerance. -/
theorem many_good {t : ℝ} (ht : 0 < t) {j : ℕ} (hj : 1 ≤ j) (P : ZFSet.{u} → Prop)
    (h : (∑ i ∈ s, prob (f i) P) ≤ (tolerance t j + loss t j) * s.card) :
    s.card ≤ 16 * Num.C j * (s.filter fun i ↦ prob (f i) P ≤ tolerance t (j + 1)).card := by
  classical
  let A := s.filter fun i ↦ prob (f i) P ≤ tolerance t (j + 1)
  have hsum : tolerance t (j + 1) * s.card ≤ (∑ i ∈ s, prob (f i) P) + t * A.card := by
    calc
      _ = ∑ _i ∈ s, tolerance t (j + 1) := by simp [mul_comm]
      _ ≤ ∑ i ∈ s, (prob (f i) P + if prob (f i) P ≤ tolerance t (j + 1) then t else 0) :=
        Finset.sum_le_sum fun i _ ↦ by
          split
          · exact (tolerance_le ht _).trans (le_add_of_nonneg_left (prob_nonneg _ _))
          · exact (le_of_not_ge ‹_›).trans (by simp)
      _ = _ := by
        rw [Finset.sum_add_distrib, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul,
          mul_comm (A.card : ℝ)]
  have hbound : loss t j * s.card ≤ t * A.card := by
    rw [tolerance_step] at hsum
    linarith
  have hc : (s.card : ℝ) ≤ 2 ^ (j + 3) * (A.card : ℝ) := by
    unfold loss at hbound
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)] at hbound
    exact le_of_mul_le_mul_left (by linarith) ht
  have hpow : 2 ^ (j + 3) ≤ 16 * Num.C j := by
    rw [pow_succ]
    have := (fit_C hj).two_pow_le
    omega
  exact (show s.card ≤ 2 ^ (j + 3) * A.card by exact_mod_cast hc).trans
    (Nat.mul_le_mul_right _ hpow)

/-- The average over a whole level. The bound `b` on its size fixes one precision for all
conditions under consideration. -/
theorem exists_aggregate (hs : s.Nonempty) (hf : ∀ i ∈ s, f i ∈ masses V) {b : ℕ}
    (hb : s.card ≤ b) (k : ℕ) :
    ∃ G ∈ masses V, (∀ x ∈ support G, ∃ i ∈ s, x ∈ support (f i)) ∧
      ∀ E, Heavy (4 * b * (k + 1) - 1) G E → ∀ i ∈ s,
        prob (f i) (· ∉ E) ≤ 1 / ((k : ℝ) + 1) / 2 := by
  have hb0 := hs.card_pos.trans_le hb
  let j := 4 * b * (k + 1)
  have hj : 0 < j := by unfold j; positivity
  let ε : ℝ := 1 / j
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨G, hG, hGs, hGm⟩ := exists_average hs hf he
  refine ⟨G, hG, hGs, fun E hE i hi ↦ ?_⟩
  have hp : prob G (· ∉ E) ≤ ε := by
    have h := hE.2
    rw [Nat.sub_add_cancel hj] at h
    simpa [ε] using (prob_le_ratio_iff (P := (· ∉ E)) (a := 1) hG hj).mpr (by simpa)
  calc
    _ ≤ ∑ a ∈ s, prob (f a) (· ∉ E) :=
      Finset.single_le_sum (f := fun a ↦ prob (f a) (· ∉ E)) (fun _ _ ↦ prob_nonneg _ _) hi
    _ ≤ (prob G (· ∉ E) + ε) * s.card := hGm _
    _ ≤ (ε + ε) * b := mul_le_mul (add_le_add_left hp _) (by exact_mod_cast hb)
      (Nat.cast_nonneg _) (by positivity)
    _ = _ := by unfold ε j; push_cast; field_simp; ring

end TopologyByExample.Forcing.SubOstaszewski.Weighted
