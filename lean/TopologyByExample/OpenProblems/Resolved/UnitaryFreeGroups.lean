/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FreeGroup.Representable
public import TopologyByExample.OpenProblems.Resolved.FreeGroupRepresentations

/-!
# Hilbert and reflexive representations of the free group on a compact space

For TBE-OP-1445 use continuous sections of quotients of strong unitary
subgroups to lift local tests for the free group. Pass to the compact
metrizable and reflexive forms by the existing implications.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology
open TopologyByExample.Banach
open scoped TopologyByExample.Banach.Oscillation.Strong
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
open TopologyByExample.OpenProblems.Resolved.FreeGroupRepresentations

namespace TopologyByExample.OpenProblems.Resolved.UnitaryFreeGroups

/-- Convert a strong unitary group embedding to the pointwise operator subtype. -/
theorem unitary {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] [CompleteSpace E] (π : G →* (E ≃ₗᵢ[ℂ] E)) (he : IsEmbedding π) :
    IsUnitarilyRep G := by
  let f : G → UnitaryOp E := fun g ↦
    ⟨π g, map_add (π g), fun c x ↦ map_smul (π g) c x, (π g).bijective, (π g).norm_map⟩
  have hf : IsEmbedding f :=
    IsEmbedding.subtypeVal.of_comp_iff.mp (Oscillation.Strong.evaluation_embedding.comp he)
  refine ⟨E, inferInstance, inferInstance, f, inferInstance, ⟨hf.continuous, ?_, ?_⟩, hf⟩
  · intro x
    change π 1 x = x
    simp
  intro g k x
  change π (g * k) x = π g (π k x)
  rw [map_mul]
  rfl

/-- TBE-OP-1445. The free topological group of a compact Hausdorff space
embeds in a strong unitary group. -/
theorem op1445 : PestovFreeTopGroupCompactHilbertRep := by
  intro X G _ _ _ hc _ h
  obtain ⟨ι, ht, hs, hi, hu⟩ := free_iff.mp h
  obtain ⟨H, _, _, _, π, he⟩ := Markov.exists_embedding_of_compact hi.continuous
    (Markov.generated hi.continuous hu) hu
  exact hilbertRep_of_unitary (unitary π he)

/-- TBE-OP-0675. The result applies to compact metrizable generators. -/
theorem op0675 : PestovFreeTopGroupCompactMetricUnitarilyRepresentable :=
  op1445_implies_op0675 op1445

/-- TBE-OP-2298. Hilbert spaces are reflexive. -/
theorem op2298 : GlasnerMegrelishviliFreeTopGroupCompactReflexiveRep :=
  op1445_implies_op2298 op1445

end TopologyByExample.OpenProblems.Resolved.UnitaryFreeGroups
