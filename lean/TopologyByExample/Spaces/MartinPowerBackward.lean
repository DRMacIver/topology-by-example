/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerDirections

/-!
# Finding a match for a specified target

Use the inverse moves at an approximate source. In a vertical
equation both sides must have the first coordinate of the actual
source, so that first coordinate varies during the search.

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
theorem backward_at (n : ℕ) (K : Finset (D × E)) (s : ∀ i, (P.slots i).State)
    (hr : P.root.Fits (P.lead s) K) (b : E) (hb : (P.e b).1 ∉ P.targets K)
    (i : Option B) (h : (P.slots i).Fits (s i) K) :
    ∀ᶠ z in 𝓝 (P.sourcePoint s b), ∀ a, P.d a = z →
      (P.slots i).Extends n (s i) (insert (a, b) K) := by
  cases i with
  | none =>
    have ht := continuous_fst.tendsto (P.sourcePoint s b)
    have hm := master_move n (P.lead s).inv (P.dst b) (P.finite_targets K) hb
    filter_upwards [ht.eventually hm] with z hz a ha
    subst z
    obtain ⟨g, hg, he, keep⟩ := hz (P.src a)
    refine ⟨g.inv, hg.inv, fun p hp ↦ ?_⟩
    rcases Finset.mem_insert.mp hp with rfl | hp
    · exact g.map.symm_apply_eq.mpr he.symm
    have he' := (P.lead s).map.symm_apply_eq.mpr (P.root_hit hr _ hp).symm
    exact g.map.symm_apply_eq.mpr ((keep (P.target_mem hp)).trans he').symm
  | some i =>
    let p := ((P.sourcePoint s b).1, (P.e b).2 i)
    have ht := ((continuous_fst.prodMk (continuous_const (y := (P.e b).2 i))).prodMk
      ((continuous_apply i).comp continuous_snd)).tendsto (P.sourcePoint s b)
    have hm := Vertical.nearby n (P.fibre s i).inv
      (p := p) (P.dstAt i b) (P.finite_sources K) (P.fixed_backward hr hb)
    filter_upwards [ht.eventually hm] with z hz a ha
    subst z
    obtain ⟨g, hg, he, keep⟩ := hz (P.dstAt i b) (P.srcAt i a)
    refine ⟨g.inv, hg.inv, fun q hq ↦ ?_⟩
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact g.map.symm_apply_eq.mpr he.symm
    have he' := (P.fibre s i).map.symm_apply_eq.mpr (P.side_hit i h _ hq).symm
    have hk := keep (show ((P.d q.1).1, (P.e q.2).2 i) ∈ Prod.fst ⁻¹' P.sources K
      from P.source_mem hq)
    exact g.map.symm_apply_eq.mpr (hk.trans he').symm

end Plan

end TopologyByExample.MartinPower
