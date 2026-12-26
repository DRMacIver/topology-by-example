/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Poset
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Letters which capture finitely many functions

Let `S` be a countable set in a transitive model. We enumerate the finite sequences of elements of
`S` by the natural numbers. Consider the requests that the number `k` is large, that the `k`-th
sequence is long, and that it contains the restriction of `x` to `d m`, where `m` is its length.
Any finitely many such requests, with different `x`, are met by some `k`. So all of them can be met
by one nonprincipal ultrafilter, as in the capture theorem for trees guided by an ultrafilter.

The argument follows notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S c d m t : ZFSet.{u}}

/-- The finite sequences of elements of a countable set of the model are enumerated by the natural
numbers. -/
theorem exists_enumeration (hS : S ∈ N) (hc : IsCountableIn N S) :
    ∃ t ∈ N, ZFSet.IsFunc ZFSet.omega (finSeqs S) t ∧
      ∀ r ∈ finSeqs S, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k r ∈ t := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := finSeqs_mem_of_mem hS
  have hFc : IsCountableIn N (finSeqs S) := hasInjectionIn_trans hF (finSeqs_mem_of_mem hW) hW
    (hasInjectionIn_finSeqs_map hS hW hc)
    (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (finSeqs_mem_of_mem hW))
  have h0 : (∅ : ZFSet.{u}) ∈ finSeqs S := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact hasSurjectionIn_of_hasInjectionIn hF hW h0 hFc

omit [TransitiveModel N] in
/-- **Finitely many requests can be met.** -/
theorem exists_letter (htf : ZFSet.IsFunc ZFSet.omega (finSeqs S) t)
    (hts : ∀ r ∈ finSeqs S, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k r ∈ t) (hne : ∃ a, a ∈ S)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, ∀ m ∈ ZFSet.omega.{u}, restrict x (apply d m) ∈ S)
    (hc : c ∈ ZFSet.omega.{u}) (hm : m ∈ ZFSet.omega.{u}) :
    ∃ k ∈ ZFSet.omega.{u}, c ∈ k ∧ m ∈ dom (apply t k) ∧
      ∀ x ∈ l, ∃ i, ZFSet.pair i (restrict x (apply d (dom (apply t k)))) ∈ apply t k := by
  classical
  obtain ⟨a, ha⟩ := hne
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hlen (k : ℕ) : ∃ n : ℕ, dom (apply t (zfNat k)) = zfNat n := by
    obtain ⟨n, hn, h⟩ := mem_finSeqs.mp (apply_mem_codomain htf (zfNat_mem_omega k))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, dom_eq_of_isFunc h⟩
  choose len hlen using hlen
  -- a length greater than all lengths of the first sequences
  let n := m + l.length + 1 + ∑ k ∈ Finset.range (c + 1), len k
  let b (i : ℕ) : ZFSet.{u} := if h : i < l.length then restrict l[i] (apply d (zfNat n)) else a
  obtain ⟨r, hr, hri⟩ := exists_finSeq_isFunc (A := S) n b fun i _ ↦ by
    unfold b
    split_ifs with h
    · exact hl _ (List.getElem_mem h) _ (zfNat_mem_omega n)
    · exact ha
  obtain ⟨k, hk, hkr⟩ := hts r (mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, hr⟩)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hkt := apply_eq_of_mem (isFunction_of_isFunc htf) hkr
  have hd := dom_eq_of_isFunc hr
  refine ⟨_, hk, zfNat_mem_iff.mpr ?_, ?_, fun x hx ↦ ?_⟩
  · by_contra hkc
    have h1 : len k = n := by
      have := hlen k
      rw [hkt, hd] at this
      exact (zfNat_injective this).symm
    have h2 := Finset.single_le_sum (f := len) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (by omega : k < c + 1))
    omega
  · rw [hkt, hd]
    exact zfNat_mem_iff.mpr (by omega)
  · obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    refine ⟨zfNat i, ?_⟩
    rw [hkt, hd]
    have := hri i (by omega)
    simpa only [b, hi, dite_true] using this

end TopologyByExample.EightModels.Trees
