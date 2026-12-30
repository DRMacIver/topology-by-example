/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.CompleteNormal
public import TopologyByExample.Theorems.ColourGraph.DenseRefinement
public import TopologyByExample.Theorems.ColourGraph.ExceptionalRefinement
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary paracompactness of graphs with small horizontal base

Refine the given cover over disjoint strips of dense union. Cover the
residual points by a locally finite family, and then use normality to
remove a closed neighbourhood of them from the first refinement.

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

variable [PSpace D] [T1Space D] [RegularSpace Y] [SecondCountableTopology Y]

include g in
/-- A graph over a base of cardinality at most continuum with the
nowhere dense clopen neighbourhood property is paracompact. -/
theorem paracompact (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool)) :
    ParacompactSpace X := by
  have := g.completely_normal h
  have : BaireSpace D :=
    NodecSpace.baire_of_almostP (fun _ he ↦ h.closed he) AlmostPSpace.of_pSpace
  refine ⟨fun ι U ho hc ↦ ?_⟩
  obtain ⟨E,V,he,hn,hv,hs,hcov,hf⟩ := g.dense_refinement ho hc
  obtain ⟨W,hw,hl,ht,hr⟩ := g.exceptional_refinement h c hn ho hc
  obtain ⟨O,hO,hsub,hcl⟩ := normal_exists_closure_subset
    (he.preimage g.continuous_base) (isOpen_iUnion hw) ht
  let R (i : ι) := V i \ closure O
  have hR : LocallyFinite R := by
    intro x
    by_cases hx : g.base x ∈ E
    · refine ⟨O,hO.mem_nhds (hsub hx),finite_empty.subset ?_⟩
      rintro i ⟨y,hy,hy'⟩
      exact (hy.2 (subset_closure hy')).elim
    obtain ⟨T,hm,hfin⟩ := hf x hx
    refine ⟨T,hm,hfin.subset ?_⟩
    rintro i ⟨y,hy,hy'⟩
    exact ⟨y,hy.1,hy'⟩
  refine ⟨_,Sum.elim R W,?_,eq_univ_of_forall fun x ↦ ?_,hR.sumElim hl,?_⟩
  · rintro (i | j)
    · exact (hv i).sdiff isClosed_closure
    exact hw j
  · by_cases hx : x ∈ closure O
    · obtain ⟨j,hj⟩ := mem_iUnion.mp (hcl hx)
      exact mem_iUnion.mpr ⟨.inr j,hj⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov x fun h' ↦ hx (subset_closure (hsub h')))
    exact mem_iUnion.mpr ⟨.inl i,hi,hx⟩
  rintro (i | j)
  · exact ⟨i,fun _ hy ↦ hs i hy.1⟩
  exact hr j

/-- Restricting the graph to an arbitrary subspace preserves the same
horizontal and vertical ambient spaces. -/
def restrict (S : Set X) : GraphMap S D Y where
  base x := g.base x
  value x := g.value x
  injective := g.injective.comp Subtype.val_injective
  inducing := g.inducing.comp .subtypeVal

include g in
/-- Every subspace of a graph is paracompact under the same hypotheses. -/
theorem hereditarily_paracompact (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool)) :
    HereditarilyParacompactSpace X :=
  ⟨fun S ↦ (g.restrict S).paracompact h c⟩

end GraphMap

end TopologyByExample.ColourGraph
