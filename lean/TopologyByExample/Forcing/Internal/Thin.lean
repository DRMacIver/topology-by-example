/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.CountableCovers
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Thinning a sequence at a cluster point

Test the first finitely many neighbourhoods at each step. The chosen indices
need only exceed their step indices. Passing to the range gives an infinite
subsequence without proving that a recursively defined function is internal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {f : S.Sequence} {x : ZFSet.{u}}

/-- An internal subsequence is eventually in every set of a countable list
of prescribed neighbourhoods. -/
theorem ClusterAlong.thin (h : ClusterAlong S.opens f.graph ZFSet.omega x)
    (hx : x ∈ S.carrier) {𝒰 : ZFSet.{u}} (hu : 𝒰 ∈ powersetIn M S.opens)
    (hc : IsCountableIn M 𝒰) (hn : ∀ U ∈ 𝒰, x ∈ U) :
    ∃ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A ∧
      ∀ U ∈ 𝒰, OnTail A fun n ↦ apply f.graph n ∈ U := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hu
  obtain ⟨e, he, hi⟩ := hc
  have hw : ZFSet.omega ∈ M := omega_mem
  have pick : ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
      n ∈ m ∧ ∀ U ∈ 𝒰, apply e U ∈ n → apply f.graph m ∈ U := by
    intro n hno
    have hf := finite_of_mem_finSubsetsIn hm (finite_initial hm he hi hno)
    obtain ⟨V, hv, hxv, ht⟩ := S.topology.finite_refine hx hf (P := fun U y ↦ y ∈ U)
      fun U hU ↦ ⟨U, hs (ZFSet.mem_sep.mp hU).1, hn U (ZFSet.mem_sep.mp hU).1,
        fun _ hy ↦ hy⟩
    obtain ⟨m, hmo, hnm, hmv⟩ := h V hv hxv n hno
    exact ⟨m, hmo, hnm, fun U hU heu ↦ ht _ hmv U (ZFSet.mem_sep.mpr ⟨hU, heu⟩)⟩
  obtain ⟨g, hg⟩ := Map.selectWellOrdered hw hw (isCountableIn_omega.wellOrderable hw) pick
  refine ⟨_, (mem_powersetIn hw).mpr ⟨g.ran_mem, g.ran_subset⟩,
    ⟨g.ran_subset, fun k hk ↦ ⟨_, g.mem_ran.mpr ⟨k, hk, rfl⟩, (hg k hk).1⟩⟩,
    fun U hU ↦ ?_⟩
  refine OnTail.image (e := apply g.graph) (a := ZFSet.omega) (fun _ ho ↦ g.maps ho)
    (fun _ ho ↦ ho) (fun m hm ↦ ?_)
    ⟨_, apply_mem_codomain hi.1 hU, fun n ho hn ↦ (hg n ho).2 U hU hn⟩
  obtain ⟨n, ho, rfl⟩ := g.mem_ran.mp hm
  exact ⟨n, ho, rfl⟩

end TopologyByExample.Forcing.Internal
