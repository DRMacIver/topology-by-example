/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Cluster
public import TopologyByExample.Forcing.Internal.Compacta.Subsequence
public import TopologyByExample.Forcing.ConvergenceModels.Internal
import TopologyByExample.Forcing.Internal.BasicFormula
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Filters of neighbourhood traces on a dense sequence

An open neighbourhood of a point outside a dense sequence contains arbitrarily late
terms of that sequence. Its traces on the integers, closed upwards modulo finite sets,
form a free filter. Sequential compactness supplies a dense family of convergent sets
of indices. These are the two inputs to the splitting columns principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ f x A : ZFSet.{u}}

/-- The filter of sets containing all but finitely many indices in a neighbourhood trace. -/
def traceFilter (M : Set ZFSet.{u}) [TransitiveZF M] (τ f x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∃ U ∈ τ, x ∈ U ∧ OnTail ZFSet.omega
    fun n ↦ apply f n ∈ U → n ∈ A) (powersetIn M ZFSet.omega)

theorem traceFilter_mem (hτ : τ ∈ M) (hf : f ∈ M) (hx : x ∈ M) : traceFilter M τ f x ∈ M := by
  unfold traceFilter OnTail
  in_model

theorem mem_traceFilter :
    A ∈ traceFilter M τ f x ↔ A ∈ powersetIn M ZFSet.omega ∧
      ∃ U ∈ τ, x ∈ U ∧ OnTail ZFSet.omega fun n ↦ apply f n ∈ U → n ∈ A :=
  ZFSet.mem_sep

/-- At every cluster point the trace filter is free. -/
theorem traceFilter_free (ht : IsTopology M X τ) (hx : x ∈ X)
    (hc : ClusterAlong τ f ZFSet.omega x) : FreeFilterIn M (traceFilter M τ f x) := by
  refine ⟨mem_traceFilter.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨omega_mem, fun _ h ↦ h⟩,
    X, ht.univ_open, hx, _, ZFSet.omega_zero, fun _ hn _ _ ↦ hn⟩, ?_, ?_, ?_⟩
  · intro E hE
    obtain ⟨hE, U, hU, hxU, k, hk, he⟩ := mem_traceFilter.mp hE
    refine ⟨((mem_powersetIn omega_mem).mp hE).2, fun l hl ↦ ?_⟩
    obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
    obtain ⟨n, hn, hmn, hnU⟩ := hc U hU hxU m hm
    obtain ⟨hkn, hln⟩ := hmkl n hn hmn
    exact ⟨n, he n hn hkn hnU, hln⟩
  · intro E hE D hD
    obtain ⟨hE, U, hU, hxU, he⟩ := mem_traceFilter.mp hE
    obtain ⟨hD, V, hV, hxV, hd⟩ := mem_traceFilter.mp hD
    obtain ⟨hEM, hEs⟩ := (mem_powersetIn omega_mem).mp hE
    obtain ⟨k, hk, ha⟩ := he.and hd (fun _ h ↦ h)
    refine ⟨E ∩ D, mem_traceFilter.mpr
      ⟨(mem_powersetIn omega_mem).mpr ⟨inter_mem hEM (trans (powersetIn_mem omega_mem) hD),
        fun _ h ↦ hEs (ZFSet.mem_inter.mp h).1⟩, _, ht.inter hU hV, ZFSet.mem_inter.mpr
          ⟨hxU, hxV⟩, k, hk, fun n hn hkn h ↦ ?_⟩, fun _ h ↦ ZFSet.mem_inter.mp h⟩
    obtain ⟨hu, hv⟩ := ZFSet.mem_inter.mp h
    exact ZFSet.mem_inter.mpr ⟨(ha n hn hkn).1 hu, (ha n hn hkn).2 hv⟩
  · intro D hD hd E hE l hl he
    obtain ⟨-, U, hU, hxU, k, hk, ha⟩ := mem_traceFilter.mp hE
    obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
    refine mem_traceFilter.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hD, hd⟩, U, hU, hxU,
      m, hm, fun n hn hmn h ↦ ?_⟩
    obtain ⟨hkn, hln⟩ := hmkl n hn hmn
    exact he n (ha n hn hkn h) hln

/-- The family of all infinite index sets along which the sequence converges. -/
def convergentIndices (M : Set ZFSet.{u}) [TransitiveZF M] (X τ f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ IsInfiniteSubOmega A ∧ ∃ z ∈ X, ConvergesAlong τ f A z)
    (powersetIn M ZFSet.omega)

theorem convergentIndices_mem (hX : X ∈ M) (hτ : τ ∈ M) (hf : f ∈ M) :
    convergentIndices M X τ f ∈ M := by
  unfold convergentIndices
  in_model

/-- Sequential compactness gives a dense family of convergent subsequences. -/
theorem SeqCompact.denseFamily (hc : SeqCompact M X τ) (hX : X ∈ M)
    (hf : f ∈ funsIn M ZFSet.omega X) : DenseFamilyIn M (convergentIndices M X τ f) := by
  intro A hA hi
  obtain ⟨C, hC, hs, hi', hz⟩ := hc.subsequence hX hf
    ((mem_powersetIn omega_mem).mpr ⟨hA, hi.1⟩) hi
  exact ⟨C, ZFSet.mem_sep.mpr ⟨hC, hi', hz⟩, hs, hi'⟩

end TopologyByExample.Forcing.Internal
