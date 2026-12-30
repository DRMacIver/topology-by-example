/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.LeafBundle023

/-!
# Lifting countable π-character from compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablePiCharacter

noncomputable section

open Sapirovskii

variable {X : Type*} [TopologicalSpace X] [R1Space X]

/-- In an R₁ space every nonempty relatively open subset of a compact
set contains the trace of a closed neighbourhood of one of its points. -/
private theorem shrink_trace {K : Set X} (hk : IsCompact K) (W : Set K) (ho : IsOpen W)
    (hne : W.Nonempty) : ∃ V : Set X, IsOpen V ∧ (K ∩ V).Nonempty ∧
      (Subtype.val : K → X) ⁻¹' closure V ⊆ W := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hne
  have hd : Disjoint (𝓝ˢ (K \ U)) (𝓝 x.val) := by
    refine (hk.diff hu).disjoint_nhdsSet_left.mpr fun y hy => ?_
    exact disjoint_nhds_nhds_iff_not_specializes.mpr fun h => hy.2 (h.mem_open hu hx)
  obtain ⟨A, ⟨ha, hs⟩, h⟩ := (hasBasis_nhdsSet _).disjoint_iff_left.mp hd
  refine ⟨interior Aᶜ, isOpen_interior, ⟨x, x.property, mem_interior_iff_mem_nhds.mpr h⟩,
    fun y hy => ?_⟩
  by_contra hn
  have hm : y.val ∈ closure (interior Aᶜ) := hy
  exact closure_minimal interior_subset ha.isClosed_compl hm (hs ⟨y.property, hn⟩)

/-- Intersect each lifted open set with a countable base about K. -/
theorem of_compact_subset {K : Set X} (hk : IsCompact K)
    (hc : (𝓝ˢ K).IsCountablyGenerated) [hp : CountablePiCharacter K] {x : X} (hx : x ∈ K) :
    ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable := by
  obtain ⟨B, ⟨ho, hb⟩, hbc⟩ := hp.out ⟨x, hx⟩
  let := hbc.to_subtype
  choose V hv hw ht using fun b : B => shrink_trace hk b.val
    (ho _ b.property).1 (ho _ b.property).2
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  let W (p : B × ℕ) := V p.1 ∩ interior (U p.2)
  refine ⟨range W, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨⟨b, n⟩, rfl⟩
    obtain ⟨y, hy, hy'⟩ := hw b
    exact ⟨(hv b).inter isOpen_interior, y, hy',
      mem_interior_iff_mem_nhds.mpr (mem_nhdsSet_iff_forall.mp (hu.mem n) y hy)⟩
  · intro S hs hxs
    obtain ⟨b, h, hbs⟩ := hb _ (hs.preimage continuous_subtypeVal) hxs
    let t : B := ⟨b, h⟩
    have hk' : K ⊆ S ∪ (closure (V t))ᶜ := by
      intro y hy
      by_cases hvy : y ∈ closure (V t)
      · exact Or.inl (hbs (@ht t ⟨y, hy⟩ hvy))
      exact Or.inr hvy
    obtain ⟨n, hn⟩ := hu.mem_iff.mp ((hs.union isClosed_closure.isOpen_compl).mem_nhdsSet.mpr hk')
    refine ⟨W (t, n), mem_range_self _, fun y hy => ?_⟩
    exact (hn (interior_subset hy.2)).resolve_right fun h => h (subset_closure hy.1)

end

end TopologyByExample.CountablePiCharacter
