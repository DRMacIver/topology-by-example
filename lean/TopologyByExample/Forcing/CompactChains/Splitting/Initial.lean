/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Initial
public import TopologyByExample.Forcing.CompactChains.Splitting.Outside
import TopologyByExample.Forcing.FarRelationRows.Ultra

/-!
# The point list of a splitting relation

An ordinary cluster point of ultrafilters is also a cluster point for
any far relation, since far sets are disjoint. This observation lets one
choose the omitted point after the family has been fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Splitting

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R r k z : ZFSet.{u}}

/-- Turn a list of ultrafilters into the incidence relation of a point list. -/
theorem ListOf.exists_points (L : ListOf V r) (S : FarRel V R)
    (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) :
    ∃ k, PointList V R k ∧ ∀ ξ ∈ aleph1In V, ∀ A, In k ξ A ↔ A ∈ apply r ξ := by
  let k := ZFSet.pairSep (fun ξ A ↦ A ∈ apply r ξ) (aleph1In V) (realsIn V)
  have hk : k ∈ V := by
    refine pairSep_mem ?_ aleph1In_mem realsIn_mem
    exact .mem' (.var 1) (.apply (.const L.mem) (.var 0))
  have hm {ξ A} (hξ : ξ ∈ aleph1In V) : In k ξ A ↔ A ∈ apply r ξ :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, (L.ultra ξ hξ).sub h, h⟩⟩
  refine ⟨k, ⟨S, S.far_empty hs, aleph1In_mem, hk, ?_, ?_, ?_, ?_⟩, fun _ h _ ↦ hm h⟩
  · intro p hp
    obtain ⟨ξ, hξ, A, hA, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hA⟩
  · intro ξ hξ
    have he : In k ξ = (· ∈ apply r ξ) := funext fun _ ↦ propext (hm hξ)
    rw [he]
    exact isUltra (L.ultra ξ hξ)
  · intro f hf hff
    obtain ⟨ξ, hξ, hc⟩ := L.cluster f hf hff
    refine ⟨ξ, hξ, fun A hA a ha hFar hx m hm' ↦ ?_⟩
    obtain ⟨n, hn, hmn, h⟩ := hc a ((hm hξ).mp hx) m hm'
    refine ⟨n, hn, hmn, fun h' ↦ ?_⟩
    have hi := apply_mem_codomain hff hn
    have ht := isUltra (L.ultra _ hi)
    obtain ⟨i, hi⟩ := ht.nonempty (ht.inter ((hm hi).mp h') h)
    exact S.far.2.1 _ hA _ ha hFar i (ZFSet.mem_inter.mp hi).1 (ZFSet.mem_inter.mp hi).2
  · refine ⟨_, omega_mem, omega_subset_aleph1In, isCountableIn_omega,
      fun A hA h a ha hFar ↦ ?_⟩
    rw [ZFSet.eq_empty]
    intro n hn
    have hw := sub_omega ha hn
    exact S.far.2.1 _ hA _ ha hFar n (L.principal n hw _ ((hm (omega_subset_aleph1In hw)).mp
      (h n hw))) hn

/-- The preparatory data for a point separated from the list. -/
theorem ListOf.initial (L : ListOf V r) (S : PointList V R k)
    (hm : ∀ ξ ∈ aleph1In V, ∀ A, In k ξ A ↔ A ∈ apply r ξ)
    (hn : NoFree V R) (hz : z ∈ V) (hu : Joint.IsUltra V z)
    (ha : ∀ α ∈ aleph1In V, ∃ W ∈ apply r α, ∃ a ∈ z, Far R W a) : Initial V R k z := by
  refine ⟨S, hz, isUltra hu, ?_, hn⟩
  intro ξ hξ
  obtain ⟨A, hA, a, ha, hf⟩ := ha ξ hξ
  exact ⟨A, (L.ultra ξ hξ).sub hA, (hm ξ hξ A).mpr hA, a, hu.sub ha, ha, hf⟩

/-- Every splitting relation with no free sequence gives an initial list under CH. -/
theorem exists_initial {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u}}
    (hCH : CHIn V) (S : FarRel V R) (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R)
    (hn : NoFree V R) : ∃ k z, Initial V R k z := by
  obtain ⟨r, L⟩ := exists_list hCH
  obtain ⟨z, hz, hu, ha⟩ := L.outside hCH S hs
  obtain ⟨k, H, hm⟩ := L.exists_points S hs
  exact ⟨k, z, L.initial H hm hn hz hu ha⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Splitting
