/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphCharts
import TopologyByExample.Theorems.ComplexDynamics.QuadraticAttractingExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticProjections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.SparseTwin007

/-!
# The largest locally connected open part of the Julia graph

Over the interior of the Mandelbrot set the product charts have
locally connected fibres. Over its complement the fibres are Cantor
spaces. Openness of projection from the Julia graph detects the latter
obstruction in every open neighbourhood of a boundary fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Topology

namespace TopologyByExample

variable {G : Set (ℂ × ℂ)}

/-- On the escape locus there is no connected neighbourhood basis
at any point of any intermediate graph. -/
theorem not_hasConnectedBasisAt_of_escape_graph (hj : quadraticJuliaGraph ⊆ G)
    (hk : G ⊆ quadraticFilledJuliaGraph) (p : G) (hc : p.val.1 ∉ mandelbrotSet) :
    ¬HasConnectedBasisAt p := by
  have hf : p.val.1 ∉ frontier mandelbrotSet :=
    fun h ↦ hc (isCompact_mandelbrotSet.isClosed.frontier_subset h)
  obtain ⟨r, hr, -, H, hm, h, -⟩ := exists_movesFibres_of_notMem_frontier hf
  let D := ball p.val.1 r ∩ mandelbrotSetᶜ
  have ho : IsOpen D := isOpen_ball.inter isCompact_mandelbrotSet.isClosed.isOpen_compl
  have hb : p.val.1 ∈ D := ⟨mem_ball_self hr, hc⟩
  have hg : MovesFibres G D (juliaSet p.val.1) H :=
    (h.mono inter_subset_left).congr (fun _ hb ↦ intermediate_graph_fibre_of_notMem hj hk hb.2)
  have hz : p.val.2 ∈ juliaSet p.val.1 :=
    (intermediate_graph_fibre_of_notMem hj hk hc _).mp p.property
  have := ho.locallyConnectedSpace
  rw [hg.hasConnectedBasisAt_base_iff ho p hb hm.base hz]
  obtain ⟨e⟩ := homeomorph_cantor_of_notMem hc
  have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
  rw [← hasConnectedBasisAt_iff_of_isOpenEmbedding e.isOpenEmbedding]
  exact not_hasConnectedBasisAt_of_totallyDisconnectedSpace inferInstance

/-- Every point in a Julia fibre with a locally connected open
neighbourhood in an intermediate graph lies over the Mandelbrot interior. -/
theorem mem_interior_of_mem_openLocallyConnectedLocus_graph (hj : quadraticJuliaGraph ⊆ G)
    (hk : G ⊆ quadraticFilledJuliaGraph) (p : G) (hp : p.val ∈ quadraticJuliaGraph)
    (ho : p ∈ openLocallyConnectedLocus G) : p.val.1 ∈ interior mandelbrotSet := by
  let U := inclusion hj ⁻¹' openLocallyConnectedLocus G
  have hu : IsOpen U := (isOpen_openLocallyConnectedLocus G).preimage (continuous_inclusion _)
  have hs : (fun q : quadraticJuliaGraph ↦ q.val.1) '' U ⊆ mandelbrotSet := by
    rintro _ ⟨q, hq, rfl⟩
    by_contra hc
    exact not_hasConnectedBasisAt_of_escape_graph hj hk (inclusion hj q) hc (interior_subset hq)
  exact interior_maximal hs (isOpenMap_fst_quadraticJuliaGraph _ hu) ⟨⟨p.val, hp⟩, ho, rfl⟩

/-- Connected neighbourhoods exist at all points of the Julia
graph over interior parameters. -/
theorem hasConnectedBasisAt_juliaGraph_of_interior (p : quadraticJuliaGraph)
    (hc : p.val.1 ∈ interior mandelbrotSet) : HasConnectedBasisAt p := by
  have hf : p.val.1 ∉ frontier mandelbrotSet := fun h ↦ h.2 hc
  obtain ⟨r, hr, -, H, hm, h, -⟩ := exists_movesFibres_of_notMem_frontier hf
  have := (isOpen_ball (x := p.val.1) (ε := r)).locallyConnectedSpace
  rw [h.hasConnectedBasisAt_base_iff isOpen_ball p (mem_ball_self hr) hm.base p.property]
  rw [interior_mandelbrotSet_eq_quadraticAttractors] at hc
  exact locallyConnectedSpace_iff_hasConnectedBasisAt.mp
    (locallyConnectedSpace_juliaSet_of_attracting hc) _

/-- The largest locally connected open subspace of the Julia graph
is exactly the part above the Mandelbrot interior. -/
theorem openLocallyConnectedLocus_quadraticJuliaGraph :
    openLocallyConnectedLocus quadraticJuliaGraph =
      {p : quadraticJuliaGraph | p.val.1 ∈ interior mandelbrotSet} := by
  refine Subset.antisymm (fun p ↦ mem_interior_of_mem_openLocallyConnectedLocus_graph
    Subset.rfl quadraticJuliaGraph_subset p p.property) ?_
  exact interior_maximal (fun p ↦ hasConnectedBasisAt_juliaGraph_of_interior p)
    (isOpen_interior.preimage continuous_subtypeVal.fst)

/-- The bounded orbit graph is also locally connected on the
open region over interior parameters. -/
theorem mem_openLocallyConnectedLocus_filledGraph_of_interior :
    {p : quadraticFilledJuliaGraph | p.val.1 ∈ interior mandelbrotSet} ⊆
      openLocallyConnectedLocus quadraticFilledJuliaGraph := by
  refine interior_maximal ?_ (isOpen_interior.preimage continuous_subtypeVal.fst)
  intro p hc
  have hf : p.val.1 ∉ frontier mandelbrotSet := fun h ↦ h.2 hc
  obtain ⟨r, hr, -, H, hm, -, h, -⟩ := exists_movesFibres_of_notMem_frontier hf
  have := (isOpen_ball (x := p.val.1) (ε := r)).locallyConnectedSpace
  change HasConnectedBasisAt p
  rw [h.hasConnectedBasisAt_base_iff isOpen_ball p (mem_ball_self hr) hm.base p.property]
  change p.val.1 ∈ interior mandelbrotSet at hc
  rw [interior_mandelbrotSet_eq_quadraticAttractors] at hc
  exact locallyConnectedSpace_iff_hasConnectedBasisAt.mp
    (locallyConnectedSpace_filledJuliaSet_of_attracting hc) _


/-- No intermediate graph can be locally connected, since it
contains all escape fibres with their product neighbourhoods. -/
theorem not_locallyConnectedSpace_of_intermediate_graph (hj : quadraticJuliaGraph ⊆ G)
    (hk : G ⊆ quadraticFilledJuliaGraph) : ¬LocallyConnectedSpace G := by
  obtain ⟨c, hc⟩ := nonempty_compl.mpr isCompact_mandelbrotSet.ne_univ
  obtain ⟨p, rfl⟩ := surjective_fst_quadraticJuliaGraph c
  exact fun h ↦ not_hasConnectedBasisAt_of_escape_graph hj hk (inclusion hj p) hc
    (locallyConnectedSpace_iff_hasConnectedBasisAt.mp h _)

/-- The Julia graph fails local connectedness. -/
theorem not_locallyConnectedSpace_quadraticJuliaGraph :
    ¬LocallyConnectedSpace quadraticJuliaGraph :=
  not_locallyConnectedSpace_of_intermediate_graph Subset.rfl quadraticJuliaGraph_subset

/-- The filled Julia graph fails local connectedness. -/
theorem not_locallyConnectedSpace_quadraticFilledJuliaGraph :
    ¬LocallyConnectedSpace quadraticFilledJuliaGraph :=
  not_locallyConnectedSpace_of_intermediate_graph quadraticJuliaGraph_subset Subset.rfl

/-- Even the closure of the Julia graph fails local connectedness. -/
theorem not_locallyConnectedSpace_frontier_quadraticFilledJuliaGraph :
    ¬LocallyConnectedSpace (frontier quadraticFilledJuliaGraph) :=
  not_locallyConnectedSpace_of_intermediate_graph quadraticJuliaGraph_subset_frontier
    isClosed_graph_filledJuliaSet.frontier_subset

end TopologyByExample
