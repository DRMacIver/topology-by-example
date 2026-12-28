/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Algebra.Group.Defs
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.ContinuousMap.Compact

/-!
# Collapsing a closed invariant set

An invariant closed subset of a compact metrizable space acted on by
a discrete group can be collapsed to a single point. Multiplying the
distance profile by the distance to the set gives an explicit compact
metrizable realization of the factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Banach

universe u

variable {G : Type*} [Group G] [TopologicalSpace G]
  {X : Type u} [TopologicalSpace X]

/-- A continuous left action specified by its action map. -/
abbrev IsContinuousAction (a : G → X → X) : Prop :=
  Continuous (fun p : G × X ↦ a p.1 p.2) ∧ (∀ x, a 1 x = x) ∧
    ∀ g h x, a (g * h) x = a g (a h x)

/-- Descend an action of a discrete group to a quotient. -/
theorem IsContinuousAction.exists_factor [DiscreteTopology G] {a : G → X → X}
    (ha : IsContinuousAction a) {Y : Type*} [TopologicalSpace Y] {q : X → Y}
    (hq : IsQuotientMap q) (h : ∀ g x y, q x = q y → q (a g x) = q (a g y)) :
    ∃ b : G → Y → Y, IsContinuousAction b ∧ ∀ g x, q (a g x) = b g (q x) := by
  choose s hs using hq.surjective
  let b (g : G) (y : Y) := q (a g (s y))
  have he (g : G) (x : X) : q (a g x) = b g (q x) := h _ _ _ (hs _).symm
  refine ⟨b, ⟨continuous_prod_of_discrete_left.mpr fun g ↦ ?_, ?_, ?_⟩, he⟩
  · apply hq.continuous_iff.mpr
    exact (hq.continuous.comp (ha.1.comp (continuous_const.prodMk continuous_id))).congr (he g)
  · intro y
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [← he, ha.2.1]
  · intro g k y
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [← he (g * k) x, ← he k x, ← he g (a k x), ha.2.2]

/-- Collapse a nonempty invariant closed subset and keep a compact metrizable factor. -/
theorem IsContinuousAction.exists_collapse [MetrizableSpace X] [CompactSpace X]
    [DiscreteTopology G] {a : G → X → X} (ha : IsContinuousAction a)
    {s : Set X} (hc : IsClosed s) (hs : s.Nonempty) (hi : ∀ g, MapsTo (a g) s s) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (b : G → Y → Y) (q : X → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ IsContinuousAction b ∧
      Continuous q ∧ Function.Surjective q ∧ (∀ g x, q (a g x) = b g (q x)) ∧
      ∀ x y, q x = q y ↔ x = y ∨ x ∈ s ∧ y ∈ s := by
  let := metrizableSpaceMetric X
  let f (x : X) : C(X, ℝ) := ⟨fun y ↦ dist x y, continuous_const.dist continuous_id⟩
  have hf : Continuous f := ContinuousMap.continuous_of_continuous_uncurry _
    (continuous_fst.dist continuous_snd)
  let p (x : X) := (infDist x s, infDist x s • f x)
  have hp : Continuous p := (continuous_infDist_pt s).prodMk ((continuous_infDist_pt s).smul hf)
  let q := rangeFactorization p
  have hq : Continuous q := hp.subtype_mk _
  have hqs : Function.Surjective q := rangeFactorization_surjective
  have he (x y : X) : q x = q y ↔ x = y ∨ x ∈ s ∧ y ∈ s := by
    rw [Subtype.ext_iff]
    change p x = p y ↔ _
    constructor
    · intro h
      have hd : infDist x s = infDist y s := congrArg Prod.fst h
      by_cases hx : x ∈ s
      · exact Or.inr ⟨hx, (hc.mem_iff_infDist_zero hs).mpr
          (hd.symm.trans (infDist_zero_of_mem hx))⟩
      have hn := mt (hc.mem_iff_infDist_zero hs).mpr hx
      have hv := congrArg (fun t : ℝ × C(X, ℝ) ↦ t.2 y) h
      change infDist x s * dist x y = infDist y s * dist y y at hv
      rw [dist_self, mul_zero] at hv
      exact Or.inl (dist_eq_zero.mp ((mul_eq_zero.mp hv).resolve_left hn))
    · rintro (rfl | ⟨hx, hy⟩)
      · rfl
      · simp only [p, infDist_zero_of_mem hx, infDist_zero_of_mem hy, zero_smul]
  obtain ⟨b, hb, heq⟩ := ha.exists_factor (hq.isClosedMap.isQuotientMap hq hqs) (by
    intro g x y h
    rw [he] at h ⊢
    exact h.imp (congrArg _) (fun h' ↦ ⟨hi g h'.1, hi g h'.2⟩))
  exact ⟨range p, inferInstance, b, q, isCompact_iff_compactSpace.mp (isCompact_range hp),
    inferInstance, hb, hq, hqs, heq, he⟩

end TopologyByExample.Banach
