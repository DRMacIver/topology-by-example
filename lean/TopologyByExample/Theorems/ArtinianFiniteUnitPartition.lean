/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBounded
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
public import Mathlib.Topology.ExtremallyDisconnected
import all TopologyByExample.Theorems.ArtinianFiniteUnitMovingCut
import all TopologyByExample.Theorems.ArtinianFiniteUnitBounded
import all TopologyByExample.Theorems.InseparableActions
import Mathlib.Tactic.TypeStar

/-!
# Fixed isolated points and abelian actions on partitions

Openness of the closure of an isolated point detects the image of that
point from any fixed indistinguishability class in its closure.
For a partition topology, a fixed point of every homeomorphism forces
exactly one singleton block. Commutativity leaves room for at most
one other block, necessarily of size two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace AbelianHomeomorphismGroup

variable {X : Type*} [TopologicalSpace X] [AbelianHomeomorphismGroup X]
  [CompactSpace X] [ExtremallyDisconnected X]

/-- Each isolated point is fixed if there are no closed points. -/
theorem fixed_isolated (hn : ¬ HasClosedPoint X) (e : X ≃ₜ X) {p : X}
    (hp : IsOpen ({p} : Set X)) : e p = p := by
  obtain ⟨y, hy, hyc | ⟨z, hz, hyz⟩⟩ := ExceptionalClosedPoints.test
    (E := {y : X | ∃ z ≠ y, Inseparable y z})
    (fun _ b ha _ h ↦ by_contra fun hn ↦ ha ⟨b, Ne.symm hn, h⟩) p isClosed_closure.isCompact
  · exact (hn ⟨y, hyc⟩).elim
  have hpy := specializes_iff_mem_closure.mpr hy
  have hey := (hpy.map e.continuous).trans (pair hz hyz e).specializes
  have he := hey.mem_open (ExtremallyDisconnected.open_closure _ hp) hy
  have ho : IsOpen ({e p} : Set X) := by simpa using e.isOpenMap _ hp
  exact (show p ∈ ({e p} : Set X) from
    (specializes_iff_mem_closure.mpr he).mem_open ho (mem_singleton _)).symm

/-- An isolated point guarantees a fixed point for every homeomorphism. -/
theorem hfpp_extremallyDisconnected [HasIsolatedPoint X] (hn : ¬ HasClosedPoint X) :
    HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨fun e ↦ ⟨p, fixed_isolated hn e hp⟩⟩

end AbelianHomeomorphismGroup

namespace IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X]
  {m : X → Cardinal.{u}} {p : Y → X} (h : IndiscreteFibres m p)

include h

private theorem unique_singleton [HomeomorphismFixedPointProperty Y] :
    Subsingleton {x // m x = 1} := by
  classical
  by_contra hn
  have := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨e, he⟩ := HomeoGroups.exists_derangement {x // m x = 1}
  let f := e.subtypeCongr (Equiv.refl _)
  let d : X ≃ₜ X :=
    { toEquiv := f
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  obtain ⟨x, hx, hm⟩ := h.hfpp_iff.mp inferInstance d (by
    intro x
    change m x = m (f x)
    dsimp only [f]
    by_cases hh : m x = 1
    · rw [Equiv.Perm.subtypeCongr.left_apply e _ hh, hh, (e ⟨x, hh⟩).property]
    rw [Equiv.Perm.subtypeCongr.right_apply e _ hh]
    rfl)
  change f x = x at hx
  dsimp only [f] at hx
  rw [Equiv.Perm.subtypeCongr.left_apply e _ hm] at hx
  exact he ⟨x, hm⟩ (Subtype.ext hx)

private theorem unique_multiple [AbelianHomeomorphismGroup Y] {x z : X}
    (hx : m x ≠ 1) (hz : m z ≠ 1) : x = z := by
  classical
  let d : X ≃ₜ X :=
    { toEquiv := Equiv.swap x z
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have g := (h.abelian_iff.mp inferInstance).2
  have eq := (g x hx).1.trans (g z hz).1.symm
  have fix := (g x hx).2 d (by
    intro a
    change m a = m (Equiv.swap x z a)
    by_cases ax : a = x
    · rwa [ax, Equiv.swap_apply_left]
    by_cases az : a = z
    · rw [az, Equiv.swap_apply_right, eq]
    rw [Equiv.swap_apply_of_ne_of_ne ax az])
  exact fix.symm.trans (Equiv.swap_apply_left x z)

private theorem small [AbelianHomeomorphismGroup Y] [HomeomorphismFixedPointProperty Y]
    (hk : 4 ≤ Cardinal.mk Y) : False := by
  obtain ⟨x, -, hx⟩ := h.hfpp_iff.mp inferInstance (Homeomorph.refl X) (fun _ ↦ rfl)
  obtain ⟨a, rfl⟩ := h.surjective x
  have exceptional (y : Y) (hy : y ≠ a) : m (p y) ≠ 1 := by
    intro h₁
    have := h.unique_singleton
    have eq : p y = p a := congrArg Subtype.val (Subsingleton.elim
      (⟨p y, h₁⟩ : {x // m x = 1}) ⟨p a, hx⟩)
    have := (h.singleton_iff _).mp hx
    exact hy (congrArg Subtype.val (Subsingleton.elim
      (⟨y, eq⟩ : {z // p z = p a}) ⟨a, rfl⟩))
  obtain ⟨b, hb, -, -⟩ := PointStabilizers.outside hk a a a
  have two := ((h.abelian_iff.mp inferInstance).2 _ (exceptional b hb)).1
  rw [← h.size] at two
  obtain ⟨c, -, hc⟩ := (Cardinal.mk_eq_two_iff' ⟨b, rfl⟩).mp two
  obtain ⟨z, ha, he, hz⟩ := PointStabilizers.outside hk a b c.val
  have eq := h.unique_multiple (exceptional z ha) (exceptional b hb)
  exact hz (congrArg Subtype.val (hc ⟨z, eq⟩ (fun e ↦ he (congrArg Subtype.val e))))

end IndiscreteFibres

/-- A partition topology with at least four points and commuting homeomorphisms
has a homeomorphism without fixed points. -/
theorem AbelianHomeomorphismGroup.no_hfpp_r0 {X : Type*} [TopologicalSpace X]
    [AbelianHomeomorphismGroup X] [R0Space X] [AlexandrovDiscrete X]
    (hk : 4 ≤ Cardinal.mk X) : ¬ HomeomorphismFixedPointProperty X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : AlexandrovDiscrete (SeparationQuotient X) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid X)))
  intro _
  exact (IndiscreteFibres.quotient X).small hk

end TopologyByExample
