/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Answer
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Lists
import TopologyByExample.Forcing.Definability.Choice

/-!
# Lists of changes of pure answers

Apply the lists property at a node to the array of answers at its children. The
ultrafilter limit in each column is the answer at the node itself. Thus a single short
slalom at each node lists the possible changes on a large set of children. These
slaloms can be selected simultaneously in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing
open CreatureQSet (snoc_mem_model)

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t T X D B ρ : ZFSet.{u}}
  {r : ℕ → ℕ} (F : System V)

/-- A slalom covering changes between the node and a large set of children. -/
def ListsAt (X D T t S : ZFSet.{u}) : Prop :=
  ∃ A ∈ F.fan t, ∀ k ∈ A, snoc t k ∈ T → ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ X,
    F.Answer D T (snoc t k) j x → ZFSet.pair j x ∈ S ∨ F.Answer D T t j x

/-- The local lists requirement is definable. -/
theorem definable_listsAt (hx : X ∈ V) (hd : D ∈ V) (ht : T ∈ V) :
    Definable2 V (F.ListsAt X D T) := by
  unfold ListsAt
  zfdef [F.defn, F.mem, F.definable_answer hd ht, definable_snoc, snoc_mem_model]

namespace FiniteTable

variable {F} (H : F.FiniteTable s T X D B)
include H

private theorem array (ht : t ∈ T) (hst : s ⊆ t) :
    ∃ J ∈ V, Rows X B J ∧ ∀ k ∈ ZFSet.omega.{u}, snoc t k ∈ T →
      ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ X, ZFSet.pair k (ZFSet.pair j x) ∈ J ↔
        F.Answer D T (snoc t k) j x := by
  have hx := H.table.set
  have hv := trans F.poset.P_mem H.mem
  have htv := trans hv ht
  let R (k j x : ZFSet.{u}) := (snoc t k ∈ T → F.Answer D T (snoc t k) j x) ∧
    (snoc t k ∉ T → F.Answer D T t j x)
  have hd : Definable3 V R := by
    unfold R
    zfdef [F.definable_answer H.table.mem hv, definable_snoc, snoc_mem_model]
  let J := ZFSet.pairSep
    (fun k z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair j x ∧ R k j x)
    ZFSet.omega (ZFSet.prod ZFSet.omega X)
  have hj : J ∈ V := pairSep_mem (by zfdef [hd]) omega_mem (prod_mem omega_mem hx)
  have pair (k) (hk : k ∈ ZFSet.omega.{u}) (j) (hj : j ∈ ZFSet.omega.{u}) (x) (hx : x ∈ X) :
      ZFSet.pair k (ZFSet.pair j x) ∈ J ↔ R k j x := by
    constructor
    · intro h
      obtain ⟨-, -, j', -, x', -, he, h'⟩ := pair_mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h'
    · exact fun h ↦ pair_mem_pairSep.mpr
        ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩, j, hj, x, hx, rfl, h⟩
  refine ⟨J, hj, ?_, fun k hk htk j hj x hx ↦ (pair _ hk _ hj _ hx).trans ?_⟩
  · intro k hk j hj
    have he : ∃ x ∈ X, ZFSet.pair j x ∈ B ∧ R k j x := by
      by_cases h : snoc t k ∈ T
      · obtain ⟨x, hx, hb, ha⟩ := H.exists_answer h (fun _ h ↦ subset_snoc t k (hst h)) hj
        exact ⟨x, hx, hb, fun _ ↦ ha, fun h' ↦ (h' h).elim⟩
      obtain ⟨x, hx, hb, ha⟩ := H.exists_answer ht hst hj
      exact ⟨x, hx, hb, fun h' ↦ (h h').elim, fun _ ↦ ha⟩
    obtain ⟨x, hx, hb, ha⟩ := he
    refine ⟨x, hx, hb, (pair _ hk _ hj _ hx).mpr ha, fun y hy h ↦ ?_⟩
    have hy' := (pair _ hk _ hj _ hy).mp h
    by_cases htk : snoc t k ∈ T
    · exact (hy'.1 htk).unique H.table (ha.1 htk)
    exact (hy'.2 htk).unique H.table (ha.2 htk)
  exact ⟨fun h ↦ h.1 htk, fun h ↦ ⟨fun _ ↦ h, fun h' ↦ (h' htk).elim⟩⟩

/-- The lists hypothesis gives the local slalom at one node. -/
theorem exists_listsAt (ht : t ∈ T) (hst : s ⊆ t)
    (h : ∀ J ∈ V, Rows X B J → ∃ A S, Slim V X r S ∧ Lists (F.fan t) X J A S) :
    ∃ S, Slim V X r S ∧ F.ListsAt X D T t S := by
  obtain ⟨J, hj, rows, pair⟩ := H.array ht hst
  obtain ⟨A, S, hs, ha, hl⟩ := h _ hj rows
  have hu := F.ultra _ ((F.mem_poset.mp H.mem).1.2.1 ht)
  refine ⟨_, hs, A, ha, fun k hk htk j hj x hx hchild ↦ ?_⟩
  rcases hl k hk j hj x hx ((pair _ (sub_omega hu ha hk) htk j hj x hx).mpr hchild) with
    h | ⟨C, hc, h⟩
  · exact .inl h
  obtain ⟨y, _, _, hy⟩ := H.exists_answer ht hst hj
  obtain ⟨E, he, h'⟩ := hy.large
  obtain ⟨l, hlo, _, hl⟩ := hu.unbounded _ (hu.inter _ hc _ he) _ ZFSet.omega_zero
  obtain ⟨hlc, hle⟩ := ZFSet.mem_inter.mp hl
  obtain ⟨htl, hly⟩ := h' _ hle
  have hxy := ((pair _ hlo htl j hj x hx).mp (h _ hlc)).unique H.table hly
  exact .inr (hxy.symm ▸ hy)

/-- Select local slaloms internally for every node above the stem. -/
theorem select (hr : Width V r ρ)
    (h : ∀ t ∈ T, s ⊆ t →
      ∀ J ∈ V, Rows X B J → ∃ A S, Slim V X r S ∧ Lists (F.fan t) X J A S) :
    ∃ W ∈ V, ZFSet.IsFunc T (powersetIn V (ZFSet.prod ZFSet.omega X)) W ∧
      ∀ t ∈ T, s ⊆ t → Slim V X r (apply W t) ∧ F.ListsAt X D T t (apply W t) := by
  have ht := trans F.poset.P_mem H.mem
  have hs := trans ht H.stem.1
  have hx := H.table.set
  have hp := prod_mem omega_mem hx
  have hd : Definable2 V fun t S ↦ s ⊆ t → Slim V X r S ∧ F.ListsAt X D T t S := by
    zfdef [definable_slim hr hx, F.definable_listsAt hx H.table.mem ht]
  refine exists_selector_of_definable ht (powersetIn_mem hp) hd fun t hT ↦ ?_
  by_cases hst : s ⊆ t
  · obtain ⟨S, hS, hl⟩ := H.exists_listsAt hT hst (h t hT hst)
    exact ⟨_, (mem_powersetIn hp).mpr ⟨hS.mem, hS.sub⟩, fun _ ↦ ⟨hS, hl⟩⟩
  exact ⟨∅, (mem_powersetIn hp).mpr ⟨empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    fun h ↦ (hst h).elim⟩

end FiniteTable

end System

end TopologyByExample.Forcing.CaptureFan
