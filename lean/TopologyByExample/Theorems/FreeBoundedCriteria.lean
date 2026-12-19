/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeBoundedCategory

/-!
# Discreteness criteria for free topological groups

For each of the two free groups, metrizability is equivalent to discreteness
of the space of generators. When continuous real functions separate the
generators, first countability, local compactness, the Baire property and
second category also characterise this case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace MarkovFree

/-- Consequences of the two alternatives for free topological groups on `X`. -/
structure DiscretenessCriteria (X G : Type*) [TopologicalSpace X] [TopologicalSpace G] : Prop where
  /-- Discrete generators give a discrete group. -/
  discrete : DiscreteTopology X → DiscreteTopology G
  /-- A metrizable group forces discrete generators. -/
  discrete_of_metrizable : MetrizableSpace G → DiscreteTopology X
  /-- The obstructions in the nondiscrete case. -/
  nondiscrete : FunctionallyHausdorffSpace X → ¬ DiscreteTopology X →
    IsMeagre (univ : Set G) ∧ NowhereLocallyCompactSpace G ∧ ¬ FirstCountableTopology G

variable {X G : Type*} [TopologicalSpace X] [TopologicalSpace G]

namespace DiscretenessCriteria

/-- Discreteness of the group is equivalent to discreteness of the generators. -/
theorem discrete_iff (h : DiscretenessCriteria X G) :
    DiscreteTopology G ↔ DiscreteTopology X :=
  ⟨fun _ ↦ h.discrete_of_metrizable inferInstance, h.discrete⟩

/-- Metrizability of the group is equivalent to discreteness of the generators. -/
theorem metrizable_iff (h : DiscretenessCriteria X G) :
    MetrizableSpace G ↔ DiscreteTopology X :=
  ⟨h.discrete_of_metrizable, fun hd ↦ by have := h.discrete hd; infer_instance⟩

variable [FunctionallyHausdorffSpace X]

/-- First countability of the group is equivalent to discreteness of the generators. -/
theorem firstCountable_iff (h : DiscretenessCriteria X G) :
    FirstCountableTopology G ↔ DiscreteTopology X := by
  constructor
  · intro hc
    by_contra hd
    exact (h.nondiscrete inferInstance hd).2.2 hc
  intro hd
  have := h.discrete hd
  infer_instance

variable [Nonempty G]

/-- Local compactness of the group is equivalent to discreteness of the generators. -/
theorem locallyCompact_iff (h : DiscretenessCriteria X G) :
    LocallyCompactSpace G ↔ DiscreteTopology X := by
  constructor
  · intro hc
    by_contra hd
    obtain ⟨g⟩ := (inferInstance : Nonempty G)
    obtain ⟨K, hk, hg⟩ := exists_compact_mem_nhds g
    have h' : g ∈ interior K := mem_interior_iff_mem_nhds.mpr hg
    rw [(h.nondiscrete inferInstance hd).2.1.out K hk] at h'
    exact h'
  intro hd
  have := h.discrete hd
  infer_instance

/-- A nonmeagre group has discrete generators, and conversely. -/
theorem secondCategory_iff (h : DiscretenessCriteria X G) :
    ¬ IsMeagre (univ : Set G) ↔ DiscreteTopology X := by
  constructor
  · intro hm
    by_contra hd
    exact hm (h.nondiscrete inferInstance hd).1
  intro hd
  have := h.discrete hd
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty

/-- The group is Baire precisely for discrete generators. -/
theorem baire_iff (h : DiscretenessCriteria X G) :
    BaireSpace G ↔ DiscreteTopology X := by
  constructor
  · intro hb
    exact h.secondCategory_iff.mp (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)
  intro hd
  have := h.discrete hd
  infer_instance

/-- The group is nowhere locally compact precisely for nondiscrete generators. -/
theorem nowhereLocallyCompact_iff (h : DiscretenessCriteria X G) :
    NowhereLocallyCompactSpace G ↔ ¬ DiscreteTopology X := by
  refine ⟨fun hn hd ↦ ?_, fun hd ↦ (h.nondiscrete inferInstance hd).2.1⟩
  obtain ⟨g⟩ := (inferInstance : Nonempty G)
  have := h.discrete hd
  have h' := hn.out {g} isCompact_singleton
  rw [interior_eq_iff_isOpen.mpr (isOpen_discrete _)] at h'
  exact (singleton_nonempty g).ne_empty h'

end DiscretenessCriteria

/-- The criteria follow from a continuous injection of the generators, continuous
abelianisation, and discreteness over discrete generators. -/
theorem discretenessCriteria [Group G] [IsTopologicalGroup G] {i : X → G}
    {π : G →* FreeAbelianTopGroup X} (hi : Continuous i) (hj : Function.Injective i)
    (hp : Continuous π) (he : ∀ x, π (i x) = FreeAbelianTopGroup.ι x)
    (hd : DiscreteTopology X → DiscreteTopology G) : DiscretenessCriteria X G where
  discrete := hd
  discrete_of_metrizable hm := by
    have := FunctionallyHausdorffSpace.of_injective_continuous hj hi
    by_contra hn
    exact (obstruction_of_abelianization hi hp he hn).2.2 inferInstance
  nondiscrete _ := obstruction_of_abelianization hi hp he

end MarkovFree

variable (X : Type*) [TopologicalSpace X]

/-- Local and category criteria for the free topological group. -/
theorem FreeTopGroup.discretenessCriteria : MarkovFree.DiscretenessCriteria X (FreeTopGroup X) := by
  apply MarkovFree.discretenessCriteria continuous_ι ι_injective continuous_abelianization
    abelianization_ι
  intro h
  constructor
  apply eq_bot_iff.mpr
  let t : TopologicalSpace (FreeTopGroup X) := ⊥
  have : DiscreteTopology (FreeTopGroup X) := ⟨rfl⟩
  exact le_of_continuous_ι (t := t) inferInstance continuous_of_discreteTopology

/-- Local and category criteria for the free abelian topological group. -/
theorem FreeAbelianTopGroup.discretenessCriteria :
    MarkovFree.DiscretenessCriteria X (FreeAbelianTopGroup X) := by
  apply MarkovFree.discretenessCriteria (π := MonoidHom.id _) continuous_ι ι_injective
    continuous_id (fun _ ↦ rfl)
  intro h
  constructor
  apply eq_bot_iff.mpr
  let t : TopologicalSpace (FreeAbelianTopGroup X) := ⊥
  have : DiscreteTopology (FreeAbelianTopGroup X) := ⟨rfl⟩
  exact le_of_continuous_ι (t := t) inferInstance continuous_of_discreteTopology

end TopologyByExample
