/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomologyLocalization
import all TopologyByExample.Theorems.HomologyLocalization
import TopologyByExample.Theorems.Consolidated.CWFirstHomology
import TopologyByExample.Spaces.CWPowerParity
import all TopologyByExample.Spaces.CWPowerParity
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
public import TopologyByExample.OpenProblems.Resolved.OddLefschetz
import Mathlib.RingTheory.IntegralClosure.Algebra.Basic

/-!
# Homeomorphisms act by signs on lines in rational homology

If the integral homology is finitely generated and a rational homology group is a line, the
image of the integral classes is a finitely generated group spanning the line, and it is
preserved by every homeomorphism. Hence a homeomorphism acts by one or minus one. If the
rational homology groups are lines in an odd number of degrees and vanish in the other
degrees, it follows that the Lefschetz number of a homeomorphism is odd.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open CWComplexes CWManifolds

variable {X : Type} [TopologicalSpace X]

/-- The rational class of an integral class. -/
private noncomputable def rational (n : ℕ) :
    SingularHomology ℤ X (n + 1) →ₗ[ℤ] SingularHomology ℚ X (n + 1) :=
  (((singularHomologySuccEquivConcrete ℚ X n).symm.toLinearMap.restrictScalars ℤ).comp
    (castHomology X n)).comp (singularHomologySuccEquivConcrete ℤ X n).toLinearMap

private theorem rational_map (f : C(X, X)) (n : ℕ) (x : SingularHomology ℤ X (n + 1)) :
    (singularHomologyMap ℚ f (n + 1)).hom (rational n x) =
      rational n ((singularHomologyMap ℤ f (n + 1)).hom x) := by
  obtain ⟨c, rfl⟩ := (singularHomologySuccEquivConcrete ℤ X n).symm.surjective x
  obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ c
  apply (singularHomologySuccEquivConcrete ℚ X n).injective
  have h1 : rational n ((singularHomologySuccEquivConcrete ℤ X n).symm
      (Submodule.Quotient.mk z)) = (singularHomologySuccEquivConcrete ℚ X n).symm
      (Submodule.Quotient.mk (castCycle X n z)) := by
    refine congrArg (singularHomologySuccEquivConcrete ℚ X n).symm ?_
    refine congrArg (castHomology X n) (LinearEquiv.apply_symm_apply _ _)
  rw [h1]
  refine (singularHomologySuccEquivConcrete_map ℚ f n (castCycle X n z)).trans ?_
  refine Eq.trans ?_ (LinearEquiv.apply_symm_apply _ _).symm
  refine Eq.trans ?_ (congrArg (castHomology X n)
    (singularHomologySuccEquivConcrete_map ℤ f n z).symm)
  exact congrArg Submodule.Quotient.mk (Subtype.ext (CWPower.map_rat f (n + 1) z.val).symm)

private theorem rational_span (n : ℕ) (y : SingularHomology ℚ X (n + 1)) :
    ∃ (k : ℤ) (x : SingularHomology ℤ X (n + 1)), k ≠ 0 ∧ k • y = rational n x := by
  have := localization X n
  obtain ⟨⟨c, s⟩, h⟩ := IsLocalizedModule.surj (Submonoid.pos ℤ) (castHomology X n)
    (singularHomologySuccEquivConcrete ℚ X n y)
  have hs : (0 : ℤ) < s.val := s.property
  refine ⟨s.val, (singularHomologySuccEquivConcrete ℤ X n).symm c, hs.ne', ?_⟩
  apply (singularHomologySuccEquivConcrete ℚ X n).injective
  refine (map_zsmul _ _ _).trans (Eq.trans h ?_)
  refine Eq.trans ?_ (LinearEquiv.apply_symm_apply _ _).symm
  exact congrArg (castHomology X n) (LinearEquiv.apply_symm_apply _ _).symm

/-- An endomorphism of a line is multiplication by its trace. -/
theorem eq_trace_smul {V : Type*} [AddCommGroup V] [Module ℚ V] (h : Module.finrank ℚ V = 1)
    (f : V →ₗ[ℚ] V) (x : V) : f x = LinearMap.trace ℚ V f • x := by
  have := Module.finite_of_finrank_eq_succ h
  obtain ⟨v, h0, hv⟩ := finrank_eq_one_iff'.mp h
  obtain ⟨c, hc⟩ := hv (f v)
  have e : f = c • LinearMap.id := by
    ext x
    obtain ⟨d, rfl⟩ := hv x
    rw [map_smul, ← hc, LinearMap.smul_apply, LinearMap.id_apply, smul_comm]
  rw [e, map_smul, LinearMap.trace_id, h, Nat.cast_one, smul_eq_mul, mul_one]
  rfl

/-- The trace on a line is an integer if the integral homology is finitely generated. -/
theorem exists_integer_trace (f : C(X, X)) (n : ℕ)
    [Module.Finite ℤ (SingularHomology ℤ X (n + 1))]
    (h : Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = 1) :
    ∃ a : ℤ, (a : ℚ) = LinearMap.trace ℚ (SingularHomology ℚ X (n + 1))
      (singularHomologyMap ℚ f (n + 1)).hom := by
  let N : Submodule ℤ (SingularHomology ℚ X (n + 1)) := LinearMap.range (rational n)
  have hN : N ≠ ⊥ := by
    intro hb
    obtain ⟨v, h0, -⟩ := finrank_eq_one_iff'.mp h
    obtain ⟨k, x, hk, hx⟩ := rational_span n v
    have h1 : rational n x ∈ N := ⟨x, rfl⟩
    rw [hb, Submodule.mem_bot, ← hx] at h1
    rw [← Int.cast_smul_eq_zsmul ℚ] at h1
    exact smul_ne_zero (Int.cast_ne_zero.mpr hk) h0 h1
  have hfg : N.FG := by
    change (LinearMap.range (rational n)).FG
    rw [LinearMap.range_eq_map]
    exact Module.Finite.fg_top.map _
  have hi := isIntegral_of_smul_mem_submodule (R := ℤ) (A := ℚ) N hN hfg
    (LinearMap.trace ℚ (SingularHomology ℚ X (n + 1)) (singularHomologyMap ℚ f (n + 1)).hom) (by
      rintro _ ⟨x, rfl⟩
      rw [← eq_trace_smul h, rational_map]
      exact ⟨_, rfl⟩)
  exact IsIntegrallyClosed.isIntegral_iff.mp hi

/-- A homeomorphism acts by a sign on a line. -/
theorem trace_sign (e : X ≃ₜ X) (n : ℕ) [Module.Finite ℤ (SingularHomology ℤ X (n + 1))]
    (h : Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = 1) :
    ∃ a : ℤ, Odd a ∧ (a : ℚ) = LinearMap.trace ℚ (SingularHomology ℚ X (n + 1))
      (singularHomologyMap ℚ ⟨e, e.continuous⟩ (n + 1)).hom := by
  let f : C(X, X) := ⟨e, e.continuous⟩
  let g : C(X, X) := ⟨e.symm, e.symm.continuous⟩
  obtain ⟨a, ha⟩ := exists_integer_trace f n h
  obtain ⟨b, hb⟩ := exists_integer_trace g n h
  refine ⟨a, ?_, ha⟩
  have hfg (x : SingularHomology ℚ X (n + 1)) :
      (singularHomologyMap ℚ f (n + 1)).hom ((singularHomologyMap ℚ g (n + 1)).hom x) = x := by
    have e1 := singularHomologyMap_comp ℚ f g (n + 1)
    have e2 : f.comp g = ContinuousMap.id X := ContinuousMap.ext e.apply_symm_apply
    rw [e2, singularHomologyMap_id] at e1
    exact (congrArg (fun k ↦ k.hom x) e1).symm
  have h1 := OddCube.trace_mul_trace h _ _ hfg
  rw [← ha, ← hb] at h1
  have h2 : a * b = 1 := by exact_mod_cast h1
  rcases Int.eq_one_or_neg_one_of_mul_eq_one h2 with rfl | rfl <;> decide

/-- A sum of odd integers has the parity of the number of terms. -/
theorem odd_sum (S : Finset ℕ) (a : ℕ → ℤ) (h : ∀ n ∈ S, Odd (a n)) :
    Odd (∑ n ∈ S, a n) ↔ Odd S.card := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert n S hn ih =>
    rw [Finset.sum_insert hn, Finset.card_insert_of_notMem hn, Int.odd_add, Nat.odd_add_one,
      ← ih fun k hk ↦ h k (Finset.mem_insert_of_mem hk), Int.not_odd_iff_even]
    exact ⟨fun k ↦ k.mp (h n (Finset.mem_insert_self _ _)),
      fun k ↦ ⟨fun _ ↦ k, fun _ ↦ h n (Finset.mem_insert_self _ _)⟩⟩

variable [CWComplexSpace X] [CompactSpace X] [PathConnectedSpace X]

/-- If the rational homology consists of lines in an odd number of degrees, then every
homeomorphism has a fixed point. -/
theorem homeomorph_fixed_of_lines (S : Finset ℕ) (hS : Odd S.card)
    (h1 : ∀ n ∈ S, Module.finrank ℚ (SingularHomology ℚ X n) = 1)
    (h2 : ∀ n ∉ S, Subsingleton (SingularHomology ℚ X n)) :
    HomeomorphismFixedPointProperty X where
  out e := by
    let f : C(X, X) := ⟨e, e.continuous⟩
    have hfg := cw_compact_finitelyGeneratedHomology (X := X)
    have key (n : ℕ) : ∃ a : ℤ, (n ∈ S → Odd a) ∧ (n ∉ S → a = 0) ∧
        (a : ℚ) = LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom := by
      by_cases hn : n ∈ S
      · cases n with
        | zero =>
          refine ⟨1, fun _ ↦ odd_one, fun h ↦ (h hn).elim, ?_⟩
          let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
          have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
          have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
            LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
          rw [h₀, LinearMap.trace_id, h1 0 hn, Nat.cast_one, Int.cast_one]
        | succ n =>
          have := hfg.fg (n + 1)
          obtain ⟨a, ha, ha'⟩ := trace_sign e n (h1 _ hn)
          exact ⟨a, fun _ ↦ ha, fun h ↦ (h hn).elim, ha'⟩
      · have := h2 n hn
        refine ⟨0, fun h ↦ (hn h).elim, fun _ ↦ rfl, ?_⟩
        rw [Subsingleton.elim (singularHomologyMap ℚ f n).hom 0, map_zero, Int.cast_zero]
    choose a ha hz ht using key
    obtain ⟨d, hd⟩ := S.bddAbove
    have hd' (n : ℕ) (h : d < n) : n ∉ S := fun hn ↦ absurd (hd hn) (not_le.mpr h)
    have hsub : S ⊆ Finset.range (d + 1) := fun n hn ↦
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hd hn))
    have hs : Lefschetz.number f = ((∑ n ∈ S, (-1) ^ n * a n : ℤ) : ℚ) := by
      rw [Lefschetz.number_eq_sum f d fun n hn ↦ h2 n (hd' n hn), Int.cast_sum]
      symm
      refine (Finset.sum_subset hsub fun n _ hn ↦ ?_).trans (Finset.sum_congr rfl fun n _ ↦ ?_)
      · rw [hz n hn, mul_zero, Int.cast_zero]
      · rw [← ht n]
        push_cast
        rfl
    refine Lefschetz.lefschetz f ?_
    rw [hs, Int.cast_ne_zero]
    intro h
    have h3 : Odd (∑ n ∈ S, (-1) ^ n * a n) := by
      exact (odd_sum S _ fun n hn ↦ ((odd_neg_one).pow).mul (ha n hn)).mpr hS
    rw [h] at h3
    exact absurd h3 (by decide)

end TopologyByExample.OpenProblems.Resolved.BlowUp
