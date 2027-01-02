/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Antichains
public import TopologyByExample.Forcing.RowBounds.Spike
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Matching a value on an initial segment

A nice name need only give a total function in the extension of
interest. Include the option of making all values impossible, which
cannot occur in that extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- The set of labels in the first n places of a row. -/
def Initial (e i n A : ZFSet.{u}) : Prop :=
  (∀ j ∈ n, apply e (ZFSet.pair i j) ∈ A) ∧
    ∀ s ∈ A, ∃ j ∈ n, apply e (ZFSet.pair i j) = s

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {F i M n A p : ZFSet.{u}}

theorem ClosedRow.initial (h : S.ClosedRow F i M) (hn : n ∈ ZFSet.omega) :
    ∃ A ∈ finSubsetsIn V (aleph2In V), Initial S.e i n A := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hf := (finite_zfNat k).image (fun j ↦ apply S.e (ZFSet.pair i j))
  obtain ⟨A, hA, hAf, hA'⟩ := exists_isFiniteIn_of_finite (M := V) hf fun s hs ↦ by
    obtain ⟨j, hj, rfl⟩ := hs
    exact trans aleph2In_mem (S.at_mem h.index (isOrdinal_omega.isTransitive _ hn hj))
  have h' (s) : s ∈ A ↔ ∃ j ∈ zfNat k, apply S.e (ZFSet.pair i j) = s := hA' s
  refine ⟨A, (mem_finSubsetsIn aleph2In_mem).mpr ⟨hA, fun s hs ↦ ?_, hAf⟩,
    fun j hj ↦ (h' _).mpr ⟨j, hj, rfl⟩, fun s hs ↦ (h' s).mp hs⟩
  obtain ⟨j, hj, rfl⟩ := (h' s).mp hs
  exact S.at_mem h.index (isOrdinal_omega.isTransitive _ hn hj)

theorem ClosedRow.finite (h : S.ClosedRow F i M) (hn : n ∈ ZFSet.omega)
    (ha : A ∈ finSubsetsIn V (aleph2In V)) (hA : Initial S.e i n A) :
    A ∈ finSubsetsIn V M := by
  refine mem_finSubsetsIn_of_finite h.mem ((mem_finSubsetsIn_iff aleph2In_mem).mp ha).2 ?_
  intro s hs
  obtain ⟨j, hj, he⟩ := hA.2 _ hs
  exact (h.listed _).mpr ⟨j, isOrdinal_omega.isTransitive _ hn hj, he⟩

theorem ClosedRow.support (h : S.ClosedRow F i M) (hf : S.Codes F)
    (hn : n ∈ ZFSet.omega) (ha : A ∈ finSubsetsIn V (aleph2In V)) (hA : Initial S.e i n A)
    {a v : ZFSet.{u}} (ha' : a ∈ ZFSet.omega)
    (hv : v ∈ apply F (ZFSet.pair (ZFSet.pair n A) a)) :
    i ∉ supp v ∧ ∀ s ∈ supp v, ¬ Outside S.e i s := by
  have hp := (hf.chain (ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩) ha').2.1 hv
  have hs : supp v ⊆ M := fun s h' ↦
    h.closed n hn A (h.finite hn ha hA) s ((S.mem_iff.mp hp).supp_sub h') ⟨a, ha', v, hv, h'⟩
  refine ⟨fun hi ↦ h.fresh (hs hi), fun s hs' hout ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := (h.listed s).mp (hs hs')
  exact hout j hj he

/-- At an initial segment, either no value can be read or we have
matched a certified value with our test. -/
def Settled (S : System V) (F i n A p : ZFSet.{u}) : Prop :=
  (∃ a ∈ ZFSet.omega, ∃ v ∈ apply F (ZFSet.pair (ZFSet.pair n A) a),
    v ⊆ p ∧ cell i n (zfNat 0) a ∈ p) ∨
  (∀ a ∈ ZFSet.omega, ∀ v ∈ apply F (ZFSet.pair (ZFSet.pair n A) a),
    ∀ r ∈ S.poset.P, p ⊆ r → ¬ v ⊆ r)

/-- The dense requirement at threshold m. -/
def Matched (S : System V) (F i m p : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ A ∈ finSubsetsIn V (aleph2In V),
    Initial S.e i n A ∧ S.Settled F i n A p

theorem matched_definable (hf : S.Codes F) (hi : i ∈ aleph2In V)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) : Definable1 V (S.Matched F i m) := by
  have hF := hf.mem
  have hiV := trans aleph2In_mem hi
  have hmV := trans (omega_mem (M := V)) hm
  have hP := S.poset.P_mem
  have h0 := zfNat_mem (M := V) 0
  have hk := finSubsetsIn_mem (aleph2In_mem (M := V))
  have he := S.e_mem
  unfold Matched Settled Initial cell
  zfdef

theorem ClosedRow.dense (h : S.ClosedRow F i M) (hf : S.Codes F)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hp : p ∈ S.poset.P) :
    ∃ t ∈ S.poset.P, S.poset.Le t p ∧ S.Matched F i m t := by
  obtain ⟨q, hq, hpq, n, hn, hmn, hprep⟩ := S.prepare (S.mem_iff.mp hp) h.index hm
  obtain ⟨A, ha, hA⟩ := h.initial hn
  by_cases hdec : ∃ a ∈ ZFSet.omega, ∃ v ∈ apply F (ZFSet.pair (ZFSet.pair n A) a),
      ∃ r ∈ S.poset.P, q ⊆ r ∧ v ⊆ r
  · obtain ⟨a, ha', v, hv, r, hr, hqr, hvr⟩ := hdec
    obtain ⟨hi, hs⟩ := h.support hf hn ha hA ha' hv
    obtain ⟨t, ht, hpt, hvt, he⟩ := hprep.spike (S.mem_iff.mp hr) hpq hqr hvr h.index
      (omega_sub hn) hi hs ha'
    have ht' := S.mem_iff.mpr ht
    exact ⟨t, ht', S.le_iff.mpr ⟨ht', hp, hpt⟩, n, hn, hmn, A, ha, hA,
      .inl ⟨a, ha', v, hv, hvt, he⟩⟩
  have hq' := S.mem_iff.mpr hq
  exact ⟨q, hq', S.le_iff.mpr ⟨hq', hp, hpq⟩, n, hn, hmn, A, ha, hA,
    .inr fun a ha v hv r hr hqr hvr ↦ hdec ⟨a, ha, v, hv, r, hr, hqr, hvr⟩⟩

end System

end TopologyByExample.Forcing.RowBounds

end
