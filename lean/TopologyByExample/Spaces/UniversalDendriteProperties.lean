/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniversalDendriteUniversality
public import TopologyByExample.Spaces.UniversalDendriteOrder
public import TopologyByExample.Theorems.DendritePlanarity
public import TopologyByExample.Theorems.NestedSubcontinua

/-!
# Property profile of the universal dendrite

The actual nondegenerate dendrite has its full countability and connectedness
profile, an actual plane embedding and exact branch-order endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

/-- The actual universal dendrite has an actual closed plane realization. -/
theorem planar : ∃ e : C(Space, ℝ × ℝ), IsClosedEmbedding e :=
  dendriteSpace.exists_plane_embedding

/-- The constructed dendrite has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology Space := by
  let := metrizableSpaceMetric Space
  infer_instance

/-- Distinct points of the constructed dendrite are joined by an arc. -/
theorem arcConnectedSpace : ArcConnectedSpace Space := Peano.arcConnectedSpace

/-- The constructed dendrite is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Space := Peano.locallyArcConnectedSpace

/-- The constructed dendrite is infinite, since it contains the actual initial interval. -/
theorem infinite : Infinite Space := by
  let : Infinite (stage 0).carrier := by
    change Infinite unitInterval
    exact (Set.Icc_infinite (by norm_num : (0 : ℝ) < 1)).to_subtype
  exact Infinite.of_injective (retained 0) (injective_retained 0)

/-- A nondegenerate compact metrizable continuum is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

/-- Every nondegenerate subcontinuum contains an actual branch point. -/
theorem subcontinuum_contains_branch {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) :
    ∃ c ∈ C, ¬DendriteTheory.AtMostTwoPunctureComponents c := by
  obtain ⟨c, hc, hp⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
  exact ⟨c, hc, (branch_iff_retainedPort c).mpr hp⟩

/-- The actual carrier is a nondegenerate dendrite. -/
theorem nondegenerate_dendrite : DendriteSpace Space ∧ Nontrivial Space :=
  ⟨dendriteSpace, inferInstance⟩

/-- The branch set is exactly the countable retained-port set, with infinite component counts. -/
theorem branch_characterization :
    (∀ c : Space, ¬DendriteTheory.AtMostTwoPunctureComponents c ↔ c ∈ retainedPorts) ∧
    retainedPorts.Countable ∧
    ∀ c ∈ retainedPorts, Countable (ConnectedComponents ({c}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) :=
  ⟨branch_iff_retainedPort, countable_retainedPorts, fun c hc ↦
    ⟨countable_components c, (infinite_components_iff_retainedPort c).mpr hc⟩⟩

/-- Each branch point has a finite-boundary neighborhood basis but no uniform finite bound. -/
theorem branch_neighborhood_order (c : Space) (hc : ¬DendriteTheory.AtMostTwoPunctureComponents c) :
    (∀ U : Set Space, IsOpen U → c ∈ U →
      ∃ V : Set Space, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ (frontier V).Finite) ∧
    (∀ n : ℕ, ∃ U : Set Space, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set Space, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V)) :=
  ⟨fun _ hU hcU ↦ finite_boundary_basis c hU hcU, branch_unbounded_boundary_order c hc⟩

end TopologyByExample.UniversalDendriteConstruction
