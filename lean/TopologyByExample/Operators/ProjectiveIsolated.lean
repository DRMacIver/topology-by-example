/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveCopies
public import TopologyByExample.Theorems.FunctionallyCountableRetractions
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Retractions with a section through isolated points

In duplicates and extensions by private sequences, every closed discrete
subspace is the union of the images of two continuous maps from a single
clopen discrete subspace. This transfers projective properties to those
closed discrete subspaces without any separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.Projectively

/-- Data for a retraction onto a subspace with isolated complement and a
second section through closed isolated points. -/
structure IsolatedRetraction (E X : Type*) [TopologicalSpace E] [TopologicalSpace X] where
  /-- Projection to the original space. -/
  proj : E → X
  /-- Continuous section. -/
  base : X → E
  /-- Section through isolated points. -/
  mark : X → E
  /-- The projection is continuous. -/
  continuous_proj : Continuous proj
  /-- The base inclusion is continuous. -/
  continuous_base : Continuous base
  /-- The projection retracts the inclusion. -/
  left_base : LeftInverse proj base
  /-- The complement consists of isolated points. -/
  isolated : ∀ x ∉ range base, IsOpen ({x} : Set E)
  /-- The marked points form a second section. -/
  left_mark : LeftInverse proj mark
  /-- Each marked point is closed and isolated. -/
  clopen : ∀ x, IsClopen ({mark x} : Set E)

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

private theorem stable_isolated (hst : Stable P) (h : Projectively P E)
    {B : Set E} (hc : IsClosed B) (ho : ∀ x ∈ B, IsOpen ({x} : Set E)) :
    Projectively P B := by
  classical
  rcases isEmpty_or_nonempty B with he | he
  · exact hst.of_countable
  obtain ⟨b⟩ := he
  let g (x : E) : B := if hx : x ∈ B then ⟨x, hx⟩ else b
  have hg : IsLocallyConstant g := by
    intro U
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    by_cases hm : x ∈ B
    · exact mem_of_superset ((ho x hm).mem_nhds rfl) (singleton_subset_iff.mpr hx)
    have hu : b ∈ U := by simpa only [mem_preimage, g, dite_eq_right hm] using hx
    refine mem_of_superset (hc.isOpen_compl.mem_nhds hm) fun y hy ↦ ?_
    simpa only [mem_preimage, g, dite_eq_right (show y ∉ B from hy)] using hu
  exact h.image hg.continuous fun x ↦ ⟨x.val, dite_eq_left x.property⟩

namespace IsolatedRetraction

/-- The marked image of a closed discrete set is closed. -/
theorem closed_mark (r : IsolatedRetraction E X) {A : Set X}
    (hc : IsClosed A) (hd : IsDiscrete A) : IsClosed (r.mark '' A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  by_cases ha : r.proj y ∈ A
  · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd (r.proj y) ha
    have hu' : r.proj y ∈ U := (show r.proj y ∈ U ∩ A by rw [he]; rfl).1
    have hn : y ∉ ({r.mark (r.proj y)} : Set E) := fun he' ↦ hy ⟨r.proj y, ha, he'.symm⟩
    refine mem_of_superset (inter_mem ((hu.preimage r.continuous_proj).mem_nhds hu')
      ((r.clopen _).isClosed.isOpen_compl.mem_nhds hn)) ?_
    rintro _ ⟨hz, hn⟩ ⟨z, hz', rfl⟩
    have he' : z ∈ U ∩ A := ⟨(r.left_mark z) ▸ (mem_preimage.mp hz), hz'⟩
    rw [he] at he'
    exact hn (congrArg _ (mem_singleton_iff.mp he'))
  refine mem_of_superset ((hc.isOpen_compl.preimage r.continuous_proj).mem_nhds ha) ?_
  rintro _ hn ⟨z, hz, rfl⟩
  exact hn ((r.left_mark z).symm ▸ hz)

/-- Projection reflects every projective property to the original space. -/
theorem reflect (r : IsolatedRetraction E X) (h : Projectively P E) : Projectively P X :=
  h.image r.continuous_proj r.left_base.surjective

/-- A closed discrete set is covered by the images of two maps from one
clopen set consisting of isolated points. -/
theorem closed_discrete (r : IsolatedRetraction E X) (hst : Stable P)
    (h : Projectively P E) {D : Set E} (hc : IsClosed D) (hd : IsDiscrete D) :
    Projectively P D := by
  classical
  rcases isEmpty_or_nonempty D with he | he
  · exact hst.of_countable
  obtain ⟨d⟩ := he
  let B := r.mark '' (r.base ⁻¹' D) ∪ (D \ range r.base)
  have hb : IsClosed B :=
    (r.closed_mark (hc.preimage r.continuous_base)
      (hd.preimage r.continuous_base.continuousOn r.left_base.injective)).union
      (isClosed_of_subset_discrete_closed (sd := sdiff_subset) hd hc)
  have ho (x : E) (hx : x ∈ B) : IsOpen {x} := by
    rcases hx with ⟨x, _, rfl⟩ | hx
    · exact (r.clopen x).isOpen
    exact r.isolated _ hx.2
  have : DiscreteTopology B := isDiscrete_iff_discreteTopology.mp
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ho x hx, singleton_inter_of_mem hx⟩)
  let a (x : E) : D := if hx : x ∈ D then ⟨x, hx⟩ else d
  let f (n : ℕ) (x : B) := if n = 0 then a x else a (r.base (r.proj x))
  refine hst.of_images (stable_isolated hst h hb ho) f (fun _ ↦ continuous_of_discreteTopology)
    fun y ↦ ?_
  by_cases hy : y.val ∈ range r.base
  · obtain ⟨x, he⟩ := hy
    have hx : r.base x ∈ D := he.symm ▸ y.property
    refine ⟨1, ⟨r.mark x, .inl (mem_image_of_mem _ hx)⟩, ?_⟩
    simp only [f, one_ne_zero, ite_false, r.left_mark x, a, dite_eq_left hx]
    exact Subtype.ext he
  exact ⟨0, ⟨y.val, .inr ⟨y.property, hy⟩⟩, dite_eq_left y.property⟩

end IsolatedRetraction

end TopologyByExample.Projectively
