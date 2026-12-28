/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Rename
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Prescribing fresh bits of a Cohen real

Every finite assignment has a common upper bound on its bit positions.
One may extend a condition by prescribing a constant value on any
finite set of fresh positions in one coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ q i b : ZFSet.{u}} (hk : κ ∈ M)

/-- Bit positions anywhere in a condition lie below one integer. -/
theorem bound (hq : q ∈ (cohenPoset M κ hk).P) :
    ∃ k ∈ ZFSet.omega, ∀ i m b, Bit q i m b → m ∈ k := by
  let U : Set ℕ := {n | ∃ i b, Bit q i (zfNat n) b}
  have hu : U.Finite := by
    refine finite_of_relation (finite_dom (finite_bits hk hq))
      (fun z n ↦ ∃ i, z = ZFSet.pair i (zfNat n)) ?_ ?_
    · rintro _ _ _ _ ⟨_, rfl⟩ ⟨_, h⟩
      exact zfNat_injective (ZFSet.pair_inj.mp h).2
    rintro n ⟨i, b, h⟩
    exact ⟨_, mem_dom.mpr ⟨b, h⟩, i, rfl⟩
  obtain ⟨l, hl⟩ := hu.bddAbove
  refine ⟨_, zfNat_mem_omega (l + 1), fun i m b h ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (bit_bounds hk hq h).1.2
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hl (show n ∈ U from ⟨i, b, h⟩)))

/-- Prescribe one bit value at a finite set of unused positions. The
result has precisely these bits and the original assignments. -/
theorem assign (hq : q ∈ (cohenPoset M κ hk).P) (hi : i ∈ κ) (hb : b ∈ zfNat 2)
    {U : Set ZFSet.{u}} (hu : U.Finite) (hw : ∀ m ∈ U, m ∈ ZFSet.omega)
    (hf : ∀ m ∈ U, ∀ c, ¬Bit q i m c) :
    ∃ r ∈ (cohenPoset M κ hk).P, (cohenPoset M κ hk).Le r q ∧
      ∀ j m c, Bit r j m c ↔ Bit q j m c ∨ (j = i ∧ m ∈ U ∧ c = b) := by
  let f (m : ZFSet.{u}) := ZFSet.pair (ZFSet.pair i m) b
  let T := {x | x ∈ q} ∪ f '' U
  have ht : T.Finite := (finite_bits hk hq).union (hu.image f)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hm : T ⊆ M := by
    rintro _ (hx | ⟨m, h, rfl⟩)
    · exact trans (trans (cohenPoset M κ hk).P_mem hq) hx
    exact pair_mem (pair_mem (trans hk hi) (trans hω (hw _ h)))
      (trans (trans hω (zfNat_mem_omega 2)) hb)
  obtain ⟨r, hrm, hrf, hr⟩ := exists_isFiniteIn_of_finite ht hm
  have bit (j m c) : Bit r j m c ↔ Bit q j m c ∨ (j = i ∧ m ∈ U ∧ c = b) := by
    rw [Bit, hr]
    refine or_congr_right ?_
    constructor
    · rintro ⟨n, hn, he⟩
      obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp he.symm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨rfl, hn, rfl⟩
    rintro ⟨rfl, h, rfl⟩
    exact ⟨m, h, rfl⟩
  have sub : r ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) := by
    intro x hx
    rcases (hr _).mp hx with h | ⟨m, h, rfl⟩
    · exact ((mem_cohenPoset_P hk).mp hq).2.1 h
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hw _ h⟩, hb⟩
  have hr' : r ∈ (cohenPoset M κ hk).P := by
    refine (mem_cohenPoset_P hk).mpr ⟨hrm, sub, ⟨?_, ?_⟩,
      isFiniteIn_of_finite (dom_mem hrm) (finite_dom (IsFiniteIn.finite hrf))⟩
    · intro x hx
      obtain ⟨u, _, v, _, he⟩ := ZFSet.mem_prod.mp (sub hx)
      exact ⟨u, v, he⟩
    intro z c d hc hd
    obtain ⟨j, _, m, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hc)).1
    rcases (bit j m c).mp hc with h | ⟨he, hmu, heb⟩
    · rcases (bit j m d).mp hd with h' | ⟨he, hmu, _⟩
      · exact bit_unique hk hq h h'
      exact (hf _ hmu _ (he ▸ h)).elim
    rcases (bit j m d).mp hd with h' | ⟨_, _, he'⟩
    · exact (hf _ hmu _ (he ▸ h')).elim
    exact heb.trans he'.symm
  exact ⟨r, hr', (cohenPoset_le_iff hk).mpr
    ⟨hr', hq, fun _ hx ↦ (hr _).mpr (.inl hx)⟩, bit⟩

end TopologyByExample.Forcing.PropertyDCohen
