/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties

/-!
# Sobriety of $T_1$ spaces whose irreducible sets are points

In a $T_1$ space the closure of a point is the point itself, so the space is sober exactly when
every nonempty irreducible closed set is a singleton. This file records three consequences.

* `soberSpace_of_subsingleton`: a $T_1$ space in which every preirreducible set has at most one
  point is sober.
* `soberSpace_of_scatteredSpace`: a scattered $T_1$ space is sober. In an irreducible set with two
  points, every open set meeting the set at a point `x` also meets it away from `x` (it meets the
  open set `{x}ᶜ` inside the irreducible set), so the set is dense in itself.
* `not_soberSpace_of_preirreducibleSpace`: a nontrivial $T_1$ space in which any two nonempty open
  sets meet is not sober, since the whole space is an irreducible closed set with more than one
  point.

These are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29BSober

open TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A $T_1$ space in which every preirreducible set has at most one point is sober. -/
theorem soberSpace_of_subsingleton [T1Space X]
    (h : ∀ S : Set X, IsPreirreducible S → S.Subsingleton) : SoberSpace X where
  sober {S} hS hSc := by
    obtain ⟨x, hx⟩ := hS.nonempty
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, closure_singleton]
    exact ((h S hS.isPreirreducible).eq_singleton_of_mem hx).symm

/-- In a preirreducible set, a point `x` with an open set meeting the set only at `x` is the only
point of the set, provided points are closed. -/
theorem subsingleton_of_isolated [T1Space X] {S : Set X} (hS : IsPreirreducible S) {x : X}
    (hx : x ∈ S) {U : Set X} (hU : IsOpen U) (hxU : x ∈ U) (hUS : U ∩ S ⊆ {x}) :
    S.Subsingleton := by
  suffices ∀ y ∈ S, y = x from fun a ha b hb ↦ (this a ha).trans (this b hb).symm
  intro y hy
  by_contra hyx
  obtain ⟨z, hzS, hzU, hzx⟩ := hS U {x}ᶜ hU isOpen_compl_singleton ⟨x, hx, hxU⟩ ⟨y, hy, hyx⟩
  exact hzx (hUS ⟨hzU, hzS⟩)

/-- A scattered $T_1$ space is sober. -/
theorem soberSpace_of_scatteredSpace [T1Space X] [ScatteredSpace X] : SoberSpace X := by
  refine soberSpace_of_subsingleton fun S hS ↦ ?_
  by_contra hns
  have hpre : Preperfect S := by
    intro x hx
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    by_contra hno
    push Not at hno
    exact hns (subsingleton_of_isolated hS hx hV hxV fun z ⟨hzV, hzS⟩ ↦ hno z ⟨hVU hzV, hzS⟩)
  have := ScatteredSpace.eq_empty_of_preperfect S hpre
  exact hns (this ▸ subsingleton_empty)

/-- A nontrivial $T_1$ space in which any two nonempty open sets meet is not sober. -/
theorem not_soberSpace_of_preirreducibleSpace [T1Space X] [PreirreducibleSpace X]
    [Nontrivial X] : ¬ SoberSpace X := by
  intro _
  have : IrreducibleSpace X := { toNonempty := inferInstance }
  obtain ⟨x, hx⟩ := QuasiSober.sober (S := (univ : Set X))
    (IrreducibleSpace.isIrreducible_univ X) isClosed_univ
  rw [IsGenericPoint, closure_singleton] at hx
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have ha : a ∈ ({x} : Set X) := hx ▸ mem_univ a
  have hb : b ∈ ({x} : Set X) := hx ▸ mem_univ b
  exact hab (ha.trans hb.symm)

end TopologyByExample.OpenProblems.Solutions.Sweep29BSober
