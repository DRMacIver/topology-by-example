/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeAction
public import TopologyByExample.OpenProblems.Resolved.AsplundCounterexample
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
import TopologyByExample.Theorems.Banach.Reflexivity.Separable

/-!
# Reflexive triviality of the homeomorphism group of the Hilbert cube

Any nontrivial representation embeds the additive group of convergent
sequences in the strong operator topology. This contradicts the Ferri–Galindo
obstruction for the closed subgroup of sequences tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.Banach.HomeomorphismGroup
open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

namespace TopologyByExample.OpenProblems.Resolved.HilbertCubeGroup

attribute [local instance] homeomorphTopology

/-- TBE-OP-1879. All reflexive representations of the homeomorphism group
of the Hilbert cube are trivial. -/
theorem op1879 : GlasnerMegrelishviliHomeoHilbertCubeReflexivelyTrivial := by
  intro V _ _ π hV hiso h₁ hm hc g v
  by_contra hne
  have hi (a : Cube ≃ₜ Cube) : Isometry (π a) := by
    let L : V →ₗ[ℝ] V :=
      { toFun := π a
        map_add' := (hiso a).1
        map_smul' := (hiso a).2.1 }
    refine Isometry.of_dist_eq fun x y ↦ ?_
    change dist (L x) (L y) = dist x y
    rw [dist_eq_norm, ← map_sub, dist_eq_norm]
    exact (hiso a).2.2.1 _
  let E := C(OnePoint ℕ, ℝ)
  have : PolishSpace E := polish_convergent
  have : SeparableSpace (StrongDual ℝ ℝ) := (isReflexive_hilbert ℝ).separableSpace_dual
  have : SeparableSpace (StrongDual ℝ E) := Convergent.separableSpace_dual
  obtain ⟨e, _, hπ⟩ := exists_embedding_of_nontrivial_action (π := π) h₁
    (fun a b ↦ hm b a) hi hc hne E
  let ρ : Multiplicative E → Opit2Ch38To55.LinIsoOp V := fun a ↦
    ⟨π (e a), (hiso _).1, (hiso _).2.1, (hiso _).2.2.2, (hiso _).2.2.1⟩
  have hρ : IsEmbedding ρ := IsEmbedding.subtypeVal.of_comp_iff.mp hπ
  refine not_reflexive_convergent
    ⟨V, inferInstance, inferInstance, ρ, hV, ⟨hρ.continuous, ?_, ?_⟩, hρ⟩
  · change ∀ x, π (e 1) x = x
    rw [map_one]
    exact h₁
  · intro a b x
    change π (e (a * b)) x = π (e a) (π (e b) x)
    rw [map_mul]
    exact hm _ _ _

/-- TBE-OP-1148. The same conclusion in the formulation using a group
identified with the bijective continuous self-maps. -/
theorem op1148 : Opit2Ch38To55.MegrelishviliHomeoHilbertCubeReflexivelyTrivial := by
  intro G _ _ e _ h₁ hm V _ _ h hV hrep a v
  let σ (k : Cube ≃ₜ Cube) : G := e.symm ⟨k.toContinuousMap, k.bijective⟩
  have hc : Continuous σ :=
    e.symm.continuous.comp (isEmbedding_toContinuousMap.continuous.subtype_mk _)
  have he (k : Cube ≃ₜ Cube) (x : Cube) : (e (σ k)).val x = k x := by simp [σ]
  have hs₁ : σ (Homeomorph.refl Cube) = 1 :=
    e.injective (Subtype.ext (ContinuousMap.ext fun x ↦ (he _ x).trans (h₁ x).symm))
  have hsm (k l : Cube ≃ₜ Cube) : σ (k.trans l) = σ l * σ k := by
    apply e.injective
    apply Subtype.ext
    apply ContinuousMap.ext
    intro x
    rw [he, hm, he, he]
    rfl
  let k : Cube ≃ₜ Cube := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (e a).val (e a).property) (e a).val.continuous
  have hka : σ k = a := e.injective (Subtype.ext (ContinuousMap.ext (he k)))
  let π : (Cube ≃ₜ Cube) → V → V := fun b ↦ (h (σ b)).val
  have ht := op1879 V π hV
    (fun b ↦ ⟨(h (σ b)).property.1, (h _).property.2.1,
      (h _).property.2.2.2, (h _).property.2.2.1⟩)
    (fun x ↦ by
      change (h (σ (Homeomorph.refl Cube))).val x = x
      rw [hs₁]
      exact hrep.2.1 x)
    (fun b c x ↦ by
      change (h (σ (b.trans c))).val x = _
      rw [hsm]
      exact hrep.2.2 _ _ _)
    (fun x ↦ (continuous_apply x).comp (continuous_subtypeVal.comp (hrep.1.comp hc))) k v
  change (h (σ k)).val v = v at ht
  rwa [hka] at ht

end TopologyByExample.OpenProblems.Resolved.HilbertCubeGroup
