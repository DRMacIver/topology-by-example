/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Data.Fintype.Powerset
import Mathlib.Order.Preorder.Finite

/-!
# Finite height from homeomorphism orbits

In a T₀ space with torsion homeomorphism group, every orbit is an antichain in the
specialisation order. With only finitely many orbits, every nonempty subset therefore
has a maximal and a minimal element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T0Space X] [TorsionHomeomorphismGroup X]

/-- Comparable points in a single homeomorphism orbit coincide by periodicity. -/
theorem SpecLE.eq_of_sameOrbit {x y : X} (h : SpecLE x y)
    (horb : Quotient.mk (homeoOrbitSetoid X) x = Quotient.mk (homeoOrbitSetoid X) y) :
    x = y := by
  obtain ⟨e, he⟩ := Quotient.exact horb
  obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out e
  have hs : SpecLE x (e x) := he.symm ▸ h
  have iter (k : ℕ) : SpecLE x ((e : X → X)^[k] x) := by
    induction k with
    | zero => exact specLE_refl x
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact hs.trans (ih.map e.continuous)
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have back := (iter k).map e.continuous
  rw [← Function.iterate_succ_apply' (e : X → X) k x, hp, he] at back
  exact h.antisymm back

-- Minimise the set of colours above a point. Moving strictly upwards loses its colour.
private theorem exists_maximal_of_finite_colouring {α β : Type*} [Finite β] (q : α → β)
    (r : α → α → Prop) (refl : ∀ x, r x x) (trans : ∀ {x y z}, r x y → r y z → r x z)
    (same : ∀ {x y}, r x y → q x = q y → x = y) {s : Set α} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, r x y → r y x := by
  let colours (x : α) := q '' {y | r x y}
  obtain ⟨x, hx, hmin⟩ := Set.Finite.exists_minimalFor' colours s (Set.toFinite _) hs
  refine ⟨x, hx, fun y hy hxy ↦ ?_⟩
  have hsub : colours y ⊆ colours x :=
    image_mono fun _ hyz ↦ trans hxy hyz
  obtain ⟨z, hyz, hq⟩ := hmin hy hsub (mem_image_of_mem q (refl x))
  exact (same (trans hxy hyz) hq.symm).symm ▸ hyz

variable [FinitelyManyOrbitsSpace X]

/-- Every nonempty subset has a maximal element for the specialisation order. -/
theorem exists_specMaximal_of_torsion_finitelyManyOrbits {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, SpecLE x y → x = y := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨x, hx, hmax⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) SpecLE specLE_refl SpecLE.trans SpecLE.eq_of_sameOrbit hs
  exact ⟨x, hx, fun y hy hxy ↦ hxy.antisymm (hmax y hy hxy)⟩

/-- Every nonempty subset has a minimal element for the specialisation order. -/
theorem exists_specMinimal_of_torsion_finitelyManyOrbits {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, SpecLE y x → y = x := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨x, hx, hmin⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) (fun h he ↦ (h.eq_of_sameOrbit he.symm).symm) hs
  exact ⟨x, hx, fun y hy hyx ↦ hyx.antisymm (hmin y hy hyx)⟩

/-- A maximal point of a nonempty directed subset is its greatest element. -/
theorem dSpace_of_t0_torsion_finitelyManyOrbits : DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hD hd := by
    obtain ⟨x, hx, hmax⟩ := exists_specMaximal_of_torsion_finitelyManyOrbits hD
    refine ⟨x, ⟨?_, fun _ hu ↦ hu x hx⟩, subset_closure hx⟩
    intro y hy
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact (hmax z hz hxz).symm ▸ hyz

/-- A minimal point of the specialisation order is closed. -/
theorem hasClosedPoint_of_t0_torsion_finitelyManyOrbits [Nonempty X] : HasClosedPoint X := by
  obtain ⟨x, _, hmin⟩ := exists_specMinimal_of_torsion_finitelyManyOrbits
    (Set.univ_nonempty (α := X))
  exact ⟨x, isClosed_of_closure_subset fun y hy ↦ hmin y (mem_univ y) hy⟩

end TopologyByExample
