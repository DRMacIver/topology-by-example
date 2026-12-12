/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Bridge
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Models
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Primitive functionals on singular chains

The first positive degree of nonzero homology carries a functional that is primitive
with respect to any graded chain multiplication with a unit on homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X : Type} [Field K] [TopologicalSpace X]

private theorem part_part_same (n : ℕ) (x : Total K X) : part n (part n x) = part n x := by
  simp [part]

private theorem part_part_ne {m n : ℕ} (h : m ≠ n) (x : Total K X) :
    part n (part m x) = 0 := by
  simp [part, proj_inc_of_ne h]

private theorem bd_part_of_bd_eq_zero (x : Total K X) (hx : bd x = 0) (n : ℕ) :
    bd (part n x) = 0 := by
  cases n with
  | zero => simp [part]
  | succ n => rw [← part_bd, hx, map_zero]

private theorem part_parity' (n : ℕ) (x : Total K X) :
    part n (parity x) = (-1 : K) ^ n • part n x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb, smul_add]
  | smul r a ha => simp [ha, smul_comm r]
  | single m f =>
    by_cases h : m = n
    · subst m
      simp [parity_gen]
    · simp [parity_gen, part_gen_of_ne h]

/-- A functional in the first nonzero positive homology degree is primitive for any graded
chain multiplication that has a two-sided unit on homology. -/
theorem primitive [PathConnectedSpace X] (k : ℕ) (hk : 0 < k)
    (hne : Nontrivial (SingularHomology K X k))
    (hmin : ∀ i, 0 < i → i < k → Subsingleton (SingularHomology K X i))
    (M : Total K X →ₗ[K] Total K X →ₗ[K] Total K X)
    (hd : ∀ x y, bd (M x y) = diff M x y)
    (hg : ∀ m n x y, part m x = x → part n y = y → part (m + n) (M x y) = M x y)
    (e : Total K X) (he : aug e = 1) (he0 : part 0 e = e)
    (hl : ∀ x, bd x = 0 → hc k (M e x) = hc k x)
    (hr : ∀ x, bd x = 0 → hc k (M x e) = hc k x) :
    ∃ (a : Total K X →ₗ[K] K) (z : Total K X),
      (∀ x, a (bd x) = 0) ∧ (∀ x, a (parity x) = (-1 : K) ^ k * a x) ∧
      bd z = 0 ∧ part k z = z ∧ a z = 1 ∧
      ∀ x y, bd x = 0 → bd y = 0 → a (M x y) = a x * aug y + aug x * a y := by
  classical
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology K X k)
  obtain ⟨f, hf⟩ := Module.Projective.exists_dual_eq_one K hv
  let a := f.comp (hc k)
  have habd (x : Total K X) : a (bd x) = 0 := by simp [a]
  have hak (x : Total K X) : a (part k x) = a x :=
    congrArg f (hc_inc_proj k x)
  have haoff {i : ℕ} (hi : i ≠ k) (x : Total K X) : a (part i x) = 0 := by
    rw [← hak (part i x), part_part_ne hi, map_zero]
  refine ⟨a, rep k v, habd, ?_, bd_rep k v, inc_proj_rep k v, ?_, ?_⟩
  · intro x
    rw [← hak (parity x), part_parity', map_smul, hak, smul_eq_mul]
  · change f (hc k (rep k v)) = 1
    rwa [hc_rep]
  have hleft (u y : Total K X) (hy : bd y = 0) : a (M (bd u) y) = 0 := by
    have h := hd u y
    rw [diff_apply, hy, map_zero, add_zero] at h
    rw [← h, habd]
  have hright (x u : Total K X) (hx : bd x = 0) : a (M x (bd u)) = 0 := by
    have hpar : bd (parity x) = 0 := by
      simpa [hx] using (parity_bd x).symm
    have h : bd (M (parity x) u) = M x (bd u) := by
      simpa [diff_apply, hpar] using hd (parity x) u
    rw [← h, habd]
  have hzero (x : Total K X) : ∃ b, part 0 x - aug x • e = bd b := by
    let c := part 0 x - aug x • e
    have hc0 : part 0 c = c := by simp [c, part_part_same, he0]
    have hb : bd c = 0 := by
      rw [← hc0]
      simp [part]
    have haug : aug c = 0 := by simp [c, he, smul_eq_mul]
    have hh := (aug_hc_zero c).mp haug
    obtain ⟨b, hb'⟩ := rep_hc 0 c hb hc0
    exact ⟨b, by simpa [hh] using hb'⟩
  have hunit_left (x y : Total K X) (hy : bd y = 0) :
      a (M (part 0 x) y) = aug x * a y := by
    obtain ⟨b, hb⟩ := hzero x
    have h := hleft b y hy
    rw [← hb] at h
    have hu : a (M e y) = a y := congrArg f (hl y hy)
    simpa [LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul, hu, sub_eq_zero] using h
  have hunit_right (x y : Total K X) (hx : bd x = 0) :
      a (M x (part 0 y)) = a x * aug y := by
    obtain ⟨b, hb⟩ := hzero y
    have h := hright x b hx
    rw [← hb] at h
    have hu : a (M x e) = a x := congrArg f (hr x hx)
    simpa [smul_eq_mul, hu, sub_eq_zero, mul_comm] using h
  intro x y hx hy
  have hpair (i j : ℕ) :
      a (M (part i x) (part j y)) =
        (if i = 0 then aug x * a (part j y) else 0) +
          (if j = 0 then a (part i x) * aug y else 0) := by
    by_cases hi : i = 0
    · subst i
      rw [hunit_left x (part j y) (bd_part_of_bd_eq_zero y hy j)]
      simp [haoff (by omega : 0 ≠ k)]
    · by_cases hj : j = 0
      · subst j
        simp [hi, hunit_right (part i x) y (bd_part_of_bd_eq_zero x hx i)]
      · simp only [hi, hj, ite_false, add_zero]
        by_cases hdeg : i + j = k
        · have hsmall : hc i (part i x) = 0 :=
            @Subsingleton.elim _ (hmin i (by omega) (by omega)) _ _
          obtain ⟨b, hb⟩ := rep_hc i (part i x) (bd_part_of_bd_eq_zero x hx i)
            (part_part_same i x)
          have hbx : part i x = bd b := by simpa [hsmall] using hb
          rw [hbx, hleft _ _ (bd_part_of_bd_eq_zero y hy j)]
        · rw [← hg i j _ _ (part_part_same i x) (part_part_same j y), haoff hdeg]
  obtain ⟨S, hS⟩ := sum_parts x
  obtain ⟨T, hT⟩ := sum_parts y
  have hs : ∑ i ∈ insert 0 S, part i x = x := hS _ (Finset.subset_insert _ _)
  have ht : ∑ j ∈ insert 0 T, part j y = y := hT _ (Finset.subset_insert _ _)
  have haX : ∑ i ∈ insert 0 S, a (part i x) = a x := by rw [← map_sum, hs]
  have haY : ∑ j ∈ insert 0 T, a (part j y) = a y := by rw [← map_sum, ht]
  have hsum (i : ℕ) :
      (∑ j ∈ insert 0 T, if i = 0 then aug x * a (part j y) else 0) =
        if i = 0 then aug x * a y else 0 := by
    by_cases h : i = 0 <;> simp [h, ← Finset.mul_sum, haY]
  calc
    a (M x y) = ∑ i ∈ insert 0 S, ∑ j ∈ insert 0 T, a (M (part i x) (part j y)) := by
      conv_lhs => rw [← hs, ← ht]
      simp only [map_sum, LinearMap.coe_sum, Finset.sum_apply]
      rw [Finset.sum_comm]
    _ = a x * aug y + aug x * a y := by
      simp only [hpair, Finset.sum_add_distrib, hsum, Finset.sum_ite_eq', Finset.mem_insert,
        true_or, ite_true, ← Finset.sum_mul, haX]
      rw [add_comm]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
