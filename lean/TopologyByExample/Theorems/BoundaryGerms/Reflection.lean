/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Closed
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.TypeStar

/-!
# Regular open sets and maps to Hausdorff spaces

When an open map has singleton fibres over a dense set,
the inverse image of the image of an open set lies in its
closure. For a continuous open map this implies that every
regular open set is saturated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {A : Set Y} (ho : IsOpenMap f) (ha : Dense A)
  (hi : ∀ y ∈ A, (f ⁻¹' {y}).Subsingleton)

include ho ha hi

/-- An open map which is one-to-one above a dense subset has dense sections. -/
theorem dense_section {s : Y → X} (hs : RightInverse s f) : DenseRange s := by
  apply (ha.preimage ho).mono
  intro x hx
  exact ⟨f x, hi _ hx (hs _) rfl⟩

/-- Under a continuous open map with singleton fibres on a dense set
every regular open set is saturated. -/
theorem saturated (hc : Continuous f) {U : Set X} (hu : IsRegularOpen U) :
    f ⁻¹' (f '' U) = U := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  have hv := (ho _ hu.isOpen).preimage hc
  suffices f ⁻¹' (f '' U) ⊆ closure U from
    (interior_maximal this hv).trans (isRegularOpen_iff.mp hu).subset
  intro x hx
  refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨z, ⟨hz, y, hy, he⟩, ha'⟩ := mem_closure_iff_nhds.mp (ha.preimage ho x) _
    (inter_mem hw (hv.mem_nhds hx))
  exact ⟨z, hz, (show y = z from hi _ ha' he rfl) ▸ hy⟩

theorem injective [SemiHausdorffSpace X] (hc : Continuous f) : Injective f := by
  intro x y he
  by_contra hn
  obtain ⟨U, hu, hx, hy⟩ := SemiHausdorffSpace.out hn
  exact hy ((saturated ho ha hi hc hu).subset ⟨x, hx, he⟩)

end

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

theorem simple (m : M) (hm : m ∈ (range D.place)ᶜ) :
    (D.project ⁻¹' {m}).Subsingleton := by
  have he : D.place ⁻¹' {m} = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦ hm ⟨x, hx⟩
  rw [D.fibre m, he, image_empty]
  simp

variable [T2Space M] (hd : Dense (range D.place)ᶜ)

include hd

theorem old_dense : DenseRange D.old :=
  dense_section D.local_homeomorph.isOpenMap hd D.simple D.section_old

theorem factor {Z : Type*} [TopologicalSpace Z] [T2Space Z] {f : D.Space → Z}
    (hf : Continuous f) : ∃! g : M → Z, Continuous g ∧ f = g ∘ D.project := by
  have hg := hf.comp D.old_open.continuous
  refine ⟨f ∘ D.old, ⟨hg, (D.old_dense hd).equalizer hf
    (hg.comp D.continuous_project) rfl⟩, ?_⟩
  rintro g ⟨-, he⟩
  exact funext fun m ↦ (congrFun he (D.old m)).symm

variable [Nonempty P]

theorem not_semi : ¬ SemiHausdorffSpace D.Space := by
  intro h
  obtain ⟨x⟩ : Nonempty P := inferInstance
  exact D.different (D.place x) x
    (injective D.local_homeomorph.isOpenMap hd D.simple D.continuous_project rfl)

theorem not_closed_retracts : ¬ ClosedRetracts D.Space := by
  intro h
  have hc := h.out (range D.old) (D.old ∘ D.project)
    (D.old_open.continuous.comp D.continuous_project) (fun _ ↦ mem_range_self _)
    (by rintro _ ⟨x, rfl⟩; rfl)
  obtain ⟨x⟩ : Nonempty P := inferInstance
  obtain ⟨m, hm⟩ := hc.closure_eq.subset (D.old_dense hd (D.extra x))
  exact D.different m x hm

end Attachment

end TopologyByExample.BoundaryGerms
