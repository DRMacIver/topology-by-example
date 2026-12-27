/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinian
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.Linarith

/-!
# Local connectedness from finite Suslinianity

Components of a closed neighbourhood in a continuum must reach its
frontier. Those that enter a smaller neighbourhood therefore have
diameter bounded away from zero. Finiteness turns the component of
the centre into a connected neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- Only finitely many components of a compact subset of a finitely
Suslinian set have diameter at least a given positive number. -/
theorem IsFinitelySuslinian.finite_large_components (h : IsFinitelySuslinian S)
    {T : Set X} (ht : T ⊆ S) (hk : IsCompact T) {r : ℝ} (hr : 0 < r) :
    {D ∈ connectedComponentIn T '' T | r ≤ diam D}.Finite := by
  apply h r hr
  · rintro A ⟨⟨x, hx, rfl⟩, -⟩ B ⟨⟨y, hy, rfl⟩, -⟩ hne
    exact disjoint_left.mpr fun _ hx' hy' ↦
      hne ((connectedComponentIn_eq hx').trans (connectedComponentIn_eq hy').symm)
  rintro D ⟨⟨x, hx, rfl⟩, hd⟩
  have hs := connectedComponentIn_subset T x
  exact ⟨hs.trans ht, hk.of_isClosed_subset
    (isClosed_connectedComponentIn_of_isClosed hk.isClosed x) hs,
    isConnected_connectedComponentIn_iff.mpr hx, hd⟩

/-- In a finitely Suslinian continuum only finitely many components
of a closed ball meet the open ball of half the radius. -/
theorem IsFinitelySuslinian.finite_components_near (h : IsFinitelySuslinian S)
    (hk : IsCompact S) (hc : IsPreconnected S) (x : X) {r : ℝ} (hr : 0 < r) :
    (connectedComponentIn (S ∩ closedBall x r) '' (S ∩ ball x (r / 2))).Finite := by
  let T := S ∩ closedBall x r
  have hkt : IsCompact T := hk.inter_right isClosed_closedBall
  by_cases hs : S ⊆ closedBall x r
  · rw [inter_eq_self_of_subset_left hs]
    apply (finite_singleton S).subset
    rintro _ ⟨y, hy, rfl⟩
    exact Subset.antisymm (connectedComponentIn_subset _ _)
      (hc.subset_connectedComponentIn hy.1 Subset.rfl)
  obtain ⟨w, hw, hw'⟩ := not_subset.mp hs
  apply (h.finite_large_components inter_subset_left hkt (half_pos hr)).subset
  rintro _ ⟨y, hy, rfl⟩
  have hy' : y ∈ T := ⟨hy.1, mem_closedBall.mpr
    ((mem_ball.mp hy.2).le.trans (half_le_self hr.le))⟩
  refine ⟨mem_image_of_mem _ hy', ?_⟩
  have he : T = S \ (closedBall x r)ᶜ := by rw [sdiff_compl]
  have hB : (connectedComponentIn T y ∩ closure (closedBall x r)ᶜ).Nonempty := by
    rw [he] at hkt hy' ⊢
    exact MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      hc hkt ⟨w, hw, hw'⟩ hy'
  obtain ⟨z, hz, hz'⟩ := hB
  have hzout : z ∉ ball x r :=
    closure_minimal (compl_subset_compl.mpr ball_subset_closedBall) isOpen_ball.isClosed_compl hz'
  have hbd := hkt.isBounded.subset (connectedComponentIn_subset T y)
  have hd := dist_le_diam_of_mem hbd hz (mem_connectedComponentIn hy')
  change r / 2 ≤ diam (connectedComponentIn T y)
  linarith [not_lt.mp (mt mem_ball.mpr hzout), mem_ball.mp hy.2, dist_triangle z y x]

/-- Every finitely Suslinian compact connected metric set is locally connected. -/
theorem IsFinitelySuslinian.locallyConnectedSpace (h : IsFinitelySuslinian S)
    (hk : IsCompact S) (hc : IsPreconnected S) : LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_ambient_nhds]
  intro x hx U hu
  obtain ⟨r, hr, hru⟩ := nhds_basis_closedBall.mem_iff.mp hu
  let T := S ∩ closedBall x r
  let 𝒜 := {A ∈ connectedComponentIn T '' (S ∩ ball x (r / 2)) | x ∉ A}
  have ha : 𝒜.Finite := (h.finite_components_near hk hc x hr).subset (sep_subset _ _)
  have hclosed : IsClosed (⋃₀ 𝒜) := by
    apply ha.isClosed_sUnion
    rintro _ ⟨⟨y, -, rfl⟩, -⟩
    exact isClosed_connectedComponentIn_of_isClosed (hk.isClosed.inter isClosed_closedBall) y
  have hn : x ∉ ⋃₀ 𝒜 := fun ⟨_, hA, hx'⟩ ↦ hA.2 hx'
  refine ⟨ball x (r / 2) ∩ (⋃₀ 𝒜)ᶜ, Filter.inter_mem (ball_mem_nhds _ (half_pos hr))
    (hclosed.isOpen_compl.mem_nhds hn), connectedComponentIn T x,
    (connectedComponentIn_subset T x).trans (inter_subset_inter_right _ hru), ?_,
    isPreconnected_connectedComponentIn⟩
  rintro y ⟨⟨hy, hny⟩, hy'⟩
  have hyT : y ∈ T := ⟨hy', mem_closedBall.mpr
    ((mem_ball.mp hy).le.trans (half_le_self hr.le))⟩
  have hxy : x ∈ connectedComponentIn T y := by
    by_contra hne
    exact hny (mem_sUnion.mpr ⟨_, ⟨mem_image_of_mem _ ⟨hy', hy⟩, hne⟩,
      mem_connectedComponentIn hyT⟩)
  rw [← connectedComponentIn_eq hxy]
  exact mem_connectedComponentIn hyT

end TopologyByExample
