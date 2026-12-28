/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSetStructure
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Openness criteria in almost P-spaces

The Gδ space condition makes the closure of every singleton open.
A compatible topological group structure lets us transport a point
of the interior of a suitable Gδ set to the desired point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X]

/-- In an almost P-space in which closed sets are Gδ the
indistinguishability classes are open. -/
theorem partition_of_gdelta [GDeltaSpace X] (h : AlmostPSpace X) : PartitionTopologySpace X := by
  have : R0Space X := GDeltaSpace.r0
  refine PartitionTopologySpace.of_no_nowhereDense_singletons fun x ↦ ?_
  exact (h _ (GDeltaSpace.out isClosed_closure) (singleton_nonempty x).closure).ne_empty

/-- In an almost P topological group every Gδ set is open. -/
theorem pSpace_of_group [AdmitsTopologicalGroupStructure X] (h : AlmostPSpace X) : PSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  constructor
  intro A hA
  obtain ⟨U, hu, rfl⟩ := hA.eq_iInter_nat
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  let f (p : X × X) := p.1 * p.2⁻¹ * x
  have hc : Continuous f :=
    (continuous_fst.mul continuous_snd.inv).mul continuous_const
  have aux (n : ℕ) : ∃ V : Set X, IsOpen V ∧ 1 ∈ V ∧ ∀ y ∈ V, ∀ z ∈ V, f (y, z) ∈ U n := by
    have hmem : (1, 1) ∈ f ⁻¹' U n := by simpa [f] using mem_iInter.mp hx n
    obtain ⟨P, hp, Q, hq, hs⟩ := mem_nhds_prod_iff.mp ((hu n).preimage hc |>.mem_nhds hmem)
    exact ⟨interior (P ∩ Q), isOpen_interior,
      mem_interior_iff_mem_nhds.mpr (inter_mem hp hq),
      fun _ hy _ hz ↦ hs ⟨(interior_subset hy).1, (interior_subset hz).2⟩⟩
  choose V ho hv hm using aux
  obtain ⟨p, hp⟩ := h _ (IsGδ.iInter_of_isOpen ho) ⟨1, mem_iInter.mpr hv⟩
  have hc' : Continuous fun y : X ↦ y * x⁻¹ * p :=
    (continuous_id.mul continuous_const).mul continuous_const
  have hn := isOpen_interior.mem_nhds hp
  have hh := hc'.continuousAt (x := x)
  apply mem_of_superset (hh.preimage_mem_nhds (by simpa using hn))
  intro y hy
  change y * x⁻¹ * p ∈ ⋂ i, V i at hy
  refine mem_iInter.mpr fun n ↦ ?_
  simpa [f, mul_assoc] using hm n (y * x⁻¹ * p)
    (mem_iInter.mp hy n) p (mem_iInter.mp (interior_subset hp) n)

end TopologyByExample.AlmostPSpace
