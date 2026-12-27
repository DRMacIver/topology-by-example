/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.BoundaryGraphGroups
public import TopologyByExample.Spaces.Mandelbrot.JuliaGraphBoundaryFibres
public import TopologyByExample.Theorems.LocalSectionLoops
import TopologyByExample.Spaces.Mandelbrot.SmallLoops
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicJuliaSections

/-!
# Small loops in every open part of the boundary Julia graph

Over each boundary parameter a dense set of Julia points lies
on local sections of the projection. These lift the small loops
of the parameter boundary, retaining the integer homomorphisms
that tell their classes apart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- In the Julia fibre over each boundary parameter, a dense set
of points carries arbitrarily small loops distinguished by integer
homomorphisms on the full graph over the boundary. The same loops
work in every larger graph restricted to these parameters. -/
theorem overMandelbrotBoundary.exists_small_separated_loops
    {R : Set (ℂ × ℂ)} (hr : quadraticJuliaGraph ⊆ R)
    (c : MandelbrotBoundary) {V : Set ℂ} (hv : IsOpen V) (hn : (juliaSet c.val ∩ V).Nonempty) :
    ∃ p : overMandelbrotBoundary R, p.val.1 = c.val ∧ p.val.2 ∈ juliaSet c.val ∩ V ∧
      HasSmallSeparatedLoopsAt p := by
  obtain ⟨U, hu, s, n, hd, hs⟩ := exists_holomorphic_julia_section hv hn
  have ht : HasSmallSeparatedLoopsAt c :=
    fun _ h ↦ MandelbrotBoundary.small_separated_loops c h
  have hm (x) (hx : x ∈ U) : (x, s x) ∈ R := hr (hs x hx).1.1
  exact ⟨⟨(c.val, s c.val), hm _ (mem_of_mem_nhds hu), c.property⟩, rfl,
    (hs c.val (mem_of_mem_nhds hu)).1,
    HasSmallSeparatedLoopsAt.graph c ht hu hd.continuousOn hm⟩

/-- Every open part of the boundary Julia graph contains a base
point of arbitrarily small loops separated even after abelianisation
in the entire graph. -/
theorem dense_smallSeparatedLoops_boundaryJuliaGraph :
    Dense {p : boundaryJuliaGraph | HasSmallSeparatedLoopsAt p} := by
  rw [dense_iff_inter_open]
  intro V hv hn
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨⟨⟨c, z⟩, hj, hb⟩, hz⟩ := hn
  have ho := hu.preimage (continuous_const.prodMk continuous_id :
    Continuous (fun w : ℂ ↦ (c, w)))
  obtain ⟨p, hp, hm, h⟩ := overMandelbrotBoundary.exists_small_separated_loops
    Subset.rfl ⟨c, hb⟩ ho ⟨z, hj, hz⟩
  refine ⟨p, ?_, h⟩
  change p.val.1 = c at hp
  change p.val ∈ U
  simpa only [← hp, Prod.mk.eta] using (show (c, p.val.2) ∈ U from hm.2)

/-- No nonempty open part of the boundary graph is semilocally
simply connected, even with contractions tested in the whole
open subspace. -/
theorem not_semiSimple_open_boundaryJuliaGraph {U : Set boundaryJuliaGraph}
    (hu : IsOpen U) (hn : U.Nonempty) : ¬LocalHomotopy.SemiSimple U :=
  not_semiSimple_of_dense_smallSeparatedLoops dense_smallSeparatedLoops_boundaryJuliaGraph hu hn

end TopologyByExample
