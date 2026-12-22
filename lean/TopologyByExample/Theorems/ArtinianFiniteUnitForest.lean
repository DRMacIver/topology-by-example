/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitCuts
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
public import TopologyByExample.Theorems.ArtinianFiniteness
import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Slices.FiniteT0.UpperBoundMaps
import TopologyByExample.Theorems.FiniteCovers
import TopologyByExample.Theorems.ArtinianInflationPoints
import Mathlib.Tactic.TypeStar

/-!
# Lifting the end points of finite semiregular forests

A completely normal semiregular finite order admits a transposition of
maxima if there is any strict comparison. A lift cannot permute two
nonsingleton fibres when the total homeomorphism group is abelian.
At the other end a least point which is a cut still gives a cut after
thickening other points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndiscreteFibres

open FinitePoset FiniteT0

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [Finite X] [T0Space X]
  [CompletelyNormalSpace X] [SemiregularSpace X] {m : X → Cardinal.{u}} {p : Y → X}
  (h : IndiscreteFibres m p)

include h

private theorem isolated [AbelianHomeomorphismGroup Y] (hd : ¬ DiscreteTopology X) :
    HasIsolatedPoint Y := by
  classical
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  rw [discreteTopology_iff_le_eq] at hd
  push Not at hd
  obtain ⟨x, y, l, ne⟩ := hd
  have comp := completelyNormalSpace_iff_comparable_below.mp
    (inferInstance : CompletelyNormalSpace X)
  obtain ⟨a, b, ab, he⟩ := exists_swap comp
    (semiregularSpace_iff_common_upper_bounds.mp inferInstance) (l.lt_of_ne ne)
  have hab : ¬ a ≤ b := by
    intro k
    apply ab
    exact le_antisymm k (by simpa using (he _ _).mpr k)
  have ha : IsMax a := by
    intro z hz
    by_cases za : z = a
    · exact za.le
    have zb : z ≠ b := fun e ↦ hab (e ▸ hz)
    have lb : b ≤ z := by
      simpa only [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne za zb] using
        (he a z).mpr hz
    have hba := (comp z a b hz lb).resolve_left hab
    exact (hab (by simpa using (he _ _).mpr hba)).elim
  have hb : IsMax b := by
    simpa only [Equiv.swap_apply_left] using
      (Decoration.isMax_apply_iff_of_preservesOrder he a).mpr ha
  by_contra hn
  rw [h.endpoints.1] at hn
  have na : m a ≠ 1 := fun k ↦ hn ⟨a, (isOpen_singleton_iff_isMax _).mpr ha, k⟩
  have nb : m b ≠ 1 := fun k ↦ hn ⟨b, (isOpen_singleton_iff_isMax _).mpr hb, k⟩
  have g := (h.abelian_iff.mp inferInstance).2
  have eq := (g a na).1.trans (g b nb).1.symm
  have fix := (g a na).2 (toHomeomorph _ he) (by
    intro z
    change m z = m (Equiv.swap a b z)
    by_cases za : z = a
    · rwa [za, Equiv.swap_apply_left]
    by_cases zb : z = b
    · rw [zb, Equiv.swap_apply_right, eq]
    rw [Equiv.swap_apply_of_ne_of_ne za zb])
  exact ab (fix.symm.trans (Equiv.swap_apply_left a b))

private theorem cut [PreconnectedSpace X] [UltraconnectedSpace X] [HasClosedPoint Y]
    (hd : ¬ DiscreteTopology X) : HasCutPoint Y := by
  obtain ⟨a, ha, hm⟩ := h.endpoints.2.mp inferInstance
  obtain ⟨z, hz⟩ := (HasCutPoint.finite_tree
    (show ¬ Subsingleton X from fun _ ↦ hd inferInstance)).exists_point
  have focal (x : X) : x ⤳ a := by
    obtain ⟨t, hx, ht⟩ := UltraconnectedSpace.exists_specializes x a
    exact (show t = a from ht.mem_closed ha (mem_singleton _)) ▸ hx
  have za : a = z := by
    by_contra hn
    apply hz
    rintro U V hu hv hs ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
    exact (hs hn).elim (fun k ↦ ⟨y, hy, (focal y).mem_open hu k, hyv⟩)
      (fun k ↦ ⟨x, hx, hxu, (focal x).mem_open hv k⟩)
  exact h.cut_iff.mpr ⟨inferInstance, z, hz, za ▸ hm⟩

end TopologyByExample.IndiscreteFibres

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X] [SemiregularSpace X]
  [CompletelyNormalSpace X]

private theorem forest (hr : ¬ R0Space X) :
    Finite (SeparationQuotient X) ∧ CompletelyNormalSpace (SeparationQuotient X) ∧
    SemiregularSpace (SeparationQuotient X) ∧ ¬ DiscreteTopology (SeparationQuotient X) :=
  ⟨FiniteOpens.finite_separation finiteOpens_of_semiregular,
    KolmogorovQuotient.completelyNormalSpace_iff.mpr inferInstance,
    KolmogorovQuotient.semiregularSpace_iff.mpr inferInstance,
    fun _ ↦ hr (KolmogorovQuotient.t1Space_iff_r0Space.mp inferInstance)⟩

/-- A semiregular Artinian forest with abelian action and a strict
comparison must have an isolated point. -/
theorem isolated_of_abelian_forest [AbelianHomeomorphismGroup X] (hr : ¬ R0Space X) :
    HasIsolatedPoint X := by
  obtain ⟨_, _, _, hd⟩ := forest hr
  exact (IndiscreteFibres.quotient X).isolated hd

/-- The closed point of a nontrivial connected semiregular Artinian
forest is a cut point. -/
theorem cut_of_closed_forest [UltraconnectedSpace X] [HasClosedPoint X] (hr : ¬ R0Space X) :
    HasCutPoint X := by
  obtain ⟨_, _, _, hd⟩ := forest hr
  have : UltraconnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.ultraconnectedSpace_iff.mpr inferInstance
  exact (IndiscreteFibres.quotient X).cut hd

end TopologyByExample.ArtinianSpace
