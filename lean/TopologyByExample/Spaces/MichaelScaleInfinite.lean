/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleNormal
public import TopologyByExample.Spaces.MichaelScaleMetric
public import TopologyByExample.Spaces.MichaelScaleEmbedding
public import TopologyByExample.Spaces.MichaelScaleObstruction
public import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Normality and Lindelöfness beyond the finite powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open MichaelModification CardinalCharacteristics ScaleSets

namespace Family

variable (A : Family)

/-- Metrizability of the modification is precisely eventual boundedness of
the enumerations. -/
theorem metrizable_iff : MetrizableSpace A.space ↔ IsEventuallyBounded A.members :=
  metric_iff.trans A.gdelta_iff

/-- Baire space detects exactly which of these modifications are metrizable. -/
theorem normal_iff : NormalSpace ((ℕ → ℕ) × A.space) ↔ MetrizableSpace A.space := by
  refine ⟨fun h ↦ A.metrizable_iff.mpr ?_, fun _ ↦ inferInstance⟩
  by_contra hu
  exact A.not_normal hu h

/-- Unbounded enumerations rule out countable compactness. -/
theorem not_countablyCompact (hu : IsUnbounded A.members) : ¬CountablyCompactSpace A.space := by
  intro h
  have : SubmetrizableSpace A.space := submetrizable
  exact hu (A.metrizable_iff.mp metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace)

/-- No infinite power is normal if the enumerations are unbounded. -/
theorem power_not_normal (hu : IsUnbounded A.members) (I : Type*) [Infinite I] :
    ¬NormalSpace (I → A.space) := by
  intro h
  have : T2Space A.space := hausdorff
  obtain ⟨f, hf⟩ := closed_baire I (A.not_countablyCompact hu)
  exact A.not_normal hu hf.normalSpace

/-- The countable power is normal exactly in the metrizable case. -/
theorem countable_power_normal_iff :
    NormalSpace (ℕ → A.space) ↔ IsEventuallyBounded A.members := by
  refine ⟨fun h ↦ Classical.byContradiction fun hu ↦ A.power_not_normal hu ℕ h, fun h ↦ ?_⟩
  have := A.metrizable_iff.mpr h
  infer_instance

/-- An uncountable Michael family has non-Lindelöf product with Baire space. -/
theorem product_not_lindelof (hu : ¬A.members.Countable) :
    ¬LindelofSpace ((ℕ → ℕ) × A.space) := by
  intro h
  have hc := A.countable_dominated (f := id)
    (fun n k ↦ (isOpen_discrete (Set.Iic k)).preimage (show Continuous
        (fun g : ℕ → ℕ ↦ g n) from continuous_apply n))
  apply hu
  refine Set.Countable.mono ?_ hc
  exact fun f hf ↦ ⟨hf, f, fun _ ↦ le_rfl⟩

/-- Thus no uncountable family of isolated enumerations is productively Lindelöf. -/
theorem not_productive (hu : ¬A.members.Countable) : ¬ProductivelyLindelof A.space := by
  intro h
  have : LindelofSpace (A.space × (ℕ → ℕ)) := h.prod_lindelof
  exact A.product_not_lindelof hu (LindelofSpace.of_continuous_surjective
    continuous_swap (Homeomorph.prodComm A.space (ℕ → ℕ)).surjective)

/-- No infinite power with uncountably many isolated enumerations is Lindelöf. -/
theorem power_not_lindelof (ha : ¬A.members.Countable) (I : Type*) [Infinite I] :
    ¬LindelofSpace (I → A.space) := by
  intro h
  have : T2Space A.space := hausdorff
  have hl : LindelofSpace A.space := LindelofSpace.of_continuous_surjective
    (continuous_apply (Classical.arbitrary I)) (fun p ↦ ⟨fun _ ↦ p, rfl⟩)
  have hu : IsUnbounded A.members := by
    rintro ⟨g, hg⟩
    apply ha
    refine Set.Countable.mono ?_ (countable_of_eventual hl g)
    exact fun f hf ↦ ⟨hf, hg f hf⟩
  obtain ⟨f, hf⟩ := closed_baire I (A.not_countablyCompact hu)
  exact A.product_not_lindelof ha
    ⟨hf.isLindelof_preimage isLindelof_univ⟩

end Family

end TopologyByExample.MichaelScale
