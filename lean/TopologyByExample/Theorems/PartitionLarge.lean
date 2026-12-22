/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Infinite sequences of large block sizes

An infinite collection of distinct block sizes at least the continuum
can fit below every measurable cardinal. It can also fit strictly below
the power set of the continuum if those two sizes straddle aleph-omega.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.PartitionModels

universe u

/-- There are infinitely many cardinalities from the continuum through `k`. -/
def Room (k : Cardinal.{u}) : Prop :=
  ∃ f : ℕ → Cardinal.{u}, Function.Injective f ∧ ∀ n, 𝔠 ≤ f n ∧ f n ≤ k

/-- Any larger upper bound admits the same block sizes. -/
theorem Room.mono {k l : Cardinal.{u}} (h : Room k) (hkl : k ≤ l) : Room l := by
  obtain ⟨f, hf, hb⟩ := h
  exact ⟨f, hf, fun n ↦ ⟨(hb n).1, (hb n).2.trans hkl⟩⟩

/-- Iterating power sets from the continuum and taking a countable product
gives an upper bound below every measurable cardinal. -/
theorem exists_room :
    ∃ k : Cardinal.{0}, 2 ^ 𝔠 < k ∧ Room k ∧ BelowMeasurable k.out := by
  let f (n : ℕ) := (fun k : Cardinal.{0} ↦ 2 ^ k)^[n] 𝔠
  have step (n : ℕ) : f (n + 1) = 2 ^ f n := Function.iterate_succ_apply' _ _ _
  have hs : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ (cantor _).trans_eq (step n).symm
  have hc (n : ℕ) : 𝔠 ≤ f n := hs.monotone (Nat.zero_le n)
  let A (n : ℕ) := (f n).out
  have hb (n : ℕ) : BelowMeasurable (A n) := by
    induction n with
    | zero =>
      apply BelowMeasurable.two_continuum
      exact (mk_out _).trans_le (cantor _).le
    | succ n ih =>
      apply BelowMeasurable.of_le _ ih.powerset
      simp only [A, mk_out, mk_set, step, le_refl]
  have hn (n : ℕ) : Nonempty (A n) := mk_ne_zero_iff.mp
    ((aleph0_pos.trans_le (aleph0_le_continuum.trans (hc n))).trans_eq (mk_out _).symm).ne'
  have hle (n : ℕ) : f n ≤ #(∀ i, A i) := by
    refine (mk_out _).symm.trans_le (mk_le_of_surjective (f := fun g : ∀ i, A i ↦ g n) ?_)
    intro x
    exact ⟨Function.update (fun i ↦ Classical.choice (hn i)) n x, Function.update_self ..⟩
  exact ⟨_, (hs (Nat.lt_succ_self 1)).trans_le (hle 2), ⟨f, hs.injective, fun n ↦
    ⟨hc n, hle n⟩⟩, BelowMeasurable.of_le (mk_out _).le
      (BelowMeasurable.pi BelowMeasurable.of_countable hb)⟩

/-- A set carrying a nonprincipal countably complete ultrafilter exceeds
the bound obtained from iterated power sets. -/
theorem room_of_not_below {A : Type} (h : ¬ BelowMeasurable A) : Room #A := by
  obtain ⟨k, -, hr, hb⟩ := exists_room
  apply hr.mono
  exact le_of_not_ge fun hle ↦ h (BelowMeasurable.of_le (hle.trans_eq (mk_out _).symm) hb)

/-- When the continuum is below aleph-omega and its power set is at least
aleph-omega, the finite alephs supply the sizes. König's theorem gives
the strict upper bound. -/
theorem room_gap (h : 𝔠 < aleph.{0} ω) (hp : aleph.{0} ω ≤ 2 ^ 𝔠) :
    ∃ k : Cardinal.{0}, 𝔠 < k ∧ k < 2 ^ 𝔠 ∧ Room k := by
  refine ⟨aleph ω, h, hp.lt_of_ne ?_, ?_⟩
  · intro he
    have hc : 𝔠 < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
      lt_cof_ord_power aleph0_le_continuum Cardinal.one_lt_two
    rw [← he, show (aleph.{0} ω).ord.cof = ℵ₀ by simp] at hc
    exact hc.not_ge aleph0_le_continuum
  obtain ⟨a, ha, hc⟩ := (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).mp h
  obtain ⟨i, rfl⟩ := Ordinal.lt_omega0.mp ha
  refine ⟨fun n ↦ aleph ↑(i + n), ?_, fun n ↦ ⟨?_, ?_⟩⟩
  · intro m n he
    exact Nat.add_left_cancel (Nat.cast_injective (aleph.injective he))
  · exact hc.le.trans (aleph_le_aleph.mpr (Nat.cast_le.mpr (Nat.le_add_right i n)))
  exact (aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)).le

/-- The same sequence fits at the power set of the continuum. -/
theorem room_power (h : 𝔠 < aleph.{0} ω) (hp : aleph.{0} ω ≤ 2 ^ 𝔠) : Room.{0} (2 ^ 𝔠) := by
  obtain ⟨k, -, hk, hr⟩ := room_gap h hp
  exact hr.mono hk.le

end TopologyByExample.PartitionModels
