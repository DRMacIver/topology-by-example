/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Total

/-!
# Boundary and parity on total singular chains

Elementary identities for the total differential, degree projections and pushforwards.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


theorem ext_proj {x y : Total K X} (h : ∀ n, proj n x = proj n y) : x = y := by
  have he (n : ℕ) (f : C(Delta n, X)) (a : Total K X) :
      proj n a f = a ⟨n, f⟩ := by
    induction a using total_induction with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | single m g =>
      by_cases hm : m = n
      · subst m
        classical
        by_cases e : f = g
        · subst g; simp [gen, proj]
        · rw [proj_gen]
          simp [gen, Finsupp.single_eq_of_ne e, e]
      · rw [proj_gen_of_ne hm]
        simp [gen, hm]
  ext ⟨n, f⟩
  rw [← he, ← he, h n]

@[simp] theorem bd_bd (x : Total K X) : bd (bd x) = 0 := by
  apply ext_proj
  intro n
  simpa only [proj_bd, map_zero] using
    (show concreteBoundary K X n (concreteBoundary K X (n + 1) (proj (n + 2) x)) = 0 from
      LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary K X n) _)

@[simp] theorem bd_push (f : C(X, Y)) (x : Total K X) : bd (push f x) = push f (bd x) := by
  apply ext_proj
  intro n
  simp only [proj_bd, proj_push]
  exact LinearMap.congr_fun (concreteBoundary_comp_mapChain K f n) _

@[simp] theorem parity_inc (n : ℕ) (x : ConcreteChain K X n) :
    parity (inc n x) = (-1 : K)^n • inc n x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb, smul_add]
  | single a r => rw [inc_single, map_smul, parity_gen, smul_comm]

@[simp] theorem parity_bd (x : Total K X) : parity (bd x) = -bd (parity x) := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_comm]
  | smul r a ha => simp [ha]
  | single m g =>
    cases m with
    | zero => simp
    | succ n =>
      rw [parity_gen, map_smul, bd_gen_succ, parity_inc, pow_succ, mul_neg_one, neg_smul,
        neg_neg]

@[simp] theorem parity_parity (x : Total K X) : parity (parity x) = x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n f => simp [smul_smul, ← mul_pow]

@[simp] theorem parity_push (f : C(X, Y)) (x : Total K X) :
    parity (push f x) = push f (parity x) := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n g => simp

@[simp] theorem aug_bd (x : Total K X) : aug (bd x) = 0 := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n g =>
    match n with
    | 0 => simp
    | 1 => simp [Fin.sum_univ_two]
    | _ + 2 => simp

@[simp] theorem aug_push (f : C(X, Y)) (x : Total K X) : aug (push f x) = aug x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n g => simp

@[simp] theorem push_push (g : C(Y, Z)) (f : C(X, Y)) (x : Total K X) :
    push g (push f x) = push (g.comp f) x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n a => simp [ContinuousMap.comp_assoc]

@[simp] theorem push_id (x : Total K X) : push (ContinuousMap.id X) x = x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n a => simp

@[simp] theorem push_inc (n : ℕ) (f : C(X, Y)) (x : ConcreteChain K X n) :
    push f (inc n x) = inc n (concreteMapChain K f n x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r => simp

/-- Augmentation only sees the even part in degree zero. -/
theorem aug_parity (x : Total K X) : aug (parity x) = aug x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n f => cases n <;> simp

/-- The degree-`n` part, as a total chain. -/
def part (n : ℕ) : Total K X →ₗ[K] Total K X := (inc n).comp (proj n)

@[simp] theorem part_gen (n : ℕ) (f : C(Delta n, X)) :
    part n (gen f : Total K X) = gen f := by simp [part]

theorem part_gen_of_ne {n m : ℕ} (h : n ≠ m) (f : C(Delta n, X)) :
    part m (gen f : Total K X) = 0 := by simp [part, proj_gen_of_ne h]

@[simp] theorem part_push (n : ℕ) (f : C(X, Y)) (x : Total K X) :
    part n (push f x) = push f (part n x) := by simp [part]

theorem part_bd (n : ℕ) (x : Total K X) : part n (bd x) = bd (part (n + 1) x) := by
  simp [part]

@[simp] theorem aug_part_zero (x : Total K X) : aug (part 0 x) = aug x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single n g => cases n <;> simp [part_gen_of_ne]

@[simp] theorem aug_part_succ (n : ℕ) (x : Total K X) : aug (part (n + 1) x) = 0 := by
  simp only [part, LinearMap.comp_apply]
  generalize proj (n + 1) x = y
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | single a r => simp

theorem sum_parts (x : Total K X) :
    ∃ S : Finset ℕ, ∀ T : Finset ℕ, S ⊆ T → ∑ i ∈ T, part i x = x := by
  induction x using total_induction with
  | zero => exact ⟨∅, by simp⟩
  | add x y hx hy =>
    obtain ⟨s, hs⟩ := hx
    obtain ⟨t, ht⟩ := hy
    exact ⟨s ∪ t, fun u hu ↦ by
      rw [Finset.union_subset_iff] at hu
      simp [Finset.sum_add_distrib, hs u hu.1, ht u hu.2]⟩
  | smul r a ha =>
    obtain ⟨s, hs⟩ := ha
    exact ⟨s, fun u hu ↦ by simp [← Finset.smul_sum, hs u hu]⟩
  | single n f =>
    refine ⟨{n}, fun u hu ↦ ?_⟩
    rw [Finset.sum_eq_single_of_mem n (hu (by simp)), part_gen]
    exact fun m _ h ↦ part_gen_of_ne (Ne.symm h) f

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
