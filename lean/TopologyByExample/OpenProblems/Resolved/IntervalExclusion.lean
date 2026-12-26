/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Transvections.TransvectionAction
public import TopologyByExample.Theorems.Banach.Transvections.IntervalPowers
public import TopologyByExample.OpenProblems.Resolved.AsplundCounterexample
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
import TopologyByExample.Theorems.Banach.Reflexivity.Separable

/-!
# A reflexively trivial Polish group without the interval homeomorphism group

The transvection group of the Banach space of convergent sequences is
Polish and nontrivial. The Ferri–Galindo obstruction forces reflexive
triviality. Absence of small powers rules out even a continuous injection
from the group of increasing interval homeomorphisms by a homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

namespace TopologyByExample.OpenProblems.Resolved.TransvectionGroups

/-- An embedding arising from a bundled strong action gives reflexive
representability in the operator-subtype formulation. -/
theorem reflexivelyRep_of_strong_action {G V : Type} [Group G] [TopologicalSpace G]
    [NormedAddCommGroup V] [NormedSpace ℝ V] (hV : IsReflexiveBanach V)
    (ρ : StrongLinearAction G V) (he : IsEmbedding (fun g v ↦ ρ.act g v)) :
    IsReflexivelyRep G := by
  have hb (g : G) : Function.Bijective (ρ.act g) := by
    refine ⟨(ρ.act g).injective, fun v ↦ ⟨ρ.act g⁻¹ v, ?_⟩⟩
    rw [← ρ.mul_act, mul_inv_cancel, ρ.one_act]
  let f : G → LinIsoOp V := fun g ↦ ⟨ρ.act g, map_add (ρ.act g), map_smul (ρ.act g),
    hb g, (ρ.act g).norm_map⟩
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.of_comp_iff.mp he
  exact ⟨V, inferInstance, inferInstance, f, hV,
    ⟨hf.continuous, ρ.one_act, ρ.mul_act⟩, hf⟩

/-- The transvection group for convergent real sequences is reflexively trivial. -/
theorem reflexivelyTrivial_transvectionGroup :
    IsReflexivelyTrivial (Heisenberg.transvectionGroup C(OnePoint ℕ, ℝ)) := by
  intro V _ _ π hV hπ
  let ρ : StrongLinearAction (Heisenberg.transvectionGroup C(OnePoint ℕ, ℝ)) V :=
    { act g :=
        { toFun := (π g).val
          map_add' := (π g).property.1
          map_smul' := (π g).property.2.1
          norm_map' := (π g).property.2.2.2 }
      one_act := hπ.2.1
      mul_act := hπ.2.2
      continuous_act v := (continuous_apply v).comp (continuous_subtypeVal.comp hπ.1) }
  exact Heisenberg.trivial_of_no_embedding ρ fun f he ↦
    not_reflexive_convergent (reflexivelyRep_of_strong_action hV f he)

/-- TBE-OP-2404. The transvection group is a nontrivial Polish example
with no topological copy of the group of increasing interval homeomorphisms. -/
theorem op2404 : GlasnerMegrelishviliReflexivelyTrivialPolishWithoutHomeoInterval := by
  let E := C(OnePoint ℕ, ℝ)
  have : PolishSpace E := polish_convergent
  have : SeparableSpace (StrongDual ℝ ℝ) := (isReflexive_hilbert ℝ).separableSpace_dual
  have : SeparableSpace (StrongDual ℝ E) := Convergent.separableSpace_dual
  refine ⟨Heisenberg.transvectionGroup E, inferInstance, inferInstance, inferInstance,
    Heisenberg.polishSpace_transvectionGroup E, Heisenberg.nontrivial_transvectionGroup E,
    reflexivelyTrivial_transvectionGroup, ?_⟩
  rintro H _ _ e _ h₁ hm ⟨f, hf⟩
  exact not_hasNoSmallPowers_interval e h₁ hm
    ((Heisenberg.hasNoSmallPowers_transvectionGroup E).of_injective f hf.continuous hf.injective)

end TopologyByExample.OpenProblems.Resolved.TransvectionGroups
