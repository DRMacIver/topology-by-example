/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Chain
import TopologyByExample.Forcing.Cardinals.CountableCovers

/-!
# Union of the auxiliary tables

At limit stages the register, requests and active rows are the increasing
unions of their predecessors. The register still has one entry at most of
each rank, and every pair of active rows already occurred together.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {k L a b H U : ZFSet.{u}}

/-- Union of the registers along a chain. -/
def registrations (V : Set ZFSet.{u}) [TransitiveModel V] (k L : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ ∃ a ∈ k, j ∈ registry (apply L a)) (entries V)

/-- Union of the requests along a chain. -/
def requests (V : Set ZFSet.{u}) [TransitiveModel V] (k L : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ ∃ a ∈ k, q ∈ requestsOf (apply L a)) (asks V)

/-- Union of the active rows along a chain. -/
def rows (V : Set ZFSet.{u}) [TransitiveModel V] (k L : ZFSet.{u}) :=
  ZFSet.sep (fun r ↦ ∃ a ∈ k, r ∈ rowsOf (apply L a)) (records V)

theorem count_union {B : ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u}}
    (hk : k ∈ V) (hb : B ∈ V) (hc : IsCountableIn V k)
    (hd : Definable2 V fun a x ↦ x ∈ F a)
    (hs : ∀ a ∈ k, F a ⊆ B) (hf : ∀ a ∈ k, IsCountableIn V (F a)) :
    IsCountableIn V (ZFSet.sep (fun x ↦ ∃ a ∈ k, x ∈ F a) B) := by
  refine isCountableIn_biUnion hk hb hc hd fun a ha ↦ ?_
  have he : ZFSet.sep (fun x ↦ x ∈ F a) B = F a := by
    ext x
    exact ZFSet.mem_sep.trans ⟨And.right, fun hx ↦ ⟨hs a ha hx, hx⟩⟩
  rw [he]
  exact hf a ha

namespace Chain

variable (h : Chain V k L)

include h

theorem jm : registrations V k L ∈ V := by
  have hk := h.km
  have hl := h.mem
  unfold registrations registry
  exact sep_mem_of_definable (by zfdef) entries_mem

theorem qm : requests V k L ∈ V := by
  have hk := h.km
  have hl := h.mem
  unfold requests requestsOf
  exact sep_mem_of_definable (by zfdef) asks_mem

theorem rm : rows V k L ∈ V := by
  have hk := h.km
  have hl := h.mem
  unfold rows rowsOf
  exact sep_mem_of_definable (by zfdef) records_mem

theorem qc (hc : IsCountableIn V k) : IsCountableIn V (requests V k L) := by
  have hl := h.mem
  refine count_union (F := fun a ↦ requestsOf (apply L a)) h.km asks_mem hc ?_
    (fun a ha ↦ (h.state a ha).work.asks) (fun a ha ↦ (h.state a ha).work.qc)
  unfold requestsOf
  zfdef

theorem rc (hc : IsCountableIn V k) : IsCountableIn V (rows V k L) := by
  have hl := h.mem
  refine count_union (F := fun a ↦ rowsOf (apply L a)) h.km records_mem hc ?_
    (fun a ha ↦ (h.state a ha).work.records) (fun a ha ↦ (h.state a ha).work.act.count)
  unfold rowsOf
  zfdef

theorem js (ha : a ∈ k) : registry (apply L a) ⊆ registrations V k L :=
  fun _ hj ↦ ZFSet.mem_sep.mpr
    ⟨(h.state a ha).reg.bounded (h.frame ha) hj, a, ha, hj⟩

theorem qs (ha : a ∈ k) : requestsOf (apply L a) ⊆ requests V k L :=
  fun _ hq ↦ ZFSet.mem_sep.mpr ⟨(h.state a ha).work.asks hq, a, ha, hq⟩

theorem rs (ha : a ∈ k) : rowsOf (apply L a) ⊆ rows V k L :=
  fun _ hr ↦ ZFSet.mem_sep.mpr ⟨(h.state a ha).work.records hr, a, ha, hr⟩

theorem prior (ha : a ∈ k) {j : ZFSet.{u}} (hj : j ∈ registrations V k L)
    (hr : fst j ∈ insert a a) : j ∈ registry (apply L a) := by
  obtain ⟨b, hb, h'⟩ := (ZFSet.mem_sep.mp hj).2
  obtain ⟨c, hc, hl, hl'⟩ := h.common ha hb
  exact (h.le ha hc hl).agree.prior _ ((h.le hb hc hl').agree.old h') hr

theorem sparse : ∀ r ∈ rows V k L, ∀ q ∈ rows V k L, Sparse V r q := by
  intro r hr q hq
  obtain ⟨a, ha, hr'⟩ := (ZFSet.mem_sep.mp hr).2
  obtain ⟨b, hb, hq'⟩ := (ZFSet.mem_sep.mp hq).2
  obtain ⟨c, hc, hl, hl'⟩ := h.common ha hb
  exact (h.state c hc).work.act.sparse _ ((h.le ha hc hl).rows hr')
    _ ((h.le hb hc hl').rows hq')

theorem reg (he : ∀ b ∈ k, apply H b = apply (diagonal V k L) b) :
    Register V k H (requests V k L) (registrations V k L) := by
  refine ⟨h.jm, ?_, ?_⟩
  · intro j hj
    obtain ⟨a, ha, hj'⟩ := (ZFSet.mem_sep.mp hj).2
    have hl := successor_le ha h.ord
    refine ((h.state a ha).reg.plate j hj').mono hl ?_ (h.qs ha)
    intro b hb
    rw [he _ (hl hb), h.same ha (hl hb) (before_last hb)]
  intro i hi j hj hij
  obtain ⟨a, ha, hi'⟩ := (ZFSet.mem_sep.mp hi).2
  have hr := ((h.state a ha).reg.plate i hi').rank
  exact (h.state a ha).reg.unique _ hi' _ (h.prior ha hj (hij ▸ hr)) hij

theorem agreement (he : ∀ b ∈ k, apply H b = apply (diagonal V k L) b)
    (ha : a ∈ k) (hs : insert a a ∈ k) :
    Agreement (insert a a) (treeOf (apply L a)) (registry (apply L a)) H
      (registrations V k L) := by
  refine ⟨?_, h.js ha, fun _ hj hr ↦ h.prior ha hj hr⟩
  intro b hb
  have hk := successor_le hs h.ord hb
  exact (he b hk).trans (h.same ha hk hb)

end Chain

end TopologyByExample.Forcing.SplittingLimit.Build
