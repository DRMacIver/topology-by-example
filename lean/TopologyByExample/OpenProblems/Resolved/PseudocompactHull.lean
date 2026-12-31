/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.Consolidated.GeneralLayer038
import all TopologyByExample.OpenProblems.Resolved.PseudocompactDensity
import TopologyByExample.Theorems.NyikosExtensions.Basic

/-!
# Extending a dense pseudocompact subgroup under GCH

Deklan Webster's lower bound on pseudocompact density controls countable powers of
the logarithm of the weight. The size of a dense pseudocompact subgroup is at most
two cardinal successors above that logarithm under GCH. Thus its own countable power
does not increase its size.

We use Evgenii Pavlov's expression trees for division and limits along a fixed free
ultrafilter. They code a countably compact subgroup containing the original subgroup
and preserve its cardinality whenever the countable power bound holds.
The proof of `extend` adapts his theorem `small_hull`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PseudocompactHull

open Solutions.CompactCover

variable {K : Type} [Group K] [TopologicalSpace K] [CompactSpace K]

/-- Closing an infinite subgroup under one free ultrafilter costs at most a countable
power in cardinality. -/
public theorem extend (G : Subgroup K) (hg : ℵ₀ ≤ #G) :
    ∃ C : Subgroup K, G ≤ C ∧ CountablyCompactSpace C ∧ #C ≤ #G ^ ℵ₀ := by
  let a : G → K := Subtype.val
  let C := hull a
  refine ⟨C, fun x hx ↦ ⟨.leaf ⟨x, hx⟩, rfl⟩, ?_, ?_⟩
  · refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
    choose f hf using fun n ↦ (show (x n).val ∈ range (eval a) from (x n).property)
    let s (n : ℕ) := (x n).val
    have hm : (p.map s).lim ∈ C := by
      refine ⟨.limit f, ?_⟩
      simp only [eval, hf, s]
    refine ⟨⟨_, hm⟩, trivial, mapClusterPt_iff_ultrafilter.mpr
      ⟨p, Ultrafilter.of_le atTop, ?_⟩⟩
    exact IsEmbedding.subtypeVal.toIsInducing.tendsto_nhds_iff.mpr (p.map s).le_nhds_lim
  · change #(range (eval a)) ≤ _
    apply mk_range_le.trans
    apply (mk_le_of_injective (code_inj (L := G))).trans
    rw [mk_arrow, mk_option, mk_option, lift_id, lift_id]
    have h : #G + 1 = #G := add_eq_left hg (one_le_aleph0.trans hg)
    rw [h, h]
    exact power_le_power_left (aleph0_pos.trans_le hg).ne' mk_le_aleph0

open PseudocompactDensity

variable [T2Space K] [IsTopologicalGroup K] [Infinite K]

omit [Group K] [IsTopologicalGroup K] [Infinite K] in
private theorem size_bound : #K ≤ 2 ^ topWeight K := by
  obtain ⟨B, hb, he⟩ := Nyikos.exists_basis K
  let f (x : K) := {U : B | x ∈ U.val}
  have hi : Function.Injective f := by
    intro x y h
    exact (hb.inseparable_iff.mpr fun U hU ↦ Set.ext_iff.mp h ⟨U, hU⟩).eq
  simpa only [mk_set, he] using mk_le_of_injective hi

private theorem power_bound (g : Cardinals.GCH.{0}) {G : Set K}
    (hd : Dense G) [PseudocompactSpace G] : #G ^ ℵ₀ ≤ #G := by
  let δ := sInf {κ : Cardinal.{0} | topWeight K ≤ 2 ^ κ}
  have hδ : topWeight K ≤ 2 ^ δ :=
    csInf_mem (s := {κ : Cardinal.{0} | topWeight K ≤ 2 ^ κ}) ⟨topWeight K, (cantor _).le⟩
  have hmin (μ : Cardinal.{0}) (hμ : topWeight K ≤ 2 ^ μ) : δ ≤ μ := csInf_le' hμ
  have hinf : ℵ₀ ≤ δ := by
    by_contra! h
    exact ((aleph0_le_topWeight K).trans hδ).not_gt (power_lt_aleph0 (ofNat_lt_aleph0 (n := 2)) h)
  have step (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ) (hlt : μ < #G) : 2 ^ μ ≤ #G := by
    rw [g μ hμ]
    exact Order.succ_le_of_lt hlt
  have fixed (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ) (hle : #G ≤ 2 ^ μ) (hge : 2 ^ μ ≤ #G) :
      #G ^ ℵ₀ ≤ #G := by
    apply (power_le_power_right hle).trans
    rwa [← power_mul, mul_aleph0_eq hμ]
  rcases le_or_gt #G δ with h | h
  · exact (power_le_power_right h).trans (power_le hd g hδ hmin)
  rcases le_or_gt #G (2 ^ δ) with h' | h'
  · exact fixed _ hinf h' (step _ hinf h)
  have h₂ := hinf.trans (cantor δ).le
  exact fixed _ h₂ ((mk_set_le G).trans
    (size_bound.trans (power_le_power_left two_ne_zero hδ))) (step _ h₂ h')

omit [T2Space K] [IsTopologicalGroup K] [Infinite K] in
/-- TBE-OP-2388 has a positive answer under GCH. -/
public theorem containing (g : Cardinals.GCH.{0}) :
    Opit1GeneralContinuaAlgCp.ComfortDensePseudocompactContainedInDenseCCSubgroup := by
  intro L _ _ _ _ _ G hd hp
  cases finite_or_infinite L with
  | inl hf => exact ⟨G, le_rfl, hd, inferInstance, le_rfl⟩
  | inr hi =>
    have hg : ℵ₀ < #(G : Set L) :=
      lt_of_not_ge fun h ↦ not_countable hd (le_aleph0_iff_set_countable.mp h)
    obtain ⟨C, hC, hc, hs⟩ := extend G hg.le
    exact ⟨C, hC, hd.mono (show (G : Set L) ⊆ C from hC), hc, hs.trans (power_bound g hd)⟩

omit [T2Space K] [IsTopologicalGroup K] [Infinite K] in
/-- Dropping containment gives the GCH case of TBE-OP-2450. -/
public theorem small (g : Cardinals.GCH.{0}) :
    TopologicalGroups.ComfortDensePseudocompactToDenseCCSubgroup := by
  intro L _ _ hL ht hc G hd hp
  obtain ⟨C, _, h, h', hs⟩ := containing g L hL ht hc G hd hp
  exact ⟨C, h, h', hs⟩

end TopologyByExample.OpenProblems.Resolved.PseudocompactHull
