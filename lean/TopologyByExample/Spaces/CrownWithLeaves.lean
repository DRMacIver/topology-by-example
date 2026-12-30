/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairOrbitActions
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.DeriveFintype

/-!
# A four-point crown with two leaves

Attaching one leaf to each root turns the roots into cut points while keeping every orbit
of size two. Flipping all three pairs at once is a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.CrownWithLeaves

/-- Two roots, two hubs above both roots and a leaf above each root. -/
inductive Point where
  | root (i : Bool)
  | hub (i : Bool)
  | leaf (i : Bool)
  deriving DecidableEq, Fintype

open Point

instance : Nontrivial Point := ⟨root false, root true, by simp⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ i, root i ∈ U → leaf i ∈ U ∧ ∀ j, hub j ∈ U
  isOpen_univ := by simp
  isOpen_inter U V h k i hmem := by
    obtain ⟨hl, hh⟩ := h i hmem.1
    obtain ⟨kl, kh⟩ := k i hmem.2
    exact ⟨⟨hl, kl⟩, fun j ↦ ⟨hh j, kh j⟩⟩
  isOpen_sUnion S h i hmem := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hmem
    obtain ⟨hl, hh⟩ := h U hU i hx
    exact ⟨mem_sUnion.mpr ⟨U, hU, hl⟩, fun j ↦ mem_sUnion.mpr ⟨U, hU, hh j⟩⟩

private theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ ∀ i, root i ∈ U → leaf i ∈ U ∧ ∀ j, hub j ∈ U := Iff.rfl

/-- The six-point space is finite. -/
theorem finite : Finite Point := inferInstance

private theorem univ_of_root {U : Set Point} (h : IsClopen U) (hx : root false ∈ U) :
    U = univ := by
  have hr (i : Bool) : root i ∈ U := by
    by_contra hn
    exact (isOpen_iff.mp h.compl.isOpen i hn).2 false ((isOpen_iff.mp h.isOpen false hx).2 false)
  apply eq_univ_of_forall
  rintro (i | i | i)
  · exact hr i
  · exact (isOpen_iff.mp h.isOpen false hx).2 i
  · exact (isOpen_iff.mp h.isOpen i (hr i)).1

private theorem preconnected : PreconnectedSpace Point := by
  refine preconnectedSpace_iff_clopen.mpr fun U h ↦ ?_
  by_cases hr : root false ∈ U
  · exact Or.inr (univ_of_root h hr)
  · exact Or.inl (compl_injective (by simpa using univ_of_root h.compl hr))

/-- Deleting a root separates the corresponding leaf from all other remaining points. -/
theorem hasCutPoint : HasCutPoint Point := by
  have := preconnected
  refine ⟨root false, fun h ↦ ?_⟩
  have ho : IsOpen ({leaf false} : Set Point) := isOpen_iff.mpr (by simp)
  have hp : IsOpen ({root false, leaf false}ᶜ : Set Point) := isOpen_iff.mpr (by simp)
  obtain ⟨x, _, hx, hy⟩ := h _ _ ho hp (by intro x; simp; tauto)
    ⟨leaf false, by simp⟩ ⟨hub false, by simp⟩
  exact hy (Or.inr hx)

/-- The roots are the nonisolated points. -/
private def IsRoot (x : Point) := ¬ IsOpen ({x} : Set Point)

private theorem isRoot_iff {x : Point} : IsRoot x ↔ ∃ i, x = root i := by
  cases x <;> simp [IsRoot, isOpen_iff]

private theorem map_root (e : Point ≃ₜ Point) (x : Point) : IsRoot (e x) ↔ IsRoot x := by
  unfold IsRoot
  simpa using (e.isOpen_image (s := {x})).not

/-- The hubs lie in every open set that contains a root. -/
private def IsHub (x : Point) :=
  ∀ U : Set Point, IsOpen U → ∀ y ∈ U, IsRoot y → x ∈ U

private theorem isHub_iff {x : Point} : IsHub x ↔ ∃ i, x = hub i := by
  constructor
  · intro h
    have hu (i : Bool) : x ∈ ({root i, leaf i, hub true, hub false} : Set Point) :=
      h _ (isOpen_iff.mpr (by simp)) (root i)
        (by simp) (isRoot_iff.mpr ⟨i, rfl⟩)
    have h₀ := hu false
    have h₁ := hu true
    cases x <;> simp_all
  · rintro ⟨i, rfl⟩ U ho y hy hr
    obtain ⟨j, rfl⟩ := isRoot_iff.mp hr
    exact (isOpen_iff.mp ho j hy).2 i

private theorem map_hub (e : Point ≃ₜ Point) (x : Point) : IsHub (e x) ↔ IsHub x := by
  have hm (f : Point ≃ₜ Point) (z : Point) (hz : IsHub z) : IsHub (f z) := by
    intro U ho y hy hr
    exact hz _ (ho.preimage f.continuous) (f.symm y) (by simpa)
      ((map_root f.symm y).mpr hr)
  exact ⟨fun h ↦ by simpa using hm e.symm (e x) h, hm e x⟩

/-- Exchange the two points of each pair. -/
private def flip : Point → Point
  | root i => root (!i)
  | leaf i => leaf (!i)
  | hub i => hub (!i)

/-- Roots, hubs and leaves form three invariant pairs. -/
theorem abelian : AbelianHomeomorphismGroup Point := by
  refine HomeoGroups.abelian_of_pair_orbits fun x ↦ ⟨flip x, fun e ↦ ?_⟩
  have hr := map_root e x
  have hh := map_hub e x
  generalize e x = y at *
  cases x <;> cases y <;> rename_i a b <;> cases a <;> cases b <;>
    simp_all [isRoot_iff, isHub_iff, flip]

private theorem flip_flip (x : Point) : flip (flip x) = x := by cases x <;> simp [flip]

private theorem continuous_flip : Continuous flip := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun i hi ↦ ?_
  obtain ⟨hl, hh⟩ := isOpen_iff.mp hu (!i) hi
  exact ⟨hl, fun j ↦ hh (!j)⟩

/-- Simultaneously flipping the three pairs moves every point. -/
theorem noFixedPointProperty : ¬ HomeomorphismFixedPointProperty Point := by
  intro h
  obtain ⟨x, hx⟩ := h.out ⟨⟨flip, flip, flip_flip, flip_flip⟩, continuous_flip, continuous_flip⟩
  change flip x = x at hx
  cases x <;> simp [flip] at hx

end TopologyByExample.CrownWithLeaves
