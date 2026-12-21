/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleStages
import TopologyByExample.Theorems.CompactBoundary
import TopologyByExample.Theorems.CompactVanishing
import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Integral homology of the homogeneous circle tower

As for the dyadic telescope, use compact supports for both cycles and
bounding chains. The tower need not be Hausdorff. Each circle embeds in
first homology, with image of index two in the image of the next circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function CategoryTheory

namespace TopologyByExample.CircleTower

open CWManifolds

/-- All sufficiently late circles carry a given class. -/
theorem lift (R : Type) [CommRing R] (d : ℕ) (x : SingularHomology R Space d) :
    ∃ n : ℕ, ∀ k : ℕ, n ≤ k → ∃ y, singularHomologyMap R (level k) d y = x := by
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

/-- There is no higher homology. -/
theorem vanish (R : Type) [CommRing R] (d : ℕ) (hd : 2 ≤ d) :
    Subsingleton (SingularHomology R Space d) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨n, hn⟩ := lift R d x
  obtain ⟨y, rfl⟩ := hn n le_rfl
  have := (singularHomologyCircleEquiv R).2.2 d hd
  rw [Subsingleton.elim y 0, map_zero]

private theorem iter_inj (n : ℕ) (x : SingularHomology ℤ Circle 1)
    (h : singularHomologyMap ℤ ⟨circleSq^[n], circleSq.continuous.iterate n⟩ 1 x = 0) : x = 0 := by
  induction n with
  | zero =>
    change singularHomologyMap ℤ (ContinuousMap.id Circle) 1 x = 0 at h
    rwa [singularHomologyMap_id] at h
  | succ n ih =>
    let f : C(Circle, Circle) := ⟨circleSq^[n], circleSq.continuous.iterate n⟩
    have he : (⟨circleSq^[n + 1], circleSq.continuous.iterate (n + 1)⟩ : C(Circle, Circle)) =
        circleSq.comp f := ContinuousMap.ext (iterate_succ_apply' circleSq n)
    rw [he, singularHomologyMap_comp, ConcreteCategory.comp_apply,
      singularHomologyMap_circleSq_int] at h
    apply ih
    let e := (singularHomologyCircleEquiv ℤ).2.1
    apply e.injective
    rw [map_zero]
    have hz := congrArg e h
    rw [map_zsmul, zsmul_eq_mul, map_zero] at hz
    exact (mul_eq_zero.mp hz).resolve_left (by decide)

/-- The map on first homology from each nonnegative level is injective. -/
theorem survives (m : ℕ) (x : SingularHomology ℤ Circle 1)
    (h : singularHomologyMap ℤ (level m) 1 x = 0) : x = 0 := by
  obtain ⟨K, hk, g, hg, hz⟩ := compact_boundary_support _ _ _ h
  obtain ⟨n, hn⟩ := bounded _ hk
  let i : C(K, stage n) := ⟨inclusion hn, continuous_inclusion _⟩
  let f := (retract n).comp i
  let k := ((n : ℤ) - m).toNat
  have he : f.comp g = ⟨circleSq^[k], circleSq.continuous.iterate k⟩ := by
    ext1 y
    exact congrArg (push n) (hg y)
  apply iter_inj k
  rw [← he, singularHomologyMap_comp, ConcreteCategory.comp_apply, hz, map_zero]

/-- First homology is a union of torsion-free subgroups. -/
theorem torsionFree : TorsionFreeHomologySpace Space := by
  refine ⟨fun d x k hk hx ↦ ?_⟩
  by_cases h : d = 0
  · subst d
    exact CWComplexes.singularHomology_zero_torsionFree x k hk hx
  by_cases h1 : d = 1
  · subst d
    obtain ⟨n, hn⟩ := lift ℤ 1 x
    obtain ⟨y, rfl⟩ := hn n le_rfl
    have hy := survives n (k • y) (by rw [map_nsmul, hx])
    let e := (singularHomologyCircleEquiv ℤ).2.1
    have he := congrArg e hy
    rw [map_nsmul, nsmul_eq_mul, map_zero] at he
    have he' := (mul_eq_zero.mp he).resolve_left (by exact_mod_cast hk)
    rw [e.map_eq_zero_iff.mp he', map_zero]
  exact (vanish ℤ d (by omega)).elim _ _

/-- A class at one level represents twice the same class one level higher. -/
theorem doubles (n : ℕ) (x : SingularHomology ℤ Circle 1) :
    singularHomologyMap ℤ (level n) 1 x =
      singularHomologyMap ℤ (level (n + 1)) 1 ((2 : ℤ) • x) := by
  have h : (level n).Homotopic ((level (n + 1)).comp circleSq) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2 n z hx
  rw [singularHomologyMap_congr_homotopic ℤ h, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, singularHomologyMap_circleSq_int]

/-- The images of the first homology groups form a strictly increasing chain. -/
theorem infinite : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have := h.fg 1
  let V : ℕ →o Submodule ℤ (SingularHomology ℤ Space 1) :=
    { toFun := fun n ↦ LinearMap.range (singularHomologyMap ℤ (level n) 1).hom
      monotone' := monotone_nat_of_le_succ fun n ↦ by
        rintro _ ⟨x, rfl⟩
        exact ⟨_, (doubles n x).symm⟩ }
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance V
  let e := (singularHomologyCircleEquiv ℤ).2.1
  have hmem : singularHomologyMap ℤ (level ((n + 1 : ℕ) : ℤ)) 1 (e.symm 1) ∈ V (n + 1) :=
    ⟨e.symm 1, rfl⟩
  rw [← hn _ (Nat.le_succ n)] at hmem
  obtain ⟨y, hy⟩ := hmem
  change singularHomologyMap ℤ (level n) 1 y = _ at hy
  rw [doubles, ← Int.natCast_succ] at hy
  have he := survives (n + 1) ((2 : ℤ) • y - e.symm 1) (by rw [map_sub, hy, sub_self])
  have eq := congrArg e (sub_eq_zero.mp he)
  rw [map_zsmul, zsmul_eq_mul, e.apply_symm_apply] at eq
  change 2 * e y = (1 : ℤ) at eq
  omega

end TopologyByExample.CircleTower
