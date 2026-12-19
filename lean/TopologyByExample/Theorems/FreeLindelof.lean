/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeLindelofWords
public import TopologyByExample.Theorems.FreeLindelofReflection
public import TopologyByExample.Theorems.MarkovFree
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Lindelöf free topological groups and countable tightness

Both the Markov group and its abelian counterpart are Lindelöf precisely
when the completely regular generator space has Lindelöf finite powers.
Equivalently, its real pointwise function space has countable tightness.
The signed word representation also gives σ-compactness for either group
on a σ-compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Multiplicative

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X]

namespace FreeTopGroup

/-- The free topological group carries its group structure on every domain. -/
theorem groupable : AdmitsTopologicalGroupStructure (FreeTopGroup X) :=
  ⟨inferInstance, inferInstance⟩

/-- A Tychonoff generator space gives a Hausdorff group. -/
theorem hausdorff (h : CompletelyRegularSpace X ∧ T2Space X) : T2Space (FreeTopGroup X) := by
  let := h.1
  let := h.2
  have : T35Space X := {}
  infer_instance

/-- The free group on an ω-Lindelöf space is Lindelöf. -/
theorem lindelof_of_omega (h : CountableSubcover .omega X) : LindelofSpace (FreeTopGroup X) :=
  MarkovFree.lindelof_of_lindelof_fin closure_range_ι continuous_ι
    (countableSubcover_omega_iff_lindelof_fin.mp h)

/-- On a completely regular space the free group reflects ω-Lindelöfness. -/
theorem omega_of_lindelof (hx : CompletelyRegularSpace X) (h : LindelofSpace (FreeTopGroup X)) :
    CountableSubcover .omega X := by
  refine MarkovFree.omega_of_lindelof closure_range_ι ?_ h
  intro f hf
  refine ⟨lift (ofAdd ∘ f), continuous_lift (continuous_ofAdd.comp hf), fun x ↦ ?_⟩
  rw [lift_ι]
  rfl

/-- The ω-cover criterion for Lindelöfness of the free topological group. -/
theorem lindelof_iff_omega [CompletelyRegularSpace X] :
    LindelofSpace (FreeTopGroup X) ↔ CountableSubcover .omega X :=
  ⟨omega_of_lindelof inferInstance, lindelof_of_omega⟩

/-- The free group is Lindelöf exactly when all finite powers are. -/
theorem lindelof_iff_lindelof_fin [CompletelyRegularSpace X] :
    LindelofSpace (FreeTopGroup X) ↔ ∀ n : ℕ, LindelofSpace (Fin n → X) :=
  lindelof_iff_omega.trans countableSubcover_omega_iff_lindelof_fin

/-- The pointwise tightness criterion for the free topological group. -/
theorem lindelof_iff_countablyTight [CompletelyRegularSpace X] :
    LindelofSpace (FreeTopGroup X) ↔ CountablyTightSpace (PointwiseFunctionSpace X ℝ) :=
  lindelof_iff_lindelof_fin.trans PointwiseFunctionSpace.countablyTight_iff_lindelof_fin.symm


/-- The free group on a σ-compact space is σ-compact. -/
theorem sigmaCompact (h : SigmaCompactSpace X) : SigmaCompactSpace (FreeTopGroup X) :=
  MarkovFree.sigmaCompact_of_sigmaCompact closure_range_ι continuous_ι h

/-- A closed embedding of the generators reflects σ-compactness. -/
theorem sigmaCompact_of_group (hx : CompletelyRegularSpace X ∧ T2Space X)
    (h : SigmaCompactSpace (FreeTopGroup X)) : SigmaCompactSpace X := by
  let := hx.1
  let := hx.2
  have : T35Space X := {}
  exact isClosedEmbedding_ι.sigmaCompactSpace

/-- The σ-compactness criterion for the free topological group. -/
theorem sigmaCompact_iff [T35Space X] :
    SigmaCompactSpace (FreeTopGroup X) ↔ SigmaCompactSpace X :=
  ⟨sigmaCompact_of_group ⟨inferInstance, inferInstance⟩, sigmaCompact⟩

end FreeTopGroup

namespace FreeAbelianTopGroup

/-- The free abelian topological group carries its group structure on every domain. -/
theorem groupable : AdmitsTopologicalGroupStructure (FreeAbelianTopGroup X) :=
  ⟨inferInstance, inferInstance⟩

/-- A Tychonoff generator space gives a Hausdorff abelian group. -/
theorem hausdorff (h : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space (FreeAbelianTopGroup X) := by
  let := h.1
  let := h.2
  have : T35Space X := {}
  infer_instance

/-- The free abelian group on an ω-Lindelöf space is Lindelöf. -/
theorem lindelof_of_omega (h : CountableSubcover .omega X) :
    LindelofSpace (FreeAbelianTopGroup X) :=
  MarkovFree.lindelof_of_lindelof_fin closure_range_ι continuous_ι
    (countableSubcover_omega_iff_lindelof_fin.mp h)

/-- A Lindelöf free abelian group gives an ω-Lindelöf completely regular domain. -/
theorem omega_of_lindelof (hx : CompletelyRegularSpace X)
    (h : LindelofSpace (FreeAbelianTopGroup X)) : CountableSubcover .omega X := by
  refine MarkovFree.omega_of_lindelof closure_range_ι ?_ h
  intro f hf
  refine ⟨lift (ofAdd ∘ f), continuous_lift (continuous_ofAdd.comp hf), fun x ↦ ?_⟩
  rw [lift_ι]
  rfl

/-- The ω-cover criterion for the free abelian topological group. -/
theorem lindelof_iff_omega [CompletelyRegularSpace X] :
    LindelofSpace (FreeAbelianTopGroup X) ↔ CountableSubcover .omega X :=
  ⟨omega_of_lindelof inferInstance, lindelof_of_omega⟩


/-- The free abelian group is Lindelöf exactly when all finite powers are. -/
theorem lindelof_iff_lindelof_fin [CompletelyRegularSpace X] :
    LindelofSpace (FreeAbelianTopGroup X) ↔ ∀ n : ℕ, LindelofSpace (Fin n → X) :=
  lindelof_iff_omega.trans countableSubcover_omega_iff_lindelof_fin

/-- The pointwise tightness criterion for the free abelian topological group. -/
theorem lindelof_iff_countablyTight [CompletelyRegularSpace X] :
    LindelofSpace (FreeAbelianTopGroup X) ↔ CountablyTightSpace (PointwiseFunctionSpace X ℝ) :=
  lindelof_iff_lindelof_fin.trans PointwiseFunctionSpace.countablyTight_iff_lindelof_fin.symm

/-- The free abelian group on a σ-compact space is σ-compact. -/
theorem sigmaCompact (h : SigmaCompactSpace X) : SigmaCompactSpace (FreeAbelianTopGroup X) :=
  MarkovFree.sigmaCompact_of_sigmaCompact closure_range_ι continuous_ι h

/-- A closed embedding of the generators reflects σ-compactness. -/
theorem sigmaCompact_of_group (hx : CompletelyRegularSpace X ∧ T2Space X)
    (h : SigmaCompactSpace (FreeAbelianTopGroup X)) : SigmaCompactSpace X := by
  let := hx.1
  let := hx.2
  have : T35Space X := {}
  exact isClosedEmbedding_ι.sigmaCompactSpace

/-- The σ-compactness criterion for the free abelian topological group. -/
theorem sigmaCompact_iff [T35Space X] :
    SigmaCompactSpace (FreeAbelianTopGroup X) ↔ SigmaCompactSpace X :=
  ⟨sigmaCompact_of_group ⟨inferInstance, inferInstance⟩, sigmaCompact⟩

end FreeAbelianTopGroup

/-- Lindelöfness of either free group and countable tightness of the real
pointwise function space have the same finite-power criterion. -/
theorem MarkovFree.lindelof_groups_and_pointwise [CompletelyRegularSpace X] :
    (LindelofSpace (FreeTopGroup X) ↔ ∀ n : ℕ, LindelofSpace (Fin n → X)) ∧
    (LindelofSpace (FreeTopGroup X) ↔ LindelofSpace (FreeAbelianTopGroup X)) ∧
    (LindelofSpace (FreeTopGroup X) ↔ CountablyTightSpace (PointwiseFunctionSpace X ℝ)) :=
  ⟨FreeTopGroup.lindelof_iff_lindelof_fin,
    FreeTopGroup.lindelof_iff_omega.trans FreeAbelianTopGroup.lindelof_iff_omega.symm,
    FreeTopGroup.lindelof_iff_countablyTight⟩

end TopologyByExample
