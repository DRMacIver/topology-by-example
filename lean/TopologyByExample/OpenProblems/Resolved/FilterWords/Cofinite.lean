/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterWords.PFilter

/-!
# Compact tests from the cofinite filter

Choose a member of the filter and keep precisely its isolated points
while collapsing the other terms of the convergent sequence to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open PointFilterSpace

variable {I : Type} {l : Filter I}

/-- The one-point compactification of the discrete set of letters. -/
abbrev C (I : Type) := Pt (cofinite : Filter I)

theorem compact_C (I : Type) : CompactSpace (C I) := by
  constructor
  classical
  refine isCompact_of_finite_subcover fun {J} U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (mem_univ infty))
  have hf : (U i)ᶜ.Finite := by
    have h := mem_cofinite.mp (PointFilterSpace.isOpen_iff.mp (ho i) hi)
    refine (h.image pt).subset fun x hx ↦ ?_
    rcases PointFilterSpace.cases x with rfl | ⟨a, rfl⟩
    · exact (hx hi).elim
    exact ⟨a,hx,rfl⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (fun x _ ↦ hu (mem_univ x))
  refine ⟨insert i s, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hx⟩
  obtain ⟨j,hj,hx'⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hx'⟩

open Classical in
/-- Retain the selected isolated letters and all others go to infinity. -/
def collapse (l : Filter I) (A : Set I) (x : C I) : Pt l :=
  if x ∈ pt '' A then x else infty

theorem collapse_infty (A : Set I) : collapse l A infty = infty := by
  have h : (infty : C I) ∉ pt '' A := by
    rintro ⟨a, _, h⟩
    exact pt_ne_infty _ h
  exact ite_eq_right h

theorem collapse_pt (A : Set I) {i : I} (hi : i ∈ A) :
    collapse l A (pt i) = pt i :=
  ite_eq_left (mem_image_of_mem _ hi)

theorem opens {A : Set I} {U : Set (Pt l)}
    (h : infty ∈ U → (A \ pt ⁻¹' U).Finite) :
    IsOpen (collapse l A ⁻¹' U) := by
  apply PointFilterSpace.isOpen_iff.mpr
  intro h₀
  have hi : infty ∈ U := (collapse_infty A : collapse l A infty = infty) ▸
    (show collapse l A infty ∈ U from h₀)
  refine mem_cofinite.mpr ((h hi).subset ?_)
  intro i hx
  change collapse l A (pt i) ∉ U at hx
  by_cases he : i ∈ A
  · rw [collapse_pt _ he] at hx
    exact ⟨he, hx⟩
  have hs : (pt i : C I) ∉ pt '' A := by
    rintro ⟨j,hj,h'⟩
    exact he (pt_injective h' ▸ hj)
  have hh : collapse l A (pt i) = infty := ite_eq_right hs
  exact (hx (hh.symm ▸ hi)).elim

theorem cofinite_collapse (A : Set I) :
    Continuous (collapse (cofinite : Filter I) A) := by
  refine continuous_def.mpr fun U hu ↦ opens fun hi ↦ ?_
  exact (mem_cofinite.mp (PointFilterSpace.isOpen_iff.mp hu hi)).subset
    fun _ h ↦ h.2

theorem continuous_of_collapse {Y : Type} [TopologicalSpace Y] {g : Pt l → Y}
    {A : Set I} (ha : A ∈ l) (hl : l ≤ cofinite) (hg : Continuous (g ∘ collapse l A)) :
    Continuous g := by
  apply continuous_def.mpr
  intro U hu
  refine PointFilterSpace.isOpen_iff.mpr fun hi ↦ ?_
  have h₀ : infty ∈ (g ∘ collapse l A) ⁻¹' U := by
    change g (collapse l A infty) ∈ U
    rw [collapse_infty]
    exact hi
  have h := hl (PointFilterSpace.isOpen_iff.mp (hu.preimage hg) h₀)
  refine mem_of_superset (inter_mem ha h) fun i hi ↦ ?_
  have hx : g (collapse l A (pt i)) ∈ U := hi.2
  rwa [collapse_pt _ hi.1] at hx

end TopologyByExample.OpenProblems.Resolved.FilterWords
