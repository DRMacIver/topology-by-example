/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PnRows5.Extend
import TopologyByExample.Wip.TripleBlocks.Traces
import TopologyByExample.Wip.TripleBlocks.Generic

/-!
# Thinning finite sets in extensions keeping the nodes

Pass to a common root with successive disjoint blocks. Thin once for each pair of
positions in the blocks so that the poset of pairwise incomparable blocks has
countable traces. A generic unbounded family then witnesses thinning, and the
extension belongs to the same class as the starting model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs GenericLSpace
open TopologyByExample.Forcing.CompactLSpaces

/-- The class used for the iteration killing Souslin trees admits thinning. -/
theorem isThinning_nodeClass {M : CTM.{u}} {S : ZFSet.{u}}
    (hS : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (hc : CatchesTasks M.carrier S) : IsThinning M (NodeClass M S) where
  subset := by
    rintro _ ⟨P, H, hH, rfl, -⟩
    exact subset_genericExtension P hH.one_mem
  aleph1 := by
    rintro _ ⟨_, _, _, _, h1, -⟩
    exact h1
  thin := by
    intro N hN R hR hT ρ hρ hρs K hK hKs hKu hfin hnc
    obtain ⟨P, H, hH, hN', h1, hn, -⟩ := id hN
    have hMN : M.carrier ⊆ N.carrier := hN' ▸ subset_genericExtension P hH.one_mem
    obtain ⟨I, r, g, m, hIK, hroot, hnum, hentry, hB⟩ :=
      exists_blocks hρ hρs hK hKs hKu hfin
    obtain ⟨A, hAI, ha, hf⟩ := hB.exists_few hT hR
    have hd : IsCopyData N.carrier S (blockSet N.carrier A g) (blockOrder N.carrier R A g) := by
      refine ⟨hs.mono hMN h1, isThinTree_blocks hT hR ha.mem ha.num_mem ?_, hn.tight⟩
      intro C hC hCA hch
      refine hnc C hC (fun x hx ↦ (ZFSet.mem_sep.mp (hCA hx)).1) (fun x hx ↦ ?_) hch
      obtain ⟨k, hk, n, -, hxk⟩ := (ZFSet.mem_sep.mp (hCA hx)).2
      exact ⟨k, hIK (hAI hk), hentry k (hAI hk) x n hxk⟩
    let Q := familyPoset N.carrier hR ha.mem ha.num_mem
    have hccc : HasCCC N.carrier Q := hasCCC_familyPoset ha hd
    have htr : HasCountableTraces N.carrier Q := hasCountableTraces_familyPoset ha hT hf
    obtain ⟨G, hG, J, hJ, hJA, hJu, hfree⟩ := exists_generic_familyPoset ha hccc
    obtain ⟨L, hL, he⟩ := NodeClass.extend_blocks hS hc hN ha hd htr hG
    have hNL : N.carrier ⊆ L.carrier := he ▸ subset_genericExtension Q hG.one_mem
    have ho : aleph1In L.carrier = aleph1In N.carrier := by
      simpa only [he] using ccc_aleph1In_eq N Q hccc hG
    refine ⟨L, hL, hNL, J, he ▸ hJ, fun _ hj ↦ hIK (hAI (hJA hj)),
      fun γ hγ ↦ hJu γ (ho ▸ hγ), ?_⟩
    intro k hk l hl x y hx hy hxl hyk hxy
    have hkI := hAI (hJA hk)
    have hlI := hAI (hJA hl)
    obtain ⟨i, hi⟩ := hnum k hkI x (fun h ↦ hxl (hroot k hkI l hlI x h hx)) hx
    obtain ⟨j, hj⟩ := hnum l hlI y (fun h ↦ hyk (hroot l hlI k hkI y h hy)) hy
    have hi' := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ha.num_sub hi)).2
    have hj' := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ha.num_sub hj)).2
    exact hfree k hk l hl (fun heq ↦ hxl (heq ▸ hx))
      ⟨x, hi'.1, y, hj'.1, i, hi'.2, j, hj'.2, hi, hj, hxy⟩

assert_standard_axioms isThinning_nodeClass

end TopologyByExample.Forcing.PnRows
