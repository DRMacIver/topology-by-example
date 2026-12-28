/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.ChildLists
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Scheduling the use of local slaloms

Number the nodes injectively by natural numbers. Permit the slalom at node number
`i` to contribute values at coordinate `j` only when `i + 1 < r j`. All but finitely many
coordinates meet this inequality for a fixed node. At each remaining coordinate, a
large set of successors preserves the pure answer, so all these coordinates can be
frozen in a single pruning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing
open CreatureQSet (snoc_mem_model)

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F : System V} {s t T X D B ρ j x : ZFSet.{u}}
  {r : ℕ → ℕ}

/-- A numbering of the nodes and a selection of local slaloms for a given table. -/
structure Plan (F : System V) (s T X D B : ZFSet.{u}) (r : ℕ → ℕ) where
  /-- The finite table to be localized. -/
  data : F.FiniteTable s T X D B
  /-- Internal representation of the width of the local slaloms. -/
  widthCode : ZFSet.{u}
  width : Width V r widthCode
  grows : Grows r
  /-- An injective numbering of the nodes. -/
  code : ZFSet.{u}
  code_mem : code ∈ V
  inj : IsInjection T ZFSet.omega code
  /-- A function assigning a slalom to each node above the stem. -/
  lists : ZFSet.{u}
  lists_mem : lists ∈ V
  func : ZFSet.IsFunc T (powersetIn V (ZFSet.prod ZFSet.omega X)) lists
  good : ∀ t ∈ T, s ⊆ t → Slim V X r (apply lists t) ∧ F.ListsAt X D T t (apply lists t)

/-- A plan exists if at every node the filter admits short lists for arrays of possible
answers. -/
theorem FiniteTable.plan (H : F.FiniteTable s T X D B) (hr : Width V r ρ) (hg : Grows r)
    (h : ∀ t ∈ T, s ⊆ t →
      ∀ J ∈ V, Rows X B J → ∃ A S, Slim V X r S ∧ Lists (F.fan t) X J A S) :
    Nonempty (F.Plan s T X D B r) := by
  have ht := (F.mem_poset.mp H.mem).1
  obtain ⟨e, he, hi⟩ := isCountableIn_of_subset ht.1 (finSeqs_mem_of_mem omega_mem)
    ht.2.1 isCountableIn_finSeqs_omega
  obtain ⟨W, hw, hf, h⟩ := H.select hr h
  exact ⟨⟨H, ρ, hr, hg, e, he, hi, W, hw, hf, h⟩⟩

namespace Plan

variable (P : F.Plan s T X D B r)

/-- The slalom at node number `i` may be used at coordinates of width greater than `i+1`. -/
def Admit (t j : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair t i ∈ P.code ∧
    ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair j a ∈ P.widthCode ∧ insert i i ∈ a

/-- A permitted entry of the slalom at a given node. -/
def Entry (t j x : ZFSet.{u}) : Prop :=
  P.Admit t j ∧ ∃ S ∈ V, ZFSet.pair t S ∈ P.lists ∧ ZFSet.pair j x ∈ S

/-- The permitted entries are definable. -/
theorem definable_entry : Definable3 V P.Entry := by
  have hc := P.code_mem
  have hw := P.width.mem
  have hl := P.lists_mem
  unfold Entry Admit
  zfdef

/-- Every node is eventually permitted. -/
theorem eventually_admit (ht : t ∈ T) : ∃ m, ∀ n : ℕ, m ≤ n → P.Admit t (zfNat n) := by
  obtain ⟨i, hi, -⟩ := P.inj.1.2 t ht
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (P.inj.1.1 hi)).2
  obtain ⟨m, hm⟩ := P.grows (i + 2)
  exact ⟨m, fun n hn ↦ ⟨_, zfNat_mem_omega _, hi, _, zfNat_mem_omega _, P.width.val n,
    zfNat_mem_iff.mpr (show i + 1 < r n from hm n hn)⟩⟩

/-- A permitted node has one of at most `r n - 1` possible numbers. -/
theorem admit_code {n : ℕ} (h : P.Admit t (zfNat n)) :
    ∃ i ∈ Finset.range (r n - 1), ZFSet.pair t (zfNat i) ∈ P.code := by
  obtain ⟨i, hi, ht, a, _, ha, hia⟩ := h
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain rfl := P.width.eq ha
  have hi : i + 1 < r n := zfNat_mem_iff.mp hia
  exact ⟨i, Finset.mem_range.mpr (by omega), ht⟩

/-- Membership in a node's selected slalom. -/
theorem entry_iff (ht : t ∈ T) (hst : s ⊆ t) :
    P.Entry t j x ↔ P.Admit t j ∧ ZFSet.pair j x ∈ apply P.lists t := by
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨S, -, hs, h⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc P.func) hs]
  exact ⟨_, (P.good _ ht hst).1.mem, pair_apply_mem (isFunction_of_isFunc P.func)
    ((dom_eq_of_isFunc P.func).symm ▸ ht), h⟩

/-- Any change of value along the edge is a permitted entry at its parent. -/
def Safe (t k : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ X, F.Answer D T (snoc t k) j x →
    F.Answer D T t j x ∨ P.Entry t j x

/-- Safety is a definable requirement on edges. -/
theorem definable_safe : Definable2 V P.Safe := by
  have hx := P.data.table.set
  have ht := trans F.poset.P_mem P.data.mem
  unfold Safe
  zfdef [P.definable_entry, F.definable_answer P.data.table.mem ht,
    definable_snoc, snoc_mem_model]

include P in
private theorem freeze (ht : t ∈ T) (hst : s ⊆ t) (m : ℕ) :
    ∃ A ∈ F.fan t, ∀ k ∈ A, ∀ n ∈ Finset.range m, ∀ x,
      F.Answer D T (snoc t k) (zfNat n) x → F.Answer D T t (zfNat n) x := by
  have hu := F.ultra _ ((F.mem_poset.mp P.data.mem).1.2.1 ht)
  refine common hu (Finset.range m).finite_toSet ?_
  intro n _
  obtain ⟨x, -, -, hx⟩ := P.data.exists_answer ht hst (zfNat_mem_omega n)
  obtain ⟨A, ha, h⟩ := hx.large
  refine ⟨_, ha, fun k hk y hy ↦ ?_⟩
  exact (hy.unique P.data.table (h k hk).2).symm ▸ hx

/-- A large set of successors meets all the requirements, including the finitely many
coordinates at which the local slalom cannot contribute. -/
theorem large (ht : t ∈ T) (hst : s ⊆ t) :
    ∃ A ∈ F.fan t, ∀ k ∈ A, snoc t k ∈ T → P.Safe t k := by
  obtain ⟨A, ha, h⟩ := (P.good _ ht hst).2
  obtain ⟨m, hm⟩ := P.eventually_admit ht
  obtain ⟨C, hc, hc'⟩ := P.freeze ht hst m
  have hu := F.ultra _ ((F.mem_poset.mp P.data.mem).1.2.1 ht)
  refine ⟨_, hu.inter _ ha _ hc, fun k hk htk j hj x hx hr ↦ ?_⟩
  obtain ⟨hka, hkc⟩ := ZFSet.mem_inter.mp hk
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_ge n m with hn | hn
  · exact .inl (hc' k hkc n (Finset.mem_range.mpr hn) x hr)
  rcases h k hka htk _ hj x hx hr with h' | h'
  · exact .inr ((P.entry_iff ht hst).mpr ⟨hm _ hn, h'⟩)
  exact .inl h'

end Plan

end System

end TopologyByExample.Forcing.CaptureFan
