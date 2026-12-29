/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Decode

/-!
# The decoded ladder is increasing and cofinal

The next tip passes the previous tip and the auxiliary ordinal.
All lower bounds occur among the tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

namespace Decoded

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {d b π F e i s x j m : ZFSet.{u}} {D : Edges.{u}}
variable (h : Decoded V d b π F D)

include h

theorem sub : D.E ⊆ aleph1In V := h.domain ▸ ZFSet.sep_subset

theorem tip_lt (he : e ∈ D.E) (hi : i ∈ ZFSet.omega) : D.tip e i ∈ e := by
  obtain ⟨s, m, hs⟩ := h.reads _ he _ hi
  obtain ⟨_, _, hx, _, _, _, _, hr⟩ := (h.path _ he).state hi
  exact (request_inj.mp (hr.symm.trans hs)).2.1 ▸ hx

theorem next (he : e ∈ D.E) (hi : i ∈ ZFSet.omega)
    (hs : apply (apply F e) i = request s x j m) : x ∈ D.tip e i ∧ m ∈ D.tip e i := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hr, _, _, _, _, _, _, hz, hx, hm, -⟩ :=
    (h.path _ he).2.1 i hi
  obtain ⟨rfl, rfl, rfl, rfl⟩ := request_inj.mp (hr.symm.trans hs)
  obtain ⟨s, m, hs⟩ := h.reads _ he _ hi
  rw [← (request_inj.mp (hz.symm.trans hs)).2.1]
  exact ⟨hx, hm⟩

theorem inc (he : e ∈ D.E) (n : ℕ) : D.tip e (zfNat n) ∈ D.tip e (zfNat (n+1)) := by
  obtain ⟨_, _, hs⟩ := h.reads _ he _ (zfNat_mem_omega n)
  exact (h.next he (zfNat_mem_omega (n+1)) hs).1

theorem strict (he : e ∈ D.E) {n k : ℕ} (hk : n < k) :
    D.tip e (zfNat n) ∈ D.tip e (zfNat k) := by
  induction k, hk using Nat.le_induction with
  | base => exact h.inc he n
  | succ k _ ih =>
    have ho := isOrdinal_aleph1In.mem (h.sub he)
    exact (ho.mem (h.tip_lt he (zfNat_mem_omega (k+1)))).subset_of_mem (h.inc he k) ih

theorem passes (he : e ∈ D.E) (hx : x ∈ e) : ∃ n, x ∈ D.tip e (zfNat n) := by
  obtain ⟨i, hi, _, hm⟩ := (h.path _ he).2.2 _ (ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩) _
    (zfNat_mem_omega 0)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨_, _, _, _, heq, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hz, _, _, hu, -⟩ := hm
  obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨s, m, hs⟩ := h.reads _ he _ (zfNat_mem_omega n)
  exact ⟨n, (request_inj.mp (hz.symm.trans hs)).2.1 ▸ hu⟩

theorem valid : D.Valid V := by
  have heq {e y} {n : ℕ} (hy : LadderPoset.tri e (zfNat n) y ∈ D.L) :
      D.tip e (zfNat n) = y := apply_eq_of_mem (isFunction_of_isFunc h.tip_fn) hy
  refine ⟨⟨h.mem, h.tips, h.sub, fun e he n ↦ ?_, fun _ _ _ _ _ hy hz ↦ ?_,
    fun e he n k y hy hz ↦ ?_, fun e he β hb ↦ ?_⟩, h.cuts, h.tip_fn, h.cut_fn,
    fun e he i hi j hj hij ↦ ?_⟩
  · exact ⟨_, h.tip_lt he (zfNat_mem_omega n),
      pair_apply_mem_of_isFunc h.tip_fn (ZFSet.pair_mem_prod.mpr ⟨he, zfNat_mem_omega n⟩)⟩
  · exact (heq hy).symm.trans (heq hz)
  · have eq := (heq hy).trans (heq hz).symm
    rcases lt_trichotomy n k with hlt | h | hgt
    · exact (ZFSet.mem_irrefl _ (eq ▸ h.strict he hlt)).elim
    · exact h
    · exact (ZFSet.mem_irrefl _ (eq ▸ h.strict he hgt)).elim
  · obtain ⟨i, hi⟩ := h.passes he hb
    filter_upwards [eventually_gt_atTop i] with n hn y hy
    rw [← heq hy]
    exact ((isOrdinal_aleph1In.mem (h.sub he)).mem (h.tip_lt he (zfNat_mem_omega n))).subset_of_mem
      (h.strict he hn) hi
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
    exact h.strict he (zfNat_mem_iff.mp hij)

end Decoded

end TopologyByExample.Forcing.VariableLadders
