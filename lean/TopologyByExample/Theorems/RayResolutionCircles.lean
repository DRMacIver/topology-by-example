/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionLabelSupport
public import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.Spaces.ConcentricCircles
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Excluding circles from ray spaces

The height coordinate at one label cannot vary continuously on an
injective circle that meets the corresponding ray. Any intermediate
positive value would separate the circle at a single point. This rules
out continuous injective circles if the labels have the ascending chain
condition, and embedded circles for every poset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P] {S : Set (Space P)}

/-- The coordinate at a given label is continuous on a set that misses
the initial segments of some common length on all higher rays. -/
theorem continuousOn_coord_of_bound (p : P) {d : ℝ} (hd : 0 < d)
    (h : ∀ y ∈ S, p < y.label → d ≤ y.height) : ContinuousOn (coord p) S := by
  intro x hx
  have hr : region x.label univ d ∈ 𝓝 x :=
    (isOpen_region isOpen_univ hd).mem_nhds (.inl ⟨rfl, trivial⟩)
  by_cases he : p < x.label
  · have hc : ContinuousOn (coord p) (region x.label univ d) := by
      refine (continuousOn_const (c := (0 : ℝ))).congr ?_
      rintro y (⟨hy, -⟩ | ⟨hy, -⟩)
      · simp [coord, hy, he.ne']
      simp [coord, (he.trans hy).ne']
    exact (hc.continuousAt hr).continuousWithinAt
  have hm : ∀ y ∈ S ∩ region x.label univ d, ¬ p < y.label := by
    rintro y ⟨hy, (⟨hl, -⟩ | ⟨-, ht⟩)⟩ hp
    · exact he (hp.trans_eq hl)
    exact ht.not_ge (h y hy hp)
  exact (continuousOn_coord_of_maximal p hm x ⟨hx, mem_of_mem_nhds hr⟩).mono_of_mem_nhdsWithin
    (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hr))

/-- A repeated label in a Hausdorff subspace has a continuous height
coordinate, extended by zero on all other labels. -/
theorem continuousOn_coord_of_pair [T2Space S] {x y : S} (hne : x ≠ y)
    (he : x.val.label = y.val.label) : ContinuousOn (coord x.val.label) S := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨U', ho, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
  obtain ⟨V', hp, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
  obtain ⟨A, a, -, -, ha, hs⟩ := isOpen_iff.mp ho x.val hx
  obtain ⟨B, b, -, -, hb, ht⟩ := isOpen_iff.mp hp y.val hy
  apply continuousOn_coord_of_bound _ (lt_min ha hb)
  intro z hz h
  by_contra! hlt
  have hu' : (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' U' :=
    hs (.inr ⟨h, (lt_min_iff.mp hlt).1⟩)
  apply Set.disjoint_left.mp hd hu'
  exact ht (.inr ⟨he ▸ h, (lt_min_iff.mp hlt).2⟩)

private theorem duplicate_level {g : Circle → ℝ} (hg : Continuous g)
    {a b : Circle} (ha : 0 ≤ g a) (hab : g a < g b) :
    ∃ u v, u ≠ v ∧ 0 < g u ∧ g u = g v := by
  obtain ⟨r, hr, hr'⟩ := exists_between hab
  obtain ⟨u, -, hu⟩ := isPreconnected_univ.intermediate_value
    (mem_univ a) (mem_univ b) hg.continuousOn ⟨hr.le, hr'.le⟩
  have hau : a ∈ ({u}ᶜ : Set Circle) := fun h ↦ hr.ne (h ▸ hu)
  have hbu : b ∈ ({u}ᶜ : Set Circle) := fun h ↦ hr'.ne (h ▸ hu.symm)
  obtain ⟨v, hv, he⟩ := (Circle.isPathConnected_compl_singleton u).isConnected.isPreconnected
    |>.intermediate_value hau hbu hg.continuousOn (show r ∈ Icc _ _ from ⟨hr.le, hr'.le⟩)
  exact ⟨u, v, fun h ↦ hv h.symm, (ha.trans_lt hr).trans_eq hu.symm, hu.trans he.symm⟩

private theorem not_injective_of_continuous_coord {f : C(Circle, Space P)} {p : P}
    (hp : p ∈ label '' range f) (hc : ContinuousOn (coord p) (range f)) : ¬ Injective f := by
  rintro hi
  let g := coord p ∘ f
  have hg : Continuous g := hc.comp_continuous f.continuous (fun _ ↦ mem_range_self _)
  have hn (a) : 0 ≤ g a := by
    simp only [g, comp_apply, coord]
    split
    · exact (f a).pos.le
    exact le_rfl
  have he {a b} (ha : 0 < g a) (hab : g a = g b) : a = b := by
    have h (z) (hz : 0 < g z) : (f z).label = p := by
      by_contra h
      simp [g, coord, h] at hz
    have h₁ := h a ha
    have h₂ := h b (ha.trans_eq hab)
    exact hi (Space.ext (h₁.trans h₂.symm) (by simpa [g, coord, h₁, h₂] using hab))
  obtain ⟨_, ⟨a, rfl⟩, rfl⟩ := hp
  have ha : 0 < g a := by simpa [g, coord] using (f a).pos
  have hne : g a ≠ g (-a) := fun hh ↦ (Circle.neg_ne_self a).symm (he ha hh)
  obtain ⟨u, v, huv, hu, h⟩ := hne.lt_or_gt.elim
    (duplicate_level hg (hn a)) (duplicate_level hg (hn (-a)))
  exact huv (he hu h)

/-- No continuous injection of the circle can have a maximal label in its image. -/
theorem noSimpleClosedCurve [WellFoundedGT P] : NoSimpleClosedCurve (Space P) := by
  intro f
  let x := Function.argmaxOn label (range f) (range_nonempty _)
  have hx : x ∈ range f := Function.argmaxOn_mem _ _ _
  exact not_injective_of_continuous_coord (mem_image_of_mem label hx)
    (continuousOn_coord_of_maximal _ fun _ hy ↦ Function.not_argmaxOn_lt _ _ hy)

/-- No ray space contains an embedded circle, even with infinite ascending chains. -/
theorem not_isEmbedding_circle (f : Circle → Space P) : ¬ IsEmbedding f := by
  intro hf
  have : T2Space (range f) := hf.toHomeomorph.t2Space
  have hc := countable_labels (isLindelof_range hf.continuous)
  have hn : ¬ Injective (fun x : range f ↦ x.val.label) := by
    intro hi
    have h : Countable (label '' range f) := hc.to_subtype
    have h' : Countable (range f) := Injective.countable
      (f := fun x : range f ↦ (⟨x.val.label, mem_image_of_mem label x.property⟩ : label '' range f))
      (fun _ _ he ↦ hi (congrArg Subtype.val he))
    exact ConcentricCircles.not_countable_circle hf.toHomeomorph.injective.countable
  obtain ⟨x, y, he, hne⟩ := not_injective_iff.mp hn
  exact not_injective_of_continuous_coord (f := ⟨f, hf.continuous⟩)
    (mem_image_of_mem label x.property) (continuousOn_coord_of_pair hne he) hf.injective

end TopologyByExample.RayResolution
