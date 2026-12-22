/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize

/-!
# Selecting a finite set of exceptional points by their orbits

Whole orbits preserve all quotient symmetries. Removing one chosen
point from its own orbit instead forces every symmetry of the
marked space to fix that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

private def orb (x : X) := range (fun f : X ≃ₜ X ↦ f x)

private theorem mem_orb (x : X) : x ∈ orb x := ⟨Homeomorph.refl X, rfl⟩

private theorem orb_equiv (x y : X) (f : X ≃ₜ X) : y ∈ orb x ↔ f y ∈ orb x := by
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨g.trans f, rfl⟩
  rintro ⟨g, hg⟩
  exact ⟨g.trans f.symm, (congrArg f.symm hg).trans (f.symm_apply_apply _)⟩

private theorem orb_middle {x y : X} (ho : ¬IsOpen ({x} : Set X))
    (hc : ¬IsClosed ({x} : Set X)) (hy : y ∈ orb x) :
    ¬IsOpen ({y} : Set X) ∧ ¬IsClosed ({y} : Set X) := by
  obtain ⟨f, rfl⟩ := hy
  obtain ⟨h₁, h₂⟩ := endpoint_image f x
  exact ⟨mt h₁.mp ho, mt h₂.mp hc⟩

variable [ArtinianSpace X] [Infinite X] [FiniteHomeomorphismGroup X]

/-- A finite set of at least two points, none isolated or closed.
It can be made invariant, or its stabilizer can be made to fix an
unmarked point of the same kind. -/
theorem orbit_marks (H : Prop) :
    ∃ (E : Set X) (d e : X), E.Finite ∧ d ∈ E ∧ e ∈ E ∧ e ≠ d ∧
      (∀ x ∈ E, ¬IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) ∧
      (¬H → ∀ (f : X ≃ₜ X) (x : X), x ∈ E ↔ f x ∈ E) ∧
      (H → ∃ z ∉ E, ¬IsOpen ({z} : Set X) ∧ ¬IsClosed ({z} : Set X) ∧
        ∀ f : X ≃ₜ X, f z ∉ E → f z = z) := by
  have := FiniteHomeomorphismGroup.out (X := X)
  obtain ⟨d, e, hd, hnd, he, hne, hed⟩ := two_middle (X := X)
  let D := orb d ∪ orb e
  have hD : D.Finite := (finite_range _).union (finite_range _)
  obtain ⟨z, hz⟩ := (hD.union (finite_ends X)).exists_notMem
  have hzo : ¬IsOpen ({z} : Set X) := fun ho ↦ hz (Or.inr (Or.inl ho))
  have hzc : ¬IsClosed ({z} : Set X) := fun hc ↦ hz (Or.inr (Or.inr hc))
  let E := D ∪ {x | H ∧ x ∈ orb z ∧ x ≠ z}
  have hF : E.Finite :=
    hD.union ((show (orb z).Finite from finite_range _).subset fun _ hx ↦ hx.2.1)
  refine ⟨E, d, e, hF, Or.inl (Or.inl (mem_orb _)), Or.inl (Or.inr (mem_orb _)), hed,
    ?_, ?_, ?_⟩
  · rintro x ((hx | hx) | ⟨-, hx, -⟩)
    · exact orb_middle hd hnd hx
    · exact orb_middle he hne hx
    exact orb_middle hzo hzc hx
  · intro hn f x
    simp only [E, D, mem_union, mem_ofPred_eq, hn, false_and, or_false]
    exact or_congr (orb_equiv _ _ f) (orb_equiv _ _ f)
  intro hH
  refine ⟨z, ?_, hzo, hzc, fun f hx ↦ by_contra fun h' ↦
    hx (Or.inr ⟨hH, ⟨f, rfl⟩, h'⟩)⟩
  rintro (h | h)
  · exact hz (Or.inl h)
  exact h.2.2 rfl

end TopologyByExample.MarkedFibres.InfiniteBase
