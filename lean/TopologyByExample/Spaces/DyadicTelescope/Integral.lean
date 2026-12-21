/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Stages
import TopologyByExample.Theorems.CompactVanishing
import TopologyByExample.Theorems.CompactHomologySupport
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Homology of the dyadic telescope

Compact support for cycles and for boundaries suffices. Each sphere gives
an infinite cyclic subgroup in degree five. Its generator is twice that
of the next subgroup, and every class belongs to one of the subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function CategoryTheory

namespace TopologyByExample.DyadicTelescope

/-- Every class comes from every sufficiently late sphere. -/
theorem lift (R : Type) [CommRing R] (d : ℕ) (x : SingularHomology R Space d) :
    ∃ n : ℕ, ∀ k ≥ n, ∃ y, singularHomologyMap R (level k) d y = x := by
  obtain ⟨K, hk, z, rfl⟩ := compact_support_singularHomology R d x
  obtain ⟨n, hn⟩ := bounded _ hk
  refine ⟨n, fun k h ↦ ?_⟩
  let i : C(K, stage k) :=
    ⟨inclusion (hn.trans (stage_mono h)), continuous_inclusion _⟩
  let j : C(stage k, Space) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨y, hy⟩ := (homotopyEquivSingularHomologyEquiv R (equiv k).symm d).surjective
    (singularHomologyMap R i d z)
  change singularHomologyMap R (top k) d y = _ at hy
  refine ⟨y, ?_⟩
  change singularHomologyMap R (j.comp (top k)) d y = singularHomologyMap R (j.comp i) d z
  rw [singularHomologyMap_comp, singularHomologyMap_comp, ConcreteCategory.comp_apply,
    ConcreteCategory.comp_apply, hy]

/-- No other positive degree contributes. -/
theorem vanish (R : Type) [CommRing R] (d : ℕ) (hd : d ≠ 0) (h5 : d ≠ 5) :
    Subsingleton (SingularHomology R Space d) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨n, hn⟩ := lift R d x
  obtain ⟨y, rfl⟩ := hn n le_rfl
  have := singularHomology_euclSphere_subsingleton R 5 (by decide) d hd h5
  rw [Subsingleton.elim y 0, map_zero]

private theorem twice (x : SingularHomology ℤ S 5) :
    singularHomologyMap ℤ step 5 x = (2 : ℤ) • x :=
  CWGDegree.turn_degree _ (by simp) x

private theorem iter_inj (n : ℕ) (x : SingularHomology ℤ S 5)
    (h : singularHomologyMap ℤ ⟨step^[n], step.continuous.iterate n⟩ 5 x = 0) : x = 0 := by
  induction n with
  | zero =>
    change singularHomologyMap ℤ (ContinuousMap.id S) 5 x = 0 at h
    rwa [singularHomologyMap_id] at h
  | succ n ih =>
    let f : C(S, S) := ⟨step^[n], step.continuous.iterate n⟩
    have he : (⟨step^[n + 1], step.continuous.iterate (n + 1)⟩ : C(S, S)) = step.comp f :=
      ContinuousMap.ext (iterate_succ_apply' step n)
    rw [he, singularHomologyMap_comp, ConcreteCategory.comp_apply, twice] at h
    apply ih
    let e := singularHomologyEuclSphereTopEquiv ℤ 5 (by decide)
    apply e.injective
    rw [map_zero]
    have hz := congrArg e h
    rw [map_zsmul, zsmul_eq_mul, map_zero] at hz
    exact (mul_eq_zero.mp hz).resolve_left (by decide)

private theorem survives (m : ℕ) (x : SingularHomology ℤ S 5)
    (h : singularHomologyMap ℤ (level m) 5 x = 0) : x = 0 := by
  have : WeakHausdorffSpace Space := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
  obtain ⟨K, hk, _, _, g, hg, hz⟩ := compact_homology_support _ _ _ h
  obtain ⟨k, hb⟩ := bounded _ hk
  let n := max m k
  let i : C(K, stage n) :=
    ⟨inclusion (hb.trans (stage_mono (le_max_right m k))), continuous_inclusion _⟩
  let f := (retract n).comp i
  have he : f.comp g = ⟨step^[n - m], step.continuous.iterate _⟩ := by
    ext1 y
    have hmem : level m y ∈ stage n := hg y ▸ (i (g y)).property
    have hey : i (g y) = ⟨level m y, hmem⟩ := Subtype.ext (hg y)
    exact (congrArg (retract n) hey).trans (retract_level (le_max_left m k) y hmem)
  apply iter_inj (n - m)
  rw [← he, singularHomologyMap_comp, ConcreteCategory.comp_apply, hz, map_zero]

/-- Integral homology has no torsion. -/
theorem torsionFree : TorsionFreeHomologySpace Space := by
  refine ⟨fun d x k hk hx ↦ ?_⟩
  by_cases h : d = 0
  · subst d
    exact CWComplexes.singularHomology_zero_torsionFree x k hk hx
  by_cases h5 : d = 5
  · subst d
    obtain ⟨n, hn⟩ := lift ℤ 5 x
    obtain ⟨y, rfl⟩ := hn n le_rfl
    have hy := survives n (k • y) (by rw [map_nsmul, hx])
    let e := singularHomologyEuclSphereTopEquiv ℤ 5 (by decide)
    have he := congrArg e hy
    rw [map_nsmul, nsmul_eq_mul, map_zero] at he
    have he' := (mul_eq_zero.mp he).resolve_left (by exact_mod_cast hk)
    rw [e.map_eq_zero_iff.mp he', map_zero]
  exact (vanish ℤ d h h5).elim _ _

private theorem doubles (n : ℕ) (x : SingularHomology ℤ S 5) :
    singularHomologyMap ℤ (level n) 5 x =
      singularHomologyMap ℤ (level (n + 1)) 5 ((2 : ℤ) • x) := by
  have h : (level n).Homotopic ((level (n + 1)).comp step) :=
    ⟨{ toFun := fun z ↦ pt n z.1 z.2
       continuous_toFun := continuous_pt n
       map_zero_left := fun _ ↦ rfl
       map_one_left := seam n }⟩
  rw [singularHomologyMap_congr_homotopic ℤ h, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, twice]

/-- Each level contributes a cyclic group properly containing the preceding one. -/
theorem infinite : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have := h.fg 5
  let V : ℕ →o Submodule ℤ (SingularHomology ℤ Space 5) :=
    { toFun := fun n ↦ LinearMap.range (singularHomologyMap ℤ (level n) 5).hom
      monotone' := monotone_nat_of_le_succ fun n ↦ by
        rintro _ ⟨x, rfl⟩
        exact ⟨_, (doubles n x).symm⟩ }
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance V
  let e := singularHomologyEuclSphereTopEquiv ℤ 5 (by decide)
  have hmem : singularHomologyMap ℤ (level (n + 1)) 5 (e.symm 1) ∈ V (n + 1) :=
    ⟨e.symm 1, rfl⟩
  rw [← hn _ (Nat.le_succ n)] at hmem
  obtain ⟨y, hy⟩ := hmem
  change singularHomologyMap ℤ (level n) 5 y = _ at hy
  rw [doubles] at hy
  have he := survives (n + 1) ((2 : ℤ) • y - e.symm 1) (by rw [map_sub, hy, sub_self])
  have eq := congrArg e (sub_eq_zero.mp he)
  rw [map_zsmul, zsmul_eq_mul, e.apply_symm_apply] at eq
  change 2 * e y = (1 : ℤ) at eq
  omega

end TopologyByExample.DyadicTelescope
