/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RaySpace
public import TopologyByExample.Theorems.MetrizableLiftAgreement
import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Theorems.RayResolutionMetric
import all TopologyByExample.Theorems.RayResolutionLifts

/-!
# Lifting and algebraic invariants of the ray space

The ray projection lifts all metrizable pairs exactly when each convergent
sequence is eventually in the upper cone of its limit. For sequential
spaces this characterises Alexandrov T₀ spaces. On these inputs the
projection is an open quotient inducing isomorphisms on all homotopy
groups and singular homology groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RaySpace

variable {X : Type*} [TopologicalSpace X]

/-- The exact sequence criterion for lifting through the ray projection.
Even for a nonsequential input it suffices to consider convergent sequences. -/
theorem lifts_iff : LiftsMetrizablePairs (projection (X := X)) ↔
    ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) →
      ∀ᶠ n in atTop, x = s n ∨ (s n ⤳ x ∧ ¬ x ⤳ s n) := by
  let := rayOrder X
  constructor
  · intro h s x hs
    let y : RaySpace X := ⟨x, 1, zero_lt_one⟩
    obtain ⟨t, ht, he⟩ := h.sequence (x := y) hs
    have hr : RayResolution.region x univ 1 ∈ 𝓝 y :=
      (RayResolution.isOpen_region isOpen_univ zero_lt_one).mem_nhds (.inl ⟨rfl, trivial⟩)
    filter_upwards [ht hr] with n hn
    rw [← he n]
    exact hn.imp (fun he ↦ he.1.symm) (fun hl ↦ hl.1)
  intro h Z _ _ A ha g hg v hv he
  have hevent (s : ℕ → Z) (z : Z) (hs : Tendsto s atTop (𝓝 z)) :
      ∀ᶠ n in atTop, g z ≤ g (s n) := h _ _ (hg.seqContinuous hs)
  let := Topology.upperSet X
  have : Topology.IsUpperSet X := ⟨rfl⟩
  have hg' : Continuous g := by
    apply SeqContinuous.continuous
    intro s z hs
    rw [Topology.IsUpperSet.nhds_eq_principal_Ici, tendsto_principal]
    exact hevent s z hs
  have hl : LiftsMetrizablePairs (RayResolution.projection (P := X)) :=
    RayResolution.lifts_metrizable
  exact hl ha hg' hv he

/-- A relative lift exists for every map to an Alexandrov T₀ space and
every prescribed lift on a closed subspace of its metrizable source. -/
theorem lifts [T0Space X] [AlexandrovDiscrete X] :
    LiftsMetrizablePairs (projection (X := X)) := by
  let := specializationOrder X
  have := FiniteT0.isUpperSet_specializationOrder X
  have h : LiftsMetrizablePairs (RayResolution.projection (P := X)) :=
    RayResolution.lifts_metrizable
  exact @h

/-- For sequential inputs the lifting property characterises Alexandrov T₀ spaces. -/
theorem lifts_iff_of_sequential [SequentialSpace X] :
    LiftsMetrizablePairs (projection (X := X)) ↔ T0Space X ∧ AlexandrovDiscrete X :=
  ⟨fun h ↦ isOpenMap_projection_iff.mp h.isOpenMap, fun ⟨_, _⟩ ↦ lifts⟩

/-- The ray space and an Alexandrov T₀ input agree on the connectedness,
homotopy group and singular homology properties. -/
theorem agreement [T0Space X] [AlexandrovDiscrete X] : AlgebraicAgreement (RaySpace X) X :=
  lifts.agreement isQuotientMap_projection

end TopologyByExample.RaySpace
