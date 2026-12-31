/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Bounds
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.Algebra.Module.ZMod

/-!
# Layers of the p-torsion in a bounded group

For a fixed prime, intersect the elements killed by p with the
successive power multiples. The chain ends by the p-part of any
positive exponent bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N p b t i j : ℕ}

/-- Elements killed by n. -/
abbrev killed (D : Type) [AddCommGroup D] (n : ℕ) := (n • AddMonoidHom.id D).ker

/-- The i-th step of the height filtration on the p-torsion. -/
def layer (D : Type) [AddCommGroup D] (p i : ℕ) :=
  killed D p ⊓ multiplesOf D (p ^ i)

/-- The p-part of a positive exponent bound. -/
structure Part (N p b t : ℕ) : Prop where
  prime : p.Prime
  positive : 0 < b
  coprime : p.Coprime t
  eqn : N = p ^ b * t

theorem part_exists (hN : N ≠ 0) (hp : p.Prime) (hd : p ∣ N) :
    ∃ b t, Part N p b t := by
  obtain ⟨b, t, ht, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hN p hp.ne_one
  refine ⟨b, t, hp, Nat.pos_of_ne_zero ?_, hp.coprime_iff_not_dvd.mpr ht, he⟩
  rintro rfl
  exact ht (by simpa [he] using hd)

theorem killed_of_dvd {x : D} (hx : i • x = 0) (h : i ∣ j) : j • x = 0 := by
  obtain ⟨u, rfl⟩ := h
  rw [mul_comm, mul_smul, hx, smul_zero]

theorem killed_prime {x : D} (hx : p • x = 0) (hb : 0 < b) : p ^ b • x = 0 :=
  killed_of_dvd hx (dvd_pow_self _ hb.ne')

theorem coprime_zero (h : i.Coprime j) {x : D} (hi : i • x = 0) (hj : j • x = 0) : x = 0 := by
  obtain ⟨u, v, huv⟩ := h.isCoprime
  have e := congrArg (fun n : ℤ ↦ n • x) huv
  simpa only [add_smul, mul_smul, natCast_zsmul, hi, hj, smul_zero, add_zero, one_smul]
    using e.symm

theorem Part.cap (h : Part N p b t) (hD : ∀ x : D, N • x = 0) {x : D}
    (hx : p ^ b • x = 0) (hd : x ∈ multiplesOf D (p ^ b)) : x = 0 := by
  obtain ⟨y, he⟩ := hd
  change p ^ b • y = x at he
  apply coprime_zero (h.coprime.pow_left b) hx
  rw [← he, ← mul_smul, mul_comm, ← h.eqn, hD]

theorem Part.bottom (h : Part N p b t) (hD : ∀ x : D, N • x = 0) :
    layer D p b = ⊥ :=
  eq_bot_iff.mpr fun _ hx ↦ h.cap hD (killed_prime hx.1 h.positive) hx.2

theorem multiple_mono (h : i ∣ j) : multiplesOf D j ≤ multiplesOf D i := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨k, rfl⟩ := h
  exact ⟨k • x, (mul_smul i k x).symm⟩

theorem layer_mono (h : i ≤ j) : layer D p j ≤ layer D p i :=
  inf_le_inf_left _ (multiple_mono (pow_dvd_pow p h))

theorem layer_zero : layer D p 0 = killed D p := by
  refine inf_eq_left.mpr fun x _ ↦ ⟨x, ?_⟩
  exact (show p ^ 0 • x = x by simp)

/-- Additive maps which do not decrease p-height on the elements killed by p. -/
def Preserves (p : ℕ) (f : killed D p →+ killed E p) : Prop :=
  ∀ i (x : killed D p), x.val ∈ multiplesOf D (p ^ i) →
    (f x).val ∈ multiplesOf E (p ^ i)

end TopologyByExample.OpenProblems.Resolved.BohrLayers
