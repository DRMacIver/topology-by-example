/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Vanishing

/-!
# Invariant compact pieces and vanishing on a union

Form the closed invariant union of two compact images and use the
overlap retraction criterion to test vanishing on its two pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Base

/-- A closed invariant piece of an action. -/
structure Piece (X : Base G) where
  /-- The underlying subset. -/
  s : Set X
  closed : IsClosed s
  stable : ∀ g x, x ∈ s → X.act g x ∈ s

namespace Piece

/-- The restricted action. -/
abbrev space (D : Piece X) : Base G where
  carrier := D.s
  compact := isCompact_iff_compactSpace.mp D.closed.isCompact
  act g x := ⟨X.act g x, D.stable g _ x.property⟩
  cont g := ((X.cont g).comp continuous_subtypeVal).subtype_mk _
  unit x := Subtype.ext (X.unit x)
  mul g h x := Subtype.ext (X.mul g h x)

/-- Inclusion of an invariant subspace. -/
abbrev incl (D : Piece X) : Map D.space X :=
  ⟨Subtype.val, continuous_subtypeVal, fun _ _ ↦ rfl⟩

/-- Corestrict a map to the piece. -/
abbrev lift (D : Piece Y) (f : Map X Y) (h : ∀ x, f x ∈ D.s) : Map X D.space :=
  ⟨fun x ↦ ⟨f x, h x⟩, f.cont.subtype_mk _, fun g x ↦ Subtype.ext (f.equiv g x)⟩

/-- Union of two compact equivariant images. -/
abbrev union (f : Map X Z) (g : Map Y Z) : Piece Z where
  s := range f ∪ range g
  closed := (isCompact_range f.cont).isClosed.union (isCompact_range g.cont).isClosed
  stable := by
    rintro u _ (⟨x, rfl⟩ | ⟨y, rfl⟩)
    · exact .inl ⟨_, f.equiv u x⟩
    · exact .inr ⟨_, g.equiv u y⟩

theorem vanish_union (f : Map X Z) (g : Map Y Z) (hf : Injective f) (hg : Injective g)
    (s : Map Y X) (t : Map Y Y) (e : ∀ y, f (s y) = g (t y))
    (r : ∀ x y, f x = g y → t y = y) {q : K₀ Z} (ha : pull f q = 0)
    (hb : pull g q = 0) : pull (union f g).incl q = 0 := by
  let D := union f g
  let u := D.lift f fun x ↦ Or.inl (mem_range_self x)
  let v := D.lift g fun y ↦ Or.inr (mem_range_self y)
  have hc : Cover u v := by
    rintro ⟨z, hz⟩
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact .inl ⟨x, rfl⟩
    · exact .inr ⟨y, rfl⟩
  refine hc.vanish (fun _ _ h ↦ hf (congrArg Subtype.val h))
    (fun _ _ h ↦ hg (congrArg Subtype.val h)) s t (fun y ↦ Subtype.ext (e y))
    (fun x y h ↦ r x y (congrArg Subtype.val h)) ?_ ?_
  · rw [← pull_comp]
    exact ha
  · rw [← pull_comp]
    exact hb

end Piece

end Base

end TopologyByExample.MaltsevCompact.K
