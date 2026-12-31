/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle013
import TopologyByExample.Operators.CountablePower
import Mathlib.Tactic.TypeStar

/-!
# Injections and products of spaces with a separable metrizable compression

Pulling back a second-countable metrizable topology along a continuous injection
gives a compression. Binary and countable products inherit compressions by taking
products of the coarser topologies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample.SeparableCompression

variable {X Y : Type*} [τ : TopologicalSpace X] [σ : TopologicalSpace Y]

/-- Pull the target topology back along a continuous injection. -/
theorem of_injection [MetrizableSpace Y] [SecondCountableTopology Y] {f : X → Y}
    (hf : Continuous f) (hi : Injective f) : SeparableCompression X := by
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

/-- A continuous injection into a space with a compression gives one on the source. -/
theorem comap (hy : SeparableCompression Y) {f : X → Y} (hf : Continuous f)
    (hi : Injective f) : SeparableCompression X := by
  have hle := continuous_iff_le_induced.mp hf
  obtain ⟨t, ht, hm, hs⟩ := hy.exists_topology
  let : TopologicalSpace Y := t
  let := metrizableSpaceMetric Y
  have := UniformSpace.secondCountable_of_separable Y
  exact of_injection (f := f) (continuous_iff_le_induced.mpr (hle.trans (induced_mono ht))) hi

/-- A small discrete space injects continuously into the real line. -/
theorem discrete [DiscreteTopology X] (h : #X ≤ 𝔠) : SeparableCompression X := by
  have he : Nonempty (X ↪ ℝ) := by
    rw [← lift_mk_le', lift_uzero, mk_real, lift_continuum]
    exact h
  exact of_injection continuous_of_discreteTopology he.some.injective

/-- Take the product of the two coarser topologies. -/
theorem prod (hx : SeparableCompression X) (hy : SeparableCompression Y) :
    SeparableCompression (X × Y) := by
  obtain ⟨t, ht, hm, hs⟩ := hx.exists_topology
  obtain ⟨s, hu, hn, hr⟩ := hy.exists_topology
  let := τ
  let := σ
  constructor
  refine Exists.intro (@instTopologicalSpaceProd X Y t s)
    (And.intro (inf_le_inf (induced_mono ht) (induced_mono hu)) ?_)
  let : TopologicalSpace X := t
  let : TopologicalSpace Y := s
  exact ⟨inferInstance, inferInstance⟩

/-- Take a countable product of the coarser topologies. -/
theorem pi {ι : Type*} [Countable ι] {Z : ι → Type*} [v : ∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, SeparableCompression (Z i)) : SeparableCompression (∀ i, Z i) := by
  choose t ht hm hs using fun i ↦ (h i).exists_topology
  let := v
  constructor
  refine Exists.intro (@Pi.topologicalSpace ι Z t)
    (And.intro (iInf_mono fun i ↦ induced_mono (ht i)) ?_)
  let : ∀ i, TopologicalSpace (Z i) := t
  exact ⟨inferInstance, inferInstance⟩

/-- A countable power of a space with a compression has one too. -/
theorem power (hx : SeparableCompression X) : SeparableCompression (ℕ → X) :=
  pi (fun _ ↦ hx)

end TopologyByExample.SeparableCompression
