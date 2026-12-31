/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Answers

/-!
# The two path tests

The path selected by the preliminary point and lower tests answers those
tests on all levels. For the avoidance instruction, disjoint blocks let us
pass any given finite initial segment of the sample sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

namespace Outcome

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g L a b C P s : ZFSet.{u}} (h : Outcome V T g L)

include h

theorem accumulates (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) (hl : a ⊆ b)
    (hs : s ∈ apply (table V L) b) (hp : P ∈ V)
    (hq : sampleRequest V (table V L) b a P s ∈ logged V L) :
    Accumulates V (table V L) a P := by
  have ht : s ∈ pin (sampleRequest V (table V L) b a P s) := by
    rw [sampleRequest, pin_pack]
    exact ZFSet.mem_singleton.mpr rfl
  obtain ⟨r, hw⟩ := h.witness hq ht
  have hd := h.bound ha (samples_mem h.chain.dm (trans aleph1In_mem ha) hp) ZFSet.sep_subset
  refine ⟨b, hb, hl, s, hs, fun c hc hl' U hu hh k hk ↦ ?_⟩
  have hi := hw.hits c hc
  rw [high_focus, pin_focus, low_focus, sampleRequest, high_pack, low_pack] at hi
  have he := late_fin (p := fun i n ↦ row a P ∅ i ∉ block r n)
    (omega_fin (ZFSet.omega_succ hk)) (fun i _ ↦ late_notin hw.sound _)
  obtain ⟨n, hn, ⟨d, hd', _, hc'⟩, he'⟩ := ((hi hl' U hu hh).and he).exists
  obtain ⟨D, hD, hs'⟩ := hw.source _ hn
  rw [block, book_focus, sampleRequest, book_pack, constant_apply hn
    (singleton_power levels_mem hd), ZFSet.mem_singleton] at hD
  subst D
  obtain ⟨hd'', i, hi', rfl⟩ := ZFSet.mem_sep.mp (hs' hd')
  refine ⟨_, hi', ?_, hd'', hc'⟩
  rcases (isOrdinal_omega.mem hk).mem_or_subset (isOrdinal_omega.mem hi') with hl | hl
  · exact hl
  exact (he' _ (mem_up_to (isOrdinal_omega.mem hk) (isOrdinal_omega.mem hi') hl) hd').elim

theorem select (ha : a ∈ aleph1In V) (hc : C ∈ codes V a) :
    ∃ b ∈ aleph1In V, a ⊆ b ∧ ∃ Z W, Exclusions V (table V L) a Z W ∧
      ((∃ r ∈ paths V C, Ready V (table V L) (directory V L) a b (output a C r) Z W) →
        ∃ r ∈ paths V C, Answer V (table V L) (directory V L) a (output a C r)) := by
  obtain ⟨b, hb, hl, he⟩ := h.calendar.tree _ ha _ hc
  have hp := (h.tests hb).select
  rw [he, fst_pair, snd_pair] at hp
  obtain ⟨Z, hz, W, hw, hs, hz', hw', hh, hr⟩ := hp hl
  refine ⟨_, hb, (h.chain.ord.mem hb).subset_of_mem hl, Z, W, ⟨hz, hs, hz', hw, hw', hh⟩, ?_⟩
  intro ht
  obtain ⟨r, hr', hq⟩ := hr ht
  have ha' := trans aleph1In_mem ha
  have hc' := trans (codes_mem ha') hc
  exact ⟨_, hr', h.answer ha (output_mem ha' hc' (trans (paths_mem hc') hr')) hq⟩

theorem avoid (ha : a ∈ aleph1In V) (hc : C ∈ codes V a) :
    ∃ Z ∈ V, IsCountableIn V Z ∧
      ((∃ r ∈ paths V C, Avoids (table V L) a (output a C r) Z) →
        ∃ r ∈ paths V C, Accumulates V (table V L) a (output a C r)) := by
  obtain ⟨b, hb, hl, he⟩ := h.calendar.tree _ ha _ hc
  have hp := (h.tests hb).trace
  rw [he, fst_pair, snd_pair] at hp
  obtain ⟨Z, hz, hz', hh⟩ := hp hl
  refine ⟨Z, hz, hz', fun ht ↦ ?_⟩
  obtain ⟨r, hr, s, hs, hq⟩ := hh ht
  have ha' := trans aleph1In_mem ha
  have hc' := trans (codes_mem ha') hc
  exact ⟨_, hr, h.accumulates ha hb ((h.chain.ord.mem hb).subset_of_mem hl) hs
    (output_mem ha' hc' (trans (paths_mem hc') hr)) hq⟩

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
