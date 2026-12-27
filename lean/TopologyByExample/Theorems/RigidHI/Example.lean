/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Dimension
public import TopologyByExample.Theorems.RigidHI.Nested
public import TopologyByExample.Theorems.RigidHI.PureContinuum
public import TopologyByExample.Theorems.RigidHI.Rigidity
import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# A rigid two-dimensional hereditarily indecomposable continuum

Condense a pure two-dimensional continuum at marked points of
the pseudo-arc. The finite patterns of marks enforce rigidity.
The same construction works in every dimension for which such
a pure continuum is supplied.

See J. Krzempek and E. Pol, *The non-existence of common models
for some classes of higher-dimensional hereditarily indecomposable
continua*, §§2–3, for the condensation method. Here group sizes
distinguish composants, so the construction uses a single type of
exceptional fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

/-- Every pure hereditarily indecomposable metric continuum occurs
as a closed subspace of a rigid one with the same covering dimension. -/
theorem rigid_extension {C : Type} [TopologicalSpace C] [CompactSpace C]
    [MetrizableSpace C] [ConnectedSpace C] (hc : Pure C) (hn : HasNestedSubcontinua C) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ConnectedSpace X ∧ HasNestedSubcontinua X ∧ (∃ f : C → X, IsClosedEmbedding f) ∧
      (∀ n, CoveringDimLe X n ↔ CoveringDimLe C n) ∧ (∀ h : X ≃ₜ X, ∀ x, h x = x) := by
  have hp := PseudoArcConstruction.hasNestedSubcontinua
  have hb := PolishSpaces.pseudoArc_dimAtMostOne.out
  obtain ⟨a, hi, ha⟩ := pattern_exists hp.indecomposable
  obtain ⟨D, he⟩ := Condensation.exists_of_marks (C := C) a hi
  subst a
  let i : Index := ⟨0, 0⟩
  refine ⟨D.Space, inferInstance, D.surjective.nontrivial, inferInstance, inferInstance,
    inferInstance, D.nested hp hn, ⟨D.mark i, D.mark_embedding i⟩, ?_, D.rigid ha hb hc⟩
  intro n
  refine ⟨D.lower i, fun h ↦ D.dimension (hb.mono ?_) h⟩
  exact le_of_not_gt fun e ↦ hc.not_low (h.mono e.le)

/-- There exists a rigid hereditarily indecomposable metric continuum
of covering dimension exactly two. -/
theorem rigid_two :
    ∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ConnectedSpace X ∧ HasNestedSubcontinua X ∧ CoveringDimLe X 2 ∧ ¬CoveringDimLe X 1 ∧
      (∀ h : X ≃ₜ X, ∀ x, h x = x) := by
  obtain ⟨C, t, hk, hm, he, hn, hd, hp⟩ := pure_continuum
  obtain ⟨X, u, ht, hk', hm', he', hn', -, hf, hr⟩ := rigid_extension hp hn
  exact ⟨X, u, ht, hk', hm', he', hn', (hf 2).mpr hd, fun h ↦ hp.not_low ((hf 1).mp h), hr⟩

end TopologyByExample.RigidHI
