/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactTransfers
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.AlphaTypeThreeFrechet
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable fan tightness at infinity forces compact neighbourhoods

Suppose compact sets have compact closure. If every member of a
decreasing outer base at K accumulates at infinity, fan tightness
gives finite selections accumulating there. Their union with K is
compact, which contradicts the compact closure hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open Alpha

variable {X : Type*} [TopologicalSpace X] [hf : FanTightness .fin (OnePoint X)]

/-- The local statement at a single compact witness. -/
theorem compact_neighbourhood_of_fan
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    {K : Set X} (hk : IsCompact K) (hb : (𝓝ˢ K).IsCountablyGenerated) :
    ∃ L ∈ 𝓝ˢ K, IsCompact L := by
  let j := ((↑) : X → OnePoint X)
  obtain ⟨V, hv⟩ := (𝓝ˢ K).exists_antitone_basis
  by_contra! hn
  have ha (n) : ∞ ∈ closure (j '' V n) := by
    by_contra hh
    obtain ⟨F, ⟨-, hfc⟩, hs⟩ := hasBasis_nhds_infty.mem_iff.mp
      (isClosed_closure.isOpen_compl.mem_nhds hh)
    refine hn F (mem_of_superset (hv.mem n) fun x hx ↦ ?_) hfc
    by_contra hy
    exact hs (Or.inl ⟨x, hy, rfl⟩) (subset_closure ⟨x, hx, rfl⟩)
  obtain ⟨B, hs, hfin, hacc⟩ := hf.out ∞ _ ha
  let L n := j ⁻¹' B n
  have hsub (n) : L n ⊆ V n := by
    have h := preimage_mono (f := j) (hs n)
    rwa [preimage_image_eq _ coe_injective] at h
  have hcomp : IsCompact (K ∪ ⋃ n, L n) := by
    refine compact_pieces hk (fun n ↦ ?_) fun W hw ↦ ?_
    · exact ((show (B n).Finite from hfin n).preimage coe_injective.injOn).isCompact
    obtain ⟨m, hm⟩ := hv.mem_iff.mp hw
    exact (eventually_ge_atTop m).mono fun n hn ↦
      (hsub n).trans ((hv.antitone hn).trans hm)
  have hcl := isClosed_image_coe.mpr ⟨isClosed_closure, hc _ hcomp⟩
  refine infty_notMem_image_coe (hcl.closure_subset (closure_mono ?_ hacc))
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  obtain ⟨x, -, rfl⟩ := hs n hn
  exact ⟨x, subset_closure (.inr (mem_iUnion.mpr ⟨n, hn⟩)), rfl⟩

/-- Apply the local result to the witness at each point. -/
theorem local_of_fan (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K))
    (hp : PointwiseCountableType X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hx, hk, hb⟩ := hp x
  obtain ⟨L, hn, hl⟩ := compact_neighbourhood_of_fan hc hk hb
  exact ⟨L, hl, nhds_le_nhdsSet hx hn⟩

/-- Preregularity supplies compact closures. -/
theorem fan_r1 [R1Space X] (hp : PointwiseCountableType X) : WeaklyLocallyCompactSpace X :=
  local_of_fan (fun _ hk ↦ hk.closure) hp

/-- In a KC space compact sets are closed. -/
theorem fan_kc [KCSpace X] (hp : PointwiseCountableType X) : WeaklyLocallyCompactSpace X :=
  local_of_fan (fun K hk ↦ by rw [(KCSpace.isClosed_of_isCompact K hk).closure_eq]; exact hk) hp

/-- Closed compact saturations suffice. -/
theorem fan_generated [R0Space X] [CoherentSpace X] [WellFilteredSpace X]
    [CompactlyGeneratedSpace X] (hp : PointwiseCountableType X) : WeaklyLocallyCompactSpace X :=
  local_of_fan (fun _ ↦ isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated) hp

end TopologyByExample.OnePointTests
