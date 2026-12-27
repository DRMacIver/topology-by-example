/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinianFamilies
public import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Theorems.FiniteClopenFamilies
import TopologyByExample.Theorems.ClopenExtensions
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Linarith

/-!
# Dense connected subspaces of finitely Suslinian spaces

A connected subspace can be noncompact. Extend disjoint clopen
pieces of an open subspace to disjoint ambient open sets. Components
that come close to the centre must cross a fixed annulus. In a locally
path connected ambient space this produces disjoint subcontinua with a
uniformly positive lower bound on their diameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [PreconnectedSpace X]
  [MetricSpace Y] [LocallyPathConnectedSpace Y] {f : X → Y}

/-- An open extension of a relatively clopen set which meets an inner
ball contains a continuum reaching out of the ball of twice the radius. -/
theorem exists_large_continuum_of_open_extension {U : Set X} (hu : U ≠ univ)
    (hf : Continuous f) {A : Set U} (ha : IsClosed A)
    {V : Set Y} (hv : IsOpen V) (he : f ⁻¹' V = Subtype.val '' A)
    {z : Y} {r : ℝ} (hs : f ⁻¹' closedBall z (2 * r) ⊆ U)
    {x : U} (hx : x ∈ A) (hx' : dist (f x) z < r) :
    ∃ K ⊆ V, IsCompact K ∧ IsConnected K ∧ r ≤ diam K := by
  have hxV : f x ∈ V := by
    change x.val ∈ f ⁻¹' V
    rw [he]
    exact mem_image_of_mem _ hx
  obtain ⟨y, hy, hy'⟩ := exists_mem_component_outside_of_open_extension hf hu ha hv he
    (isClosed_closedBall.preimage hf) hs hxV
  have hc := hv.connectedComponentIn.isConnected_iff_isPathConnected.mp
    (isConnected_connectedComponentIn_iff.mpr hxV)
  obtain ⟨p, hp⟩ := hc.joinedIn _ (mem_connectedComponentIn hxV) _ hy
  have hk := isCompact_range p.continuous
  refine ⟨range p, range_subset_iff.mpr fun t ↦ connectedComponentIn_subset _ _ (hp t),
    hk, isConnected_range p.continuous, ?_⟩
  have hd := dist_le_diam_of_mem hk.isBounded p.target_mem_range p.source_mem_range
  have hgt : 2 * r < dist (f y) z := not_le.mp fun h ↦ hy' (mem_closedBall.mpr h)
  linarith [dist_triangle (f y) (f x) z]

/-- A dense connected subspace of a finitely Suslinian locally path
connected metric space is locally connected. An inducing map with
dense range suffices. -/
theorem locallyConnectedSpace_of_dense_finitelySuslinian
    (h : IsFinitelySuslinian (univ : Set Y)) (hf : IsInducing f) (hd : DenseRange f) :
    LocallyConnectedSpace X := by
  classical
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  intro U hu x hx
  by_cases he : U = univ
  · rw [he, connectedComponentIn_univ, PreconnectedSpace.connectedComponent_eq_univ]
    exact isOpen_univ
  rw [connectedComponentIn_eq_image hx]
  apply hu.isOpenMap_subtypeVal
  apply isOpen_connectedComponent_of_finite_clopens
  intro a
  obtain ⟨G, hG, heG⟩ := hf.isOpen_iff.mp hu
  have ha : f a ∈ G := (show a.val ∈ f ⁻¹' G by rw [heG]; exact a.property)
  obtain ⟨r, hr, hrg⟩ := nhds_basis_closedBall.mem_iff.mp (hG.mem_nhds ha)
  have hs : f ⁻¹' closedBall (f a) (2 * (r / 2)) ⊆ U := by
    rw [two_mul, add_halves]
    exact (preimage_mono hrg).trans heG.le
  let V : Set U := U.domRestrict f ⁻¹' ball (f a) (r / 2)
  have hv : V ∈ 𝓝 a := hf.continuous.continuousOn.domRestrict.continuousAt.preimage_mem_nhds
    (ball_mem_nhds _ (half_pos hr))
  refine ⟨V, hv, fun 𝒜 hdis h𝒜 ↦ ?_⟩
  have aux (A : Set U) (hA : A ∈ 𝒜) : ∃ W K : Set Y,
      IsOpen W ∧ f ⁻¹' W = Subtype.val '' A ∧ K ⊆ W ∧ IsCompact K ∧
      IsConnected K ∧ r / 2 ≤ diam K := by
    obtain ⟨hc, b, hb, hb'⟩ := h𝒜 A hA
    obtain ⟨W, hw, heW⟩ := exists_open_extension hf hu hc.isOpen
    obtain ⟨K, hk, hc⟩ := exists_large_continuum_of_open_extension he hf.continuous
      hc.isClosed hw heW hs hb hb'
    exact ⟨W, K, hw, heW, hk, hc⟩
  choose! W K hp using aux
  have hp' : 𝒜.PairwiseDisjoint K := by
    intro A hA B hB hne
    obtain ⟨ho, he, hk, -⟩ := hp A hA
    obtain ⟨ho', he', hk', -⟩ := hp B hB
    exact (disjoint_of_open_extensions hd ho ho' he he' (hdis hA hB hne)).mono hk hk'
  exact h.finite_of_pairwiseDisjoint (half_pos hr) hp'
    fun A hA ↦ ⟨subset_univ _, (hp A hA).2.2.2⟩

end TopologyByExample
