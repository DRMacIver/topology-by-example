/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Tactic.Linarith

/-!
# Disjoint continua near a failure of local connectedness

Infinitely many components of the closure of a ball must meet a smaller
concentric ball. Boundary bumping then gives an infinite family of
pairwise disjoint subcontinua of uniformly positive diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

open Metric Filter

variable {X : Type*} [MetricSpace X]

private theorem component_closed {B : Set X} (hc : IsClosed B) {y : X} (hy : y ∈ B) :
    IsClosed (connectedComponentIn B y) := by
  rw [connectedComponentIn_eq_image hy]
  exact hc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_connectedComponent

private theorem infinite_components {x : X} {A B : Set X} (ha : A ∈ 𝓝 x)
    (hb : IsClosed B) (hs : A ⊆ B) (hn : connectedComponentIn B x ∉ 𝓝 x) :
    (connectedComponentIn B '' A).Infinite := by
  intro hf
  let C := connectedComponentIn B
  let S := C '' A \ {C x}
  have hc : IsClosed (⋃₀ S) := by
    apply (hf.sdiff (t := {C x})).isClosed_sUnion
    rintro _ ⟨⟨y, hy, rfl⟩, _⟩
    exact component_closed hb (hs hy)
  have hx : x ∈ (⋃₀ S)ᶜ := by
    rintro ⟨_, ⟨⟨y, _, rfl⟩, hne⟩, hxy⟩
    exact hne (connectedComponentIn_eq hxy)
  apply hn
  apply Filter.mem_of_superset (inter_mem ha (hc.isOpen_compl.mem_nhds hx))
  rintro y ⟨hy, hh⟩
  have he : C y = C x := by
    by_contra h
    exact hh ⟨C y, ⟨⟨y, hy, rfl⟩, h⟩, mem_connectedComponentIn (hs hy)⟩
  change y ∈ C x
  rw [← he]
  exact mem_connectedComponentIn (hs hy)

theorem separated_components [CompactSpace X] [ConnectedSpace X]
    (h : ¬ LocallyConnectedSpace X) :
    ∃ (K : ℕ → Set X) (z : ℕ → X × X) (δ : ℝ), 0 < δ ∧
      (∀ n, IsCompact (K n) ∧ IsConnected (K n) ∧ (z n).1 ∈ K n ∧ (z n).2 ∈ K n ∧
        δ ≤ dist (z n).1 (z n).2) ∧ ∀ i j, i ≠ j → Disjoint (K i) (K j) := by
  rw [locallyConnectedSpace_iff_connected_subsets] at h
  push Not at h
  obtain ⟨x, U, hU, hn⟩ := h
  obtain ⟨r, hr, hrU⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hU
  let A := ball x (r / 2)
  let B := closure (ball x r)
  have hs : A ⊆ B := (ball_subset_ball (half_le_self hr.le)).trans subset_closure
  have hb : B ⊆ U := closure_ball_subset_closedBall.trans hrU
  have hne : ball x r ≠ univ := by
    intro he
    exact hn univ univ_mem isPreconnected_univ
      (he ▸ (show ball x r ⊆ U from subset_closure.trans hb))
  have hno : connectedComponentIn B x ∉ 𝓝 x := fun h' ↦
    hn _ h' isPreconnected_connectedComponentIn ((connectedComponentIn_subset _ _).trans hb)
  have hi := infinite_components (ball_mem_nhds x (half_pos hr)) isClosed_closure hs hno
  let C := connectedComponentIn B
  let g := hi.natEmbedding (C '' A)
  choose p hp he using fun n ↦ (g n).property
  have aux (n : ℕ) : (C (p n) ∩ (B \ ball x r)).Nonempty :=
    DoubleMidset.boundary_bumping isOpen_ball hne (hs (hp n))
  choose q hq using aux
  refine ⟨C ∘ p, fun n ↦ (p n, q n), r / 2, half_pos hr, ?_, ?_⟩
  · intro n
    refine ⟨(component_closed isClosed_closure (hs (hp n))).isCompact,
      isConnected_connectedComponentIn_iff.mpr (hs (hp n)), mem_connectedComponentIn (hs (hp n)),
      (hq n).1, ?_⟩
    have hl := mem_ball.mp (hp n)
    have hh := le_of_not_gt (mt mem_ball.mpr (hq n).2.2)
    change r / 2 ≤ dist (p n) (q n)
    rw [dist_comm]
    linarith [dist_triangle (q n) (p n) x]
  · intro i j hij
    apply Set.disjoint_left.mpr
    intro z hzi hzj
    apply hij
    apply g.injective
    apply Subtype.ext
    rw [← he, ← he]
    exact (connectedComponentIn_eq hzi).trans (connectedComponentIn_eq hzj).symm

end TopologyByExample.MeanChainable
