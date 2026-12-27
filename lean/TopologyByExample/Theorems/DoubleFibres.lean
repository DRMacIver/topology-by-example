/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Continuous choices on the fibres of an involution

Given a continuous quotient by an involution, a continuous
function to a linear order separating the two points in each double fibre selects two
continuous sections under compactness. Whenever the sections meet,
points on either sheet above a non-cut point away from the meeting
locus are themselves non-cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderClosedTopology α]

/-- A continuous coordinate separating the orbits of an involution forces
a fixed point on a connected space. -/
theorem exists_fixedPoint_of_involutive [ConnectedSpace X] (s : C(X, X))
    (hs : Involutive s) (e : C(X, α)) (he : ∀ x, e x = e (s x) → x = s x) :
    ∃ x, s x = x := by
  obtain ⟨a⟩ := (inferInstance : Nonempty X)
  obtain ⟨b, hb⟩ : ∃ b, e b ≤ e (s b) := by
    rcases le_total (e a) (e (s a)) with h | h
    · exact ⟨a, h⟩
    · exact ⟨s a, by rw [hs]; exact h⟩
  obtain ⟨x, hx⟩ := intermediate_value_univ₂ (a := b) (b := s b) e.continuous
    (e.continuous.comp s.continuous) hb (by rw [comp_apply, hs]; exact hb)
  exact ⟨x, (he x hx).symm⟩

/-- Taking the larger and smaller coordinate in each fibre gives two
continuous sections of a surjection whose fibres are involution orbits. -/
theorem exists_sections_of_involutive [CompactSpace X] [T2Space Y]
    (f : C(X, Y)) (hf : Surjective f) (s : C(X, X)) (hs : Involutive s)
    (ho : ∀ x, f (s x) = f x) (hp : ∀ x y, f x = f y → x = y ∨ x = s y)
    (e : C(X, α)) (he : ∀ x, e x = e (s x) → x = s x) :
    ∃ a b : C(Y, X), LeftInverse f a ∧ LeftInverse f b ∧
      (∀ y, b y = s (a y)) ∧ ∀ x, a (f x) = x ∨ b (f x) = x := by
  let A := {x | e (s x) ≤ e x}
  have hA : IsClosed A := isClosed_le (e.continuous.comp s.continuous) e.continuous
  have := isCompact_iff_compactSpace.mp hA.isCompact
  let F : A → Y := fun x ↦ f x
  have hF : Bijective F := by
    constructor
    · rintro ⟨x, hx⟩ ⟨y, hy⟩ h
      apply Subtype.ext
      rcases hp x y h with hxy | rfl
      · exact hxy
      · change e (s (s y)) ≤ e (s y) at hx
        rw [hs] at hx
        exact (he y (le_antisymm hx hy)).symm
    · intro y
      obtain ⟨x, rfl⟩ := hf y
      rcases le_total (e (s x)) (e x) with hx | hx
      · exact ⟨⟨x, hx⟩, rfl⟩
      · exact ⟨⟨s x, by change e (s (s x)) ≤ _; rw [hs]; exact hx⟩, ho x⟩
  let g := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F hF)
    (f.continuous.comp continuous_subtypeVal)
  let a : C(Y, X) := (ContinuousMap.subtypeVal A).comp g.symm.toContinuousMap
  have ha : LeftInverse f a := fun y ↦ g.apply_symm_apply y
  refine ⟨a, s.comp a, ha, fun y ↦ (ho _).trans (ha y), fun _ ↦ rfl, fun x ↦ ?_⟩
  rcases hp _ _ (ha (f x)) with hx | hx
  · exact Or.inl hx
  · exact Or.inr ((congrArg s hx).trans (hs x))

/-- A non-cut point lifts to non-cut points along a pair of continuous
sections which meet somewhere else and cover the domain. -/
theorem isPreconnected_compl_of_sections [PreconnectedSpace Y]
    {f : X → Y} {a b : C(Y, X)} (ha : LeftInverse f a) (hb : LeftInverse f b)
    (hc : ∀ x, a (f x) = x ∨ b (f x) = x) (hm : ∃ u, a u = b u)
    {y : Y} (hy : IsPreconnected ({y}ᶜ : Set Y)) (hne : a y ≠ b y) :
    IsPreconnected ({a y}ᶜ : Set X) := by
  obtain ⟨u, hu⟩ := hm
  have he : ({a y}ᶜ : Set X) = a '' ({y}ᶜ : Set Y) ∪ range b := by
    ext x
    constructor
    · intro hx
      rcases hc x with h | h
      · exact Or.inl ⟨f x, fun hf ↦ hx (h.symm.trans (congrArg a hf)), h⟩
      · exact Or.inr ⟨f x, h⟩
    · rintro (⟨z, hz, rfl⟩ | ⟨z, rfl⟩)
      · exact fun h ↦ hz (ha.injective h)
      · intro h
        have he : z = y := (hb z).symm.trans ((congrArg f h).trans (ha y))
        exact hne (h.symm.trans (congrArg b he))
  rw [he]
  exact (hy.image a a.continuous.continuousOn).union (a u)
    ⟨u, fun h ↦ hne (h ▸ hu), rfl⟩ ⟨u, hu.symm⟩ (isPreconnected_range b.continuous)

end TopologyByExample
