/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDetectors.Pullback
public import TopologyByExample.Theorems.AlphaDetectors.Split
public import TopologyByExample.Theorems.AlphaCollapse.Partial
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Moving a failure to one prescribed compact fibre

Start from a one-point compactification whose puncture admits
a continuous injection into the unit interval. Resolve infinity
by the interval or by the double arrow. The entire failure then
occurs on one compact subspace of a first countable compactum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

/-- In this compact space every metrizable compact subspace
is countable. Thus every metrizable-fibre test reduces to a
countable-fibre test. -/
def SmallMetric (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsCompact F → MetrizableSpace F → F.Countable

theorem SmallMetric.metric_one {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
    (h : SmallMetric X) : MetricImages .one X :=
  fun Y _ f hp hm ↦ countable_one Y f hp fun y ↦
    h _ (hp.proper.isCompact_preimage isCompact_singleton) (hm y)

namespace Resolution.Pullback

variable {Y K : Type} [TopologicalSpace Y] [T2Space Y] [WeaklyLocallyCompactSpace Y]
  [TopologicalSpace K] [T2Space K] [CompactSpace K] [FirstCountableTopology K]
  {r : Y → unitInterval} {q : K → unitInterval} {k : Kind}

theorem exceptional (hr : Continuous r) (hi : Injective r) (hq : Continuous q)
    (hs : Surjective q) (hf : ∀ x, (q ⁻¹' {x}).Finite) (h : ¬Space k (OnePoint Y)) (t : K) :
    ¬Selects k (Collapse.mk (range (edge r q)) (edge r q t)) := by
  have : Nonempty K := ⟨t⟩
  have hp := firstFibres hr hi hq hs
  have := first hr hi hq
  have ht : Space k (Source r q) := firstCountable.weaken (by cases k <;> decide)
  rw [← fibre]
  intro hw
  apply h
  constructor
  intro a
  cases a using OnePoint.rec with
  | infty =>
    exact Motion.of_collapse hp.proper.continuous hp.proper.isClosedMap hp.onto
      (isClosed_singleton.preimage hp.proper.continuous) rfl hw
  | coe y =>
    exact selects_of_finite_fibre hp.proper.continuous hp.proper.isClosedMap hp.onto
      (finite _ _ hf y) fun _ _ ↦ ht.out _

theorem interval (hr : Continuous r) (hi : Injective r) (h : ¬Space k (OnePoint Y)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : unitInterval → X),
      CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧ IsEmbedding e ∧
      ∀ t, ¬Selects k (Collapse.mk (range e) (e t)) :=
  ⟨_, _, edge r id, compact hr continuous_id, inferInstance, first hr hi continuous_id,
    embedding r id, exceptional hr hi continuous_id surjective_id finite_singleton h⟩

theorem split (hr : Continuous r) (hi : Injective r) (h : ¬Space k (OnePoint Y)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : DoubleArrow → X),
      CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧ SmallMetric X ∧
      IsEmbedding e ∧ ∀ t, ¬Selects k (Collapse.mk (range e) (e t)) := by
  refine ⟨_, _, edge r DoubleArrow.proj, compact hr DoubleArrow.continuous_proj, inferInstance,
    first hr hi DoubleArrow.continuous_proj, ?_, embedding r _,
    exceptional hr hi DoubleArrow.continuous_proj DoubleArrow.surjective_proj
      DoubleArrow.finite_proj_preimage_singleton h⟩
  intro F hf hm
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf
  exact DoubleArrow.countable_subspace (continuous_label r _)
    (small r _ hi) F

end Resolution.Pullback

end TopologyByExample.Alpha
