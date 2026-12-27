/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BanachPowers
public import TopologyByExample.Theorems.Banach.Powers
public import TopologyByExample.Cardinals.MetricProduct

/-!
# Countably infinite powers of arbitrary Banach spaces

At countable density all nonzero separable Fréchet spaces have the same
countably infinite power. At larger density each Banach factor already
absorbs its own countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v} {E : Type w} {F : Type z}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

omit [CompleteSpace E] in
theorem infiniteDimensional_of_not_separable (hs : ¬ SeparableSpace E) :
    ¬ FiniteDimensional ℝ E := by
  intro h
  let := FiniteDimensional.proper ℝ E
  exact hs inferInstance

omit [CompleteSpace E] [CompleteSpace F] [NormedSpace ℝ E] [NormedSpace ℝ F] in
theorem separable_iff_of_lift_density_eq (he : lift.{z} (density E) = lift.{w} (density F)) :
    SeparableSpace E ↔ SeparableSpace F := by
  rw [← density_eq_aleph0_iff, ← density_eq_aleph0_iff, ← lift_inj.{w, z},
    ← lift_inj.{z, w}, lift_aleph0, lift_aleph0, he]

/-- The countably infinite power of a nonzero real Banach space determines
and is determined by its density. -/
theorem banach_nat_power_iff [Nontrivial E] [Nontrivial F] :
    Nonempty ((ℕ → E) ≃ₜ (ℕ → F)) ↔ lift.{z} (density E) = lift.{w} (density F) := by
  refine ⟨fun ⟨e⟩ ↦ lift_density_of_power_homeomorph e, fun he ↦ ?_⟩
  by_cases hs : SeparableSpace E
  · have := (separable_iff_of_lift_density_eq he).mp hs
    exact homeomorph_infinitePowers ℕ
  have hi := infiniteDimensional_of_not_separable hs
  have hj := infiniteDimensional_of_not_separable
    ((separable_iff_of_lift_density_eq he).not.mp hs)
  obtain ⟨e⟩ := (homeomorph_iff_lift_density_eq hi hj).mpr he
  exact ⟨(banach_homeomorph_power hi ℕ).some.trans
    (e.trans (banach_homeomorph_power hj ℕ).some.symm)⟩

end TopologyByExample.Banach
