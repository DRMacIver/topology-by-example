/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LefschetzComparison
public import TopologyByExample.Spaces.CWCircleBase
public import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Detecting degree zero on a sphere by the Lefschetz number

A map of a positive-dimensional sphere with the Lefschetz number of a constant
map induces zero on top homology. The statement also applies to compactified
coordinate charts, where the distinguished point is infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set CategoryTheory Topology

namespace TopologyByExample.Lefschetz

variable {Y : Type} [TopologicalSpace Y] {n : ℕ}

private theorem trace_detects_zero {V : Type} [AddCommGroup V] [Module ℚ V]
    (e : V ≃ₗ[ℚ] ℚ) (g : V →ₗ[ℚ] V) (h : LinearMap.trace ℚ V g = 0) : g = 0 := by
  have := Module.Finite.equiv e.symm
  let a := e (g (e.symm 1))
  have hg : g = a • LinearMap.id := by
    refine LinearMap.ext fun x ↦ e.injective ?_
    have he : e x • e.symm 1 = x := e.injective (by
      rw [map_smul, e.apply_symm_apply, smul_eq_mul, mul_one])
    change e (g x) = e (a • x)
    rw [map_smul, smul_eq_mul, mul_comm, ← smul_eq_mul, ← map_smul, ← map_smul, he]
  rw [hg, map_smul, LinearMap.trace_id, e.finrank_eq, Module.finrank_self,
    Nat.cast_one, smul_eq_mul, mul_one] at h
  rw [hg, h, zero_smul]

private theorem constant_zero (y : Y) (hn : 1 ≤ n) :
    (singularHomologyMap ℚ (ContinuousMap.const Y y) n).hom = 0 := by
  let p := ContinuousMap.const Y ()
  let i := ContinuousMap.const Unit y
  refine LinearMap.ext fun x ↦ ?_
  change singularHomologyMap ℚ (ContinuousMap.const Y y) n x = 0
  rw [show ContinuousMap.const Y y = i.comp p from rfl, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, (contractible_singularHomology_subsingleton ℚ hn).elim
      (singularHomologyMap ℚ p n x) 0, map_zero]

/-- Equality with the Lefschetz number of a constant map detects zero degree on a sphere. -/
theorem sphere_degree_zero (hn : 1 ≤ n) (e : Y ≃ₜ EuclSphere n) (g : C(Y, Y)) (v : Y)
    (h : number g = number (ContinuousMap.const Y v)) : singularHomologyMap ℚ g n = 0 := by
  have hdim (m : ℕ) (hm : m ≠ 0) (hm' : m ≠ n) : Subsingleton (SingularHomology ℚ Y m) := by
    have := singularHomology_euclSphere_subsingleton ℚ n hn m hm hm'
    exact (Homeomorph.singularHomologyEquiv ℚ e m).injective.subsingleton
  have hv (m : ℕ) (hm : n < m) := hdim m (by omega) (by omega)
  have hs : PathConnectedSpace Y := by
    have he : PathConnectedSpace (EuclSphere n) := by
      cases n with
      | zero => omega
      | succ k => exact euclSphere_pathConnected k
    exact e.symm.surjective.pathConnectedSpace e.symm.continuous
  have hz (f : C(Y, Y)) : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
    LinearMap.ext fun x ↦ (pathConnectedSingularHomologyZeroEquiv (X := Y) ℚ).injective
      (singularHomologyZeroAug_naturality ℚ f x)
  rw [number_eq_sum _ _ hv, number_eq_sum _ _ hv, ← sub_eq_zero,
    ← Finset.sum_sub_distrib, Finset.sum_eq_single_of_mem n
      (Finset.mem_range.mpr (Nat.lt_succ_self n))] at h
  · rw [constant_zero v hn, map_zero, mul_zero, sub_zero] at h
    apply ModuleCat.hom_ext
    exact trace_detects_zero ((Homeomorph.singularHomologyEquiv ℚ e n).trans
      (singularHomologyEuclSphereTopEquiv ℚ n hn)) _ ((mul_eq_zero.mp h).resolve_left
        (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)))
  · intro m _ hm
    by_cases he : m = 0
    · rw [he, hz, hz, sub_self]
    have := hdim m he hm
    have heq : (singularHomologyMap ℚ g m).hom =
        (singularHomologyMap ℚ (ContinuousMap.const Y v) m).hom :=
      LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    rw [heq, sub_self]

/-- Compactified Euclidean coordinates on the sphere, using the sup norm. -/
def compactifiedChart (n : ℕ) : OnePoint (Fin n → ℝ) ≃ₜ EuclSphere n :=
  onePointEquivSphereOfFinrankEq (by rw [Module.finrank_pi, Fintype.card_fin, Fintype.card_fin])

/-- The complement of an arbitrary point in a sphere in compactified coordinates
is contractible. -/
theorem compactifiedChart_punctured (n : ℕ) (v : OnePoint (Fin n → ℝ)) :
    ContractibleSpace ({v}ᶜ : Set (OnePoint (Fin n → ℝ))) := by
  let e := compactifiedChart n
  let : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin (n + 1))) = n + 1) :=
    ⟨finrank_euclideanSpace_fin⟩
  let a := stereographic' n (e v)
  let b : ({v}ᶜ : Set (OnePoint (Fin n → ℝ))) ≃ₜ a.source :=
    e.subtype (fun x ↦ by
      change x ∈ ({v}ᶜ : Set _) ↔ e x ∈ (stereographic' n (e v)).source
      rw [stereographic'_source, mem_compl_iff, mem_compl_iff, mem_singleton_iff,
        mem_singleton_iff, e.injective.eq_iff])
  have ht : a.target = univ := stereographic'_target (e v)
  exact (((b.trans a.toHomeomorphSourceTarget).trans (_root_.Homeomorph.setCongr ht)).trans
    (_root_.Homeomorph.Set.univ _)).contractibleSpace

end TopologyByExample.Lefschetz
