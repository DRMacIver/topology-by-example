/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Tails
public import TopologyByExample.Theorems.Banach.Shrinking.PrefixMap
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal
public import TopologyByExample.Theorems.Banach.Shrinking.Limit

/-!
# Perturbing projections in countable products

The product metric is chosen to induce the product uniformity. A long
enough prefix then gives local control at every point of the target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach.Shrinking

variable {X : Type*} [MetricSpace X] {Y : ℕ → Type*} [∀ i, MetricSpace (Y i)]

namespace PrefixMap

/-- Any finite number of further factors can be included with
arbitrary precision. -/
theorem extend_to (h : ∀ i, IsNearHomeomorphism (@Prod.fst X (Y i)))
    {n : ℕ} (p : PrefixMap X Y n) {m : ℕ} (hn : n ≤ m)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ q : PrefixMap X Y m, ∀ a, (p.f a, q.f a) ∈ U := by
  induction m, hn using Nat.le_induction generalizing U with
  | base => exact ⟨p, fun a ↦ hd _⟩
  | succ m _ ih =>
    obtain ⟨V, hv, he, hm⟩ := refine_two ho hd
    obtain ⟨q, hq⟩ := ih hv he
    obtain ⟨e, hh⟩ := h m V hv he
    exact ⟨q.extend e, fun a ↦ hm (hq a) (hh (q.f a, a.2 m))⟩

/-- With this compatible metric long prefixes resolve a given scale. -/
abbrev productMetric (Y : ℕ → Type*) [∀ i, MetricSpace (Y i)] :
    MetricSpace (∀ i, Y i) := UniformSpace.metricSpace _

attribute [local instance] productMetric

/-- The recovered prefix determines a uniformly close point. -/
theorem exists_atScale {ε : ℝ} (he : 0 < ε) :
    ∃ n, ∀ m ≥ n, ∀ p : PrefixMap X Y m, AtScale p.f ε := by
  have hq : 0 < ε / 4 := by positivity
  obtain ⟨n, hn⟩ := exists_tail_bound (Y := Y) (V := {p | dist p.1 p.2 < ε / 4})
    (dist_mem_uniformity hq)
  refine ⟨n, fun m hm p x ↦ ⟨p.r ⁻¹' ball (p.r x) (ε / 4),
    p.cont_r.continuousAt.preimage_mem_nhds (ball_mem_nhds _ hq), fun a b ha hb ↦ ?_⟩⟩
  have hr (a : X × (∀ i, Y i)) : dist (p.r (p.f a)) a < ε / 4 := by
    rw [Prod.dist_eq, p.fst, dist_self]
    exact max_lt hq (hn _ _ fun i hi ↦ p.read a i (hi.trans_le hm))
  have hs (a : X × (∀ i, Y i)) (h : dist (p.r (p.f a)) (p.r x) < ε / 4) :
      dist a (p.r x) < ε / 2 := by
    linarith [hr a, dist_triangle a (p.r (p.f a)) (p.r x), dist_comm a (p.r (p.f a))]
  linarith [hs a ha, hs b hb, dist_triangle a (p.r x) b, dist_comm (p.r x) b]

end PrefixMap

end TopologyByExample.Banach.Shrinking
