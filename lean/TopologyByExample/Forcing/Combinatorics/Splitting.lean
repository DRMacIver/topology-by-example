/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Splitting sets of natural numbers

A set `S` splits an infinite set `A` of natural numbers if `A ∩ S` and `A \ S` are infinite. The
cardinal `𝔰` is the least size of a family which splits each infinite set.

* `SplittingNumberEqAleph1In`: `𝔰 = ℵ₁` in a model.
* `exists_split_of_isInfiniteSubOmega`: each infinite set has an infinite subset which splits it.
* `exists_omega_parity`: the parity function belongs to each model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- `𝔰 = ℵ₁` inside `M`: there exists a family `𝒮 ∈ M` of infinite subsets of `ω` of size
`≤ ℵ₁^M` such that every infinite `A ∈ 𝒫^M(ω)` is split by some `S ∈ 𝒮` (both `A ∩ S` and
`A \ S` are infinite). -/
def SplittingNumberEqAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ 𝒮 ∈ M, (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧ HasInjectionIn M 𝒮 (aleph1In M) ∧
    ∀ A ∈ TransitiveModel.powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every infinite `A ∈ 𝒫^M(ω)` has an infinite subset `S ⊆ A` in `M` with `A \ S` infinite. -/
theorem exists_split_of_isInfiniteSubOmega {A : ZFSet.{u}}
    (hAM : A ∈ M) (hAInf : IsInfiniteSubOmega A) :
    ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      S ⊆ A ∧ IsInfiniteSubOmega S ∧ IsInfiniteSubOmega (A \ S) := by
  obtain ⟨S, hS, T, -, hSA, hTA, hST, hSi, hTi⟩ := exists_disjoint_infinite_split hAM hAInf
  refine ⟨S, (mem_powersetIn omega_mem).mpr ⟨hS, hSi.1⟩, hSA, hSi,
    fun x hx ↦ hAInf.1 (ZFSet.mem_sdiff.mp hx).1, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm⟩ := hTi.2 n hn
  exact ⟨m, ZFSet.mem_sdiff.mpr ⟨hTA hm, fun h ↦
    ZFSet.notMem_empty m (hST ▸ ZFSet.mem_inter.mpr ⟨h, hm⟩)⟩, hnm⟩

/-- The parity function on `ω` belongs to `M`. -/
theorem exists_omega_parity : ∃ par ∈ M, IsFunction par ∧ dom par = ZFSet.omega ∧
    ∀ n : ℕ, apply par (zfNat.{u} n) = if n % 2 = 0 then ∅ else zfNat.{u} 1 := by
  have h0 := empty_mem M
  have h1 : zfNat.{u} 1 ∈ M := trans omega_mem (zfNat_mem_omega 1)
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦ by
    have h' : (∅ : ZFSet.{u}) ∈ zfNat 1 := ZFSet.mem_insert _ _
    exact ZFSet.notMem_empty _ (h.symm ▸ h')
  obtain ⟨T, hT, hTf, hTr⟩ := exists_recursion_of_definable omega_mem isOrdinal_omega
    (upair_mem h0 h1) (ZFSet.mem_pair.mpr (.inl rfl))
    (R := fun n r y ↦ (∃ k ∈ n, n = insert k k ∧ ZFSet.pair k ∅ ∈ r) ↔ y = zfNat 1) (by zfdef)
  have hF := isFunction_of_isFunc hTf
  have hval (n : ℕ) : (∃ k ∈ zfNat n, zfNat n = insert k k ∧ ZFSet.pair k ∅ ∈ restrict T (zfNat n))
      ↔ apply T (zfNat n) = zfNat 1 := by
    refine hTr _ (zfNat_mem_omega n) ?_
    by_cases h : ∃ k ∈ zfNat n, zfNat n = insert k k ∧ ZFSet.pair k ∅ ∈ restrict T (zfNat n)
    · exact ⟨_, ZFSet.mem_pair.mpr (.inr rfl), iff_of_true h rfl⟩
    · exact ⟨_, ZFSet.mem_pair.mpr (.inl rfl), iff_of_false h h01⟩
  have h2 (n : ℕ) := ZFSet.mem_pair.mp (apply_mem_codomain hTf (zfNat_mem_omega n))
  refine ⟨T, hT, hF, dom_eq_of_isFunc hTf, fun n ↦ ?_⟩
  induction n with
  | zero => exact (h2 0).resolve_right fun h ↦
      have ⟨k, hk, _⟩ := (hval 0).mpr h
      ZFSet.notMem_empty k hk
  | succ n ih =>
    have hp : ZFSet.pair (zfNat n) (apply T (zfNat n)) ∈ T :=
      pair_apply_mem hF ((dom_eq_of_isFunc hTf).symm ▸ zfNat_mem_omega n)
    by_cases h : n % 2 = 0
    · rw [ite_eq_left h] at ih
      rw [ite_eq_right (by omega)]
      exact (hval (n + 1)).mp ⟨zfNat n, ZFSet.mem_insert _ _, rfl, mem_restrict.mpr
        ⟨ih ▸ hp, _, ZFSet.mem_insert _ _, _, rfl⟩⟩
    · rw [ite_eq_right h] at ih
      rw [ite_eq_left (by omega)]
      refine (h2 (n + 1)).resolve_right fun h' ↦ ?_
      obtain ⟨k, hk, hnk, hk0⟩ := (hval (n + 1)).mpr h'
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hk)
      obtain rfl : n = i := Nat.succ_injective (zfNat_injective (hnk : _ = zfNat (i + 1)))
      exact h01 (ih ▸ (apply_eq_of_mem hF (mem_restrict.mp hk0).1).symm)

end TopologyByExample.Forcing
