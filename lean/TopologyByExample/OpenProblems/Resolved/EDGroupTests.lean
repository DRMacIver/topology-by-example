/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Resolved.Helpers.HomogeneousED
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.TinyBundle003
import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Tests for the existence of a nondiscrete Hausdorff extremally disconnected group

The mined questions allow non-Hausdorff groups. Passing to the Kolmogorov quotient
retains extremal disconnectedness. If the quotient were discrete, each of the six
test properties would hold in the original group. Conversely, each test forces
a Hausdorff extremally disconnected group to be discrete. The compactness tests
use Lucas Wiman's formalization of Reznichenko's theorem in HomogeneousED.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.EDGroupTests

open FrontierMined SetTheoreticFlagship KolmogorovQuotient Solutions.HomogeneousED

private theorem test (P : ∀ X : Type, [TopologicalSpace X] → Prop)
    (lift : ∀ (X : Type) [TopologicalSpace X] [DiscreteTopology (SeparationQuotient X)], P X)
    (detect : ∀ (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
      [T2Space G] [ExtremallyDisconnected G], P G → DiscreteTopology G) :
    (∃ (X : Type) (_ : TopologicalSpace X), AdmitsTopologicalGroupStructure X ∧
      ExtremallyDisconnected X ∧ ¬ P X) ↔ ArhangelskiiExtremallyDisconnectedGroup := by
  constructor
  · rintro ⟨X, _, ⟨grp, hg⟩, he, hn⟩
    exact ⟨SeparationQuotient X, inferInstance, inferInstance, inferInstance, inferInstance,
      extremallyDisconnected_iff.mpr he, fun _ ↦ hn (lift X)⟩
  rintro ⟨G, g, _, hg, _, _, hn⟩
  exact ⟨G, inferInstance, ⟨g, hg⟩, inferInstance, fun h ↦ hn (detect G h)⟩

private theorem discrete_of_seq (G : Type) [TopologicalSpace G] [T2Space G]
    [ExtremallyDisconnected G] [SequentialSpace G] : DiscreteTopology G := by
  have : SequentiallyDiscreteSpace G := SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

/-- TBE-OP-7827. A locally connected totally disconnected space is discrete. -/
public theorem op7827 : Curated100Frontier7827 ↔ ArhangelskiiExtremallyDisconnectedGroup :=
  test LocallyConnectedSpace
    (fun _ _ _ ↦ KolmogorovQuotient.locallyConnectedSpace_iff.mp inferInstance)
    (fun _ _ _ _ _ _ _ ↦ discreteTopology_of_locallyConnectedSpace)

/-- TBE-OP-8903. A compact neighbourhood is finite by Reznichenko's theorem. -/
public theorem op8903 : Curated100Frontier8903 ↔ ArhangelskiiExtremallyDisconnectedGroup := by
  apply test LocallyCompactSpace (fun _ _ _ ↦ locallyCompactSpace_iff.mp inferInstance)
  intro G _ _ _ _ _ _
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact isOpen_singleton_of_finite_mem_nhds x hx
    (finite_of_isCompact_of_continuous_mul_left (fun g ↦ continuous_const_mul g) hk)

/-- TBE-OP-8968. A σ-locally finite base implies first countability. -/
public theorem op8968 : Curated100Frontier8968 ↔ ArhangelskiiExtremallyDisconnectedGroup :=
  test SigmaLocallyFiniteBase
    (fun _ _ _ ↦ sigmaLocallyFiniteBase_iff.mp sigmaLocallyFiniteBase_of_pseudoMetrizableSpace)
    (fun G _ _ _ _ _ _ ↦ discrete_of_seq G)

/-- TBE-OP-9146. Fréchet–Urysohn spaces are sequential. -/
public theorem op9146 : Curated100Frontier9146 ↔ ArhangelskiiExtremallyDisconnectedGroup :=
  test FrechetUrysohnSpace (fun _ _ _ ↦ frechetUrysohnSpace_iff.mp inferInstance)
    (fun G _ _ _ _ _ _ ↦ discrete_of_seq G)

/-- TBE-OP-9292. Sequences detect discreteness in a sequential space. -/
public theorem op9292 : Curated100Frontier9292 ↔ ArhangelskiiExtremallyDisconnectedGroup :=
  test SequentialSpace (fun _ _ _ ↦ sequentialSpace_iff.mp inferInstance)
    (fun G _ _ _ _ _ _ ↦ discrete_of_seq G)

/-- TBE-OP-9365. First countability implies sequentiality. -/
public theorem op9365 : Curated100Frontier9365 ↔ ArhangelskiiExtremallyDisconnectedGroup :=
  test FirstCountableTopology (fun _ _ _ ↦ firstCountableTopology_iff.mp inferInstance)
    (fun G _ _ _ _ _ _ ↦ discrete_of_seq G)

/-- TBE-OP-8967. A compact Hausdorff subspace still embeds in the Kolmogorov quotient. -/
public theorem op8967 : ¬ Curated100Frontier8967 := by
  rintro ⟨X, _, ⟨grp, hg⟩, ⟨f, hf⟩, he⟩
  have : ExtremallyDisconnected (SeparationQuotient X) := extremallyDisconnected_iff.mpr he
  have hi := SeparationQuotient.isInducing_mk.comp hf.isInducing
  have hfin := finite_of_isCompact_of_continuous_mul_left (fun g ↦ continuous_const_mul g)
    (isCompact_range hi.continuous)
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  exact Set.infinite_range_of_injective hi.injective hfin

end TopologyByExample.OpenProblems.Resolved.EDGroupTests
