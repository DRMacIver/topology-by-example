/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractWeights
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractDirection
public import TauCetiPlane.Topology.ConnectedComponents
import TopologyByExample.Theorems.PlaneTopology.FrontierFilling

/-!
# Independent directions around complementary domains

For each of a family of disjoint bounded open sets surrounded by a
compactum, take a point in the open set and record its direction map on
the compactum. In a finite product of powers of these maps, restrict to
the boundary of any one open set. All other factors extend over its
closure. Hence a global argument forces the exponent of the selected
factor to be zero.

The criterion for independence modulo continuous arguments now gives
finiteness of such families under local connectedness and the existence
of common argument neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Function Set

namespace TopologyByExample

variable {K D : Set ℂ}

/-- Common argument neighbourhoods prevent infinitely many disjoint
bounded open sets with boundary in the compactum and avoiding it. -/
theorem HasLocalArguments.finite_of_disjoint_bounded_domains
    (h : HasLocalArguments K) (hk : IsCompact K) [LocallyConnectedSpace K]
    {ι : Type*} (U : ι → Set ℂ) (ho : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty) (hb : ∀ i, IsBounded (U i))
    (hd : Pairwise (Disjoint on U)) (hu : ∀ i, U i ⊆ Kᶜ) (hs : ∀ i, frontier (U i) ⊆ K) :
    Finite ι := by
  classical
  have := isCompact_iff_compactSpace.mp hk
  choose p hp using hne
  have hcont (i : ι) : ContinuousOn (fun z ↦ Circle.exp (Complex.arg (z - p i))) K :=
    (continuousOn_direction (p i)).mono
      (fun _ hz ↦ ne_of_mem_of_not_mem hz (hu i (hp i)))
  let f (i : ι) : C(K, Circle) := ⟨_, (hcont i).domRestrict⟩
  apply h.finite_of_no_integer_relations f
  rintro s a ⟨u, he⟩ i hi
  let g := fun z : ℂ ↦ ∏ j ∈ s.erase i, Circle.exp (Complex.arg (z - p j)) ^ (a j)
  have hg : ContinuousOn g (closure (U i)) := by
    refine continuousOn_finsetProd _ fun j hj ↦ ContinuousOn.zpow ?_ _
    apply (continuousOn_direction _).mono
    intro z hz heq
    have : z = p j := heq
    subst z
    have hni : p j ∉ U i := disjoint_left.mp (hd (Finset.mem_erase.mp hj).1) (hp j)
    exact hu j (hp j) (hs i ⟨hz, fun h ↦ hni (interior_subset h)⟩)
  have hpi : p i ∈ interior (U i) := mem_interior_iff_mem_nhds.mpr ((ho i).mem_nhds (hp i))
  apply eq_zero_of_argument_direction_zpow_mul (hb i) hpi (hs i) hg u
  intro z
  exact (he z).trans (Finset.mul_prod_erase s (fun j ↦ (f j z) ^ (a j)) hi).symm

/-- A bounded open set disjoint from the compactum and with boundary
in it can have only finitely many components. -/
theorem HasLocalArguments.finite_connectedComponents_of_open
    (h : HasLocalArguments K) (hk : IsCompact K) [LocallyConnectedSpace K]
    (ho : IsOpen D) (hb : IsBounded D) (hd : D ⊆ Kᶜ) (hs : frontier D ⊆ K) :
    Finite (ConnectedComponents D) := by
  refine h.finite_of_disjoint_bounded_domains hk ConnectedComponents.carrierIn
    (fun i ↦ ?_) ConnectedComponents.carrierIn_nonempty (fun i ↦ hb.subset i.carrierIn_subset)
    ConnectedComponents.pairwise_disjoint_carrierIn (fun i ↦ i.carrierIn_subset.trans hd)
    (fun i ↦ ?_)
  · obtain ⟨x, hx⟩ := i.carrierIn_nonempty
    rw [ConnectedComponents.carrierIn_eq_connectedComponentIn hx]
    exact ho.connectedComponentIn
  · obtain ⟨x, hx⟩ := i.carrierIn_nonempty
    rw [ConnectedComponents.carrierIn_eq_connectedComponentIn hx]
    exact (frontier_connectedComponentIn_subset_frontier D x).trans hs

end TopologyByExample
