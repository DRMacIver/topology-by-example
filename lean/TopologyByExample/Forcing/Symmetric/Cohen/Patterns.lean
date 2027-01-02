/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Cohen.Rows
import TopologyByExample.Forcing.Model.Expressions

/-!
# Finite patterns among the Cohen reals

Every finite pattern, even one read from a new real in the outer universe,
occurs in a row outside any given finite set of indices. Only its restriction
to finitely many coordinates needs to belong to the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.Cohen

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {i n p F x : ZFSet.{u}}

private theorem read_bit (hG : IsGeneric (forcing M) G) (hp : p ∈ G)
    (hi : i ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) {b : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair i n) b ∈ p) :
    n ∈ val G (row i) ↔ b = zfNat 1 :=
  (matrix M).read_bit hG hp hi hn h

theorem row_nonempty (hG : IsGeneric (forcing M) G) (hi : i ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, n ∈ val G (row i) := by
  have hiM := trans (M := M) omega_mem hi
  have h1 := zfNat_mem (M := M) 1
  obtain ⟨p, hp, ⟨n, hn, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i n) (zfNat 1) ∈ p)
    (by zfdef) (by
      intro q hq _
      obtain ⟨k, hk, -⟩ := exists_nat_notMem_pair_dom ((mem_cohenPoset_P omega_mem).mp hq).2.2.2 i i
      have hr := insert_mem_cohenPoset omega_mem hq
        (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega k⟩) hk zfNat_one_mem_two
      exact ⟨_, hr, (cohenPoset_le_iff omega_mem).mpr
        ⟨hr, hq, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩, _, zfNat_mem_omega k,
        ZFSet.mem_insert _ _⟩)
  exact ⟨n, hn, (read_bit hG hp hi hn h).mpr rfl⟩

open Classical in
private noncomputable def digit (x n : ZFSet.{u}) : ZFSet.{u} :=
  if n ∈ x then zfNat 1 else ∅

private theorem write_pattern (hi : i ∈ ZFSet.omega) (x : ZFSet.{u})
    (hF : F ∈ finSubsetsIn M ZFSet.omega) (hp : p ∈ (forcing M).P)
    (hfree : ∀ n ∈ F, ZFSet.pair i n ∉ dom p) :
    ∃ q ∈ (forcing M).P, p ⊆ q ∧ ∀ n ∈ F, ZFSet.pair (ZFSet.pair i n) (digit x n) ∈ q := by
  revert p
  revert F
  apply finSubsetsIn_induction omega_mem
  · exact fun {p} hp _ ↦ ⟨p, hp, fun _ h ↦ h, fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  · intro F _ n hn ih p hp hfree
    by_cases h : n ∈ F
    · have e : insert n F = F := ZFSet.ext fun m ↦ ZFSet.mem_insert_iff.trans
        ⟨fun h' ↦ h'.elim (fun e ↦ e.symm ▸ h) id, Or.inr⟩
      rw [e] at hfree ⊢
      exact ih hp hfree
    have hd : digit x n ∈ zfNat 2 := by
      unfold digit
      split
      · exact zfNat_one_mem_two
      · exact zero_mem_two
    have hr := insert_mem_cohenPoset omega_mem hp (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
      (hfree n (ZFSet.mem_insert _ _)) hd
    obtain ⟨q, hq, hs, ht⟩ := ih hr (by
      intro m hm
      rw [dom_insert_pair, ZFSet.mem_insert_iff]
      rintro (he | he)
      · exact h ((ZFSet.pair_inj.mp he).2 ▸ hm)
      exact hfree _ (ZFSet.mem_insert_of_mem _ hm) he)
    refine ⟨q, hq, fun _ h ↦ hs (ZFSet.mem_insert_of_mem _ h), fun m hm ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
    · exact hs (ZFSet.mem_insert _ _)
    exact ht _ hm

/-- Only the finiteness of the coordinates and exclusions is needed externally. -/
theorem pattern (hG : IsGeneric (forcing M) G) (x : ZFSet.{u})
    (hF : {n | n ∈ F}.Finite) (hs : F ⊆ ZFSet.omega) {A : Set ZFSet.{u}} (hA : A.Finite) :
    ∃ i ∈ ZFSet.omega, i ∉ A ∧ ∀ n ∈ F, n ∈ val G (row i) ↔ n ∈ x := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hf := mem_finSubsetsIn_of_finite hw hF hs
  have hF' := mem_of_mem_finSubsetsIn hw hf
  have hx := mem_of_mem_finSubsetsIn hw (mem_finSubsetsIn_of_subset
    (G := x ∩ F) hw hf fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨B, hb, hB⟩ := exists_mem_finSubsetsIn hw
    (hA.inter_of_left {i | i ∈ ZFSet.omega}) fun _ h ↦ h.2
  have hB' := mem_of_mem_finSubsetsIn hw hb
  have h1 := zfNat_mem (M := M) 1
  obtain ⟨p, hp, ⟨i, hi, hi', h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ ∃ i ∈ ZFSet.omega, i ∉ B ∧
      ∀ n ∈ F, ZFSet.pair (ZFSet.pair i n) (digit (x ∩ F) n) ∈ p)
    (by unfold digit; zfdef) (by
      intro q hq _
      have hd := ((mem_cohenPoset_P omega_mem).mp hq).2.2.2
      obtain ⟨k, hk⟩ :=
        ((hA.union (finite_dom hd.finite)).preimage zfNat_injective.injOn).exists_notMem
      obtain ⟨r, hr, hrq, ht⟩ := write_pattern (zfNat_mem_omega k) (x ∩ F) hf hq
        (fun n _ h ↦ hk (.inr (mem_dom.mpr ⟨n, h⟩)))
      exact ⟨r, hr, (cohenPoset_le_iff omega_mem).mpr ⟨hr, hq, hrq⟩, _, zfNat_mem_omega k,
        fun h ↦ hk (.inl ((hB _).mp h).1), ht⟩)
  refine ⟨i, hi, fun h ↦ hi' ((hB i).mpr ⟨h, hi⟩), fun n hn ↦ ?_⟩
  rw [read_bit hG hp hi (hs hn) (h n hn)]
  have hne : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦ Nat.zero_ne_one (zfNat_injective h)
  simp [digit, hn, hne]

end TopologyByExample.Forcing.Symmetric.Cohen
