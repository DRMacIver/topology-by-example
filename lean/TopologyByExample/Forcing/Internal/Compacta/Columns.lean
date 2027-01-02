/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.TraceCodes
public import TopologyByExample.Forcing.Internal.Compacta.ContinuumCodes
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting columns imply V inside the model

Points outside a dense sequence inject into the collection of families of fewer than
continuum many reals. The cardinal clause of the splitting columns condition bounds the
size of this collection. All of the filters, code sets and injections belong to the
model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X τ f : ZFSet.{u}}

/-- The part of the space outside a dense sequence is coded by small families of reals. -/
theorem small_complement_of_splittingColumns (h : SplittingColumnsIn M)
    (hX : X ∈ M) (hτ : τ ∈ M) (ht : IsTopology M X τ) (hc : Compact M X τ)
    (hh : Hausdorff X τ) (hsc : SeqCompact M X τ) (hf : f ∈ funsIn M ZFSet.omega X)
    (hd : ∀ x ∈ X, Adherent τ (ran f) x) : Small M (X \ ran f) := by
  obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hX).mp hf
  have hR := powersetIn_mem (M := M) omega_mem
  let S := ZFSet.sep (fun D ↦ ¬ HasInjectionIn M (powersetIn M ZFSet.omega) D)
    (powersetIn M (powersetIn M ZFSet.omega))
  have hS : S ∈ M := by unfold S; in_model
  have hsmall : SmallPowers M := h.1
  have hs : Small M S := hsmall.collections hS
    (fun _ h ↦ ((mem_powersetIn hR).mp (ZFSet.mem_sep.mp h).1).2)
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  have hY := sdiff_mem hX (ran_mem hfM)
  refine hasInjectionIn_trans hY hS hR
    (hasInjectionIn_of_selector (P := TraceCode M X τ f) hY hS ?_ ?_ ?_) hs
  · unfold TraceCode traceFilter OnTail
    zfdef
  · intro x hx
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨D, hD, hi, he⟩ := exists_traceCode h hX hτ ht hc hh hsc hf hx
      (cluster_of_adherent ht hh hff hx hn (hd x hx))
    exact ⟨D, ZFSet.mem_sep.mpr ⟨hD, hi⟩, he⟩
  · exact fun _ _ _ hy _ _ hx' hy' ↦ hx'.unique hy' (ZFSet.mem_sdiff.mp hy).1

/-- Every model of the splitting columns condition satisfies the size bound V. -/
theorem V_of_splittingColumns (h : SplittingColumnsIn M) : V M := by
  rintro X hX τ hτ ht hc hh ⟨D, hD, hd, hdense⟩ hsc
  have hR := powersetIn_mem (M := M) omega_mem
  by_cases hne : ∃ x, x ∈ X
  swap
  · exact hasInjectionIn_of_subset hX fun x hx ↦ (hne ⟨x, hx⟩).elim
  obtain ⟨x, hx⟩ := hne
  obtain ⟨d, hd', -⟩ := hdense x hx X ht.univ_open hx
  obtain ⟨hDM, hDs⟩ := (mem_powersetIn hX).mp hD
  obtain ⟨f, hf, he⟩ := exists_funsIn_ran_eq_of_isCountableIn hDM hX hDs hd hd'
  have hsmall := small_complement_of_splittingColumns h hX hτ ht hc hh hsc hf (by
    rw [he]
    exact hdense)
  rw [he] at hsmall
  have hw := hasInjectionIn_self_powersetIn (M := M) omega_mem
  have hY := sdiff_mem hX hDM
  refine hasInjectionIn_trans hX (union_mem hDM hY) hR (hasInjectionIn_of_subset hX ?_)
    (hasInjectionIn_union_of_infinite hR hw hDM hY
      (hasInjectionIn_trans hDM omega_mem hR hd hw) hsmall)
  intro y hy
  by_cases h : y ∈ D
  · exact ZFSet.mem_union.mpr (.inl h)
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hy, h⟩))

end TopologyByExample.Forcing.Internal
