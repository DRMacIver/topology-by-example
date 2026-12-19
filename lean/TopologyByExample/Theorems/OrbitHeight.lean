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

In a space with torsion homeomorphism group, comparable points of a single orbit
are indistinguishable. With only finitely many orbits each nonempty subset has a
maximal and a minimal element in the specialisation preorder. In particular, Scott
spaces and C-spaces satisfying the two group hypotheses are Alexandrov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [TorsionHomeomorphismGroup X]

/-- A shift up the specialisation preorder within one orbit reverses by periodicity. -/
theorem SpecLE.reverse_of_sameOrbit {x y : X} (h : SpecLE x y)
    (horb : Quotient.mk (homeoOrbitSetoid X) x = Quotient.mk (homeoOrbitSetoid X) y) :
    SpecLE y x := by
  obtain ⟨e, rfl⟩ := Quotient.exact horb
  obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out e
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have grow (m : ℕ) : SpecLE (e x) ((e : X → X)^[m + 1] x) := by
    induction m with
    | zero => exact specLE_refl _
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact (h.map e.continuous).trans (ih.map e.continuous)
  simpa only [hp, id_eq] using grow k

-- Minimise the set of colours above a point. Moving strictly upwards loses its colour.
private theorem exists_maximal_of_finite_colouring {α β : Type*} [Finite β] (q : α → β)
    (r : α → α → Prop) (refl : ∀ x, r x x) (trans : ∀ {x y z}, r x y → r y z → r x z)
    (same : ∀ {x y}, r x y → q x = q y → r y x) {s : Set α} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, r x y → r y x := by
  let colours (x : α) := q '' {y | r x y}
  obtain ⟨x, hx, hmin⟩ := Set.Finite.exists_minimalFor' colours s (Set.toFinite _) hs
  refine ⟨x, hx, fun y hy hxy ↦ ?_⟩
  have hsub : colours y ⊆ colours x :=
    image_mono fun _ hyz ↦ trans hxy hyz
  obtain ⟨z, hyz, hq⟩ := hmin hy hsub (mem_image_of_mem q (refl x))
  exact trans hyz (same (trans hxy hyz) hq.symm)

variable [FinitelyManyOrbitsSpace X]

/-- Choose a point for which the set of orbits above it is minimal under inclusion. -/
theorem exists_specPreorderMaximal_of_torsion_finitelyManyOrbits {s : Set X}
    (hs : s.Nonempty) : ∃ x ∈ s, ∀ y ∈ s, SpecLE x y → SpecLE y x := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact exists_maximal_of_finite_colouring (Quotient.mk (homeoOrbitSetoid X))
    SpecLE specLE_refl SpecLE.trans SpecLE.reverse_of_sameOrbit hs

/-- Directedness turns a maximal element into a greatest element even in the preorder. -/
theorem exists_specGreatest_of_torsion_finitelyManyOrbits {D : Set X} (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) : ∃ x ∈ D, ∀ y ∈ D, SpecLE y x := by
  obtain ⟨x, hx, hmax⟩ := exists_specPreorderMaximal_of_torsion_finitelyManyOrbits hne
  refine ⟨x, hx, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
  exact hyz.trans (hmax z hz hxz)

/-- Under finite orbit height, every saturated set is Scott open. -/
theorem IsSaturated.isScottOpenSpec_of_torsion_finitelyManyOrbits {U : Set X}
    (hu : IsSaturated U) : IsScottOpenSpec U := by
  refine ⟨hu, fun D hne hd s hs hsu ↦ ?_⟩
  obtain ⟨x, hx, hgreat⟩ := exists_specGreatest_of_torsion_finitelyManyOrbits hne hd
  exact ⟨x, hx, isSaturated_iff_forall_specLE.mp hu s hsu x (hs.2 x hgreat)⟩

/-- A Scott space with finitely many orbits and torsion homeomorphism group is Alexandrov. -/
theorem alexandrovDiscrete_of_scott_torsion_finitelyManyOrbits [ScottTopologySpace X] :
    AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr ?_⟩
  exact (isSaturated_sInter fun W hW ↦
    IsOpen.isSaturated (hS W hW)).isScottOpenSpec_of_torsion_finitelyManyOrbits

/-- In a C-space, a maximal point whose saturation is a neighbourhood of x
belongs to every open neighbourhood of x. -/
theorem alexandrovDiscrete_of_cSpace_torsion_finitelyManyOrbits [CSpace X] :
    AlexandrovDiscrete X := by
  refine ⟨fun S hS ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  let A := {y : X | x ∈ interior (saturation {y})}
  obtain ⟨a, _, ha⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  obtain ⟨y, hy, hmax⟩ := exists_specPreorderMaximal_of_torsion_finitelyManyOrbits
    (show A.Nonempty from ⟨a, ha⟩)
  refine ⟨interior (saturation {y}), fun w hw W hW ↦ ?_, isOpen_interior, hy⟩
  obtain ⟨z, ⟨hzW, hzy⟩, hz⟩ := CSpace.exists_mem_interior_saturation _
    ((hS W hW).inter isOpen_interior) x ⟨hx W hW, hy⟩
  have hyz : SpecLE y z := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset hzy
  have hyW := specLE_iff_forall_isOpen.mp (hmax z hz hyz) W (hS W hW) hzW
  exact interior_subset hw W ⟨hS W hW, singleton_subset_iff.mpr hyW⟩

variable [T0Space X]

omit [FinitelyManyOrbitsSpace X] in
/-- Comparable points in a single orbit coincide in a T₀ space by periodicity. -/
theorem SpecLE.eq_of_sameOrbit {x y : X} (h : SpecLE x y)
    (horb : Quotient.mk (homeoOrbitSetoid X) x = Quotient.mk (homeoOrbitSetoid X) y) :
    x = y :=
  h.antisymm (h.reverse_of_sameOrbit horb)

/-- Every nonempty subset has a maximal element for the specialisation order. -/
theorem exists_specMaximal_of_torsion_finitelyManyOrbits {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, SpecLE x y → x = y := by
  obtain ⟨x, hx, hmax⟩ := exists_specPreorderMaximal_of_torsion_finitelyManyOrbits hs
  exact ⟨x, hx, fun y hy hxy ↦ hxy.antisymm (hmax y hy hxy)⟩

/-- Every nonempty subset has a minimal element for the specialisation order. -/
theorem exists_specMinimal_of_torsion_finitelyManyOrbits {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, SpecLE y x → y = x := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  obtain ⟨x, hx, hmin⟩ := exists_maximal_of_finite_colouring
    (Quotient.mk (homeoOrbitSetoid X)) (fun x y ↦ SpecLE y x) specLE_refl
    (fun h₁ h₂ ↦ h₂.trans h₁) (fun h he ↦ h.reverse_of_sameOrbit he.symm) hs
  exact ⟨x, hx, fun y hy hyx ↦ hyx.antisymm (hmin y hy hyx)⟩

/-- A maximal point of a nonempty directed subset is its greatest element. -/
theorem dSpace_of_t0_torsion_finitelyManyOrbits : DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hD hd := by
    obtain ⟨x, hx, hg⟩ := exists_specGreatest_of_torsion_finitelyManyOrbits hD hd
    exact ⟨x, ⟨hg, fun _ hu ↦ hu x hx⟩, subset_closure hx⟩

/-- A minimal point of the specialisation order is closed. -/
theorem hasClosedPoint_of_t0_torsion_finitelyManyOrbits [Nonempty X] : HasClosedPoint X := by
  obtain ⟨x, _, hmin⟩ := exists_specMinimal_of_torsion_finitelyManyOrbits
    (Set.univ_nonempty (α := X))
  exact ⟨x, isClosed_of_closure_subset fun y hy ↦ hmin y (mem_univ y) hy⟩

end TopologyByExample
