/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.GenericPoints.Basic

/-!
# TBE-OP-3866: arbitrary products of well-filtered determined spaces

Xu and Zhao (*Some open problems on well-filtered spaces and sober spaces*, arXiv:2005.00539,
Question 5.24, read directly) ask whether the product of an arbitrary family of well-filtered
determined (`WD`) spaces is `WD`. The answer is yes. For finitely many factors this is Theorem 6.30
of Xu, Shen, Xi and Zhao, *On `T₀` spaces determined by well-filtered spaces*, arXiv:1909.09303
(read directly).

The catalogue's `IsWDSet` tests against all well-filtered target spaces, not only `T₀` ones, and
asks for some rather than a unique generic point. For a `T₀` target the point is unique anyway,
and a space is well-filtered exactly when its `T₀` quotient is, so this is the published notion;
the proof below does not use `T₀` of the targets.

A nonempty irreducible closed set `F` of the product is the product of the closures of its
projections (`eq_pi_closure_image`). Each factor is a nonempty irreducible closed set of a `WD`
space, hence `WD`; and a product of `WD` sets is `WD` because well-filtered spaces have generic
points for directed sets (`TopologyByExample.OpenProblems.Solutions.GenericPoints.hasImageProp_pi`).

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean; no published source recording this answer was found or read. Not claimed as
new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3866

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

/-- A nonempty preirreducible set meets every finite intersection of open sets that it meets
individually. -/
theorem inter_biInter_nonempty_of_isPreirreducible {Y ι : Type*} [TopologicalSpace Y] {F : Set Y}
    (hF : IsPreirreducible F) (hne : F.Nonempty) {U : ι → Set Y} (I : Finset ι)
    (hU : ∀ i ∈ I, IsOpen (U i) ∧ (F ∩ U i).Nonempty) : (F ∩ ⋂ i ∈ I, U i).Nonempty := by
  classical
  induction I using Finset.induction_on with
  | empty => simpa using hne
  | insert j I _ ih =>
    have ih' := ih fun i hi => hU i (Finset.mem_insert_of_mem hi)
    have hj := hU j (Finset.mem_insert_self j I)
    have hopen : IsOpen (⋂ i ∈ I, U i) :=
      isOpen_biInter_finset fun i hi => (hU i (Finset.mem_insert_of_mem hi)).1
    simpa [Finset.set_biInter_insert] using hF _ _ hj.1 hopen hj.2 ih'

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]

/-- A nonempty preirreducible closed set of a product is the product of the closures of its
projections. -/
theorem eq_pi_closure_image {F : Set (∀ i, X i)} (hne : F.Nonempty) (hcl : IsClosed F)
    (hirr : IsPreirreducible F) : F = pi univ fun i => closure (eval i '' F) := by
  refine Subset.antisymm (fun x hx i _ => subset_closure (mem_image_of_mem _ hx)) fun x hx => ?_
  rw [← hcl.closure_eq, mem_closure_iff]
  intro o ho hxo
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 ho x hxo
  have hmeet : ∀ i ∈ I, IsOpen (eval i ⁻¹' u i) ∧ (F ∩ eval i ⁻¹' u i).Nonempty := by
    intro i hi
    refine ⟨(hu i hi).1.preimage (continuous_apply i), ?_⟩
    obtain ⟨_, hyu, y, hyF, rfl⟩ :=
      mem_closure_iff.1 (hx i (mem_univ i)) (u i) (hu i hi).1 (hu i hi).2
    exact ⟨y, hyF, hyu⟩
  obtain ⟨y, hyF, hyI⟩ := inter_biInter_nonempty_of_isPreirreducible hirr hne I hmeet
  refine ⟨y, hIu fun i hi => ?_, hyF⟩
  exact mem_iInter₂.1 hyI i (Finset.mem_coe.1 hi)

/-- A nonempty preirreducible closed set of a product of `WD` spaces is `WD`. -/
theorem isWDSet_of_pi {F : Set (∀ i, X i)} (hX : ∀ i, IsWDSpace (X i)) (hne : F.Nonempty)
    (hcl : IsClosed F) (hirr : IsPreirreducible F) : IsWDSet F := by
  have hA : ∀ i, (closure (eval i '' F)).Nonempty ∧
      HasImageProp (fun Y t => @IsWellFilteredSpace Y t) (closure (eval i '' F)) := by
    intro i
    have hWD := (hX i).2 _ ((hne.image _).closure) isClosed_closure
      ((hirr.image _ (continuous_apply i).continuousOn).closure)
    refine ⟨hWD.1, fun Y _ hY f hf => ?_⟩
    obtain ⟨y, hy⟩ := hWD.2 Y hY f hf
    exact ⟨y, isGen_iff_closure_eq.2 hy⟩
  have hP := hasImageProp_pi directedGenerics_wellFiltered (fun i => (hA i).1) fun i => (hA i).2
  rw [← eq_pi_closure_image hne hcl hirr] at hP
  refine ⟨hne, fun Y _ hY f hf => ?_⟩
  obtain ⟨y, hy⟩ := hP Y hY f hf
  exact ⟨y, isGen_iff_closure_eq.1 hy⟩

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-3866 is proved.** The product of an arbitrary family of well-filtered determined
spaces is well-filtered determined. -/
theorem proved : XuZhaoArbitraryProductWDSpacesIsWD := by
  intro ι X _ hX
  have : ∀ i, T0Space (X i) := fun i => (hX i).1
  exact ⟨inferInstance, fun F hne hcl hirr => isWDSet_of_pi hX hne hcl hirr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3866
