/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Basic
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.PiBases

/-!
# Countable π-weight and the Pytkeev property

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

/-- A dense image turns every nonempty open set into a container
of a nonempty open trace. -/
theorem patch [Nonempty I] (hd : DenseRange j) {U : Set X}
    (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ O : Set Z, IsOpen O ∧ O.Nonempty ∧ j ⁻¹' O ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hx
  obtain ⟨n, hn⟩ := (ht (Classical.arbitrary I)).exists
  obtain ⟨y, hy⟩ := hd.exists_mem_open ho ⟨_, hn⟩
  exact ⟨O, ho, ⟨j y, hy⟩, hs⟩

theorem pi [Nonempty I] [CountablePiWeight Z] (hd : DenseRange j) :
    CountablePiWeight X := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := CountablePiWeight.out (X := Z)
  refine ⟨_, ⟨?_, ?_⟩, hn.image (preimage j)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨(hb b hbb).1.preimage h.continuous,
      hd.exists_mem_open (hb b hbb).1 (hb b hbb).2⟩
  intro U hu hn
  obtain ⟨O, ho, hm, hs⟩ := h.patch hd hu hn
  obtain ⟨b, hb, hl⟩ := hr O ho hm
  exact ⟨_, mem_image_of_mem _ hb, (preimage_mono hl).trans hs⟩

theorem pytkeev [T1Space Z] [SecondCountableTopology Z] : PytkeevSpace X := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Z
  refine ⟨fun A x hx ha ↦ ?_⟩
  obtain ⟨i, hi⟩ := (h.closure_iff.mp hx).resolve_left ha
  let b (O : Set Z) := A ∩ j ⁻¹' O
  let F := b '' {O ∈ B | (b O).Infinite}
  have hf : F.Countable := (hc.mono (show {O ∈ B | (b O).Infinite} ⊆ B from
    fun _ h ↦ h.1)).image b
  have meet (U : Set X) (hu : IsOpen U) (hx : x ∈ U) : ∃ A ∈ F, A ⊆ U := by
    obtain ⟨O, ho, ht, hs⟩ := (h.opens _).mp hu x hx
    obtain ⟨n, hn, hm⟩ := (hi.and_eventually (ht i)).exists
    obtain ⟨V, hv, hz, hv'⟩ := hb.exists_subset_of_mem_open hm ho
    have hg : s x i n ∈ closure (j '' b V) := by
      refine mem_closure_iff.mpr fun W hw hz' ↦ ?_
      obtain ⟨_, ⟨hW, hV⟩, y, hy, rfl⟩ := mem_closure_iff.mp hn _
        (hw.inter (hb.isOpen hv)) ⟨hz', hz⟩
      exact ⟨_, hW, y, ⟨hy, hV⟩, rfl⟩
    have inf : (b V).Infinite := by
      intro he
      rw [(he.image j).isClosed.closure_eq] at hg
      exact h.away x i n (image_subset_range _ _ hg)
    exact ⟨b V, ⟨V, ⟨hv, inf⟩, rfl⟩, fun _ hy ↦ hs (hv' hy.2)⟩
  obtain ⟨D, hd, _⟩ := meet univ isOpen_univ (mem_univ _)
  obtain ⟨a, he⟩ := hf.exists_eq_range ⟨D, hd⟩
  refine ⟨a, fun n ↦ ?_, fun U hu hx ↦ ?_⟩
  · have hm : a n ∈ F := he.symm ▸ mem_range_self _
    obtain ⟨V, hv, he⟩ := hm
    rw [← he]
    exact ⟨inter_subset_left, hv.2⟩
  obtain ⟨W, hw, hl⟩ := meet U hu hx
  rw [he] at hw
  obtain ⟨n, rfl⟩ := hw
  exact ⟨n, hl⟩

end Trace

end TopologyByExample.SequenceApex
