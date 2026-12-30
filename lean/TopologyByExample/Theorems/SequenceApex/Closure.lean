/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Basic
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Data.Nat.Pairing

/-!
# Countable tightness and Pytkeev witnesses with arbitrary families of sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

variable {I X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  {j : X → Z} {s : X → I → ℕ → Z}

namespace Trace

variable (h : Trace j s)
include h

private theorem pull {A : Set X} {B : Set Z} (hb : B ⊆ j '' A) :
    j ⁻¹' B ⊆ A ∧ j '' (j ⁻¹' B) = B := by
  constructor
  · intro x hx
    obtain ⟨y, hy, he⟩ := hb hx
    exact h.injective he ▸ hy
  exact image_preimage_eq_of_subset (hb.trans (image_subset_range _ _))

/-- Only one sequence needs to be considered at each external closure point. -/
theorem tight [CountablyTightSpace Z] : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases he : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr he, countable_singleton _, subset_closure rfl⟩
  obtain ⟨i, hi⟩ := (h.closure_iff.mp hx).resolve_left he
  choose r hr hh using frequently_atTop.mp hi
  choose B hb hc hz using fun n ↦ CountablyTightSpace.out _ _ (hh n)
  have hs : (⋃ n, B n) ⊆ j '' A := iUnion_subset hb
  refine ⟨_, (h.pull hs).1, (countable_iUnion hc).preimage h.injective,
    h.closure_iff.mpr (Or.inr ⟨i, frequently_atTop.mpr ?_⟩)⟩
  intro n
  refine ⟨r n, hr n, ?_⟩
  rw [(h.pull hs).2]
  exact closure_mono (subset_iUnion B n) (hz n)

theorem pytkeev_of [PytkeevSpace Z] : PytkeevSpace X := by
  refine ⟨fun A x hx he ↦ ?_⟩
  obtain ⟨i, hi⟩ := (h.closure_iff.mp hx).resolve_left he
  choose r hr hh using frequently_atTop.mp hi
  choose B hb hc using fun n ↦ PytkeevSpace.out _ _ (hh n)
    (fun hm ↦ h.away x i _ (image_subset_range _ _ hm))
  let F (n : ℕ) := B (Nat.unpair n).1 (Nat.unpair n).2
  have hf (n) : F n ⊆ j '' A ∧ (F n).Infinite := hb _ _
  refine ⟨fun n ↦ j ⁻¹' F n, fun n ↦ ⟨(h.pull (hf n).1).1, ?_⟩, fun U hu hy ↦ ?_⟩
  · intro hfin
    have hm := hfin.image j
    rw [(h.pull (hf n).1).2] at hm
    exact (hf n).2 hm
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hy
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht i)
  obtain ⟨m, hm⟩ := hc n O ho (hn _ (hr n))
  refine ⟨Nat.pair n m, ?_⟩
  have hsub : F (Nat.pair n m) ⊆ O := by simpa [F] using hm
  exact (preimage_mono hsub).trans hs

end Trace

end TopologyByExample.SequenceApex
