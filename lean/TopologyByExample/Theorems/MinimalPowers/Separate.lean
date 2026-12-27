/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Extension
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient

/-!
# Detecting elements by prime-power roots

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}

open OpenProblems.Solutions.CompactAbelian

/-- A nonzero element killed by p. -/
theorem nonzero_root (hp : p.Prime) : ∃ z : roots p, p • z = 0 ∧ z ≠ 0 := by
  let t : Angles := Additive.ofMul (circleRootGen p)
  have ht : p • t = 0 := (mem_circleRoots.mp (circleRootGen_mem hp.ne_zero))
  let z : roots p := ⟨t, mem_roots.mpr ⟨1, by rw [pow_one]; exact ht⟩⟩
  exact ⟨z, Subtype.ext ht, fun h ↦ circleRootGen_ne_one hp.one_lt (congrArg Subtype.val h)⟩

/-- The groups of p-power roots, as p varies, separate any discrete
abelian group. -/
theorem detect_prime {A : Type} [AddCommGroup A] {x : A} (hx : x ≠ 0) :
    ∃ p : ℕ, p.Prime ∧ ∃ f : A →+ roots p, f x ≠ 0 := by
  obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd (mt AddMonoid.addOrderOf_eq_one_iff.mp hx)
  let _ := divisibleRoots hp
  obtain ⟨z, hz, hn⟩ := nonzero_root hp
  have hm (n : ℤ) (h : n • x = 0) : n • z = 0 := by
    have hpd := Int.natCast_dvd_natCast.mpr hd
    obtain ⟨m, rfl⟩ := dvd_trans hpd (addOrderOf_dvd_iff_zsmul_eq_zero.mpr h)
    rw [mul_comm, mul_smul, natCast_zsmul, hz, smul_zero]
  obtain ⟨f, hf⟩ := extend_one x z hm
  exact ⟨p, hp, f, hf.trans_ne hn⟩

end TopologyByExample.MinimalPowers
