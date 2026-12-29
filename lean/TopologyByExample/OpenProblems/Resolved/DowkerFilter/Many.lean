/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Support

/-!
# Realization in the generic matrix

Every small block is covered by a small ground set. Use a nice name
for the block on this cover. For a robust test, each generic condition
extends to a hit by taking its own domain for the countable exclusion
and the support of this name for the fixed exclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

/-- The union of the generic filter realizes all robust tests. -/
theorem generic_many (M : CTM.{u}) {L S : ZFSet.{u}} (hl : L ∈ M.carrier)
    (hs : S ∈ M.carrier) (hk : keys L S ∈ M.carrier) (hc : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric (poset hk) G) :
    Many (M.extend _ hg).carrier L S (ZFSet.sUnion (genericSet (poset hk) G)) := by
  let N := (M.extend _ hg).carrier
  have ho := OmegaCovers.of_countablyClosed M (closed hk) (cc hk hc) hg
  have hls := prod_mem hl hs
  have hr := prod_mem hs (cntSubsetsIn_mem hls)
  intro D hd hsub hsmall
  unfold records at hsub
  rw [cnt_eq ho hls] at hsub
  obtain ⟨X, hx, hdx, -, hxs⟩ := ho.exists_cover _ hr D hd hsub hsmall
  obtain ⟨τ, hτ, hn, rfl⟩ := hd
  obtain ⟨f, hf', -, hmem⟩ := ccc_nice_antichain_map M (poset hk) hx hτ hn
  obtain ⟨hf, hff⟩ := (mem_funsIn hx (antichainsIn_mem (poset hk))).mp hf'
  obtain ⟨E, he, hek, hes, hew⟩ := support (cc hk hc) hx hxs hf hff
  refine ⟨E, ho.subset he, hek, ?_, fun B hb d hd t ht hrob ↦ ?_⟩
  · unfold SmallIn
    rw [ho.aleph1]
    exact hes.in_larger_model ho.subset
  rw [cnt_eq ho hls] at hb
  have hdef := hit_definable hx hf hs ((mem_cntSubsetsIn hls).mp hb).1
    (trans hs hd) (trans (zfNat_mem 2) ht)
  have hex : ∃ p ∈ G, Hit X f S B d t p := by
    refine hg.meets_of_refinements hdef fun p hp ↦ ?_
    obtain ⟨hpm, hpk, -, hpc⟩ := (mem_poset hk).mp (hg.subset hp)
    have hdom : dom p ∈ cntSubsetsIn N (keys L S) := by
      rw [cnt_eq ho hk]
      exact (mem_cntSubsetsIn hk).mpr ⟨dom_mem hpm, dom_subset hpk, hpc⟩
    obtain ⟨a, ha, y, hy, hty, q, hq, hfresh, hready⟩ := hrob _ hdom
    obtain ⟨w, hw, hwg⟩ := (hmem a (hdx ha) G hg).mp ha
    obtain ⟨r, hr, hle, hwr, hqr⟩ := combine hg hp hwg (mem_of_extension ho hk hq)
      (hew a (hdx ha) w hw).2 hfresh
    exact ⟨r, hr, hle, a, hdx ha, w, hw, hwr, y, hy, hty, hready.mono hqr⟩
  obtain ⟨p, hp, a, ha, w, hw, hwp, y, hy, hty, hready⟩ := hex
  have hw' := (hew a ha w hw).1
  have hwg := hg.upward hp hw' ((le_iff hk).mpr ⟨hg.subset hp, hw', hwp⟩)
  exact ⟨a, (hmem a ha G hg).mpr ⟨w, hw, hwg⟩, y, hy, hty,
    hready.mono fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hg.subset).mpr hp, hz⟩⟩

end TopologyByExample.Forcing.DowkerFilter.Internal
