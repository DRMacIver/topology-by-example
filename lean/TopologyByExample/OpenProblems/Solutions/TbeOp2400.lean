/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.CompactPhases
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The strong unitary group has no transversal Hausdorff group topology

Dikranjan and Shakhmatov, *Selected topics from the structure theory of topological groups*,
Question 57(ii), ask whether the unitary group of an infinite-dimensional Hilbert space admits a
transversal group topology. The catalogue takes the strong operator topology and a separable
complex Hilbert space. The answer in that setting is negative. The obstruction works for any
complex inner product space containing an infinite orthonormal sequence.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

/-- A Hausdorff group topology complementary to the strong operator topology must be discrete. -/
theorem discrete_of_inf_eq_bot {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (b : ℕ → H) (hb : Orthonormal ℂ b) [t : TopologicalSpace (UnitarySOT H)]
    [IsTopologicalGroup (UnitarySOT H)] [T2Space (UnitarySOT H)]
    (h : UnitarySOT.instTopologicalSpace H ⊓ t = ⊥) : DiscreteTopology (UnitarySOT H) := by
  obtain ⟨W,hW,F,r,hr,hiso⟩ := isolate t h
  obtain ⟨i,hi⟩ := centralizer_open b hb W hW F r hr hiso
  have hdim : ¬ FiniteDimensional ℂ H := fun _ =>
    Module.Finite.not_linearIndependent_of_infinite b hb.linearIndependent
  exact discrete_of_phases W hW F r hr hiso (fun v _ => eventually_phase hdim (hb.1 i) hi v)

private noncomputable abbrev L2 := lp (fun _ : ℕ => ℂ) 2

/-- The strong unitary group on complex ℓ² is a counterexample to the catalogue proposition. -/
theorem disproved : ¬ Opit2Ch38To55.DikranjanShakhmatovUnitaryHilbertAdmitsTransversalTopology := by
  intro h
  let b : HilbertBasis ℕ ℂ L2 := ⟨LinearIsometryEquiv.refl ℂ _⟩
  have hs : IsSeparable (Submodule.span ℂ (range b) : Set L2) :=
    (countable_range b).isSeparable.span
  have hsep : SeparableSpace L2 := isSeparable_univ_iff.mp (by
    simpa only [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe]
      using hs.closure)
  obtain ⟨t,ht,h₂,hnd,htrans⟩ := h L2 inferInstance hsep
    ⟨b,b.orthonormal.1,fun _ _ he => b.orthonormal.2 he⟩ (UnitarySOT L2) inferInstance
    ⟨UnitarySOT.unitarySOTHomeomorph _,fun _ => rfl,fun _ _ _ => rfl⟩
  exact hnd (@discrete_of_inf_eq_bot _ _ _ b b.orthonormal t ht h₂ htrans)

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
