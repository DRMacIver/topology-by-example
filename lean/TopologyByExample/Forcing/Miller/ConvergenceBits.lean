/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementThinDiagonal

/-!
# An internal convergent subsequence of a sequence of subsets of ω

Thin one bit at a time and take an internal diagonal. Separation then
forms the set of bits eventually present on the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerConvergence

variable {I F : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem monochrome (hq : ∀ x i, Delta0Pred M fun ρ ↦ Q (ρ x) (ρ i))
    (hI : I ∈ M) (hi : IsInfiniteSubOmega I) {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ (∀ i ∈ J, x ∈ i) ∧
      ∀ i ∈ J, ∀ j ∈ J, (Q x i ↔ Q x j) := by
  let L := ZFSet.sep (fun i ↦ x ∈ i ∧ Q x i) I
  have hxm := trans (omega_mem (M := M)) hx
  have hd : Definable1 M (Q x) := ((hq 0 1).spec hxm).toDefinable
  have hm : Definable1 M (fun i ↦ x ∈ i) := (Delta0Pred.const_mem hxm 0).toDefinable
  have hl : L ∈ M :=
    sep_mem_of_definable (P := fun i ↦ x ∈ i ∧ Q x i) (hm.and hd) hI
  by_cases h : ∀ N ∈ ZFSet.omega, ∃ i ∈ L, N ∈ i
  · exact ⟨L, hl, ZFSet.sep_subset, ⟨fun _ hx ↦ hi.1 (ZFSet.mem_sep.mp hx).1, h⟩,
      fun _ hx ↦ (ZFSet.mem_sep.mp hx).2.1, fun _ hx _ hy ↦
        ⟨fun _ ↦ (ZFSet.mem_sep.mp hy).2.2, fun _ ↦ (ZFSet.mem_sep.mp hx).2.2⟩⟩
  obtain ⟨N, hN⟩ := not_forall.mp h
  obtain ⟨hn, hb⟩ := not_imp.mp hN
  let R := ZFSet.sep (fun i ↦ x ∈ i ∧ ¬ Q x i) I
  have hr : R ∈ M :=
    sep_mem_of_definable (P := fun i ↦ x ∈ i ∧ ¬ Q x i) (hm.and hd.not) hI
  refine ⟨R, hr, ZFSet.sep_subset, ⟨fun _ hj ↦ hi.1 (ZFSet.mem_sep.mp hj).1, ?_⟩,
    fun _ hj ↦ (ZFSet.mem_sep.mp hj).2.1, fun _ hj _ hk ↦
      ⟨fun H ↦ ((ZFSet.mem_sep.mp hj).2.2 H).elim,
        fun H ↦ ((ZFSet.mem_sep.mp hk).2.2 H).elim⟩⟩
  intro k hk
  obtain ⟨i, hii, hgt⟩ := hi.2 _ (union_mem_of_isOrdinal isOrdinal_omega hx
    (union_mem_of_isOrdinal isOrdinal_omega hn hk))
  have ho := isOrdinal_omega.mem (hi.1 hii)
  have hxi := (isOrdinal_omega.mem hx).mem_of_subset_of_mem ho
    (fun _ hj ↦ ZFSet.mem_union.mpr (.inl hj)) hgt
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hii, hxi, fun h ↦ hb ⟨_, ZFSet.mem_sep.mpr
    ⟨hii, hxi, h⟩, ?_⟩⟩, ?_⟩
  · exact (isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
      (fun _ hj ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hj)))) hgt
  exact (isOrdinal_omega.mem hk).mem_of_subset_of_mem ho
    (fun _ hj ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hj)))) hgt

/-- An internal diagonal sequence of binary columns converges to an internal real. -/
theorem thin_bits (hI : I ∈ M) (hi : IsInfiniteSubOmega I)
    (hq : ∀ x i, Delta0Pred M fun ρ ↦ Q (ρ x) (ρ i)) :
    ∃ J ∈ M, J ⊆ I ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ powersetIn M ZFSet.omega,
      ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i → ∀ x ∈ k, (Q x i ↔ x ∈ B) := by
  let R (x i j) := Q x i ↔ Q x j
  have hr (x i j) : Delta0Pred M fun ρ ↦ R (ρ x) (ρ i) (ρ j) :=
    (hq x i).iff (hq x j)
  obtain ⟨J, hj, hji, hinf, htail⟩ := AgreementThin.diagonal (R := R) hr hI hi
    (fun _ hp _ hpi _ hx ↦ monochrome (Q := Q) hq hp hpi hx)
  let L (x) := ∃ m ∈ ZFSet.omega, ∀ i ∈ J, m ∈ i → Q x i
  have hl : Definable1 M L := DefinablePred.bex_const trans omega_mem
    (DefinablePred.ball_const trans hj
      ((DefinablePred.mem nonempty 1 0).imp (hq 2 0).toDefinable))
  let B := ZFSet.sep L ZFSet.omega
  have hb : B ∈ powersetIn M ZFSet.omega := (mem_powersetIn omega_mem).mpr
    ⟨sep_mem_of_definable hl omega_mem, ZFSet.sep_subset⟩
  refine ⟨J, hj, hji, hinf, B, hb, fun k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  clear hk
  induction k with
  | zero => exact ⟨_, ZFSet.omega_zero, fun _ _ _ x hx ↦ (ZFSet.notMem_empty x hx).elim⟩
  | succ k ih =>
    obtain ⟨m, hm, hprev⟩ := ih
    obtain ⟨N, hN⟩ := htail k
    have hw := zfNat_mem_omega.{u} N
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega hm hw, fun i hii hgt x hx ↦ ?_⟩
    have ho := isOrdinal_omega.mem (hinf.1 hii)
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · have hni := (isOrdinal_omega.mem hw).mem_of_subset_of_mem ho
        (fun _ hj ↦ ZFSet.mem_union.mpr (.inr hj)) hgt
      have he (j) (hj : j ∈ J) (hn : zfNat N ∈ j) : Q (zfNat k) i ↔ Q (zfNat k) j := by
        obtain ⟨p, rfl⟩ := mem_omega_iff.mp (hinf.1 hii)
        obtain ⟨q, rfl⟩ := mem_omega_iff.mp (hinf.1 hj)
        exact hN p (zfNat_mem_iff.mp hni).le hii q (zfNat_mem_iff.mp hn).le hj
      refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, _, hw,
        fun j hj hn ↦ (he j hj hn).mp h⟩, fun h ↦ ?_⟩
      obtain ⟨-, a, ha, hh⟩ := ZFSet.mem_sep.mp h
      obtain ⟨j, hj, hgt'⟩ := hinf.2 _ (union_mem_of_isOrdinal isOrdinal_omega ha hw)
      have ho' := isOrdinal_omega.mem (hinf.1 hj)
      exact (he _ hj ((isOrdinal_omega.mem hw).mem_of_subset_of_mem ho'
        (fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)) hgt')).mpr
        (hh _ hj ((isOrdinal_omega.mem ha).mem_of_subset_of_mem ho'
          (fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)) hgt'))
    exact hprev _ hii ((isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
      (fun _ hj ↦ ZFSet.mem_union.mpr (.inl hj)) hgt) x hx

end MillerConvergence

end TopologyByExample.Forcing
