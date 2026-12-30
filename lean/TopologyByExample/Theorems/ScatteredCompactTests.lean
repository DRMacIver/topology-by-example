/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOpenPermutations
public import TopologyByExample.Theorems.ScottCompactGenerators

/-!
# Compact-open tests on scattered P-spaces

Compact sets have finite generators for the specialisation order, and the
homeomorphism orbits are discrete. Thus compact-open convergence amounts to
eventual pointwise agreement, even without the T₁ hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open OpenProblems.Solutions.CompactOpenPermutations

variable {X : Type*} [TopologicalSpace X] [PSpace X]

local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

/-- On a T₀ P-space, eventual pointwise agreement suffices for compact-open continuity. -/
theorem PSpace.continuous_of_eventually_agrees [T0Space X]
    {Y : Type*} [TopologicalSpace Y] {f : Y → (X ≃ₜ X)}
    (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU h
  obtain ⟨F, hF, hFK, hgen⟩ := PSpace.finite_generators hK
  filter_upwards [(eventually_all_finite hF).mpr (fun x _ ↦ hf y x)] with z hz
  intro x hx
  obtain ⟨a, ha, hax⟩ := hgen x hx
  apply specLE_iff_forall_isOpen.mp (SpecLE.map (f z).continuous hax) U hU
  rw [hz a ha]
  exact h (hFK ha)

/-- No T₁ assumption is needed for the compact-open group theorem on scattered P-spaces. -/
theorem compactOpenHomeoGroup_of_scattered_pSpace [ScatteredSpace X] :
    CompactOpenHomeoGroup X := by
  constructor
  · apply PSpace.continuous_of_eventually_agrees
    rintro ⟨f, g⟩ x
    have h₁ := (continuous_fst.tendsto (f, g)).eventually (eventually_agrees f x)
    have h₂ := (continuous_snd.tendsto (f, g)).eventually (eventually_agrees g (f x))
    filter_upwards [h₁, h₂] with z hz hw
    exact (congrArg z.2 hz).trans hw
  · apply PSpace.continuous_of_eventually_agrees
    intro f x
    filter_upwards [eventually_agrees f (f.symm x)] with g hg
    apply g.symm_apply_eq.mpr
    rw [hg, f.apply_symm_apply]

end TopologyByExample
