/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.QuasiF.QuasiFSeparation

/-!
# Irreducible maps and disjoint interiors

For an irreducible closed surjection, the set of points whose whole fibre lies
in a given nonempty open set is open and nonempty. This lets us compare
interiors of regular closed sets by their images under the map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.QuasiFLift

open SourceVariants

variable {X Y Z : Type} {g : X → Z} {f : Y → Z}

/-- The points whose entire fibre lies in the given set. -/
def sharp (g : X → Z) (U : Set X) : Set Z := (g '' Uᶜ)ᶜ

theorem sharp_mono {U V : Set X} (h : U ⊆ V) : sharp g U ⊆ sharp g V :=
  compl_subset_compl.mpr (image_mono (compl_subset_compl.mpr h))

theorem of_sharp {U : Set X} {x : X} (h : g x ∈ sharp g U) : x ∈ U :=
  by_contra fun hn ↦ h ⟨x, hn, rfl⟩

theorem sharp_subset (hs : Surjective g) {U : Set X} : sharp g U ⊆ g '' U := by
  intro z hz
  obtain ⟨x, rfl⟩ := hs z
  exact ⟨x, of_sharp hz, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

theorem open_sharp (hg : IsZIrreducible g) {U : Set X} (hu : IsOpen U) :
    IsOpen (sharp g U) :=
  (hg.1.2.1 _ hu.isClosed_compl).isOpen_compl

theorem nonempty_sharp (hg : IsZIrreducible g) {U : Set X} (hu : IsOpen U)
    (hne : U.Nonempty) : (sharp g U).Nonempty := by
  by_contra he
  obtain ⟨x, hx⟩ := hne
  have hc : Uᶜ = univ := hg.2.2.1 _ hu.isClosed_compl
    (eq_univ_of_forall fun z ↦ by_contra fun hn ↦ he ⟨z, hn⟩)
  exact (show x ∈ Uᶜ from hc.symm ▸ mem_univ x) hx

/-- Each point of an open set maps into the closure of its sharp image. -/
theorem mem_closure_sharp (hg : IsZIrreducible g) {U : Set X} (hu : IsOpen U)
    {x : X} (hx : x ∈ U) : g x ∈ closure (sharp g U) := by
  refine mem_closure_iff.mpr fun W hw hw' ↦ ?_
  obtain ⟨z, hz⟩ := nonempty_sharp hg (hu.inter (hw.preimage hg.1.1)) ⟨x, hx, hw'⟩
  obtain ⟨a, rfl⟩ := hg.2.1 z
  exact ⟨_, (of_sharp hz).2, sharp_mono inter_subset_left hz⟩

private theorem compare (hg : IsZIrreducible g) {A U : Set X}
    (ha : IsClosed A) (hu : IsOpen U) (hle : g '' U ⊆ g '' A) : U ⊆ A := by
  intro x hx
  by_contra hn
  obtain ⟨z, hz⟩ := nonempty_sharp hg (hu.sdiff ha) ⟨x, hx, hn⟩
  obtain ⟨y, hy, rfl⟩ := hle (sharp_subset hg.2.1 (sharp_mono sdiff_subset hz))
  exact (of_sharp hz).2 hy

theorem compare_rz (hg : IsZIrreducible g) {A B : Set X}
    (ha : A ∈ regularZeroSets X) (hb : IsClosed B)
    (hle : g '' A ⊆ g '' B) : A ⊆ B :=
  (regular_rz ha).trans (closure_minimal
    (compare hg hb isOpen_interior ((image_mono interior_subset).trans hle)) hb)

private theorem disjoint_of_images (hg : IsZIrreducible g) {A B : Set X}
    (hd : Disjoint (interior (g '' A)) (interior (g '' B))) :
    Disjoint (interior A) (interior B) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  obtain ⟨z, hz⟩ := nonempty_sharp hg (isOpen_interior.inter isOpen_interior) ⟨x, hx, hy⟩
  have ho := open_sharp hg (U := interior A ∩ interior B)
    (isOpen_interior.inter isOpen_interior)
  refine Set.disjoint_left.mp hd (interior_maximal ?_ ho hz) (interior_maximal ?_ ho hz)
  · exact (sharp_subset hg.2.1).trans (image_mono (inter_subset_left.trans interior_subset))
  · exact (sharp_subset hg.2.1).trans (image_mono (inter_subset_right.trans interior_subset))

/-- Disjoint interiors are preserved when closed sets are matched by their images. -/
theorem transfer (hf : IsZIrreducible f) (hg : IsZIrreducible g)
    {A B : Set X} {P Q : Set Y} (hp : IsClosed P) (hq : IsClosed Q)
    (ep : g '' A = f '' P) (eq : g '' B = f '' Q)
    (hd : Disjoint (interior P) (interior Q)) : Disjoint (interior A) (interior B) := by
  apply disjoint_of_images hg
  rw [ep, eq]
  have aux {D : Set Y} (h : IsClosed D) :
      f ⁻¹' interior (f '' D) ⊆ interior D := by
    have ho : IsOpen (f ⁻¹' interior (f '' D)) := isOpen_interior.preimage hf.1.1
    exact interior_maximal (compare hf h ho ((image_preimage_subset _ _).trans interior_subset)) ho
  apply Set.disjoint_left.mpr
  intro z hz hz'
  obtain ⟨y, rfl⟩ := hf.2.1 z
  exact Set.disjoint_left.mp hd (aux hp (show y ∈ _ from hz)) (aux hq hz')

end TopologyByExample.OpenProblems.Resolved.QuasiFLift
