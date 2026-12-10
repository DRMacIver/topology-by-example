/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma

/-!
# Extending finite refinements to the Stone–Čech compactification

For a prescribed finite open cover of the compactification, shrink the cover and choose
bounded coordinates subordinate to it. Suppose that the image of the original space in a
coordinate model lies in a normal subspace of covering dimension at most the desired bound.
A refinement there gives finitely many interval-valued functions on the original space.
Their extensions still cover the compactification because the loci where they equal one
are closed. The multiplicity bound passes to these extensions by density and openness.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems CpDimensionQuotients
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

variable {Y : Type} [TopologicalSpace Y]

omit [TopologicalSpace Y] in
/-- For a finite open family, multiplicity cannot rise at a point of the closure
of a dense image if it is bounded everywhere on that image. -/
private theorem multiplicity {Z : Type} [TopologicalSpace Z] {q : Y → Z} (dense : DenseRange q)
    {m n : ℕ} (W : Fin m → Set Z) (wo : ∀ i, IsOpen (W i))
    (ord : ∀ x, {i | q x ∈ W i}.ncard ≤ n) (z : Z) : {i | z ∈ W i}.ncard ≤ n := by
  classical
  let F := {i | z ∈ W i}
  let V : Set Z := ⋂ i : F, W i.val
  have vo : IsOpen V := isOpen_iInter_of_finite fun i ↦ wo i.val
  obtain ⟨y, hy⟩ := dense.exists_mem_open vo ⟨z, mem_iInter.mpr fun i ↦ i.prop⟩
  exact (ncard_le_ncard (s := F) (t := {i | q y ∈ W i}) (fun i hi ↦
    mem_iInter.mp hy ⟨i, hi⟩)).trans (ord y)

/-- A finite cover of a normal space can be encoded by finitely many unit-interval
coordinates. Every point has a coordinate equal to one, and each nonzero locus
belongs to its prescribed open set. -/
private theorem units {Z : Type} [TopologicalSpace Z] [NormalSpace Z]
    {m : ℕ} (W : Fin m → Set Z) (wo : ∀ i, IsOpen (W i)) (wc : ⋃ i, W i = univ) :
    ∃ f : Fin m → C(Z, I), (∀ z, ∃ j, f j z = 1) ∧ (∀ j z, f j z ≠ 0 → z ∈ W j) := by
  obtain ⟨C, cc, cl, sub⟩ := exists_iUnion_eq_closed_subset wo (fun _ ↦ toFinite _) wc
  choose h h0 h1 hr using fun i ↦ exists_continuous_zero_one_of_isClosed (wo i).isClosed_compl
    (cl i) (disjoint_compl_left_iff_subset.mpr (sub i))
  let f (i : Fin m) : C(Z, I) := ⟨fun z ↦ ⟨h i z, hr i z⟩, (h i).continuous.subtype_mk _⟩
  refine ⟨f, fun z ↦ ?_, fun i z hn ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (cc ▸ mem_univ z)
    exact ⟨i, Subtype.ext (h1 i hi)⟩
  · by_contra miss
    exact hn (Subtype.ext (h0 i miss))

/-- Finite-dimensional intermediate spaces suffice if they contain the image of the
original space and remember any prescribed finite set of compactified coordinates. -/
theorem cozeroDim_of_partial_models {n : ℕ}
    (low : ∀ S : Set (CpSpace (StoneCech Y)), S.Finite →
      ∃ (B : Set (CpSpace (StoneCech Y))) (D : Set (Image B)), S ⊆ B ∧
        (∀ y, project B (stoneCechUnit y) ∈ D) ∧ NormalSpace D ∧ CoveringDimLe n D) :
    CozeroCoveringDimLe n Y := by
  classical
  intro k U uo uc
  obtain ⟨O, oc, oo, ou⟩ := exists_iUnion_eq_closure_subset uo (fun _ ↦ toFinite _) uc
  obtain ⟨f, f1, fpos⟩ := units O oo oc
  let g (i : Fin k) : CpSpace (StoneCech Y) :=
    ⟨fun z ↦ (f i z).val, continuous_subtypeVal.comp (f i).continuous⟩
  obtain ⟨B, D, sub, here, norm, hd⟩ := low (range g) (finite_range _)
  let a (i : Fin k) : B := ⟨g i, sub (mem_range_self i)⟩
  let unitD : Y → D := fun y ↦ ⟨project B (stoneCechUnit y), here y⟩
  have continuousD : Continuous unitD :=
    ((project B).continuous.comp continuous_stoneCechUnit).subtype_mk _
  let S (i : Fin k) : Set D := {z | z.val.val (a i) ≠ 0}
  have so (i) : IsOpen (S i) :=
    isOpen_ne_fun (((continuous_apply _).comp continuous_subtypeVal).comp continuous_subtypeVal)
      continuous_const
  have sc : ⋃ i, S i = univ := eq_univ_of_forall fun z ↦ by
    obtain ⟨w, hw⟩ := onto_project B z.val
    obtain ⟨i, hi⟩ := f1 w
    refine mem_iUnion.mpr ⟨i, ?_⟩
    change z.val.val (a i) ≠ 0
    rw [← hw]
    change (f i w).val ≠ 0
    simp [hi]
  obtain ⟨m, P, ps, pc, po⟩ := hd k S so sc
  obtain ⟨h, h1, hpos⟩ := units P (fun i ↦ (ps i).1) pc
  let F (j : Fin m) := stoneCechExtend ((h j).continuous.comp continuousD)
  have cont (j) : Continuous (F j) := continuous_stoneCechExtend _
  have ext (j x) : F j (stoneCechUnit x) = h j (unitD x) := stoneCechExtend_stoneCechUnit _ _
  let V (j : Fin m) : Set (StoneCech Y) := {z | F j z ≠ 0}
  have vo (j) : IsOpen (V j) := isOpen_ne_fun (cont j) continuous_const
  have vc : ⋃ j, V j = univ := eq_univ_of_forall fun z ↦ by
    by_contra miss
    let E : Set (StoneCech Y) := ⋂ j, {w | F j w ≠ 1}
    have eo : IsOpen E := isOpen_iInter_of_finite fun j ↦ isOpen_ne_fun (cont j) continuous_const
    have hz : z ∈ E := mem_iInter.mpr fun j hEq ↦ miss (mem_iUnion.mpr
      ⟨j, (show F j z ≠ 0 by rw [hEq]; exact one_ne_zero)⟩)
    obtain ⟨y, hy⟩ := denseRange_stoneCechUnit.exists_mem_open eo ⟨z, hz⟩
    obtain ⟨j, hj⟩ := h1 (unitD y)
    exact mem_iInter.mp hy j ((ext j y).trans hj)
  refine ⟨m, V, fun j ↦ ⟨vo j, ?_⟩, vc, multiplicity denseRange_stoneCechUnit V vo ?_⟩
  · obtain ⟨i, incl⟩ := (ps j).2
    refine ⟨i, fun z hz ↦ ou i ?_⟩
    by_contra miss
    obtain ⟨y, hy, hy'⟩ := denseRange_stoneCechUnit.exists_mem_open
      ((vo j).inter (isClosed_closure (s := O i)).isOpen_compl) ⟨z, hz, miss⟩
    have hne : h j (unitD y) ≠ 0 := (ext j y) ▸ hy
    have hi := incl (hpos j _ hne)
    have hi' : f i (stoneCechUnit y) ≠ 0 := fun e ↦ hi (congrArg Subtype.val e)
    exact hy' (subset_closure (fpos i _ hi'))
  · intro x
    apply (ncard_le_ncard (t := {i | unitD x ∈ P i}) ?_).trans (po (unitD x))
    exact fun i hi ↦ hpos i _ ((ext i x) ▸ hi)

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015
