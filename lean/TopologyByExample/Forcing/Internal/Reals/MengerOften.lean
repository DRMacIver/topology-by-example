/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerRows
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Frequent selections from a sequence of covers

Apply the Menger test to each tail of a sequence of covers. Choose all the answers in
the model and bound the initial squares of the resulting array. The new bounds cover
every point in arbitrarily late rows. In each such row they bound the length of a
covering string strictly, even when read at any later index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X U : ZFSet.{u}}

private theorem select_tail (h : Menger M X) (hU : U ∈ M) (hc : Cylinders.Covers X U)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    ∃ f ∈ omegaFunsIn M, ∀ x ∈ X, ∃ i ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ⊆ n ∧ i ⊆ n ∧ Hits U x n (apply f i) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hkM := trans hw hk
  let R (i s : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, k ⊆ n ∧ i ⊆ n ∧ ZFSet.pair n s ∈ U
  let V := ZFSet.pairSep R ZFSet.omega rndBinSeqs
  have hv : V ∈ powersetIn M (ZFSet.prod ZFSet.omega rndBinSeqs) := by
    refine (mem_powersetIn (prod_mem hw hs)).mpr
      ⟨pairSep_mem (P := R) (by unfold R; zfdef) hw hs, fun p hp ↦ ?_⟩
    obtain ⟨i, hi, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hs⟩
  have hcov : Cylinders.Covers X V := by
    intro i hi x hx
    have he : ∃ n ∈ ZFSet.omega, k ⊆ n ∧ i ⊆ n := by
      rcases (isOrdinal_omega.mem hi).mem_or_subset (isOrdinal_omega.mem hk) with h | h
      · exact ⟨k, hk, fun _ hz ↦ hz, (isOrdinal_omega.mem hk).isTransitive _ h⟩
      · exact ⟨i, hi, h, fun _ hz ↦ hz⟩
    obtain ⟨n, hn, hkn, hin⟩ := he
    obtain ⟨s, hs, hsu, hsx⟩ := hc n hn x hx
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hi, hs, n, hn, hkn, hin, hsu⟩, hsx⟩
  obtain ⟨f, hf, hf'⟩ := h V hv hcov
  refine ⟨f, hf, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, s, hs, hp, hsx, hl⟩ := hf' x hx
  obtain ⟨-, -, n, hn, hkn, hin, hsu⟩ := pair_mem_pairSep.mp hp
  exact ⟨i, hi, n, hn, hkn, hin, s, hs, hsu, hsx, hl⟩

private theorem square_bound {F j : ZFSet.{u}}
    (hF : ZFSet.IsFunc ZFSet.omega (omegaFunsIn M) F) (hj : j ∈ ZFSet.omega) :
    ∃ r ∈ ZFSet.omega, j ⊆ r ∧ ∀ k ∈ ZFSet.omega, k ⊆ j →
      ∀ i ∈ ZFSet.omega, i ⊆ j → apply (apply F k) i ∈ r := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  choose v hv using fun k i : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain
    (mem_omegaFunsIn.mp (apply_mem_codomain hF (zfNat_mem_omega k))).2 (zfNat_mem_omega i))
  let S := Finset.range (j + 1)
  let r := S.sup fun k ↦ S.sup (v k)
  refine ⟨_, zfNat_mem_omega (max j r + 1), zfNat_subset_iff.mpr (by omega),
    fun k hk hkj i hi hij ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hk' : k ∈ S := Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hkj))
  have hi' : i ∈ S := Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hij))
  have h : v k i ≤ r :=
    (Finset.le_sup (f := v k) hi').trans (Finset.le_sup (f := fun t ↦ S.sup (v t)) hk')
  rw [hv k i, zfNat_mem_iff]
  omega

/-- A sequence of cylinder covers of a Menger space admits an internal selection
covering each point in arbitrarily late rows. -/
theorem Menger.frequent (h : Menger M X) (hX : X ∈ M) (hU : U ∈ M) (hc : Cylinders.Covers X U) :
    ∃ r ∈ omegaFunsIn M, (∀ j ∈ ZFSet.omega, j ⊆ apply r j) ∧
      ∀ x ∈ X, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∃ s ∈ rndBinSeqs,
        ZFSet.pair n s ∈ U ∧ s ⊆ x ∧ ∀ j ∈ ZFSet.omega, n ⊆ j → dom s ∈ apply r j := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨F, hFM, hF, htail⟩ := exists_selector_of_definable hw omegaFunsIn_mem
    (P := fun k f ↦ ∀ x ∈ X, ∃ i ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      k ⊆ n ∧ i ⊆ n ∧ Hits U x n (apply f i))
    (by unfold Hits; zfdef) fun _ hk ↦ select_tail h hU hc hk
  obtain ⟨r, hr, hrf, hr'⟩ := exists_selector_of_definable hw hw
    (P := fun j r ↦ j ⊆ r ∧ ∀ k ∈ ZFSet.omega, k ⊆ j →
      ∀ i ∈ ZFSet.omega, i ⊆ j → apply (apply F k) i ∈ r)
    (by zfdef) fun _ hj ↦ square_bound hF hj
  refine ⟨r, mem_omegaFunsIn.mpr ⟨hr, hrf⟩, fun j hj ↦ (hr' j hj).1, fun x hx k hk ↦ ?_⟩
  obtain ⟨i, hi, n, hn, hkn, hin, s, hs, hp, hsx, hl⟩ := htail k hk x hx
  refine ⟨n, hn, hkn, s, hs, hp, hsx, fun j hj hnj ↦ ?_⟩
  have hle := (hr' j hj).2 k hk (hkn.trans hnj) i hi (hin.trans hnj)
  have ho := isOrdinal_omega.mem (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  exact ho.mem_of_subset_of_mem (isOrdinal_omega.mem (apply_mem_codomain hrf hj)) hl hle

end TopologyByExample.Forcing.Internal
