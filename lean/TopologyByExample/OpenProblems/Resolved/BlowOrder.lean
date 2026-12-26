/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowDual
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Slices.FiniteT0.BundlePart11
import all TopologyByExample.Spaces.CWTubeOrderChains

/-!
# Flags of a finite order and rational acyclicity

A finite partial order has the rational homology of a point exactly when every cycle in the
integral augmented complex of its flags has a nonzero multiple which bounds. The proof clears
denominators in the rational augmented complex of the order.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

open TopologyByExample.CWTube TopologyByExample.CWTube.Dual OrderHomologyR Topology
open FiniteT0.Lefschetz (Chain)

variable (P : Type) [PartialOrder P]

/-- Integral chains regarded as rational chains. -/
private noncomputable def rat (k : ℕ) : ChainSpace ℤ P k →ₗ[ℤ] ChainSpace ℚ P k :=
  Finsupp.mapRange.linearMap (Int.castAddHom ℚ).toIntLinearMap

private theorem rat_apply {k : ℕ} (x : ChainSpace ℤ P k) (s : Chain P k) :
    rat P k x s = (x s : ℚ) := rfl

private theorem rat_injective (k : ℕ) : Function.Injective (rat P k) := by
  intro x y h
  ext s
  have := DFunLike.congr_fun h s
  rw [rat_apply, rat_apply] at this
  exact_mod_cast this

private theorem rat_single {k : ℕ} (s : Chain P k) :
    rat P k (Finsupp.single s 1) = Finsupp.single s 1 := by
  classical
  ext t
  rw [rat_apply, Finsupp.single_apply, Finsupp.single_apply]
  split_ifs <;> simp

private theorem rat_boundary (k : ℕ) (x : ChainSpace ℤ P (k + 1)) :
    rat P k (boundary ℤ P k x) = boundary ℚ P k (rat P (k + 1) x) := by
  classical
  have h : rat P k ∘ₗ boundary ℤ P k =
      ((boundary ℚ P k).restrictScalars ℤ) ∘ₗ rat P (k + 1) := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.restrictScalars_apply,
      rat_single, boundary_single, map_sum]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    let t : Chain P k :=
      ⟨s.carrier.erase i, s.isChain.mono (by simp),
        by rw [Finset.card_erase_of_mem hi, s.card_eq]; rfl⟩
    rw [map_smul, show s.carrier.erase i = t.carrier from rfl, vec_eq_single, vec_eq_single,
      rat_single]
    ext u
    simp [sign]
  exact DFunLike.congr_fun h x

/-- A rational chain has a nonzero integral multiple. -/
private theorem exists_clear [Finite P] (k : ℕ) (q : ChainSpace ℚ P k) :
    ∃ n : ℕ, n ≠ 0 ∧ ∃ z : ChainSpace ℤ P k, rat P k z = n • q := by
  have : Finite (Chain P k) := by
    have := Fintype.ofFinite P
    refine Finite.of_injective (fun s : Chain P k ↦ s.carrier) fun s t h ↦ ?_
    cases s
    cases t
    cases h
    rfl
  obtain ⟨n, hn, h⟩ := exists_common_multiple fun s ↦ q s
  choose z hz using h
  refine ⟨n, hn, Finsupp.equivFunOnFinite.symm z, ?_⟩
  ext s
  rw [rat_apply, Finsupp.smul_apply, nsmul_eq_mul]
  exact hz s

private theorem acyclic_of_torsional [Finite P] (h : Torsional (flags P)) :
    OrderComplexAcyclic ℚ P := by
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 →
    ∃ n : ℕ, n ≠ 0 ∧ ∃ y, y ∈ supported (allowed P) ∧ delta P y = n • x at h
  have fill (k : ℕ) (q : ChainSpace ℚ P k)
      (hq : ∀ z : ChainSpace ℤ P k, ∀ n : ℕ, rat P k z = n • q → delta P (put P k z) = 0) :
      ∃ y, boundary ℚ P k y = q := by
    obtain ⟨n, hn, z, hz⟩ := exists_clear P k q
    obtain ⟨l, hl, y, hy, hyx⟩ := h _ (put_mem P z) (hq _ n hz)
    have h1 : boundary ℤ P k (pick P (k + 1) y) = l • z := by
      rw [← pick_d P k hy, hyx, map_nsmul, pick_put]
    refine ⟨((l * n : ℕ) : ℚ)⁻¹ • rat P (k + 1) (pick P (k + 1) y), ?_⟩
    rw [map_smul, ← rat_boundary, h1, map_nsmul, hz, smul_smul, ← Nat.cast_smul_eq_nsmul ℚ,
      smul_smul, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr (mul_ne_zero hl hn)), one_smul]
  constructor
  · exact fun x ↦ fill 0 x fun z _ _ ↦ d_put_zero P z
  · intro k x hx
    rw [LinearMap.mem_ker] at hx
    refine fill (k + 1) x fun z n hz ↦ ?_
    have h1 : boundary ℤ P k z = 0 := by
      apply rat_injective P k
      rw [rat_boundary, hz, map_nsmul, hx, smul_zero, map_zero]
    rw [d_put, h1, map_zero]

private theorem torsional_of_acyclic [Finite P] (h : OrderComplexAcyclic ℚ P) :
    Torsional (flags P) := by
  let := Fintype.ofFinite P
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 →
    ∃ n : ℕ, n ≠ 0 ∧ ∃ y, y ∈ supported (allowed P) ∧ delta P y = n • x
  intro x hx hd
  have fill (k : ℕ) : ∃ y, boundary ℚ P k y = rat P k (pick P k x) := by
    cases k with
    | zero => exact h.surjective_boundary_zero _
    | succ k =>
      apply h.ker_le_range k
      rw [LinearMap.mem_ker, ← rat_boundary, ← pick_d P k hx, hd, map_zero, map_zero]
  choose y hy using fill
  have clear : ∃ n : ℕ, n ≠ 0 ∧ ∀ k ∈ Finset.range (Fintype.card P + 1),
      ∃ z, boundary ℤ P k z = n • pick P k x := by
    have one (k : ℕ) : ∃ n : ℕ, n ≠ 0 ∧ ∃ z, boundary ℤ P k z = n • pick P k x := by
      obtain ⟨n, hn, z, hz⟩ := exists_clear P (k + 1) (y k)
      refine ⟨n, hn, z, rat_injective P k ?_⟩
      rw [rat_boundary, hz, map_nsmul, hy, map_nsmul]
    choose n hn z hz using one
    refine ⟨∏ k ∈ Finset.range (Fintype.card P + 1), n k,
      Finset.prod_ne_zero_iff.mpr fun k _ ↦ hn k, fun k hk ↦ ?_⟩
    obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem n hk
    exact ⟨c • z k, by rw [map_nsmul, hz, hc, smul_smul, mul_comm]⟩
  obtain ⟨n, hn, hz⟩ := clear
  choose! z hz using hz
  refine ⟨n, hn, ∑ k ∈ Finset.range (Fintype.card P + 1), put P (k + 1) (z k),
    (supported (allowed P)).sum_mem (fun i _ ↦ put_mem P (z i)), ?_⟩
  refine Eq.trans ?_ (congrArg (n • ·) (sum_degrees P hx))
  rw [map_sum, Finset.smul_sum]
  exact Finset.sum_congr rfl fun k hk ↦ by rw [d_put, hz k hk, map_nsmul]

/-- Rational acyclicity of a finite order in terms of its flags. -/
theorem torsional_flags_iff [Finite P] :
    Torsional (flags P) ↔ RationallyAcyclicSpace (WithUpperSet P) := by
  let : PartialOrder (WithUpperSet P) := ‹PartialOrder P›
  let : Finite (WithUpperSet P) := Finite.of_equiv P WithUpperSet.toUpperSet
  have h := acyclicOver_iff_orderComplexAcyclic ℚ (P := WithUpperSet P)
  constructor
  · intro he
    obtain ⟨hc, hv⟩ := h.mpr (acyclic_of_torsional P he)
    exact ⟨hc, hv⟩
  · intro ha
    exact torsional_of_acyclic P (h.mp ⟨ha.pathConnected, ha.vanish⟩)

end TopologyByExample.OpenProblems.Resolved.BlowUp
