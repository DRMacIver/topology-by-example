/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanSectionCodes
public import Mathlib.Topology.GDelta.Basic

/-!
# A category theorem for coded sections

The ambient cube has no countable base. To test whether a vertical section
is dense it suffices to test cylinders on its countable support. For a dense
coded relation this gives dense sections off a meagre set of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {n : ℕ} {d : Directive}

private def tests (d : Directive) : Set Pattern :=
  {p | (cylinder p).Nonempty ∧ ∀ a ∈ p, a.1 ∈ lastSupport d}

private theorem countable_tests (d : Directive) : (tests d).Countable := by
  have hc := (countable_lastSupport d).prod (countable_univ (α := ZMod 2))
  apply ((countable_ofPred_finite_subset hc).preimage
    (Finset.coe_injective (α := OmegaOne × ZMod 2))).mono
  exact fun p hp ↦ ⟨p.finite_toSet, fun a ha ↦ ⟨hp.2 a ha, mem_univ _⟩⟩

private theorem dense_of_tests {z : Power n}
    (h : ∀ p ∈ tests d, ∃ y ∈ cylinder p, y ∈ cylinders (sectionCode d z)) :
    Dense (cylinders (sectionCode d z)) := by
  classical
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨b, hb, hs⟩ := exists_cylinder hu hx
  let p := b.filter fun a ↦ a.1 ∈ lastSupport d
  have hp : p ∈ tests d := by
    refine ⟨⟨x, fun a ha ↦ hb a (Finset.mem_filter.mp ha).1⟩, fun a ha ↦ ?_⟩
    exact (Finset.mem_filter.mp ha).2
  obtain ⟨y, hy, hm⟩ := h p hp
  let w : Cube := fun i ↦ if i ∈ lastSupport d then y i else x i
  have he : EqOn y w (support (sectionCode d z)) :=
    fun _ hi ↦ (ite_eq_left (support_sectionCode _ _ hi)).symm
  refine ⟨w, hs ?_, mem_cylinders_of_eqOn he hm⟩
  intro a ha
  by_cases hi : a.1 ∈ lastSupport d
  · exact (ite_eq_left hi).trans (hy _ (Finset.mem_filter.mpr ⟨ha, hi⟩))
  exact (ite_eq_right hi).trans (hb a ha)

private def good (d : Directive) (n : ℕ) (p : Pattern) : Set (Power n) :=
  Prod.fst '' (relation d n ∩ univ ×ˢ cylinder p)

private theorem isOpen_good (d : Directive) (n : ℕ) (p : Pattern) : IsOpen (good d n p) :=
  isOpenMap_fst _ ((isOpen_relation d n).inter (isOpen_univ.prod (isOpen_cylinder p)))

private theorem dense_good (hd : Dense (relation d n)) {p : Pattern} (hp : p ∈ tests d) :
    Dense (good d n p) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, hy, hz⟩ := hd.exists_mem_open (hu.prod (isOpen_cylinder p)) (hn.prod hp.1)
  exact ⟨x.1, hy, x, ⟨hx, mem_univ _, hz⟩, rfl⟩

/-- Outside a meagre set of tuples, the vertical section of a dense coded relation is dense. -/
theorem meagre_bad_sections (hd : Dense (relation d n)) :
    IsMeagre {z : Power n | ¬ Dense (cylinders (sectionCode d z))} := by
  have hm : IsMeagre (⋃ p ∈ tests d, (good d n p)ᶜ) := by
    refine isMeagre_biUnion (countable_tests _) fun p hp ↦ ?_
    exact (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨isOpen_good _ _ _, dense_good hd hp⟩).2.isMeagre
  apply IsMeagre.mono _ hm
  intro z hz
  by_contra h
  apply hz
  apply dense_of_tests
  intro p hp
  have hg : z ∈ good d n p := by
    by_contra hn
    exact h (mem_iUnion₂.mpr ⟨p, hp, hn⟩)
  obtain ⟨⟨x, y⟩, ⟨hx, _, hy⟩, he⟩ := hg
  change x = z at he
  subst x
  exact ⟨y, hy, mem_sectionCode_iff.mpr hx⟩

end TopologyByExample.LuzinBoolean
