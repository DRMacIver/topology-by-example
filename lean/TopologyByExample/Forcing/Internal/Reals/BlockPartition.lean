/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerExceptions
public import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Interval partitions for a small family of functions

For any family of functions of size below the dominating number we
can partition ω into finite intervals `[L i, L (i+1))` so that each function sends
infinitely many left endpoints to values no greater than the corresponding right
endpoint. We may require that every interval be long enough for one specified
function `h`.

To see this, for each function `f` take a bound `b m` on all `f r` where `r ≤ f n`
for some `n ≤ m`. Choose a function `g` exceeding each such bound infinitely often.
If `g m > b m` and `m` lies in the interval starting at `L i`, ensure that `g m`
is below `L (i+2)`. Then `f` satisfies the requirement on interval `i` or on the
next interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel BorelIn

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {I T h f : ZFSet.{u}}

/-- Increasing endpoints starting at zero, long enough for the specified function. -/
@[expose] def IsBlockPartition (L h : ZFSet.{u}) : Prop :=
  apply L ∅ = ∅ ∧ ∀ i ∈ ZFSet.omega,
    apply L i ∈ apply L (insert i i) ∧
      ∀ m ∈ ZFSet.omega, m ⊆ apply L i → apply h m ∈ apply L (insert i i)

/-- The external sequence of endpoints is strictly increasing. -/
theorem IsBlockPartition.strict {l : ℕ → ℕ} (hp : IsBlockPartition (code l) h) : StrictMono l :=
  strictMono_nat_of_lt_succ fun i ↦ by
    have h : apply (code l) (zfNat i) ∈ apply (code l) (zfNat (i + 1)) :=
      (hp.2 _ (zfNat_mem_omega i)).1
    rwa [apply_code, apply_code, zfNat_mem_iff] at h

/-- Any natural number belongs to at most one interval. -/
theorem IsBlockPartition.unique {L i j m : ZFSet.{u}} (hp : IsBlockPartition L h)
    (hL : L ∈ omegaFunsIn M) (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (hm : m ∈ ZFSet.omega) (him : apply L i ⊆ m) (hmi : m ∈ apply L (insert i i))
    (hjm : apply L j ⊆ m) (hmj : m ∈ apply L (insert j j)) : i = j := by
  obtain ⟨l, rfl, -⟩ := exists_code_in hL
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  change zfNat m ∈ apply (code l) (zfNat (i + 1)) at hmi
  change zfNat m ∈ apply (code l) (zfNat (j + 1)) at hmj
  rw [apply_code, zfNat_subset_iff] at him hjm
  rw [apply_code, zfNat_mem_iff] at hmi hmj
  have hi' := hp.strict.lt_iff_lt.mp (him.trans_lt hmj)
  have hj' := hp.strict.lt_iff_lt.mp (hjm.trans_lt hmi)
  obtain rfl : i = j := by omega
  rfl

/-- The interval starting at `L i` reaches at least to `f (L i)`. -/
@[expose] def Fits (L f i : ZFSet.{u}) : Prop :=
  apply f (apply L i) ⊆ apply L (insert i i)

/-- Each natural number belongs to one of the successive intervals. -/
theorem exists_block {L : ℕ → ℕ} (h0 : L 0 = 0) (hL : StrictMono L) (n : ℕ) :
    ∃ j, L j ≤ n ∧ n < L (j + 1) := by
  induction n with
  | zero => exact ⟨0, h0.le, h0.symm.trans_lt (hL (Nat.lt_succ_self 0))⟩
  | succ n ih =>
    obtain ⟨j, hj, hj'⟩ := ih
    rcases Nat.eq_or_lt_of_le (Nat.succ_le_of_lt hj') with h | h
    · exact ⟨j + 1, h.ge, h.trans_lt (hL (Nat.lt_succ_self _))⟩
    · exact ⟨j, hj.trans (Nat.le_succ n), h⟩

private def Twice (f b : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, n ⊆ m →
    ∀ r ∈ ZFSet.omega, r ⊆ apply f n → apply f r ⊆ apply b m

private theorem exists_twice (hf : f ∈ omegaFunsIn M) : ∃ b ∈ omegaFunsIn M, Twice f b := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨a, rfl, ha⟩ := exists_code_in hf
  obtain ⟨b, hb, hbf, hb'⟩ := exists_selector_of_definable hw hw
    (P := fun m k ↦ ∀ n ∈ ZFSet.omega, n ⊆ m →
      ∀ r ∈ ZFSet.omega, r ⊆ apply (code a) n → apply (code a) r ⊆ k)
    (by zfdef) fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      let B (n) := (Finset.range (a n + 1)).sup a
      refine ⟨_, zfNat_mem_omega ((Finset.range (m + 1)).sup B), fun n hn hnm r hr hrn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
      rw [apply_code, zfNat_subset_iff] at hrn ⊢
      exact (Finset.le_sup (f := a) (Finset.mem_range.mpr (Nat.lt_succ_of_le hrn))).trans
        (Finset.le_sup (f := B) (Finset.mem_range.mpr (Nat.lt_succ_of_le
          (zfNat_subset_iff.mp hnm))))
  exact ⟨b, mem_omegaFunsIn.mpr ⟨hb, hbf⟩, hb'⟩

private theorem exists_step {g : ZFSet.{u}} (hh : h ∈ omegaFunsIn M) (hg : g ∈ omegaFunsIn M) :
    ∃ L ∈ omegaFunsIn M, IsBlockPartition L h ∧ IsBlockPartition L g := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨a, rfl, ha⟩ := exists_code_in hh
  obtain ⟨b, rfl, hb⟩ := exists_code_in hg
  obtain ⟨L, hL, hLf, h0, hstep⟩ := exists_sequence_of_definable hw ZFSet.omega_zero
    (R := fun _ i j ↦ i ∈ j ∧ ∀ n ∈ ZFSet.omega, n ⊆ i →
      apply (code a) n ∈ j ∧ apply (code b) n ∈ j)
    (by zfdef) fun _ _ i hi ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      let F (n) := max (a n) (b n)
      let K := (Finset.range (i + 1)).sup F
      refine ⟨_, zfNat_mem_omega (max i K + 1), zfNat_mem_iff.mpr (by omega),
        fun n hn hni ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h : max (a n) (b n) ≤ K := Finset.le_sup (f := F)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hni)))
      simp only [apply_code, zfNat_mem_iff]
      omega
  exact ⟨L, mem_omegaFunsIn.mpr ⟨hL, hLf⟩, ⟨h0, fun i hi ↦
    ⟨(hstep i hi).1, fun n hn h ↦ ((hstep i hi).2 n hn h).1⟩⟩, h0, fun i hi ↦
    ⟨(hstep i hi).1, fun n hn h ↦ ((hstep i hi).2 n hn h).2⟩⟩

/-- A single partition has arbitrarily late suitable intervals for each function
in the family and all intervals are long enough for a chosen `h`. -/
theorem exists_partition (hd : ¬ DominatingLe M I) (hI : I ∈ M)
    (hT : T ∈ M) (hTf : ZFSet.IsFunc I (omegaFunsIn M) T)
    (hh : h ∈ omegaFunsIn M) :
    ∃ L ∈ omegaFunsIn M, IsBlockPartition L h ∧
      ∀ ξ ∈ I, ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ⊆ i ∧ Fits L (apply T ξ) i := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨B, hB, hBf, hB'⟩ := exists_selector_of_definable hI omegaFunsIn_mem
    (P := fun ξ b ↦ Twice (apply T ξ) b) (by unfold Twice; zfdef)
    fun ξ hξ ↦ exists_twice (apply_mem_codomain hTf hξ)
  obtain ⟨g, hg, hg'⟩ := frequently_above hd hI hB hBf
  obtain ⟨L, hL, hLh, hLg⟩ := exists_step hh hg
  refine ⟨L, hL, hLh, fun ξ hξ k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨l, rfl, -⟩ := exists_code_in hL
  have h0 : l 0 = 0 := zfNat_injective.{u} ((apply_code l 0).symm.trans hLg.1)
  have hl := hLg.strict
  obtain ⟨m, hm, hkm, hbg⟩ := hg' ξ hξ _ (zfNat_mem_omega (l k))
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨i, hi, hi'⟩ := exists_block h0 hl m
  have hki : k ≤ i := Nat.le_of_lt_succ (hl.lt_iff_lt.mp
    ((zfNat_subset_iff.mp hkm).trans_lt hi'))
  have hgL := (hLg.2 _ (zfNat_mem_omega (i + 1))).2 _ hm
    (by rw [apply_code]; exact zfNat_subset_iff.mpr hi'.le)
  have hiw := zfNat_mem_omega.{u} i
  have hiw' := zfNat_mem_omega.{u} (i + 1)
  by_cases hfit : Fits (code l) (apply T ξ) (zfNat i)
  · exact ⟨_, hiw, zfNat_subset_iff.mpr hki, hfit⟩
  have htop := apply_mem_codomain (isFunc_code.{u} l) hiw'
  have hfun := (mem_omegaFunsIn.mp (apply_mem_codomain hTf hξ)).2
  have hle := ((isOrdinal_omega.mem (apply_mem_codomain hfun
    (apply_mem_codomain (isFunc_code l) hiw))).mem_or_subset
      (isOrdinal_omega.mem htop))
  have hleft : apply (code l) (zfNat (i + 1)) ⊆ apply (apply T ξ) (apply (code l) (zfNat i)) :=
    hle.resolve_left fun hlt ↦ hfit ((isOrdinal_omega.mem htop).isTransitive _ hlt)
  have hb := hB' ξ hξ _ hm _ (apply_mem_codomain (isFunc_code l) hiw)
    (by rw [apply_code]; exact zfNat_subset_iff.mpr hi) _ htop hleft
  have hgo := isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hm)
  have hlo := isOrdinal_omega.mem (apply_mem_codomain (isFunc_code l) (ZFSet.omega_succ hiw'))
  exact ⟨_, hiw', zfNat_subset_iff.mpr (hki.trans (Nat.le_succ _)), hb.trans
    ((hgo.isTransitive _ hbg).trans (hlo.isTransitive _ hgL))⟩

end TopologyByExample.Forcing.Internal.Mp
