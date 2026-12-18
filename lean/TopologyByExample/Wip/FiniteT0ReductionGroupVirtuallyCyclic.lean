/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SpecificGroups.VirtuallyCyclic
public import Mathlib.GroupTheory.Transfer
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
import Mathlib.Tactic.Group

/-!
# Torsion in virtually cyclic groups

A torsion-free group with a finite-index cyclic subgroup is cyclic. Choose a normal
cyclic subgroup of finite index. An element conjugating its generator to the inverse
would have a power in that subgroup and would invert that power, so it would be torsion.
Consequently the cyclic subgroup is central and transfer is an injective homomorphism
to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

open Subgroup

variable {G : Type*} [Group G]

private theorem zpow_injective (ht : TorsionFree G) {c : G} (hc : c ≠ 1) :
    Function.Injective (fun j : ℤ => c ^ j) := by
  intro j k he
  change c ^ j = c ^ k at he
  by_contra h
  apply hc
  have hf : IsOfFinOrder c := isOfFinOrder_iff_zpow_eq_one.mpr
    ⟨j - k, sub_ne_zero.mpr h, by rw [zpow_sub, he, mul_inv_cancel]⟩
  obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp hf
  exact ht c n hn.ne' hp

private theorem central_of_normal_zpowers_finiteIndex (ht : TorsionFree G) (c : G)
    [(zpowers c).FiniteIndex] [(zpowers c).Normal] : zpowers c ≤ center G := by
  by_cases hc : c = 1
  · intro x hx
    obtain ⟨k, rfl⟩ := mem_zpowers_iff.mp hx
    simp [hc]
  have hinj := zpow_injective ht hc
  have hcomm (g : G) : g * c * g⁻¹ = c := by
    obtain ⟨j, hj⟩ := mem_zpowers_iff.mp (Normal.conj_mem c (mem_zpowers c) g)
    obtain ⟨k, hk⟩ := mem_zpowers_iff.mp (Normal.conj_mem c (mem_zpowers c) g⁻¹)
    have hprod : c ^ (k * j) = c ^ (1 : ℤ) := calc
      c ^ (k * j) = (c ^ k) ^ j := zpow_mul _ _ _
      _ = g⁻¹ * c ^ j * g := by rw [hk, conj_zpow, _root_.inv_inv]
      _ = c ^ (1 : ℤ) := by rw [hj, zpow_one]; group
    have hkj : k * j = 1 := hinj hprod
    rcases Int.mul_eq_one_iff_eq_one_or_neg_one.mp hkj with h | h
    · rw [← hj, h.2, zpow_one]
    · have hInv : g * c * g⁻¹ = c⁻¹ := by rw [← hj, h.2, zpow_neg_one]
      obtain ⟨l, hl⟩ := mem_zpowers_iff.mp ((zpowers c).pow_index_mem g)
      have hg : g * g ^ (zpowers c).index * g⁻¹ = g ^ (zpowers c).index := by
        rw [(Commute.refl g).pow_right (zpowers c).index, mul_assoc, mul_inv_cancel, mul_one]
      have hlneg : l = -l := hinj (calc
        c ^ l = g ^ (zpowers c).index := hl
        _ = g * g ^ (zpowers c).index * g⁻¹ := hg.symm
        _ = c ^ (-l) := by rw [← hl, ← conj_zpow, hInv, inv_zpow, zpow_neg])
      have hg1 := ht g _ (index_ne_zero (H := zpowers c)) (by
        rw [← hl, show l = 0 by omega, zpow_zero])
      rw [hg1, one_mul, inv_one, mul_one] at hInv
      have hpow : c ^ (1 : ℤ) = c ^ (-1 : ℤ) := by rwa [zpow_one, zpow_neg_one]
      have : (1 : ℤ) = -1 := hinj hpow
      omega
  intro x hx
  obtain ⟨j, rfl⟩ := mem_zpowers_iff.mp hx
  refine mem_center_iff.mpr fun g => ?_
  have h : (g * c * g⁻¹) ^ j = g * c ^ j * g⁻¹ := conj_zpow
  rw [hcomm g] at h
  exact mul_inv_eq_iff_eq_mul.mp h.symm

/-- Torsion-free virtually cyclic groups are cyclic. -/
theorem isCyclic_of_torsionFree_of_virtuallyCyclic (ht : TorsionFree G)
    [Group.IsVirtuallyCyclic G] : IsCyclic G := by
  obtain ⟨H, hcyc, hfin, hnormal⟩ :=
    Group.IsVirtuallyCyclic.exists_isCyclic_and_finiteIndex_and_normal G
  obtain ⟨c, rfl⟩ := H.isCyclic_iff_exists_zpowers_eq.mp hcyc
  have hcentral := central_of_normal_zpowers_finiteIndex ht c
  open scoped IsMulCommutative in
  let _ : IsMulCommutative (zpowers c) := IsCyclic.isMulCommutative
  let f : G →* zpowers c := (MonoidHom.id (zpowers c)).transfer
  refine isCyclic_of_injective f ((injective_iff_map_eq_one f).mpr fun g hg => ?_)
  have he := MonoidHom.transfer_eq_pow (MonoidHom.id (zpowers c)) g (fun k t h => by
    have hc := (mem_center_iff.mp (hcentral h)) t
    calc
      _ = t * (t⁻¹ * g ^ k * t) * t⁻¹ := by rw [hc]; group
      _ = g ^ k := by group)
  have hp : g ^ (zpowers c).index = 1 :=
    congrArg Subtype.val (he.symm.trans hg)
  exact ht g _ index_ne_zero hp

/-- A noncyclic virtually cyclic group has torsion. -/
theorem not_torsionFree_of_virtuallyCyclic [Group.IsVirtuallyCyclic G] (h : ¬ IsCyclic G) :
    ¬ TorsionFree G := fun ht => h (isCyclic_of_torsionFree_of_virtuallyCyclic ht)

end TopologyByExample.GroupCert
