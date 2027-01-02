/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Table
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Cardinals.Unions
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# All countable compact promises with a bounded old trace

Let E be a set of earlier points. An allowed old support need only contain
the trace of the promise on E. No code for the trace itself is needed.
Every old singleton has a support, and two supports have a common upper
bound under inclusion. This gives the singleton and union requirements
of the forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta Filter
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K L s E Y x D : ZFSet.{u}}

/-- Supports for old points. -/
structure Supports (E Y : ZFSet.{u}) : Prop where
  /-- At least one support is available. -/
  nonempty : ∃ D, D ∈ Y
  /-- Every old point can be covered. -/
  covers : ∀ x ∈ E, ∃ D ∈ Y, x ∈ D
  /-- Union bounds. -/
  directed : ∀ D ∈ Y, ∀ F ∈ Y, ∃ H ∈ Y, D ⊆ H ∧ F ⊆ H

/-- The part of K in E is covered by D. -/
def Covers (E D K : ZFSet.{u}) : Prop := ∀ x ∈ K, x ∈ E → x ∈ D

/-- A cylinder missing all of K. -/
def Gap (K s : ZFSet.{u}) : Prop := ∀ y ∈ K, ¬ s ⊆ y

/-- Closedness in the model's Cantor space. -/
def Closed (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) : Prop :=
  ∀ x ∈ cantorRealsIn V, x ∉ K → ∃ s ∈ rndBinSeqs, s ⊆ x ∧ Gap K s

/-- The allowed countable compacta. -/
def family (V : Set ZFSet.{u}) [TransitiveModel V] (E Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun K ↦ IsCountableIn V K ∧ Closed V K ∧ ∃ D ∈ Y, Covers E D K)
    (powersetIn V (cantorRealsIn V))

theorem uniform_covers : Uniform.{u} fun _ _ ρ ↦ Covers (ρ 0) (ρ 1) (ρ 2) := by
  unfold Covers
  uform_auto

theorem uniform_gap : Uniform.{u} fun _ _ ρ ↦ Gap (ρ 0) (ρ 1) := by
  unfold Gap
  uform_auto

theorem uniform_closed : Uniform.{u} fun V _ ρ ↦ Closed V (ρ 0) := by
  unfold Closed
  uform_auto [uniform_gap, Factor.term_reals]

theorem uniform_member : Uniform.{u} fun V _ ρ ↦ ρ 2 ∈ family V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 2 ∈ powersetIn V (cantorRealsIn V) ∧
      IsCountableIn V (ρ 2) ∧ Closed V (ρ 2) ∧ ∃ D ∈ ρ 1, Covers (ρ 0) D (ρ 2) := by
    uform_auto [Factor.term_reals, uniform_closed, uniform_covers]
  exact h.of_iff fun _ _ _ _ ↦ by rw [family, ZFSet.mem_sep]

theorem family_mem (hE : E ∈ V) (hY : Y ∈ V) : family V E Y ∈ V := by
  have hc : Definable1 V (Closed V) := uniform_toDefinablePred uniform_closed V
  have hd : Definable3 V Covers := uniform_toDefinablePred uniform_covers V
  have hh : Definable1 V (IsCountableIn V) := definable1_isCountableIn
  exact sep_mem_of_definable (by zfdef [hc, hd, hh]) (powersetIn_mem cantorRealsIn_mem)

theorem mem_family : K ∈ family V E Y ↔ (K ∈ V ∧ K ⊆ cantorRealsIn V) ∧
    IsCountableIn V K ∧ Closed V K ∧ ∃ D ∈ Y, Covers E D K := by
  rw [family, ZFSet.mem_sep, mem_powersetIn cantorRealsIn_mem]

theorem extend_prefix (hs : s ∈ rndBinSeqs) (h : s ⊆ x) :
    ∀ᶠ n : ℕ in atTop, s ⊆ restrict x (zfNat n) := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.1 hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
  filter_upwards [eventually_ge_atTop k] with n hn
  intro z hz
  obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.1 (hf.1 hz)
  obtain ⟨j, rfl⟩ := mem_omega_iff.1 (isOrdinal_omega.isTransitive _ hm hi)
  exact mem_restrict.2 ⟨h hz, _, zfNat_mem_iff.2 ((zfNat_mem_iff.1 hi).trans_le hn), y, rfl⟩

theorem Closed.eventual_gap (h : Closed V K) (hx : x ∈ cantorRealsIn V) (hk : x ∉ K) :
    ∀ᶠ n : ℕ in atTop, Gap K (restrict x (zfNat n)) := by
  obtain ⟨s, hs, hsx, hd⟩ := h x hx hk
  filter_upwards [extend_prefix hs hsx] with n hn
  exact fun y hy h ↦ hd _ hy fun _ hz ↦ h (hn hz)

theorem Closed.union (h : Closed V K) (h' : Closed V L) : Closed V (K ∪ L) := by
  intro x hx he
  have hk := h.eventual_gap hx (fun e ↦ he (ZFSet.mem_union.2 (Or.inl e)))
  have hl := h'.eventual_gap hx (fun e ↦ he (ZFSet.mem_union.2 (Or.inr e)))
  obtain ⟨n, hn, hm⟩ := (hk.and hl).exists
  exact ⟨_, restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.1 hx).2 n,
    fun _ hz ↦ (mem_restrict.1 hz).1, fun _ hy ↦ (ZFSet.mem_union.1 hy).elim (hn _ ·) (hm _ ·)⟩

theorem promises (h : Supports E Y) : Factor.Promises V (family V E Y) where
  empty := by
    obtain ⟨D, hd⟩ := h.nonempty
    refine mem_family.2 ⟨⟨empty_mem _, ZFSet.empty_subset _⟩, isCountableIn_empty,
      fun x hx _ ↦ ?_, D, hd, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩
    exact ⟨_, restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.1 hx).2 0,
      fun _ hz ↦ (mem_restrict.1 hz).1, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩
  single := by
    intro x hx
    have hm := trans cantorRealsIn_mem hx
    refine mem_family.2 ⟨⟨singleton_mem hm, fun _ hy ↦ (ZFSet.mem_singleton.1 hy).symm ▸ hx⟩,
      isCountableIn_singleton hm, ?_, ?_⟩
    · intro y hy he
      have ht := (mem_cantorRealsIn.1 hy).2
      obtain ⟨n, hn⟩ := (eventually_separated ht (mem_cantorRealsIn.1 hx).2).exists
      have hs : restrict y (zfNat n) ⊆ y := fun _ hz ↦ (mem_restrict.1 hz).1
      refine ⟨_, restrict_mem_rndBinSeqs_of_cantor ht n, hs, fun z hz h ↦ ?_⟩
      obtain rfl := ZFSet.mem_singleton.1 hz
      exact he (ZFSet.mem_singleton.2 (hn _ (isFunc_restrict ht n) hs h))
    by_cases he : x ∈ E
    · obtain ⟨D, hd, hxD⟩ := h.covers _ he
      exact ⟨D, hd, fun y hy _ ↦ (ZFSet.mem_singleton.1 hy).symm ▸ hxD⟩
    obtain ⟨D, hd⟩ := h.nonempty
    exact ⟨D, hd, fun _ hy h' ↦ (he ((ZFSet.mem_singleton.1 hy) ▸ h')).elim⟩
  union := by
    intro K hK L hL
    obtain ⟨⟨hm, hs⟩, hc, hk, D, hd, hD⟩ := mem_family.1 hK
    obtain ⟨⟨hn, ht⟩, hu, hl, F, hf, hF⟩ := mem_family.1 hL
    obtain ⟨H, hH, h1, h2⟩ := h.directed _ hd _ hf
    refine mem_family.2 ⟨⟨union_mem hm hn, fun _ hz ↦ (ZFSet.mem_union.1 hz).elim (hs ·) (ht ·)⟩,
      isCountableIn_union hm hn hc hu, hk.union hl, H, hH, ?_⟩
    intro x hx he
    exact (ZFSet.mem_union.1 hx).elim (fun h ↦ h1 (hD x h he)) (fun h ↦ h2 (hF x h he))
  closed := fun _ hk ↦ (mem_family.1 hk).2.2.1

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily
