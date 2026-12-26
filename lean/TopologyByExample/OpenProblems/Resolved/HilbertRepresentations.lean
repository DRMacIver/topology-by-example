/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
import TopologyByExample.Theorems.Banach.Reflexivity.ComplexificationMap
import TopologyByExample.Theorems.Banach.Reflexivity.Separable
import TopologyByExample.Theorems.Banach.Asplund.StrongEmbedding
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# Representation classes of topological groups

Complexification and restriction to real scalars identify unitary
representability with real Hilbert representability. Every such group
is reflexively representable, and every reflexively representable
group is Asplund representable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology
open TopologyByExample.Banach
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A unitary representation embedding is a real Hilbert representation embedding
after restriction of scalars. -/
theorem hilbertRep_of_unitary (h : IsUnitarilyRep G) :
    RecentProgress3Part2.IsHilbertRepresentable G := by
  obtain ⟨H, hH, hC, π, hc, ⟨_, h₁, hm⟩, he⟩ := h
  let := InnerProductSpace.rclikeToReal ℂ H
  let ρ : G → LinIsoOp H := fun g ↦
    ⟨(π g).val, (π g).property.1, fun c x ↦ (π g).property.2.1 c x, (π g).property.2.2⟩
  have he' := IsEmbedding.subtypeVal.comp he
  have hi : IsEmbedding ρ :=
    IsEmbedding.subtypeVal.of_comp_iff.mp he'
  exact ⟨H, hH, inferInstance, _, ⟨hc, parallelogram_law_with_norm ℂ⟩,
    (sot_iff ρ).mpr ⟨⟨hi.continuous, h₁, hm⟩, hi⟩⟩

/-- A real Hilbert representation embedding complexifies to a unitary one. -/
theorem unitary_of_hilbertRep (h : RecentProgress3Part2.IsHilbertRepresentable G) :
    IsUnitarilyRep G := by
  obtain ⟨H, hH, hR, π, ⟨hc, hp⟩, ⟨hπ, h₁, hm, hcont⟩, he⟩ := h
  let := InnerProductSpace.ofNorm ℝ (E := H) (by simpa only [sq] using hp)
  let D (g : G) : H →ₗᵢ[ℝ] H :=
    { toFun := π g
      map_add' := (hπ g).1
      map_smul' := (hπ g).2.1
      norm_map' := (hπ g).2.2.1 }
  have hi := (isEmbedding_iff_finite_tests h₁ hm (fun g ↦ (D g).isometry) hcont).mpr he
  let L (g : G) := HilbertComplexification.liftIsometry (D g)
  let ρ : G → UnitaryOp (HilbertComplexification H) := fun g ↦
    ⟨L g, map_add _, map_smul _,
      ⟨(L g).injective, HilbertComplexification.surjective_map (hπ g).2.2.2.2⟩, (L g).norm_map⟩
  have hρ : IsEmbedding ρ := IsEmbedding.subtypeVal.of_comp_iff.mp
    (HilbertComplexification.isEmbedding_map.comp hi)
  refine ⟨HilbertComplexification H, inferInstance, inferInstance, ρ, inferInstance,
    ⟨hρ.continuous, ?_, ?_⟩, hρ⟩
  · intro z
    exact HilbertComplexification.ext (h₁ _) (h₁ _)
  · intro a b z
    exact HilbertComplexification.ext (hm a b _) (hm a b _)

/-- Real Hilbert and complex unitary representability are equivalent. -/
theorem hilbertRepresentable_iff :
    RecentProgress3Part2.IsHilbertRepresentable G ↔ IsUnitarilyRep G :=
  ⟨unitary_of_hilbertRep, hilbertRep_of_unitary⟩

omit [IsTopologicalGroup G] in
/-- Reflexivity of real Hilbert spaces gives reflexive representability. -/
theorem reflexivelyRepresentable_of_hilbert (h : RecentProgress3Part2.IsHilbertRepresentable G) :
    RecentProgress3Part2.IsReflexivelyRepresentable G := by
  obtain ⟨H, hH, hR, π, ⟨hc, hp⟩, hπ⟩ := h
  let := InnerProductSpace.ofNorm ℝ (E := H) (by simpa only [sq] using hp)
  exact ⟨H, hH, hR, π, ⟨hc, isReflexive_iff_forall_exists.mp (isReflexive_hilbert H)⟩, hπ⟩

/-- Unitarily representable groups are reflexively representable. -/
theorem reflexivelyRep_of_unitary (h : IsUnitarilyRep G) : IsReflexivelyRep G :=
  reflexivelyRepresentable_iff.mp (reflexivelyRepresentable_of_hilbert (hilbertRep_of_unitary h))

omit [IsTopologicalGroup G] in
/-- Reflexively representable groups are Asplund representable. -/
theorem asplundRep_of_reflexive (h : IsReflexivelyRep G) : IsAsplundRep G := by
  obtain ⟨V, hV, hR, π, ⟨hc, hr⟩, hπ⟩ := h
  exact ⟨V, hV, hR, π, ⟨hc, (isReflexive_iff_forall_exists.mpr hr).isAsplund⟩, hπ⟩

/-- The same implication for the strong operator formulation with finite tests. -/
theorem asplundRepresentable_of_reflexive (h : RecentProgress3Part2.IsReflexivelyRepresentable G) :
    RecentProgress3Part2.IsAsplundRepresentable G :=
  asplundRepresentable_iff.mpr (asplundRep_of_reflexive (reflexivelyRepresentable_iff.mp h))

end TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
