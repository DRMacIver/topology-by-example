/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneMaximal
public import TopologyByExample.Theorems.AlphaTypeOneRelative
public import TopologyByExample.Theorems.AlphaOnePointFilters
import all TopologyByExample.Theorems.AlphaTypeThreeDeltaCover
import all TopologyByExample.Theorems.AlphaTypeThreeDeltaReal

/-!
# The third α-property at infinity in Δ-spaces

A maximal obstruction would be countably complete. The small support
of the original ultrafilter gives a common trace for enough of the
neighbourhoods supplied by its failure to converge.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- A nonconvergent ultrafilter with small support on a countably
paracompact Δ-space admits a countable open cover outside it. -/
theorem DeltaSetSpace.avoids (hd : DeltaSetSpace X) {p : Ultrafilter X}
    (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x) {C : Set X} (hc : C ∈ p)
    (hb : BelowMeasurable C) : SubmetaCover.Avoids p univ := by
  by_contra hp
  obtain ⟨q, hq, hnear, hno⟩ := SubmetaCover.maximal_obstruction hp
  have hcc : CountableInterFilter (q : Filter X) :=
    DeltaSetSpace.complete_of_sequences fun _ hs ↦
      DeltaSetSpace.all_inter hd (fun F h ↦ hnear F h.1 h.2) hno hs
  have ex (x : X) : ∃ U, x ∈ U ∧ IsOpen U ∧ U ∉ p := by
    have h := hn x
    rw [le_nhds_iff] at h
    push Not at h
    exact h
  choose U hu ho hsmall using ex
  obtain ⟨T, ht⟩ := BelowMeasurable.fiber q hcc (BelowMeasurable.powerset hb)
    (fun x ↦ (Subtype.val : C → X) ⁻¹' U x)
  let E := {x | (Subtype.val : C → X) ⁻¹' U x = T}
  have he : E ∈ q := ht
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem he
  have hw : (⋃ x ∈ E, U x) ∈ p := hq _ (isOpen_biUnion fun x _ ↦ ho x)
    (mem_of_superset he fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, hu x⟩)
  apply hsmall a
  refine mem_of_superset (inter_mem hc hw) fun x hx ↦ ?_
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx.2
  change (⟨x, hx.1⟩ : C) ∈ (Subtype.val : C → X) ⁻¹' U a
  rw [show (Subtype.val : C → X) ⁻¹' U a = T from ha,
    ← show (Subtype.val : C → X) ⁻¹' U b = T from hb]
  exact hxb

/-- On weakly locally compact Δ-spaces countable paracompactness
permits α₃ to pass to the one-point compactification. -/
theorem Alpha.three_onePoint_delta [WeaklyLocallyCompactSpace X] (hd : DeltaSetSpace X)
    [Alpha.Space .three X] : Alpha.Space .three (OnePoint X) := by
  have := (Alpha.relative_delta hd).2 (inferInstance : WeaklyLocallyCompactSpace X)
  apply Alpha.three_onePoint_of_open_covers
  intro p hn C hc hct
  have := hct.to_subtype
  exact hd.avoids hn hc BelowMeasurable.of_countable

end TopologyByExample
