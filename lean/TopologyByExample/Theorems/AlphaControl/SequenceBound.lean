/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Tail
public import TopologyByExample.Theorems.AlphaControl.Neighbourhood
import all TopologyByExample.Theorems.AlphaSequenceCodes
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Upper and lower bounds for the sequence code

For the upper bound, add to test i the singleton consisting of the
value at i, and ask the sequence to avoid eventually every point in
this enlarged test outside the neighbourhood kernel. For hardness,
an injective convergent sequence outside the kernel makes the
convergence of its reindexings equivalent to finite multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Control

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Countable tests for sets give countable tail conditions for sequences. -/
theorem CountablyTested.sequence_tails (h : CountablyTested x (range f)) :
    ∃ V : ℕ → Set ℕ, convergentSequences x f = ⋂ i, tails (V i) := by
  obtain ⟨E, he⟩ := h
  let L := (𝓝 x).ker
  let V (i : ℕ) := {k | f k ∈ E i ∪ {f i} → f k ∈ L}
  have hl : Converges x (range f ∩ L) :=
    fun U hu ↦ finite_empty.subset fun _ hy ↦ (hy.2 (mem_ker.mp hy.1.2 U hu)).elim
  refine ⟨V, ?_⟩
  ext u
  have hs : range (f ∘ u) ⊆ range f := range_subset_iff.mpr fun _ ↦ mem_range_self _
  rw [mem_iInter]
  constructor
  · intro hu i
    change Tendsto (f ∘ u) atTop (𝓝 x) at hu
    have hf := (he _ hs).mp (converges_range_of_tendsto hu) i
    have hb := (hf.insert (f i)).sdiff (t := L)
    refine (eventually_avoids hu hb fun _ hy ↦ hy.2).mono fun n hn hy ↦ ?_
    refine by_contra fun h ↦ hn ⟨?_, h⟩
    rcases hy with hy | hy
    · exact .inr ⟨mem_range_self n, hy⟩
    exact .inl hy
  intro hu
  rw [convergentSequences_eq]
  constructor
  · refine (he _ hs).mpr fun i ↦ ?_
    obtain ⟨k, hk⟩ := eventually_atTop.mp (show ∀ᶠ n in atTop, u n ∈ V i from hu i)
    have hf := (he _ inter_subset_left).mp hl i
    refine (((finite_Iio k).image (f ∘ u)).union hf).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    rcases lt_or_ge n k with hn' | hn'
    · exact .inl ⟨n, hn', rfl⟩
    exact .inr ⟨⟨mem_range_self _, hk n hn' (.inl hn)⟩, hn⟩
  intro i
  have h : ∀ᶠ n in atTop, u n ∈ V i := hu i
  exact h.mono fun _ hn he ↦ mem_ker.mp (he ▸ hn (.inr he))

/-- The upper bound for sequence convergence is Fσδ. -/
theorem CountablyTested.sequences_fSigmaDelta (h : CountablyTested x (range f)) :
    FSigmaDelta (convergentSequences x f) := by
  obtain ⟨V, he⟩ := h.sequence_tails
  exact ⟨fun i ↦ tails (V i), fun _ ↦ tails_fSigma _, he⟩

namespace Control

/-- Restricting to an injective sequence of individually avoidable
values makes convergence equivalent to finite multiplicity. -/
theorem HasConvergentOffKernel.reduces (h : HasConvergentOffKernel x (range f)) :
    Reduces finiteToOne (convergentSequences x f) := by
  obtain ⟨A, ha, hi, hc⟩ := h
  obtain ⟨e, he, hm⟩ := choose_indices (ha.trans sdiff_subset) hi
  refine ⟨fun u ↦ e ∘ u, continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := e)).comp (continuous_apply i), ?_⟩
  ext u
  change u ∈ finiteToOne ↔ Tendsto (f ∘ e ∘ u) atTop (𝓝 x)
  rw [finiteToOne_iff]
  constructor
  · intro hu
    refine tendsto_def.mpr fun U hv ↦ ?_
    have hf := (hc U hv).preimage he.injOn
    have hs : ∀ᶠ n in atTop, ∀ i ∈ (f ∘ e) ⁻¹' (A \ U), u n ≠ i :=
      (eventually_all_finite hf).mpr fun i _ ↦ hu i
    exact hs.mono fun n hn ↦ by_contra fun h ↦ hn _ ⟨hm _, h⟩ rfl
  intro hu i
  have hn := (ha (hm i)).2
  rw [mem_ker] at hn
  push Not at hn
  obtain ⟨U, hv, hn⟩ := hn
  exact (hu.eventually hv).mono fun n h he ↦ hn (he ▸ (show f (e (u n)) ∈ U from h))

/-- This lower bound needs no hypotheses on the complexity of convergence
or on the α-properties. -/
theorem HasConvergentOffKernel.hard (h : HasConvergentOffKernel x (range f)) :
    FSigmaDeltaHard (convergentSequences x f) :=
  fun A ha ↦ (finiteToOne_complete.2 A ha).trans h.reduces

end Control

end TopologyByExample.Alpha
