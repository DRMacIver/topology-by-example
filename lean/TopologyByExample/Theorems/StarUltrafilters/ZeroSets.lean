/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Extension
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness

/-!
# Separated zero sets for full projections onto a zero-dimensional product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {X Y K J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace K] {e : X → K × (J → Bool)} {κ θ : Cardinal.{0}}

/-- Disjoint closed sets in a compact zero-dimensional space have a clopen separator. -/
theorem compact_separator [CompactSpace Y] [ZeroDimensionalSpace Y] {A B : Set Y}
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  choose V hv hm he using fun x : A ↦ exists_isClopen_mem_of_isOpen
    hb.isOpen_compl (show x.val ∈ Bᶜ from disjoint_left.mp hd x.property)
  obtain ⟨S, hs⟩ := ha.isCompact.elim_finite_subcover V (fun x ↦ (hv x).2)
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hm ⟨x, hx⟩⟩
  refine ⟨_, isClopen_biUnion_finset (fun x _ ↦ hv x), hs, fun x hx hx' ↦ ?_⟩
  obtain ⟨a, _, ha⟩ := mem_iUnion₂.mp hx'
  exact he a ha hx

/-- Extend a pair of defining functions together, retaining disjointness
of their zero sets because the joint range is unchanged. -/
theorem Full.strong [CompactSpace K] [ZeroDimensionalSpace K]
    (h : Full e κ) (hi : IsInducing e) (hk : ℵ₀ ≤ κ) (hc : #K ≤ κ) :
    StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := ha
  obtain ⟨b, hb, rfl⟩ := hb
  obtain ⟨g, hg, he, hr⟩ := h.extend_second_countable hi hk hc (ha.prodMk hb)
  have dis : Disjoint ((fun z ↦ (g z).1) ⁻¹' {0}) ((fun z ↦ (g z).2) ⁻¹' {0}) := by
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    obtain ⟨x, hx⟩ := hr.subset (mem_range_self z)
    exact disjoint_left.mp hd (show a x = 0 from (congrArg Prod.fst hx).trans hz)
      (show b x = 0 from (congrArg Prod.snd hx).trans hz')
  obtain ⟨U, hu, hA, hB⟩ := compact_separator (isClosed_singleton.preimage hg.fst)
    (isClosed_singleton.preimage hg.snd) dis
  refine ⟨e ⁻¹' U, hu.preimage hi.continuous, fun x hx ↦ hA ?_, fun x hx ↦ hB ?_⟩
  · exact show (g (e x)).1 = 0 from (congrArg Prod.fst (congrFun he x)).trans hx
  exact show (g (e x)).2 = 0 from (congrArg Prod.snd (congrFun he x)).trans hx

end

end TopologyByExample.StarUltrafilters
