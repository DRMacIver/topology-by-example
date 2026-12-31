/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.UniformTraces
public import TopologyByExample.Forcing.RandomTreeIteration.Step
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uniform traces suffice for preserving catching

For each point we keep a countable predense set among the conditions ruling out its coverage.
Uniform traces give a condition whose compatibility with any of those decisions transfers to
the witnesses of unboundedly many rows. Together, these rows cover a whole member of the
catching family, so the condition forces this member covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Uniform traces on a ccc order on `ω₁` preserve catching for families on countable sets. -/
theorem UniformTraces.keepsCatching (Q : ForcingPoset N) (hQ : Q.P = aleph1In N)
    (hc : HasCCC N Q) {I r E : ZFSet.{u}} (hI : I ∈ N) (hi : IsCountableIn N I)
    (hr : r ∈ N) (hE : ∀ e ∈ E, e ⊆ I) (ht : UniformTraces N (aleph1In N) Q.le)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) Q.le r E := by
  rw [← hQ] at ht h ⊢
  intro T hT hdown η hη
  have hP := Q.P_mem
  have hR := Q.le_mem
  have hηN := trans hP hη
  let Y := ZFSet.pairSep (fun p ξ ↦ ZFSet.pair p η ∈ Q.le ∧ ZFSet.pair p ξ ∈ T) Q.P Q.P
  have hY : Y ∈ N := pairSep_mem (by zfdef) hP hP
  by_cases hu : ∀ β ∈ Q.P, ∃ ξ ∈ Q.P, β ∈ ξ ∧ ∃ p ∈ Q.P, ZFSet.pair p ξ ∈ Y
  swap
  · push Not at hu
    obtain ⟨β, hβ, hb⟩ := hu
    exact ⟨η, hη, Q.le_refl η hη, .inr ⟨β, hβ, fun p hp hpη ξ hξ hpξ hβξ ↦
      hb ξ hξ hβξ p hp (pair_mem_pairSep.mpr ⟨hp, hξ, hpη, hpξ⟩)⟩⟩
  let D := ZFSet.pairSep (fun p i ↦ ∀ s ∈ Q.P, ZFSet.pair s p ∈ Q.le →
    ¬∃ ξ ∈ Q.P, ZFSet.pair s ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) Q.P I
  have hD : D ∈ N := pairSep_mem (by zfdef) hP hI
  obtain ⟨A, hA, hAs, hAc, hread⟩ := hc.exists_predense hI hi hD
  obtain ⟨B, hb, hs, hm⟩ := exists_max_antichain_in_subset Q
    (S := ZFSet.sep (fun p ↦ ¬Q.Compat p η) Q.P)
    (sep_mem_of_definable (by unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) hP)
    ZFSet.sep_subset
  obtain ⟨hB, hBa⟩ := (mem_antichainsIn Q).mp hb
  obtain ⟨δ, hδ, hd⟩ := exists_bound_of_isCountableIn_aleph1 (union_mem hA hB)
    (hQ ▸ show A ∪ B ⊆ Q.P from fun _ hx ↦ (ZFSet.mem_union.mp hx).elim
      (fun ha ↦ hAs ha) (fun hb ↦ hBa.1 hb))
    (isCountableIn_union hA hB hAc (hc B hB hBa))
  obtain ⟨q, hq, hqt⟩ := ht Y hY hu δ (hQ ▸ hδ)
  -- The representative meets the original condition because the trace sees B.
  have hqη : Q.Compat q η := by
    by_contra hn
    obtain ⟨z, hz, hzq⟩ := hm q (ZFSet.mem_sep.mpr ⟨hq, hn⟩)
    obtain ⟨_, -, -, p, -, hpy, hp⟩ := hqt η hη
    obtain ⟨s, hS, hsz, hsp⟩ := hp z (hd z (ZFSet.mem_union.mpr (.inr hz))) hzq.symm
    exact (ZFSet.mem_sep.mp (hs hz)).2 ⟨s, hS, hsz,
      Q.le_trans hsp (pair_mem_pairSep.mp hpy).2.2.1⟩
  obtain ⟨u, hu, huq, huη⟩ := hqη
  let X := ZFSet.sep (fun ξ ↦ ∃ p ∈ Q.P, ZFSet.pair p ξ ∈ Y ∧
    ∀ z ∈ δ, Meets Q.P Q.le z q → Meets Q.P Q.le z p) Q.P
  have hqN := trans hP hq
  have hδN := trans aleph1In_mem hδ
  have hX : X ∈ N := sep_mem_of_definable (by unfold Meets; zfdef) hP
  obtain ⟨e, he, hcov⟩ := h X hX ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, hβξ, hx⟩ := hqt β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, hx⟩, hβξ⟩
  refine ⟨u, hu, huη, .inl ⟨e, he, fun i hi v hv hvu ↦ ?_⟩⟩
  by_contra hn
  obtain ⟨z, hz, hzi, t, ht, htz, htv⟩ := hread i (hE _ he hi) v hv
    (pair_mem_pairSep.mpr ⟨hv, hE _ he hi, fun s hs hsv ha ↦ hn ⟨s, hs, hsv, ha⟩⟩)
  obtain ⟨ξ, hξ, hξi⟩ := hcov i hi
  obtain ⟨hξ, p, -, hp, hpt⟩ := ZFSet.mem_sep.mp hξ
  obtain ⟨s, hs, hsz, hsp⟩ := hpt z (hd z (ZFSet.mem_union.mpr (.inl hz)))
    ⟨t, ht, htz, Q.le_trans htv (Q.le_trans hvu huq)⟩
  exact (pair_mem_pairSep.mp hzi).2.2 s hs hsz ⟨ξ, hξ,
    hdown p s ξ hsp (pair_mem_pairSep.mp hp).2.2.2, hξi⟩

end TopologyByExample.Forcing
