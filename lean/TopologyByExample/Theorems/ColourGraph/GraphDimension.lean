/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.CompleteNormal
public import TopologyByExample.Theorems.ColourGraph.TwoPieces
public import TopologyByExample.Theorems.ColourGraph.Ultra

/-!
# Dimension bounds from vertical subspaces

Splitting the vertical space into two zero-dimensional parts splits
the graph into two ultraparacompact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

/-- Restrict the vertical space as well as the graph. -/
def over (S : Set Y) : GraphMap (g.value ⁻¹' S) D S where
  base x := g.base x
  value x := ⟨g.value x,x.property⟩
  injective := g.injective.comp Subtype.val_injective
  inducing := by
    apply IsInducing.of_comp (g := Prod.map (id : D → D) (Subtype.val : S → Y))
    · exact (g.continuous_base.comp continuous_subtypeVal).prodMk
        ((g.continuous_value.comp continuous_subtypeVal).subtype_mk _)
    · exact continuous_id.prodMap continuous_subtypeVal
    exact g.inducing.comp IsInducing.subtypeVal

include g in
/-- A graph between zero-dimensional spaces has a clopen base. -/
theorem zero_dimensional [ZeroDimensionalSpace D] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    fun x U hx hu ↦ ?_
  obtain ⟨H,K,hh,hk,hm,hs⟩ := g.rectangle hu hx
  obtain ⟨C,hc,hx',hc'⟩ := exists_isClopen_mem_of_isOpen hh (show g.base x ∈ H from hm.1)
  obtain ⟨V,hv,hx'',hv'⟩ := exists_isClopen_mem_of_isOpen hk (show g.value x ∈ K from hm.2)
  exact ⟨_,(hc.preimage g.continuous_base).inter (hv.preimage g.continuous_value),
    ⟨hx',hx''⟩,fun _ h ↦ hs ⟨hc' h.1,hv' h.2⟩⟩

include g in
/-- A countable union of zero-dimensional vertical subspaces pulls
back to such a cover over any zero-dimensional base. -/
theorem countable_dimensional [ZeroDimensionalSpace D] [CountableDimensionalSpace Y] :
    CountableDimensionalSpace X := by
  obtain ⟨S,hcov,hs⟩ := CountableDimensionalSpace.out (X := Y)
  refine ⟨fun n ↦ g.value ⁻¹' S n,by rw [← preimage_iUnion,hcov,preimage_univ],fun n ↦ ?_⟩
  have := hs n
  exact (g.over (S n)).zero_dimensional

include g in
/-- Graphs over a small base have dimension at most one if the vertical
factor is the union of two zero-dimensional subspaces. -/
theorem dimension_one [BaireSpace D] [T1Space D] [PSpace D]
    [RegularSpace Y] [SecondCountableTopology Y]
    (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool))
    (S T : Set Y) [ZeroDimensionalSpace S] [ZeroDimensionalSpace T]
    (hcov : S ∪ T = univ) : DimAtMostOneSpace X := by
  have := g.completely_normal h
  have := (g.over S).ultraparacompact h c
  have := (g.over T).ultraparacompact h c
  exact dimension_of_two_pieces (g.value ⁻¹' S) (g.value ⁻¹' T)
    (by rw [← preimage_union,hcov,preimage_univ])

end GraphMap

end TopologyByExample.ColourGraph
