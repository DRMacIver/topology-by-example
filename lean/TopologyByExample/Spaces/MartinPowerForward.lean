/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerDirections

/-!
# Finding a match for a specified source

Every active equation can absorb a nearby target by one local
move. The master projection ensures distinct sources are kept
apart even when their vertical coordinates agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)
  [ZeroDimensionalSpace M] [T1Space M]

open Classical in
theorem forward_at (n : ℕ) (K : Finset (D × E)) (s : ∀ i, (P.slots i).State)
    (a : D) (ha : (P.d a).1 ∉ P.sources K)
    (i : Option B) (h : (P.slots i).Fits (s i) K) :
    ∀ᶠ z in 𝓝 (P.imagePoint s a), ∀ b, P.e b = z →
      (P.slots i).Extends n (s i) (insert (a, b) K) := by
  cases i with
  | none =>
    have ht := continuous_fst.tendsto (P.imagePoint s a)
    have hm := master_move n (P.lead s) (P.src a) (P.finite_sources K) ha
    filter_upwards [ht.eventually hm] with z hz b hb
    subst z
    obtain ⟨g, hg, he, keep⟩ := hz (P.dst b)
    refine ⟨g, hg, fun p hp ↦ ?_⟩
    rcases Finset.mem_insert.mp hp with rfl | hp
    · exact he
    exact (keep (P.source_mem hp)).trans (P.root_hit h p hp)
  | some i =>
    let p := ((P.d a).1, (P.d a).2 i)
    have ht := (continuous_const (y := p) |>.prodMk
      ((continuous_apply i).comp continuous_snd)).tendsto (P.imagePoint s a)
    have hm := Vertical.nearby n (P.fibre s i)
      (p := p) (P.srcAt i a) (P.finite_sources K) ha
    filter_upwards [ht.eventually hm] with z hz b hb
    subst z
    obtain ⟨g, hg, he, keep⟩ := hz (P.srcAt i a) (P.dstAt i b)
    refine ⟨g, hg, fun q hq ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact he
    exact (keep (show ((P.d q.1).1, (P.d q.1).2 i) ∈ Prod.fst ⁻¹' P.sources K
      from P.source_mem hq)).trans (P.side_hit i h q hq)

end Plan

end TopologyByExample.MartinPower
