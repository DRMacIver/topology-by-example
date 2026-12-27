/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Disjoint
public import TopologyByExample.Theorems.MaltsevCompact.K.ThomStep
public import TopologyByExample.Theorems.MaltsevCompact.K.ChangeGroup

/-!
# The properties of an equivariant Thom correspondence

A correspondence for a representation by scalars simultaneously covers
all groups, characters and compact base spaces. We will obtain one such
correspondence by splitting off complex lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

/-- A natural family of identifications with the subgroup of classes on the
one-point compactification that vanish at infinity, with a specified Euler class.
Existence of a Thom class is required only for finite groups. -/
structure ThomData (n : ℕ) (V : Type)
    [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V] where
  /-- Correspondence between a base class and its Thom class. -/
  rel : ∀ {G : Type} [Group G] {X : Base G} (χ : G →* Circle),
    K₀ X → K₀ (X.prod (cap χ V)) → Prop
  zero : ∀ {G : Type} [Group G] (X : Base G) (χ : G →* Circle), rel (X := X) χ 0 0
  sub : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle} {a a' : K₀ X} {b b'},
    rel χ a b → rel χ a' b' → rel χ (a - a') (b - b')
  unique : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle} {a : K₀ X} {b b'},
    rel χ a b → rel χ a b' → b = b'
  injective : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle} {a a' : K₀ X} {b},
    rel χ a b → rel χ a' b → a = a'
  at_infinity : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle} {a : K₀ X} {b},
    rel χ a b → pull (infinity X χ V) b = 0
  at_origin : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle} {a : K₀ X} {b},
    rel χ a b → pull (origin X χ V) b = ((1 - twistEnd χ X) ^ n) a
  exists_class : ∀ {G : Type} [Group G] [Finite G] {X : Base G}
    (χ : G →* Circle) (a : K₀ X), ∃ b, rel χ a b
  range : ∀ {G : Type} [Group G] {X : Base G} {χ : G →* Circle}
    {b : K₀ (X.prod (cap χ V))}, pull (infinity X χ V) b = 0 → ∃ a, rel χ a b
  pull_base : ∀ {G : Type} [Group G] {X Y : Base G} {χ : G →* Circle} {a : K₀ X} {b},
    rel χ a b → ∀ f : Base.Map Y X, rel χ (pull f a) (pull (f.across (cap χ V)) b)
  change_group : ∀ {G D : Type} [Group G] [Group D] {X : Base G} {χ : G →* Circle}
    {a : K₀ X} {b}, rel χ a b → ∀ s : D →* G, rel (χ.comp s) (change s a) (change s b)

namespace ThomData

variable (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [Subsingleton V]

theorem zero_cover {G : Type} [Group G] (X : Base G) (χ : G →* Circle) :
    Cover (origin X χ V) (infinity X χ V) := by
  rintro ⟨x,z⟩
  induction (show OnePoint V from z) using OnePoint.rec with
  | infty => exact .inr ⟨x,rfl⟩
  | coe v => exact .inl ⟨x, Prod.ext rfl (congrArg OnePoint.some (Subsingleton.elim 0 v))⟩

/-- In dimension zero the sections are the components of a disjoint union. -/
def point : ThomData 0 V where
  rel {_} _ {X} χ a b := pull (infinity X χ V) b = 0 ∧ pull (origin X χ V) b = a
  zero _ _ := ⟨map_zero _,map_zero _⟩
  sub := by
    intro G _ X χ a a' b b' h h'
    exact ⟨by rw [map_sub, h.1, h'.1, sub_zero],by rw [map_sub, h.2, h'.2]⟩
  unique := by
    intro G _ X χ a b b' h h'
    refine sub_eq_zero.mp ((zero_cover V X χ).vanish_disjoint
      (fun _ _ e ↦ congrArg Prod.fst e) (fun _ _ e ↦ congrArg Prod.fst e)
      (fun _ _ e ↦ OnePoint.coe_ne_infty _ (congrArg Prod.snd e)) ?_ ?_)
    · rw [map_sub, h.2, h'.2, sub_self]
    · rw [map_sub, h.1, h'.1, sub_self]
  injective h h' := h.2.symm.trans h'.2
  at_infinity h := h.1
  at_origin := by
    intro G _ X χ a b h
    rw [pow_zero]
    exact h.2
  exists_class := by
    intro G _ _ X χ a
    obtain ⟨b,e,h⟩ := (zero_cover V X χ).extend_disjoint
      (fun _ _ e ↦ congrArg Prod.fst e)
      (fun _ _ e ↦ OnePoint.coe_ne_infty _ (congrArg Prod.snd e)) a
    exact ⟨b,h,e⟩
  range h := ⟨_,h,rfl⟩
  pull_base := by
    intro G _ X Y χ a b h f
    constructor
    · have e := congrArg (pull f) h.1
      rw [← pull_comp, map_zero] at e
      rw [← pull_comp]
      exact e
    · have e := congrArg (pull f) h.2
      rw [← pull_comp] at e
      rw [← pull_comp]
      exact e
  change_group := by
    intro G D _ _ X χ a b h s
    constructor
    · have e := congrArg (change s) h.1
      rw [change_pull, map_zero] at e
      exact e
    · have e := congrArg (change s) h.2
      rw [change_pull] at e
      exact e

end ThomData

end TopologyByExample.MaltsevCompact.K
