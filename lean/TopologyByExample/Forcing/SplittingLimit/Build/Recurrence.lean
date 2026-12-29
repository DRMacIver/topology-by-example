/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Thinning
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Recurrent lifts along a subsequence

The countable sequence of ranks is bounded, so it is read by the calendar
once all entries are registered. The sources of an active return request
give a subsequence whose lifts meet the required neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

namespace Outcome

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T g L f : ZFSet.{u}}
  (h : Outcome V T g L)

include h

theorem read_ranks (hf : f ∈ funsIn V ZFSet.omega (directory V L)) :
    ∃ a ∈ aleph1In V, ByRanks a (apply g a) f := by
  obtain ⟨hm, hh⟩ := (mem_funsIn omega_mem h.reg.mem).mp hf
  let P := fun n j ↦ fst (apply f n) = j
  have hd : Definable2 V P := by unfold P; zfdef
  have hi : ∀ n ∈ ZFSet.omega, ∃ j ∈ aleph1In V, P n j :=
    fun n hn ↦ ⟨_, (h.reg.plate _ (apply_mem_codomain hh hn)).rank, rfl⟩
  obtain ⟨b, hb, hl⟩ := exists_countable_bound omega_mem isCountableIn_omega hd hi
  obtain ⟨p, hp, hp', he⟩ := exists_selector_of_definable omega_mem aleph1In_mem hd hi
  obtain ⟨a, ha, hs, he'⟩ := h.calendar.sequence _
    ((mem_funsIn omega_mem aleph1In_mem).mpr ⟨hp, hp'⟩) b hb
  refine ⟨a, ha, fun n hn ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := hl _ hn
  rw [he']
  exact ⟨(h.chain.ord.mem ha).subset_of_mem hs (hj' ▸ hj), he _ hn⟩

theorem recurrent (hf : f ∈ funsIn V ZFSet.omega (directory V L)) :
    Recurrent V (table V L) f := by
  obtain ⟨a, ha, hg⟩ := h.read_ranks hf
  have hl (n) (hn : n ∈ ZFSet.omega) : fst (apply f n) ⊆ a :=
    (h.chain.ord.mem ha).subset_of_mem (hg n hn).1
  obtain ⟨s, hs, hq⟩ := (h.tests ha).recur _ hf hg
  have ht : s ∈ pin (returnRequest V (table V L) a f s) := by
    rw [returnRequest, familyRequest, pin_pack]
    exact ZFSet.mem_singleton.mpr rfl
  obtain ⟨r, hw⟩ := h.witness hq ht
  have hm := ((mem_funsIn omega_mem h.reg.mem).mp hf).1
  obtain ⟨p, hp, hi, hb⟩ := hw.thin h.chain.dm (trans aleph1In_mem ha) hm
  have hfn := ((mem_funsIn omega_mem omega_mem).mp hp).2
  refine ⟨a, ha, hl, s, hs, p, hp, hi, fun c hc hl' U hu hh ↦ ?_⟩
  obtain ⟨k, hk, hd⟩ := hw.family_hits (h.subset a ha s hs) hc hl' hu hh
  refine ⟨_, hk, fun n hn hkn ↦ ?_⟩
  obtain ⟨m, hm', hnm, hs'⟩ := hb n hn
  obtain ⟨d, hd', _, ht'⟩ := hd m hm'
    (fun _ h ↦ hnm ((isOrdinal_omega.mem hn).subset_of_mem hkn h))
  obtain ⟨hd'', hd'''⟩ := mem_lift.mp (hs' hd')
  obtain ⟨x, hx, he⟩ := h.chain.onto _ ha _ hc hl' _ hd''
  refine ⟨_, mem_lift.mpr ⟨hx, ?_⟩, ht' x hx he⟩
  rw [cut_eq he (hl _ (apply_mem_codomain hfn hn))]
  exact hd'''

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
