/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Thin
public import TopologyByExample.Forcing.Internal.Separation
import TopologyByExample.Forcing.Internal.BasicFormula

/-!
# Sequential compactness from perfect normality

In a compact Hausdorff space a cluster point that is Gδ is the limit of a
subsequence. Shrinking the countable family of neighbourhoods makes its
closed intersection a singleton. Compactness then excludes any other limit
along a further subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x : ZFSet.{u}} {f : S.Sequence}

/-- Countably many basic neighbourhoods suffice to thin at any cluster point. -/
theorem FirstCountable.seqCompact (h : FirstCountable M S.carrier S.opens)
    (hc : CountablyCompact M S.carrier S.opens) : SeqCompact M S.carrier S.opens := by
  refine Space.seqCompact_iff.mpr fun f ↦ ?_
  obtain ⟨x, hx, hcl⟩ := hc.hasClusters f
  obtain ⟨𝒰, hu, huc, hx', hb⟩ := h x hx
  obtain ⟨A, ha, hi, ht⟩ := hcl.thin hx hu huc hx'
  refine ⟨A, ha, hi, x, hx, fun U hU hxu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hb U hU hxu
  exact (ht V hv).mono fun _ _ hV ↦ hs hV

/-- In a compact space, uniqueness of the cluster point along all the
selected indices implies convergence along them. -/
theorem Compact.converges_of_unique_cluster (hc : Compact M S.carrier S.opens)
    {A : ZFSet.{u}} (ha : A ∈ powersetIn M ZFSet.omega)
    (h : ∀ y ∈ S.carrier, ClusterAlong S.opens f.graph A y → y = x) :
    ConvergesAlong S.opens f.graph A x := by
  intro U hu hxu
  by_contra! hn
  let B := ZFSet.sep (fun n ↦ apply f.graph n ∉ U) A
  have hb : B ∈ M := by in_model
  have hs : B ⊆ A := ZFSet.sep_subset
  have hi : IsInfiniteSubOmega B := by
    refine ⟨fun _ h ↦ ((mem_powersetIn omega_mem).mp ha).2 (hs h), fun k hk ↦ ?_⟩
    obtain ⟨n, hn, hkn, hnu⟩ := hn k hk
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, hnu⟩, hkn⟩
  obtain ⟨y, hy, hyb⟩ := hc.cluster S.carrier_mem S.opens_mem f.mem_funs hb hi
  obtain rfl := h y hy (hyb.mono hi.1 (.of_subset hs))
  obtain ⟨n, hn, _, hnu⟩ := hyb U hu hxu _ ZFSet.omega_zero
  exact (ZFSet.mem_sep.mp hn).2 hnu

/-- A closed singleton in a perfectly normal space is Gδ. -/
theorem PerfectlyNormal.singleton (hp : PerfectlyNormal M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (hx : x ∈ S.carrier) :
    GDelta M S.carrier S.opens {x} := by
  have hm := singleton_mem (trans S.carrier_mem hx)
  refine hp.2 _ ((mem_powersetIn S.carrier_mem).mpr
    ⟨hm, fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx⟩) ?_
  refine S.open_of_nhds (by in_model) fun y hy ↦ ?_
  obtain ⟨hy, hn⟩ := ZFSet.mem_sdiff.mp hy
  obtain ⟨U, hu, hyu, V, _, hxv, hd⟩ := hh y hy x hx (mt ZFSet.mem_singleton.mpr hn)
  refine ⟨U, hu, hyu, fun z hz ↦ ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hz, fun he ↦ ?_⟩⟩
  exact hd z hz ((ZFSet.mem_singleton.mp he).symm ▸ hxv)

end

variable {M : Set ZFSet.{u}} [ModelOf CountableChoiceIn M] {S : Space M}
  {x : ZFSet.{u}} {f : S.Sequence}

/-- Thin at a Gδ cluster point using countable choice to shrink the neighbourhoods. -/
theorem Compact.subsequence_of_gDelta (hc : Compact M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (hx : x ∈ S.carrier)
    (hd : GDelta M S.carrier S.opens {x})
    (hcl : ClusterAlong S.opens f.graph ZFSet.omega x) : f.HasConvergentSubsequence := by
  obtain ⟨𝒰, hu, huc, h⟩ := hd
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hu
  have hxU := (h x hx).mp (ZFSet.mem_singleton.mpr rfl)
  have pick : ∀ U ∈ 𝒰, ∃ V ∈ S.opens, x ∈ V ∧
      ∀ y ∈ S.carrier, Adherent S.opens V y → y ∈ U :=
    fun U hU ↦ hc.shrink S.opens_mem S.topology hh (hs hU) (hxU U hU)
  obtain ⟨g, hg⟩ := Map.selectCountable hm huc S.opens_mem pick
  have hxV : ∀ V ∈ ran g.graph, x ∈ V := by
    intro V hv
    obtain ⟨U, hU, rfl⟩ := g.mem_ran.mp hv
    exact (hg U hU).1
  obtain ⟨A, ha, hi, ht⟩ := hcl.thin hx
    ((mem_powersetIn S.opens_mem).mpr ⟨g.ran_mem, g.ran_subset⟩) (g.countable_ran hm huc) hxV
  refine ⟨A, ha, hi, x, hx, hc.converges_of_unique_cluster ha fun y hy hcy ↦ ?_⟩
  refine ZFSet.mem_singleton.mp ((h y hy).mpr fun U hU ↦ (hg U hU).2 y hy ?_)
  intro W hw hyw
  obtain ⟨k, hk, ht⟩ := ht _ (g.mem_ran.mpr ⟨U, hU, rfl⟩)
  obtain ⟨n, hn, hkn, hnw⟩ := hcy W hw hyw k hk
  exact ⟨_, ht n hn hkn, hnw⟩

/-- A perfectly normal compact Hausdorff space is sequentially compact. -/
theorem PerfectlyNormal.seqCompact (hp : PerfectlyNormal M S.carrier S.opens)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens) :
    SeqCompact M S.carrier S.opens := by
  refine Space.seqCompact_iff.mpr fun f ↦ ?_
  obtain ⟨x, hx, hcl⟩ := hc.cluster S.carrier_mem S.opens_mem f.mem_funs omega_mem
    isInfinite_omega
  exact hc.subsequence_of_gDelta hh hx (hp.singleton hh hx) hcl

end TopologyByExample.Forcing.Internal
