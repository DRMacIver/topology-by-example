/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceGradedCovers
public import TopologyByExample.Spaces.RankedTraceGradedSamples
public import TopologyByExample.Spaces.RankedTraceMotion

/-!
# One isolated point on the Cantor trace

Use the two grades to open a single point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- Grade the constant zero branch below every other branch. -/
noncomputable def binary (x : Branch) : Bool := by
  classical
  exact if x = (fun _ ↦ false) then false else true

namespace Graded

theorem binary_not_compact : ¬CompactSpace (Graded binary) := by
  intro h
  let b : Branch := fun _ ↦ false
  have ho : IsOpen ((forget binary) ⁻¹' {b}) := by
    have he : (forget binary) ⁻¹' {b} = {x : Graded binary | binary x.val ≤ false} := by
      ext x
      change x.val = b ↔ _
      by_cases hx : x.val = b
      · exact ⟨fun _ ↦ by simp [binary, hx, b], fun _ ↦ hx⟩
      change x.val ≠ (fun _ ↦ false) at hx
      simp [binary, hx, b]
    rw [he]
    exact initial _
  have hc := (continuous binary).isClosedEmbedding (forget binary).injective
  suffices ho' : IsOpen ({b} : Set Branch) by
    let f (n m : ℕ) := decide (m = n)
    have ht : Tendsto f atTop (𝓝 b) := by
      apply tendsto_pi_nhds.mpr
      intro m
      refine (tendsto_const_nhds (x := b m)).congr' ?_
      filter_upwards [eventually_gt_atTop m] with n hn
      simp [f, b, hn.ne]
    obtain ⟨n, hn⟩ := (ht.eventually (ho'.eventually_mem (mem_singleton b))).exists
    have := congrFun (show f n = b from hn) n
    simp [f, b] at this
  rw [← isClosed_compl_iff, ← image_preimage_eq ({b}ᶜ) (forget binary).surjective]
  exact hc.isClosedMap _ ho.isClosed_compl

theorem binary_hl : HereditarilyLindelofSpace (Graded binary) := hl binary

theorem binary_hs : HereditarilySeparableSpace (Graded binary) := hs binary

end Graded

end TopologyByExample.RankedTrace
