/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2270.Reflection

/-!
# TBE-OP-2270: the `d`-reflection preserves arbitrary products

Xu and Zhao (*Some open problems on well-filtered spaces and sober spaces*, arXiv:2005.00539,
Question 7.16, read directly) ask whether the `d`-reflection functor preserves arbitrary products
of `T₀` spaces, that is, whether a product of `d`-reflections `μ i : X i → R i` is a
`d`-reflection of the product. The answer is yes. X. Xu, *K-reflections of product spaces*,
Topology Appl. 289 (2021) 107571, reportedly treats this question; that paper was not read, and
the argument here does not come from it.

The product of `d`-spaces is a `d`-space. Given a continuous map `f` from `Π X i` into a
`d`-space, the set `fiberPi μ r = Π μ i⁻¹ (closure {r i})` has the image property for `d`-spaces
(`TopologyByExample.OpenProblems.Solutions.GenericPoints.hasImageProp_pi`), and the extension
of `f` sends `r` to the generic point of `f '' fiberPi μ r` (`exists_continuous_factor`). Any
continuous `g` with `g ∘ μ = f` must do the same (`isGen_of_comp_eq`), which gives uniqueness.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2270

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)] {R : ι → Type}
  [∀ i, TopologicalSpace (R i)] {μ : ∀ i, X i → R i}

/-- The product of the fibres `μ i⁻¹ (closure {r i})`. -/
def fiberPi (μ : ∀ i, X i → R i) (r : ∀ i, R i) : Set (∀ i, X i) :=
  pi univ fun i => μ i ⁻¹' closure {r i}

/-- The set `fiberPi μ r` has the image property for `d`-spaces. -/
theorem hasImageProp_fiberPi (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    (r : ∀ i, R i) : HasImageProp dClass (fiberPi μ r) :=
  hasImageProp_pi directedGenerics_monotoneConvergence
    (fun i => preimage_closure_nonempty (hμ i) (r i))
    fun i => hasImageProp_preimage_closure (hμ i) (r i)

/-- An open set of `Π R i` contains `r` exactly when it contains the image of some point of
`fiberPi μ r`. -/
theorem mem_open_iff (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {O : Set (∀ i, R i)} (hO : IsOpen O) (r : ∀ i, R i) :
    r ∈ O ↔ ∃ s ∈ fiberPi μ r, (fun i => μ i (s i)) ∈ O := by
  constructor
  · intro hr
    obtain ⟨I, W, hW, hIW⟩ := isOpen_pi_iff.1 hO r hr
    obtain ⟨s, hs, hsW⟩ := exists_mem_pi_inter (U := fun i => μ i ⁻¹' W i)
      (fun i => preimage_closure_nonempty (hμ i) (r i)) I
      fun i hi => (inter_preimage_nonempty_iff (hμ i) (hW i hi).1 (r i)).2 (hW i hi).2
    exact ⟨s, hs, hIW fun i hi => hsW i hi⟩
  · rintro ⟨s, hs, hsO⟩
    have : (fun i => μ i (s i)) ∈ closure ({r} : Set (∀ i, R i)) :=
      mem_closure_singleton_pi_iff.2 fun i => hs i (mem_univ i)
    exact mem_closure_singleton_iff.1 this O hO hsO

/-- The extension: a continuous map sending `r` to a generic point of `f '' fiberPi μ r`. -/
theorem exists_continuous_factor (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] (hZ : IsMonotoneConvergenceSpace Z) (f : (∀ i, X i) → Z)
    (hf : Continuous f) :
    ∃ g : (∀ i, R i) → Z, Continuous g ∧ ∀ r, IsGen (g r) (f '' fiberPi μ r) := by
  choose g hg using fun r => hasImageProp_fiberPi hμ r Z hZ f hf
  refine ⟨g, continuous_def.2 fun V hV => isOpen_iff_forall_mem_open.2 fun r hr => ?_, hg⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxV⟩ := (hg r V hV).1 hr
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 (hV.preimage hf) x hxV
  have hex : ∀ i ∈ I, ∃ W : Set (R i), IsOpen W ∧ μ i ⁻¹' W = u i := fun i hi =>
    exists_open_preimage_eq (hμ i) (hu i hi).1
  choose! W hW hWu using hex
  refine ⟨(I : Set ι).pi W, fun r' hr' => ?_, isOpen_set_pi I.finite_toSet fun i hi => hW i hi,
    fun i hi => ?_⟩
  · obtain ⟨y, hy, hyu⟩ := exists_mem_pi_inter (U := u)
      (fun i => preimage_closure_nonempty (hμ i) (r' i)) I fun i hi => by
        rw [← hWu i hi]
        exact (inter_preimage_nonempty_iff (hμ i) (hW i hi) (r' i)).2 (hr' i hi)
    exact (hg r' V hV).2 ⟨f y, mem_image_of_mem f hy, hIu fun i hi => hyu i hi⟩
  · refine (inter_preimage_nonempty_iff (hμ i) (hW i hi) (r i)).1 ⟨x i, hx i (mem_univ i), ?_⟩
    rw [hWu i hi]
    exact (hu i hi).2

/-- Any continuous `g` with `g ∘ μ = f` sends `r` to a generic point of `f '' fiberPi μ r`. -/
theorem isGen_of_comp_eq (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] {f : (∀ i, X i) → Z} {g : (∀ i, R i) → Z}
    (hg : Continuous g) (hgf : g ∘ (fun x i => μ i (x i)) = f) (r : ∀ i, R i) :
    IsGen (g r) (f '' fiberPi μ r) := by
  intro V hV
  change r ∈ g ⁻¹' V ↔ _
  rw [mem_open_iff hμ (hV.preimage hg) r, ← hgf]
  constructor
  · rintro ⟨s, hs, hsV⟩
    exact ⟨_, mem_image_of_mem _ hs, hsV⟩
  · rintro ⟨_, ⟨s, hs, rfl⟩, hsV⟩
    exact ⟨s, hs, hsV⟩

/-- The value `f x` is a generic point of `f '' fiberPi μ (μ x)`. -/
theorem isGen_map_self (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i))
    {Z : Type} [TopologicalSpace Z] {f : (∀ i, X i) → Z} (hf : Continuous f) (x : ∀ i, X i) :
    IsGen (f x) (f '' fiberPi μ (fun i => μ i (x i))) := by
  intro V hV
  refine ⟨fun h => ⟨f x, mem_image_of_mem f fun i _ => subset_closure rfl, h⟩, ?_⟩
  rintro ⟨_, ⟨y, hy, rfl⟩, hyV⟩
  have hyx : y ∈ closure ({x} : Set (∀ i, X i)) := mem_closure_singleton_pi_iff.2 fun i =>
    mem_closure_of_map_mem_closure (hμ i) (hy i (mem_univ i))
  have hfyx : f y ∈ closure ({f x} : Set Z) :=
    specializes_iff_mem_closure.1 ((specializes_iff_mem_closure.2 hyx).map hf)
  exact mem_closure_singleton_iff.1 hfyx V hV hyV

/-- A product of `d`-reflections is a `d`-reflection of the product. -/
theorem isReflectionIn_pi (hμ : ∀ i, IsReflectionIn dClass (X i) (R i) (μ i)) :
    IsReflectionIn dClass (∀ i, X i) (∀ i, R i) (fun x i => μ i (x i)) := by
  refine ⟨isMonotoneConvergenceSpace_pi fun i => (hμ i).1,
    continuous_pi fun i => (hμ i).2.1.comp (continuous_apply i), fun Z _ hZ f hf => ?_⟩
  have : T0Space Z := hZ.1
  obtain ⟨g, hgc, hg⟩ := exists_continuous_factor hμ hZ f hf
  refine ⟨g, ⟨hgc, funext fun x => (hg _).eq (isGen_map_self hμ hf x)⟩, ?_⟩
  rintro g' ⟨hg'c, hg'f⟩
  exact funext fun r => (isGen_of_comp_eq hμ hg'c hg'f r).eq (hg r)

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- **TBE-OP-2270 is proved.** The `d`-reflection functor preserves arbitrary products: a
product of `d`-reflections is a `d`-reflection of the product. -/
theorem proved : XuZhaoDReflectionPreservesProducts := by
  intro ι X _ _ R _ μ hμ
  exact isReflectionIn_pi hμ

end TopologyByExample.OpenProblems.Solutions.TbeOp2270
