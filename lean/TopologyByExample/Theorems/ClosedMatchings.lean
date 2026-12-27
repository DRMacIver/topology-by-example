/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Sets.VietorisTopology

/-!
# Homeomorphisms from closed matchings

Between compact spaces a closed relation matching each point
uniquely in both directions is the graph of a homeomorphism. We
also record compactness of the total space of a continuous family
of nonempty compact sets over a compact subset of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed relation giving a bijection between compact spaces
determines a homeomorphism. -/
theorem exists_homeomorph_of_closed_matching [CompactSpace X] [CompactSpace Y]
    {R : X → Y → Prop} (hc : IsClosed {p : X × Y | R p.1 p.2})
    (hf : ∀ x, ∃! y, R x y) (hg : ∀ y, ∃! x, R x y) :
    ∃ e : X ≃ₜ Y, ∀ x, R x (e x) := by
  choose f ht using fun x ↦ (hf x).exists
  choose g hu using fun y ↦ (hg y).exists
  have he (x : X) (y : Y) : f x = y ↔ R x y :=
    ⟨fun h ↦ h ▸ ht x, fun h ↦ (hf x).unique (ht x) h⟩
  have he' (y : Y) (x : X) : g y = x ↔ R x y :=
    ⟨fun h ↦ h ▸ hu y, fun h ↦ (hg y).unique (hu y) h⟩
  have h₁ : Continuous f := by
    apply continuous_of_isClosed_graph
    rwa [show Function.graph f = {p : X × Y | R p.1 p.2} from Set.ext fun p ↦ he p.1 p.2]
  have h₂ : Continuous g := by
    apply continuous_of_isClosed_graph
    rw [show Function.graph g = Prod.swap ⁻¹' {p : X × Y | R p.1 p.2} from
      Set.ext fun p ↦ he' p.1 p.2]
    exact hc.preimage continuous_swap
  exact ⟨⟨⟨f, g, fun x ↦ (he' _ _).mpr (ht x), fun y ↦ (he _ _).mpr (hu y)⟩, h₁, h₂⟩, ht⟩

/-- A continuous family of nonempty compact sets has compact graph
over each compact subset on which it is continuous. -/
theorem isCompact_graph_nonemptyCompacts [T2Space Y] {K : X → NonemptyCompacts Y}
    {D : Set X} (hd : IsCompact D) (hk : ContinuousOn K D) :
    IsCompact {p : X × Y | p.1 ∈ D ∧ p.2 ∈ K p.1} := by
  let L := ⋃ A ∈ K '' D, (A : Set Y)
  have hl : IsCompact L :=
    NonemptyCompacts.isCompact_biUnion_coe_of_isCompact (hd.image_of_continuousOn hk)
  have h : Continuous (fun p : D × Y ↦ (p.2, K p.1.val)) :=
    continuous_snd.prodMk (hk.domRestrict.comp continuous_fst)
  have hs : IsCompact {p : D × Y | p.2 ∈ K p.1.val} := by
    have := isCompact_iff_compactSpace.mp hd
    exact (isCompact_univ.prod hl).of_isClosed_subset
      (NonemptyCompacts.isClosed_setOfPred_mem.preimage h)
      (fun p hp ↦ ⟨mem_univ _, mem_biUnion (mem_image_of_mem K p.1.property) hp⟩)
  have he : {p : X × Y | p.1 ∈ D ∧ p.2 ∈ K p.1} =
      (fun p : D × Y ↦ (p.1.val, p.2)) '' {p : D × Y | p.2 ∈ K p.1.val} := by
    ext p
    constructor
    · exact fun h ↦ ⟨(⟨p.1, h.1⟩, p.2), h.2, rfl⟩
    · rintro ⟨⟨x, y⟩, hy, rfl⟩
      exact ⟨x.property, hy⟩
  rw [he]
  exact hs.image ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)

end TopologyByExample
