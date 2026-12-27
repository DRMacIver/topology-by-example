/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierFibres
public import TopologyByExample.Theorems.PlaneTopology.FrontierTrace
import TauCetiPlane.Topology.JordanCurve.Basic
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TauCetiPlane.Topology.ConnectedComponents
import TauCetiPlane.Topology.Frontier

/-!
# Counting components by complementary sectors

For a closed map parametrising a planar domain with a bijection in
the interior, the components remaining in the omitted set after deleting
a point correspond bijectively to the components of the parametrising
frontier after deleting the whole fibre. In particular, for an exterior
map, the number of components is the number of complementary intervals
of directions after removing the rays landing at the deleted point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

/-- After deleting a closed subset with preconnected complement, every
remaining component of a proper closed set meets its original frontier.
The ambient space need only be locally connected. -/
theorem inter_frontier_connectedComponentIn_sdiff_nonempty
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] {K D : Set X}
    (hk : IsClosed K) (hne : K ≠ univ) (hd : IsClosed D) (hsub : D ⊆ K)
    (hc : IsPreconnected Dᶜ) {x : X} (hx : x ∈ K \ D) :
    (frontier K ∩ connectedComponentIn (K \ D) x).Nonempty := by
  obtain ⟨y, hy⟩ := (Set.ne_univ_iff_exists_notMem K).mp hne
  have hC : connectedComponentIn (K \ D) x ⊆ K \ D := connectedComponentIn_subset _ _
  obtain ⟨z, hzd, hz⟩ := hc.inter_frontier_nonempty
    ⟨x, hx.2, mem_connectedComponentIn hx⟩
    ⟨y, fun h ↦ hy (hsub h), fun h ↦ hy (hC h).1⟩
  have hzf : z ∈ frontier K := by
    refine ⟨closure_mono (hC.trans sdiff_subset) hz.1, fun hi ↦ ?_⟩
    apply TauCeti.frontier_connectedComponentIn_subset_compl_interior x hz
    change z ∈ interior (K ∩ Dᶜ)
    rw [interior_inter, hd.isOpen_compl.interior_eq]
    exact ⟨hi, hzd⟩
  have hci := isPreconnected_connectedComponentIn.subset_closure (subset_insert z _)
    (insert_subset hz.1 subset_closure)
  exact ⟨z, hzf, hci.subset_connectedComponentIn
    (mem_insert_of_mem _ (mem_connectedComponentIn hx))
    (insert_subset (show z ∈ K \ D from ⟨hk.frontier_subset hzf, hzd⟩) hC) (mem_insert _ _)⟩

/-- For a closed parametrisation from a domain with bounded, locally
connected frontier, pulling components back to the frontier gives a
bijection after puncturing the omitted set and deleting the corresponding
fibre. This includes both finite and infinite numbers of components. -/
theorem bijOn_connectedComponentIn_frontier_sdiff_preimage
    {X : Type*} [MetricSpace X] [ProperSpace X] {D : Set X}
    [LocallyConnectedSpace (frontier D)] {F : X → ℂ} {K : Set ℂ} {p : ℂ}
    (hd : IsConnected D) (hb : IsBounded (frontier D))
    (hf : ContinuousOn F (closure D))
    (hproper : ∀ A ⊆ closure D, IsClosed A → IsClosed (F '' A))
    (hk : IsClosed K) (hbij : BijOn F D Kᶜ) (hm : F '' frontier D = frontier K)
    (hp : p ∈ K) :
    BijOn (fun C ↦ frontier D ∩ F ⁻¹' C)
      (connectedComponentIn (K \ {p}) '' (K \ {p}))
      (connectedComponentIn (frontier D \ F ⁻¹' {p}) '' (frontier D \ F ⁻¹' {p})) := by
  let S := frontier D \ F ⁻¹' {p}
  have hmaps : MapsTo F (frontier D) K :=
    fun _ hz ↦ hk.frontier_subset (hm ▸ mem_image_of_mem F hz)
  have hne : K ≠ univ := Set.nonempty_compl.mp (hbij.image_eq ▸ hd.nonempty.image F)
  have hit {y : ℂ} (hy : y ∈ K \ {p}) :
      ∃ x ∈ S, F x ∈ connectedComponentIn (K \ {p}) y := by
    obtain ⟨z, hz, hzy⟩ := inter_frontier_connectedComponentIn_sdiff_nonempty hk hne
      isClosed_singleton (singleton_subset_iff.mpr hp)
      (isConnected_compl_singleton_of_one_lt_rank
        (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) p).isPreconnected hy
    obtain ⟨x, hx, rfl⟩ := (show z ∈ F '' frontier D from hm.symm ▸ hz)
    exact ⟨x, ⟨hx, (connectedComponentIn_subset _ _ hzy).2⟩, hzy⟩
  have hcomp {x : X} (hx : x ∈ S) := connectedComponentIn_frontier_sdiff_preimage
    hd.isPreconnected hb hf hproper hk hbij hmaps hp hx
  refine ⟨?_, ?_, ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, hxy⟩ := hit hy
    exact ⟨x, hx, (hcomp hx).trans (congrArg (fun C ↦ frontier D ∩ F ⁻¹' C)
      (connectedComponentIn_eq hxy).symm)⟩
  · rintro _ ⟨u, hu, rfl⟩ _ ⟨v, -, rfl⟩ he
    obtain ⟨x, hx, hxu⟩ := hit hu
    have hmem : x ∈ frontier D ∩ F ⁻¹' connectedComponentIn (K \ {p}) u := ⟨hx.1, hxu⟩
    have hxv : F x ∈ connectedComponentIn (K \ {p}) v := (he.le hmem).2
    exact (connectedComponentIn_eq hxu).trans (connectedComponentIn_eq hxv).symm
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, ⟨F x, ⟨hmaps hx.1, hx.2⟩, rfl⟩, (hcomp hx).symm⟩

/-- For a continuous exterior uniformisation, each component after
deleting a point corresponds to one complementary interval of directions
on the unit circle, by taking all the rays landing in that component. -/
theorem bijOn_connectedComponentIn_sphere_sdiff_preimage_of_exterior
    {F : ℂ → ℂ} {K : Set ℂ} {p : ℂ} (hk : IsClosed K)
    (hc : ContinuousOn F {z | 1 ≤ ‖z‖}) (hb : BijOn F {z | 1 < ‖z‖} Kᶜ)
    (ht : Tendsto F (cobounded ℂ) (cobounded ℂ)) (hm : F '' sphere 0 1 = frontier K)
    (hp : p ∈ K) :
    BijOn (fun C ↦ sphere 0 1 ∩ F ⁻¹' C)
      (connectedComponentIn (K \ {p}) '' (K \ {p}))
      (connectedComponentIn (sphere 0 1 \ F ⁻¹' {p}) '' (sphere 0 1 \ F ⁻¹' {p})) := by
  rw [← closure_setOf_one_lt_norm] at hc
  rw [← frontier_setOf_one_lt_norm] at hm ⊢
  have : LocallyConnectedSpace (frontier {z : ℂ | 1 < ‖z‖}) := by
    rw [frontier_setOf_one_lt_norm]
    exact (TauCeti.isJordanCurve_sphere _ zero_lt_one).locallyConnectedSpace
  exact bijOn_connectedComponentIn_frontier_sdiff_preimage
    ⟨⟨2, by simp⟩, isPreconnected_complex_exterior⟩
    (by rw [frontier_setOf_one_lt_norm]; exact isBounded_sphere) hc
    (fun _ ha hca ↦ isClosed_image_of_tendsto_cobounded hca (hc.mono ha) ht) hk hb hm hp

end TopologyByExample
