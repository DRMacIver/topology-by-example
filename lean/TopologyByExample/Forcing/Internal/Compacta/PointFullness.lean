/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.CompactFamily
public import TopologyByExample.Forcing.Internal.Compacta.TightFree
public import TopologyByExample.Forcing.Internal.Compacta.SequentialHull

/-!
# Small sequentially closed sets containing a sequence

In a countably tight compact Hausdorff space the free-sequence alternative is
impossible. The fullness principle then forces a small, sequentially closed set
between a sequence and its closure to contain the entire closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M} {H : S.Part}

/-- Every point of the closure is represented by an ultrafilter. The fullness
principle identifies it with a point of the indexed family. -/
theorem Space.Sequence.closure_subset_small (d : S.Sequence)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (ht : CountablyTight M S.carrier S.opens) (hq : SeqCompact M S.carrier S.opens)
    (hp : SeqCompactPointsFullIn M) (hs : Small M H.val)
    (he : SeqClosed M S.carrier S.opens H.val)
    (hd : d.range ⊆ H) (hH : H ⊆ d.range.closure) : d.range.closure ⊆ H := by
  obtain ⟨p⟩ := UltraFamily.nonempty hs (hd (d.mem_range ZFSet.omega_zero)) hH
  have h := hp _ d.farRelation_mem (d.isFarOn hc hh)
    _ p.relation_mem p.ultra (p.seqCompact hq he hd)
  intro x hx
  obtain ⟨z, hz, hu⟩ := d.exists_ultraAt hx
  rcases h z (trans (powersetIn_mem (powersetIn_mem omega_mem)) hz) hu.1 with
    hr | ⟨A, ha, B, hb, hf⟩
  · exact p.mem_of_point hc hh (d.range.closure.subset hx) hu hr
  · let q : FreePairs d := ⟨A, B, ha, hb, hf⟩
    exact (q.not_countablyTight hc ht).elim

/-- Remove the size hypothesis by passing to a small sequentially closed hull. -/
theorem Space.Sequence.closure_subset_seqClosed (d : S.Sequence)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (ht : CountablyTight M S.carrier S.opens) (hq : SeqCompact M S.carrier S.opens)
    (hp : SeqCompactPointsFullIn M) (he : SeqClosed M S.carrier S.opens H.val)
    (hd : d.range ⊆ H) : d.range.closure ⊆ H := by
  let D := H ∩ d.range.closure
  have hD : SeqClosed M S.carrier S.opens D.val :=
    he.inter d.range.isClosed_closure.seqClosed H.mem d.range.closure.mem
  have hr : d.range.val ∈ powersetIn M D.val := (mem_powersetIn D.mem).mpr
    ⟨d.range.mem, fun _ h ↦ ZFSet.mem_inter.mpr ⟨hd h, d.range.subset_closure h⟩⟩
  obtain ⟨Y, hy, hs, hY, hy'⟩ := hD.exists_small_hull S.carrier_mem S.opens_mem D.mem hh hr
    (small_of_countable d.range.mem d.countable_range)
  obtain ⟨hm, hyD⟩ := (mem_powersetIn D.mem).mp hy
  let E : S.Part := ⟨Y, hm, fun _ h ↦ D.subset (hyD h)⟩
  have h := d.closure_subset_small (H := E) hc hh ht hq hp hY hy' hs
    fun _ h ↦ (ZFSet.mem_inter.mp (hyD h)).2
  exact fun _ hx ↦ (ZFSet.mem_inter.mp (hyD (h hx))).1

end TopologyByExample.Forcing.Internal
