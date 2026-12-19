/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Data.Fintype.Powerset
public import TopologyByExample.Forcing.Laver.AgreementThinHit

/-!
# Finite colours in an internal family

Bounded initial segments take only finitely many values. On an infinite set
of coordinates a colour occurs cofinally, and its entire class lies in the
model by separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel CohenSymmetry Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A S : ZFSet.{u}}

private theorem finite_colour (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) (n : ℕ) (A : ZFSet.{u}) :
    ∃ c : ℕ → Set (Fin n → Fin n), ∀ i j, c i = c j →
      Same X A (zfNat n) (zfNat i) (zfNat j) := by
  let D := {x : ZFSet.{u} // x ∈ X}
  choose r hr using fun (x : D) (k : ℕ) ↦ mem_omega_iff.mp
    (apply_mem_codomain (mem_omegaFunsIn.mp (hsub x.property)).2 (zfNat_mem_omega k))
  have hlt (x : D) (k : Fin n) : r x k < n := by
    have h := hbd _ x.property _ (zfNat_mem_omega k)
    rw [hr, zfNat_subset_iff] at h
    exact lt_of_le_of_lt h k.isLt
  let p (x : D) (k : Fin n) : Fin n := ⟨r x k, hlt x k⟩
  let c (i : ℕ) := {s | ∃ x : D, p x = s ∧ apply x.val (zfNat i) ∈ apply A (zfNat i)}
  have he (i : ℕ) (x : D) :
      Hit X A (zfNat n) x.val (zfNat i) ↔ p x ∈ c i := by
    rw [hit_iff hsub x.property (zfNat_mem_omega i) (zfNat_mem_omega n)]
    constructor
    · rintro ⟨t, ht, htx, hm⟩
      refine ⟨⟨t, ht⟩, funext fun k ↦ Fin.ext ?_, hm⟩
      apply zfNat_injective.{u}
      exact ((hr ⟨t, ht⟩ k).symm.trans (htx _ (zfNat_mem_iff.mpr k.isLt))).trans (hr x k)
    rintro ⟨t, htx, hm⟩
    refine ⟨t.val, t.property, fun k hk ↦ ?_, hm⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
    have h : r t j = r x j := congrArg Fin.val (congrFun htx ⟨j, zfNat_mem_iff.mp hk⟩)
    rw [hr t, hr x, h]
  refine ⟨c, fun i j hij x hx ↦ ?_⟩
  rw [he i ⟨x, hx⟩, he j ⟨x, hx⟩, hij]

omit [TransitiveModel M] in
private theorem recurrent {α : Type*} [Finite α] (hS : IsInfiniteSubOmega S)
    (c : ℕ → α) : ∃ j : ℕ, ∃ᶠ i in atTop, zfNat i ∈ S ∧ c i = c j := by
  classical
  have hex : ∃ a, ∃ᶠ i in atTop, zfNat i ∈ S ∧ c i = a := by
    by_contra h
    have ha : ∀ᶠ i in atTop, ∀ a, ¬(zfNat i ∈ S ∧ c i = a) :=
      eventually_all.mpr fun a ↦ not_frequently.mp fun he ↦ h ⟨a, he⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp ha
    obtain ⟨m, hm, hkm⟩ := hS.2 _ (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hS.1 hm)
    exact hk i (zfNat_mem_iff.mp hkm).le (c i) ⟨hm, rfl⟩
  obtain ⟨a, ha⟩ := hex
  obtain ⟨j, -, rfl⟩ := ha.exists
  exact ⟨j, ha⟩

/-- Thin a set at one precision to a cofinal monochromatic subset in the model. -/
theorem homogeneous (hX : X ∈ M) (hA : A ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hS : S ∈ M) (hinf : IsInfiniteSubOmega S) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧ (∀ m ∈ T, n ∈ m) ∧
      ∀ m ∈ T, ∀ l ∈ T, Same X A n m l := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨c, hc⟩ := finite_colour hsub hbd n A
  obtain ⟨j, hj⟩ := recurrent hinf c
  let P (m : ZFSet.{u}) := zfNat n ∈ m ∧ Same X A (zfNat n) m (zfNat j)
  have hnat (i : ℕ) : zfNat.{u} i ∈ M := trans omega_mem (zfNat_mem_omega i)
  have hd : Definable1 M P :=
    ((Delta0Pred.const_mem (hnat n) 0).and
      (((delta0_same hX hA 1 2 0).spec (hnat j)).spec (hnat n))).toDefinable
  refine ⟨ZFSet.sep P S, sep_mem_of_definable hd hS, ZFSet.sep_subset,
    ⟨fun _ hm ↦ hinf.1 (ZFSet.mem_sep.mp hm).1, fun k hk ↦ ?_⟩,
    fun _ hm ↦ (ZFSet.mem_sep.mp hm).2.1, fun m hm l hl x hx ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hi, hm, he⟩ := frequently_atTop'.mp hj (max n k)
    exact ⟨zfNat i, ZFSet.mem_sep.mpr ⟨hm, zfNat_mem_iff.mpr (by omega), hc _ _ he⟩,
      zfNat_mem_iff.mpr (by omega)⟩
  exact ((ZFSet.mem_sep.mp hm).2.2 x hx).trans ((ZFSet.mem_sep.mp hl).2.2 x hx).symm

end TopologyByExample.Forcing.AgreementThin
