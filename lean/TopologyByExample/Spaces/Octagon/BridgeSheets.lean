/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeSide
public import Mathlib.Topology.Covering.Basic

/-!
# Local sheets of a double mapping cylinder

Suppose a map of double mapping cylinders is a pullback on both
attaching squares. An open sheet over an end extends to an open sheet
over its half-open side by including exactly the spokes attached to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {A B X Y Z W : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace W]

theorem local_homeo {f : C(X, Y)} (ho : IsOpenMap f) (hi : IsLocallyInjective f) :
    IsLocalHomeomorph f := by
  rw [isLocalHomeomorph_iff_isLocalHomeomorphOn_univ,
    isLocalHomeomorphOn_iff_isOpenEmbedding_restrict]
  intro x _
  obtain ⟨U, hU, hx, h⟩ := hi x
  exact ⟨U, hU.mem_nhds hx, .of_continuous_injective_isOpenMap
    (f.continuous.comp continuous_subtypeVal) (injOn_iff_injective.mp h)
    (ho.comp hU.isOpenMap_subtypeVal)⟩

/-- The square of attaching maps is a pullback on points. -/
structure Lifts (f : C(A, X)) (f' : C(B, Z)) (l : C(X, Z)) (k : C(A, B)) : Prop where
  /-- The square commutes. -/
  square : ∀ a, l (f a) = f' (k a)
  /-- A matching pair has a lift. -/
  lift : ∀ x b, l x = f' b → ∃ a, f a = x ∧ k a = b
  /-- The lift is unique. -/
  unique : ∀ a b, f a = f b → k a = k b → a = b

namespace Bridge

variable {f : C(A, X)} {g : C(A, Y)} {f' : C(B, Z)} {g' : C(B, W)}
  {l : C(X, Z)} {r : C(Y, W)} {k : C(A, B)}

/-- The open strip emanating from a region at the initial end. -/
def strip (f : C(A, X)) (g : C(A, Y)) (E : Set X) : Set (Bridge f g) :=
  {z | ∃ p : U f g, equivU f g p ∈ E ∧ p.val = z}

theorem strip_open {E : Set X} (he : IsOpen E) : IsOpen (strip f g E) :=
  (openU _ _).isOpenMap_subtypeVal _ (he.preimage (equivU f g).toFun.continuous)

@[simp] theorem left_strip (x : X) (E : Set X) :
    left x ∈ strip f g E ↔ x ∈ E := by
  constructor
  · rintro ⟨p, h, hp⟩
    rw [show p = start f g x from Subtype.ext hp, equivU_start] at h
    exact h
  exact fun h ↦ ⟨start f g x, h, rfl⟩

@[simp] theorem right_strip (y : Y) (E : Set X) : right y ∉ strip f g E := by
  rintro ⟨p, _, hp⟩
  have ht : height p.val < 1 := p.property
  rw [hp, height_right] at ht
  exact lt_irrefl _ ht

@[simp] theorem mid_strip (t : Ioo (0 : I) 1) (a : A) (E : Set X) :
    mid t a ∈ strip f g E ↔ f a ∈ E := by
  constructor
  · rintro ⟨p, h, hp⟩
    rw [show p = ⟨mid t a, (mid_mem _ _ _ _).1⟩ from Subtype.ext hp, equivU_mid] at h
    exact h
  exact fun h ↦ ⟨⟨mid t a, (mid_mem _ _ _ _).1⟩, h, rfl⟩

theorem strip_injective (hl : Lifts f f' l k) (hr : Lifts g g' r k) {E : Set X}
    (he : InjOn l E) : InjOn (map l r k hl.square hr.square) (strip f g E) := by
  intro x hx y hy h
  cases x <;> cases y <;> simp only [left_strip, right_strip, mid_strip, map_left, map_right,
    map_mid, left.injEq, right.injEq, mid.injEq, reduceCtorEq] at h hx hy ⊢
  · exact he hx hy h
  rename_i t a s b
  refine ⟨h.1, hl.unique _ _ (he hx hy ?_) h.2⟩
  rw [hl.square, hl.square, h.2]

theorem map_reverse (hl : Lifts f f' l k) (hr : Lifts g g' r k) (x : Bridge f g) :
    reverse f' g' (map l r k hl.square hr.square x) =
      map r l k hr.square hl.square (reverse f g x) := by
  cases x with
  | left => rfl
  | right => rfl
  | mid t a => rw [← line_mid, map_line, reverse_line, reverse_line, map_line]

theorem map_locally_injective (hl : Lifts f f' l k) (hr : Lifts g g' r k)
    (li : IsLocallyInjective l) (ri : IsLocallyInjective r) :
    IsLocallyInjective (map l r k hl.square hr.square) := by
  intro z
  cases z with
  | left x =>
    obtain ⟨E, he, hx, hi⟩ := li x
    exact ⟨strip f g E, strip_open he, (left_strip _ _).mpr hx, strip_injective hl hr hi⟩
  | mid t a =>
    obtain ⟨E, he, hx, hi⟩ := li (f a)
    exact ⟨strip f g E, strip_open he, (mid_strip _ _ _).mpr hx, strip_injective hl hr hi⟩
  | right y =>
    obtain ⟨E, he, hy, hi⟩ := ri y
    refine ⟨reverse f g ⁻¹' strip g f E, (strip_open he).preimage (reverse _ _).continuous,
      (left_strip _ _).mpr hy, fun a ha b hb h ↦ ?_⟩
    have hm := congrArg (reverse _ _) h
    rw [map_reverse hl hr, map_reverse hl hr] at hm
    have he' := congrArg (reverse _ _) (strip_injective hr hl hi ha hb hm)
    rwa [reverse_reverse, reverse_reverse] at he'

end Bridge

end TopologyByExample.CWOctagon
