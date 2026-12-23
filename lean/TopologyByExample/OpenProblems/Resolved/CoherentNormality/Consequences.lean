/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.CoherentNormality.Certificates
public import TopologyByExample.OpenProblems.Resolved.CoherentNormality.Paracompact

/-!
# Topological consequences of the colouring principle and the separation principle

One hypothesis which is consistent with ZFC implies that every completely normal Corson compact
space is hereditarily paracompact, that every normal first countable `T₁` space is
`ℵ₁`-collectionwise Hausdorff, and that every normal, locally compact, metalindelöf Hausdorff space
is paracompact.

The implications are theorems about the ambient universe, and the certificate concerns the
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CoherentNormality

open OpenProblems

/-- The two principles give the paracompactness of completely normal Corson compact spaces, the
`ℵ₁`-collectionwise Hausdorff property of normal first countable spaces, and the paracompactness of
normal, locally compact, metalindelöf spaces. -/
theorem consequences (h : ColouringPrinciple ∧ SeparationPrinciple) :
    UniverseProperty.Hp ∧ UniverseProperty.F ∧ ∀ (X : Type) [TopologicalSpace X] [NormalSpace X]
      [LocallyCompactSpace X] [T2Space X], IsMetaLindelof X → ParacompactSpace X :=
  ⟨h.1.hp, h.2.f, fun X _ _ _ _ ↦ h.1.paracompactSpace X⟩

/-- **A consistent hypothesis with both properties.** Some hypothesis which is consistent with ZFC
implies that both properties hold, that `𝔠 = 2^ℵ₁ = ℵ₂` and that there is no Souslin tree. -/
theorem exists_consistent_hp_f : ∃ H : Prop, Nonempty (Forcing.ConsistentWithZFC H) ∧
    (H → UniverseProperty.Hp ∧ UniverseProperty.F ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 =
        Cardinal.continuum ∧ ¬ SuslinLine.ExistsBinarySouslinTree) :=
  ⟨_, ⟨Forcing.CoherentNormality.jointHypothesesConsistentWithZFC⟩, fun h ↦
    ⟨h.1.1.hp, h.1.2.f, h.2.1.1, h.2.1.2, h.2.2.2.2.2.2⟩⟩

end TopologyByExample.CoherentNormality
