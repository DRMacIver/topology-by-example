/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Horizontal
public import TopologyByExample.Theorems.TriangleGroups.Dual.Comparison
public import TopologyByExample.Theorems.CWComplexProperties

/-!
# Saturated boundaries and integral homology

In a free resolution a projected chain with a nonzero multiple
bounding is automatically a cycle. Comparison with the singular
complex therefore identifies saturation in positive degrees with
torsion-freeness of integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz CWComplexes.CyclicChains

variable {G : Type} [Group G] (R : Resolution G)

/-- Saturation after projecting the ordinary integral differential. -/
def Down (n : ℕ) : Prop :=
  ∀ m : ℤ, m ≠ 0 → ∀ x y, descend G (R.d n y) = m • descend G x →
    ∃ z, descend G (R.d n z) = descend G x

theorem down_zero : Down R 0 := by
  intro m hm x y h
  have e : (aug _).comp (descend G (S := R.B 0)) = aug _ := by
    apply on_atoms
    intro z
    rw [LinearMap.comp_apply, descend, push_atom, aug_atom, aug_atom]
  have hx : aug _ x = 0 := by
    have hh := congrArg (aug _) h
    rw [map_smul, ← LinearMap.comp_apply, ← LinearMap.comp_apply (aug _) (descend G) x,
      e, boundary_aug, eq_comm, smul_eq_zero_iff_right hm] at hh
    exact hh
  rw [← augmentation_eq, ← R.exact₀] at hx
  obtain ⟨z, rfl⟩ := hx
  exact ⟨z, rfl⟩

theorem mem_cycles (n : ℕ) (m : ℤ) (hm : m ≠ 0) (x y)
    (h : descend G (R.d (n + 1) y) = m • descend G x) :
    x ∈ OrbitCycles G R.B R.d n := by
  have he : descend G (R.d (n + 1) y - m • x) = 0 := by rw [map_sub, map_smul, h, sub_self]
  have hd := (descend_kernel _).mpr (map_rels _ (R.equiv n) ((descend_kernel _).mp he))
  rw [map_sub, R.dd, zero_sub, map_neg, map_smul, map_smul, neg_eq_zero,
    smul_eq_zero_iff_right hm] at hd
  exact (descend_kernel _).mp hd

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] [AsphericalSpace X]
  (x : X) (iso : G ≃* FundamentalGroup X x)

include iso

theorem down_of_free (h : TorsionFreeHomologySpace X) (n) : Down R n := by
  match n with
  | 0 => exact down_zero R
  | n + 1 =>
    intro m hm z y he
    obtain ⟨q, -, hq⟩ := from_resolution x iso R.B R.d R.dd R.equiv R.exact₀ R.exactS R.base n
    let c : OrbitCycles G R.B R.d n := ⟨z, mem_cycles R n m hm z y he⟩
    have hz : q (m • c) = 0 := by
      apply (hq _).mpr
      refine ⟨y, ?_⟩
      change descend G (m • z) = _
      rw [map_smul, he]
    rw [map_zsmul] at hz
    have hc := h.out _ _ m.natAbs (by omega) (natAbs_nsmul_eq_zero.mpr hz)
    obtain ⟨w, hw⟩ := (hq c).mp hc
    exact ⟨w, hw.symm⟩

theorem free_of_down (h : ∀ n, Down R (n + 1)) : TorsionFreeHomologySpace X := by
  constructor
  intro n a k hk ha
  match n with
  | 0 =>
    let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℤ
    have he := congrArg e ha
    rw [map_nsmul, nsmul_eq_mul, map_zero] at he
    apply e.injective
    rw [map_zero]
    exact (mul_eq_zero.mp he).resolve_left (Int.ofNat_ne_zero.mpr hk)
  | n + 1 =>
    obtain ⟨q, hs, hq⟩ := from_resolution x iso R.B R.d R.dd R.equiv R.exact₀ R.exactS R.base n
    obtain ⟨z, rfl⟩ := hs a
    rw [← map_nsmul, hq] at ha
    obtain ⟨y, hy⟩ := ha
    change descend G (k • z.val) = _ at hy
    rw [map_nsmul, ← natCast_zsmul] at hy
    obtain ⟨w, hw⟩ := h n (k : ℤ) (Int.ofNat_ne_zero.mpr hk) z.val y hy.symm
    exact (hq z).mpr ⟨w, hw.symm⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
