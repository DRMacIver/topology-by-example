/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Alphabet
public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Supply
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# The algebraic conditions supply independent generators

For a regular sequence of finite exponent m, quotient the m-torsion by its
intersection with a small subgroup. Any decrease of exponent would produce
a small infinite subgroup ruled out by CC. The resulting bounded abelian
group contains an element of order equal to its exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Multiplicative

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open Opit2Ch38To55 MixedGroups

variable {G : Type} [AddCommGroup G]

theorem infinite_multiples {s : ℕ → G} {m : ℕ} (hs : Regular m s)
    {q : ℕ} (hq : ¬ m ∣ q) : (range fun n ↦ q • s n).Infinite := by
  intro hf
  have h (x : G) : {n | q • s n = x}.Finite := by
    simpa only [natCast_zsmul] using hs.finite (q : ℤ) (mt Int.natCast_dvd_natCast.mp hq) x
  have hh := hf.biUnion fun x _ ↦ h x
  exact infinite_univ (α := ℕ) (hh.subset fun i _ ↦
    mem_iUnion₂.mpr ⟨_, mem_range_self i, rfl⟩)

theorem supply_infinite_order (hps : SatisfiesPS (Multiplicative G))
    {s : ℕ → G} (hs : Regular 0 s) : Supply G 𝔠 0 := by
  classical
  rcases hps with ⟨I, b, hI, hb⟩ | ⟨n, hn, h⟩
  · refine supply_of_family aleph0_lt_continuum hI.ge (by decide)
      (fun i ↦ (b i).toAdd) (fun _ ↦ zero_smul _ _) ?_
    intro q hq i j he
    by_contra hne
    have hp : b i ^ q = b j ^ q := toAdd.injective (by rw [toAdd_zpow, toAdd_zpow]; exact he)
    let c (k : I) := if k = i then q else -q
    have hprod : ({i, j} : Finset I).prod (fun k ↦ b k ^ c k) = 1 := by
      simp [c, hne, Ne.symm hne, hp]
    exact hq (by simpa [c] using hb _ _ hprod i (by simp))
  · exfalso
    apply infinite_multiples hs (show ¬ (0 : ℕ) ∣ n by simp [hn.ne'])
    apply (finite_singleton (0 : G)).subset
    rintro _ ⟨i, rfl⟩
    have he := congrArg toAdd (h (ofAdd (s i)))
    rw [toAdd_pow] at he
    exact he

theorem exponent_lower (hcc : SatisfiesCC (Multiplicative G))
    {s : ℕ → G} {m : ℕ} (hm : 0 < m) (hs : Regular m s)
    {H : AddSubgroup G} (hH : #H < 𝔠) {d : ℕ} (hd : 0 < d) (hdvd : d ∣ m)
    (hker : ∀ x : G, m • x = 0 → d • x ∈ H) : d = m := by
  by_contra hn
  have hinf := infinite_multiples hs (show ¬ m ∣ d from fun h ↦ hn (Nat.dvd_antisymm hdvd h))
  obtain ⟨k, hk⟩ := hdvd
  have hkp : 0 < k := Nat.pos_of_ne_zero fun h ↦ hm.ne' (by rw [hk, h, mul_zero])
  let S := {x : Multiplicative G | (∃ y, y ^ d = x) ∧ x ^ k = 1}
  have ht (x : S) : x.val.toAdd ∈ H := by
    obtain ⟨⟨y, hy⟩, hy'⟩ := x.property
    rw [← hy, toAdd_pow]
    apply hker
    rw [hk, mul_comm, mul_smul, ← toAdd_pow, hy, ← toAdd_pow, hy']
    rfl
  rcases hcc d k hd hkp with hf | hbig
  · apply hinf
    apply (hf.image toAdd).subset
    rintro _ ⟨n, rfl⟩
    refine ⟨ofAdd (d • s n), ⟨⟨ofAdd (s n), toAdd.injective (by rw [toAdd_pow]; rfl)⟩,
      toAdd.injective ?_⟩, rfl⟩
    rw [toAdd_pow, toAdd_ofAdd, ← mul_smul, mul_comm, ← hk, hs.kill]
    rfl
  · let F (x : S) : H := ⟨_, ht x⟩
    have hi : Injective F := fun x y he ↦
      Subtype.ext (toAdd.injective (congrArg (fun z : H ↦ z.val) he))
    exact hH.not_ge (hbig.trans (mk_le_of_injective hi))

theorem supply_finite_order (hcc : SatisfiesCC (Multiplicative G))
    {s : ℕ → G} {m : ℕ} (hm : 0 < m) (hs : Regular m s) : Supply G 𝔠 m := by
  intro H hH
  let N : AddSubgroup G := {
    carrier := {x | m • x = 0}
    zero_mem' := smul_zero _
    add_mem' := fun hx hy ↦ by
      simp only [mem_ofPred_eq] at hx hy ⊢
      rw [smul_add, hx, hy, add_zero]
    neg_mem' := fun hx ↦ by
      simp only [mem_ofPred_eq] at hx ⊢
      rw [smul_neg, hx, neg_zero] }
  let π := QuotientAddGroup.mk' H
  let F := π.comp N.subtype
  have hkill (x : F.range) : m • x = 0 := by
    obtain ⟨y, hy⟩ := x.property
    apply Subtype.ext
    rw [AddSubgroup.coe_nsmul, ← hy, ← map_nsmul]
    have hz : m • y = 0 := Subtype.ext y.property
    rw [hz, map_zero]
    rfl
  have hex : AddMonoid.ExponentExists F.range := ⟨m, hm, hkill⟩
  let d := AddMonoid.exponent F.range
  have hm' : d = m := by
    refine exponent_lower hcc hm hs hH hex.exponent_pos
      (AddMonoid.exponent_dvd_iff_forall_nsmul_eq_zero.mpr hkill) ?_
    intro x hx
    let z := F.rangeRestrict ⟨x, hx⟩
    have hz : d • π x = 0 := congrArg Subtype.val (AddMonoid.exponent_nsmul_eq_zero z)
    exact (QuotientAddGroup.eq_zero_iff _).mp ((map_nsmul π d x).trans hz)
  obtain ⟨z, hz⟩ := AddMonoid.exists_addOrderOf_eq_exponent hex
  obtain ⟨x, hx⟩ := z.property
  have he : π x.val = z.val := hx
  have hfree (q : ℤ) (hq : q • x.val ∈ H) : (m : ℤ) ∣ q := by
    have hzero : q • z = 0 := by
      apply Subtype.ext
      rw [AddSubgroup.coe_zsmul, ← he, ← map_zsmul]
      exact (QuotientAddGroup.eq_zero_iff _).mpr hq
    rw [← hz.trans hm']
    exact addOrderOf_dvd_iff_zsmul_eq_zero.mpr hzero
  refine ⟨x.val, ?_, x.property, hfree⟩
  intro hxH
  exact hs.ne_one (Nat.eq_one_of_dvd_one (Int.natCast_dvd_natCast.mp
    (show (m : ℤ) ∣ ((1 : ℕ) : ℤ) from hfree 1 (by simpa using hxH))))

theorem supply (hps : SatisfiesPS (Multiplicative G)) (hcc : SatisfiesCC (Multiplicative G))
    {m : ℕ} {s : ℕ → G} (hs : Regular m s) : Supply G 𝔠 m := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · exact supply_infinite_order hps hs
  · exact supply_finite_order hcc hm hs

end TopologyByExample.OpenProblems.Resolved.FinalRows
