/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Exponent
public import TopologyByExample.OpenProblems.Resolved.Widths.Priority
public import Mathlib.GroupTheory.Exponent

/-!
# Choosing independent elements of prescribed order

Modulo a small subgroup, the image of the m-torsion still has exponent m
whenever each subgroup (dG)[k] with dk=m and d<m is sufficiently large.
An element of full order in this image gives the required choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open MixedGroups

variable {G : Type} [AddCommGroup G]

theorem piece_mem {d k m : ℕ} (he : d * k = m) {H : AddSubgroup G}
    (h : ∀ y : G, m • y = 0 → d • y ∈ H) (x : Piece G d k) : x.val.val ∈ H := by
  obtain ⟨y, hy⟩ := x.val.property
  have he' : d • y = x.val.val := hy
  have hk : k • x.val.val = 0 :=
    congrArg Subtype.val (show k • x.val = 0 from x.property)
  rw [← he']
  apply h
  rw [← he, mul_comm, mul_smul, he', hk]

theorem supply_of_pieces {m : ℕ} (hm : 0 < m) (hm' : m ≠ 1) {κ : Cardinal.{0}}
    (hs : ∀ d k, d * k = m → d < m → κ ≤ #(Piece G d k)) : Supply G κ m := by
  intro H hH
  let T := (times G m).ker
  let π := QuotientAddGroup.mk' H
  let F := π.comp T.subtype
  have hk (x : F.range) : m • x = 0 := by
    obtain ⟨y, hy⟩ := x.property
    apply Subtype.ext
    rw [AddSubgroup.coe_nsmul, ← hy, ← map_nsmul,
      show m • y = 0 from Subtype.ext (show m • y.val = 0 from y.property), map_zero]
    rfl
  have hex : AddMonoid.ExponentExists F.range := ⟨m, hm, hk⟩
  let d := AddMonoid.exponent F.range
  have hd : d ∣ m := AddMonoid.exponent_dvd_iff_forall_nsmul_eq_zero.mpr hk
  have he : d = m := by
    rcases (Nat.le_of_dvd hm hd).eq_or_lt with h | h
    · exact h
    obtain ⟨k, hk⟩ := hd
    have hker (y : G) (hy : m • y = 0) : d • y ∈ H := by
      let z := F.rangeRestrict ⟨y, hy⟩
      have hz : d • π y = 0 := congrArg Subtype.val (AddMonoid.exponent_nsmul_eq_zero z)
      exact (QuotientAddGroup.eq_zero_iff _).mp ((map_nsmul π d y).trans hz)
    let f (x : Piece G d k) : H := ⟨_, piece_mem hk.symm hker x⟩
    have hi : Injective f := fun _ _ hf ↦
      Subtype.ext (Subtype.ext (congrArg (fun y : H ↦ y.val) hf))
    exact (hH.not_ge ((hs _ _ hk.symm h).trans (mk_le_of_injective hi))).elim
  obtain ⟨z, hz⟩ := AddMonoid.exists_addOrderOf_eq_exponent hex
  obtain ⟨x, hx⟩ := z.property
  have hx' : π x.val = z.val := hx
  have hfree (q : ℤ) (hq : q • x.val ∈ H) : (m : ℤ) ∣ q := by
    have hzero : q • z = 0 := by
      apply Subtype.ext
      rw [AddSubgroup.coe_zsmul, ← hx', ← map_zsmul]
      exact (QuotientAddGroup.eq_zero_iff _).mpr hq
    rw [← hz.trans he]
    exact addOrderOf_dvd_iff_zsmul_eq_zero.mpr hzero
  refine ⟨x.val, ?_, x.property, hfree⟩
  intro hxH
  exact hm' (Nat.eq_one_of_dvd_one (Int.natCast_dvd_natCast.mp
    (show (m : ℤ) ∣ ((1 : ℕ) : ℤ) from hfree 1 (by simpa using hxH))))

end TopologyByExample.OpenProblems.Resolved.Widths
