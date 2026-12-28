/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.CompactSelection
public import TopologyByExample.OpenProblems.Resolved.NestedPartition
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic.Linarith

/-!
# Markers selected in components of small closed balls

This is a variant of Section 3 of van Mill and Pol, *A complete C-space
whose square is strongly infinite-dimensional* (2006). Use a compact
space with a distinguished point in each of certain components and a
closed subset with nested subcontinua. Intersect the latter with a
closed ball. From each of its components meeting the outer sphere,
select one point on that sphere. Keep it only when its distinguished
point belongs to the same local component and is near the center.

At most one marker survives per distinguished point. The selected
set is Gδ, and every subcontinuum from the inner part to the outside
which contains its distinguished point must meet that set. Indeed,
boundary bumping produces a subcontinuum reaching the sphere, and
nestedness keeps the entire local component inside the original one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol

open Metric

/-- A choice of reference point, constant on connected sets, for which
every closed test on a point and its reference point is Gδ. -/
structure Reference (K : Type) [TopologicalSpace K] where
  /-- The reference map. -/
  f : K → K
  /-- All closed tests are Gδ. -/
  tests : ∀ T : Set (K × K), IsClosed T → IsGδ {z | (z, f z) ∈ T}
  /-- The map is constant on connected sets. -/
  same : ∀ {C : Set K}, IsPreconnected C → ∀ x ∈ C, ∀ y ∈ C, f x = f y

variable {K : Type} [MetricSpace K] [CompactSpace K]

private theorem component_graph {A : Set K} (ha : IsClosed A) :
    IsClosed {z : K × K | z.2 ∈ connectedComponentIn A z.1} := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  let B := {z : A × A | (z.2 : ConnectedComponents A) = (z.1 : ConnectedComponents A)}
  have hb : IsClosed B := isClosed_eq (ConnectedComponents.continuous_coe.comp continuous_snd)
    (ConnectedComponents.continuous_coe.comp continuous_fst)
  let p (z : A × A) : K × K := (z.1.val, z.2.val)
  have hp : Continuous p := (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)
  have he : {z : K × K | z.2 ∈ connectedComponentIn A z.1} = p '' B := by
    ext ⟨x, y⟩
    change y ∈ connectedComponentIn A x ↔ _
    constructor
    · intro h
      have hx : x ∈ A := by
        by_contra hn
        rw [connectedComponentIn_eq_empty hn] at h
        exact h
      rw [connectedComponentIn_eq_image hx] at h
      obtain ⟨z, hz, rfl⟩ := h
      exact ⟨(⟨x, hx⟩, z), ConnectedComponents.coe_eq_coe'.mpr hz, rfl⟩
    rintro ⟨⟨x', y'⟩, hb', he⟩
    change (x'.val, y'.val) = (x, y) at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    rw [connectedComponentIn_eq_image x'.property]
    exact ⟨y', ConnectedComponents.coe_eq_coe'.mp hb', rfl⟩
  rw [he]
  exact (hb.isCompact.image hp).isClosed

omit [CompactSpace K] in
private theorem bump {A C : Set K} (ha : IsClosed A) (hc : IsCompact C) (hp : IsPreconnected C)
    {x : K} (hx : x ∈ C) {c : K} {r : ℝ} (h : dist x c < r)
    (hout : ∃ y ∈ C, r < dist y c) (hs : C ∩ closedBall c r ⊆ A) :
    ∃ y ∈ connectedComponentIn A x, r ≤ dist y c := by
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp ⟨⟨x, hx⟩, hp⟩
  let U : Set C := Subtype.val ⁻¹' ball c r
  have hu : IsOpen U := isOpen_ball.preimage continuous_subtypeVal
  have hne : U ≠ univ := by
    obtain ⟨y, hy, hy'⟩ := hout
    intro he
    have hmem : (⟨y, hy⟩ : C) ∈ U := he.symm ▸ mem_univ _
    exact hy'.not_ge (mem_ball.mp hmem).le
  have hx' : (⟨x, hx⟩ : C) ∈ closure U := subset_closure h
  obtain ⟨z, hz, -, hn⟩ := DoubleMidset.boundary_bumping hu hne hx'
  have hsub : Subtype.val '' closure U ⊆ A := by
    rintro _ ⟨y, hy, rfl⟩
    have hwa : U ⊆ (Subtype.val : C → K) ⁻¹' A :=
      fun w hw ↦ hs ⟨w.property, ball_subset_closedBall hw⟩
    exact (closure_minimal hwa (ha.preimage continuous_subtypeVal)) hy
  exact ⟨z.val, connectedComponentIn_mono x hsub
    (continuous_subtypeVal.continuousOn.mapsTo_connectedComponentIn hx' hz), le_of_not_gt hn⟩

/-- One Gδ collection of markers for a given ball. -/
theorem ball_markers (F : Reference K) {Z : Set K} (hz : IsClosed Z) (hn : NestedOn Z)
    (c : K) (r : ℝ) (hr0 : 0 < r) :
    ∃ M : Set K, IsGδ M ∧ M ⊆ Z ∧ Set.InjOn F.f M ∧
      (∀ y ∈ M, F.f y ≠ y ∧ dist y (F.f y) ≤ 2 * r) ∧
      ∀ C ⊆ Z, IsCompact C → IsPreconnected C → ∀ x ∈ C, F.f x = x →
        dist x c < r / 2 → (∃ y ∈ C, r < dist y c) → (C ∩ M).Nonempty := by
  have : Nonempty K := ⟨c⟩
  let A := Z ∩ closedBall c r
  have ha : IsClosed A := hz.inter isClosed_closedBall
  let R := {z : K × K | z.2 ∈ connectedComponentIn A z.1 ∧ r ≤ dist z.2 c}
  have hr : IsClosed R := (component_graph ha).inter
    (isClosed_le continuous_const (continuous_snd.dist continuous_const))
  obtain ⟨t, ht, ht', hte⟩ := select hr
  have htc {x y} (h : y ∈ connectedComponentIn A x) : t x = t y := by
    refine hte _ _ fun z ↦ ?_
    simp only [R, mem_ofPred_eq, connectedComponentIn_eq h]
  let M₀ := {z | z ∈ domain R ∧ z = t z}
  let M₁ := {z | z ∈ connectedComponentIn A (F.f z) ∧ dist (F.f z) c ≤ r / 2}
  have hm₀ : IsGδ M₀ := ht id continuous_id {z | z.1 = z.2}
    (isClosed_eq continuous_fst continuous_snd)
  have hm₁ : IsGδ M₁ := F.tests {z | z.1 ∈ connectedComponentIn A z.2 ∧ dist z.2 c ≤ r / 2}
    (((component_graph ha).preimage continuous_swap).inter
      (isClosed_le (continuous_snd.dist continuous_const) continuous_const))
  refine ⟨M₀ ∩ M₁, hm₀.inter hm₁, ?_, ?_, ?_, ?_⟩
  · exact fun y hy ↦ (connectedComponentIn_subset _ _ hy.2.1).1
  · intro x hx y hy e
    exact hx.1.2.trans (((htc hx.2.1).symm.trans
      ((congrArg t e).trans (htc hy.2.1))).trans hy.1.2.symm)
  · intro y hy
    have hyc : dist y c ≤ r := mem_closedBall.mp (connectedComponentIn_subset _ _ hy.2.1).2
    have hfy : dist (F.f y) c ≤ r / 2 := hy.2.2
    have hty : r ≤ dist (t y) c := (ht' _ hy.1.1).2
    rw [← hy.1.2] at hty
    constructor
    · intro e
      rw [e] at hfy
      linarith
    linarith [dist_triangle y c (F.f y), dist_comm (F.f y) c]
  · intro C hcz hc hp x hx he hxc hout
    have hxa : x ∈ A := ⟨hcz hx, mem_closedBall.mpr (by linarith)⟩
    have hx' : x ∈ connectedComponentIn A x := mem_connectedComponentIn hxa
    obtain ⟨y, hy, hy'⟩ := bump ha hc hp hx (c := c) (r := r)
      (by linarith) hout (fun _ h ↦ ⟨hcz h.1, h.2⟩)
    have hdom : x ∈ domain R := ⟨y, hy, hy'⟩
    obtain ⟨hxt, hxt'⟩ := ht' x hdom
    have he' : F.f (t x) = x := (F.same isPreconnected_connectedComponentIn _ hxt _ hx').trans he
    have hsub : connectedComponentIn A x ⊆ C := by
      have hcomp : IsClosed (connectedComponentIn A x) :=
        (component_graph ha).preimage (continuous_const.prodMk continuous_id)
      refine (hn _ C ((connectedComponentIn_subset _ _).trans inter_subset_left)
        hcz hcomp.isCompact hc isPreconnected_connectedComponentIn hp ⟨x, hx', hx⟩).resolve_right ?_
      obtain ⟨z, hz', hz''⟩ := hout
      intro hs
      exact hz''.not_ge (mem_closedBall.mp (connectedComponentIn_subset _ _ (hs hz')).2)
    refine ⟨t x, hsub hxt, ⟨⟨t x, ?_, hxt'⟩, htc hxt⟩, ?_⟩
    · rw [← connectedComponentIn_eq hxt]
      exact hxt
    change t x ∈ connectedComponentIn A (F.f (t x)) ∧ dist (F.f (t x)) c ≤ r / 2
    rw [he']
    exact ⟨hxt, hxc.le⟩

end TopologyByExample.OpenProblems.Resolved.VanMillPol
