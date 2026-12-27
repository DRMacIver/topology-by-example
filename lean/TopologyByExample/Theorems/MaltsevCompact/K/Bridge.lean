/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.DiskGlue
public import TopologyByExample.Theorems.MaltsevCompact.K.Homotopy

/-!
# Isomorphisms and representation-line clutching data

Record both maps of an isomorphism, so that we can specify a change of
trivialization on the equator. A display of a bundle consists of chart
isomorphisms on the two disks with this prescribed transition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y : Base G}
  {E F H E' F' : Bundle X}

/-- An isomorphism with its two ambient linear maps specified. -/
structure Bridge (E F : Bundle X) where
  /-- Forward map. -/
  f : E.Arrow F
  /-- Inverse map. -/
  r : F.Arrow E
  left : ∀ x v, E.p x v = v → r.a x (f.a x v) = v
  right : ∀ x v, F.p x v = v → f.a x (r.a x v) = v

namespace Bridge

theorem iso (b : Bridge E F) : E.Iso F := ⟨b.f, b.r, b.left, b.right⟩

theorem nonempty (h : E.Iso F) : Nonempty (Bridge E F) := by
  obtain ⟨f, r, l, h⟩ := h
  exact ⟨⟨f, r, l, h⟩⟩

/-- The identity isomorphism. -/
def ident (E : Bundle X) : Bridge E E :=
  ⟨.ident _, .ident _, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- Reverse an isomorphism. -/
def symm (b : Bridge E F) : Bridge F E := ⟨b.r, b.f, b.right, b.left⟩

/-- Compose isomorphisms. -/
def trans (a : Bridge E F) (b : Bridge F H) : Bridge E H :=
  ⟨b.f.comp a.f, a.r.comp b.r,
    fun x v h ↦ (congrArg (a.r.a x) (b.left x _ (a.f.maps x v h))).trans (a.left x v h),
    fun x v h ↦ (congrArg (b.f.a x) (a.right x _ (b.r.maps x v h))).trans (b.right x v h)⟩

/-- Direct sum of isomorphisms. -/
def add (a : Bridge E F) (b : Bridge E' F') : Bridge (E.add E') (F.add F') :=
  ⟨a.f.add b.f, a.r.add b.r,
    fun x _ h ↦ Prod.ext (a.left _ _ (Bundle.left h)) (b.left x _ (Bundle.right h)),
    fun x _ h ↦ Prod.ext (a.right _ _ (Bundle.left h)) (b.right x _ (Bundle.right h))⟩

/-- Pullback of an isomorphism. -/
def pull (a : Bridge E F) (f : Base.Map Y X) : Bridge (E.pull f) (F.pull f) :=
  ⟨a.f.pull f, a.r.pull f, fun _ _ h ↦ a.left _ _ h, fun _ _ h ↦ a.right _ _ h⟩

/-- Twist both sides by the same character. -/
def twist (a : Bridge E F) (χ : G →* Circle) : Bridge (E.twist χ) (F.twist χ) :=
  ⟨a.f.twist χ, a.r.twist χ, a.left, a.right⟩

theorem injective (a : Bridge E F) {x : X} {v w : E.V}
    (hv : E.p x v = v) (hw : E.p x w = w) (h : a.f.a x v = a.f.a x w) : v = w :=
  (a.left x v hv).symm.trans ((congrArg (a.r.a x) h).trans (a.left x w hw))

end Bridge

/-- Pullback in a product from the first component. -/
abbrev Bundle.over (E : Bundle X) (Y : Base G) := E.pull (X.fst Y)

/-- A linear family on the equator. -/
abbrev RimMap (χ : G →* Circle) (E F : Bundle X) :=
  (E.over (equator χ)).Arrow (F.over (equator χ))

/-- The clutching data on a circle bundle twisted by a character. -/
abbrev Clutch (χ : G →* Circle) (E F : Bundle X) :=
  Bridge (E.over (equator χ)) (F.over (equator χ))

variable {χ : G →* Circle}

/-- A display of a global bundle by two disk charts with a given transition. -/
structure Display (a : Clutch χ E F) (P : Bundle (X.prod (sphere χ))) where
  /-- The chart around zero. -/
  lo : Bridge (E.over (disk χ)) (P.pull ((innerChart χ).along X))
  /-- The chart around infinity. -/
  hi : Bridge (F.over (disk χ)) (P.pull ((outerChart χ).along X))
  seam : ∀ (x : X) (z : Circle) (v : E.V), E.p x v = v →
    lo.f.a (x, rim z) v = hi.f.a (x, rim z) (a.f.a (x, z) v)

namespace Display

variable {a : Clutch χ E F} {b : Clutch χ E' F'}
  {P Q : Bundle (X.prod (sphere χ))}

/-- Display a bundle constant along the sphere with the identity transition. -/
def ident (χ : G →* Circle) (E : Bundle X) :
    Display (χ := χ) (E := E) (F := E) (.ident _) (E.over (sphere χ)) :=
  ⟨.ident _, .ident _, fun _ _ _ _ ↦ rfl⟩

/-- Add two displays. -/
def add (d : Display a P) (e : Display b Q) :
    Display (E := E.add E') (F := F.add F') (a.add b) (P.add Q) :=
  ⟨d.lo.add e.lo, d.hi.add e.hi, fun x z _ h ↦
    Prod.ext (d.seam x z _ (Bundle.left h)) (e.seam x z _ (Bundle.right h))⟩

/-- Pull the display back along a map in the first coordinate. -/
def pull (d : Display a P) (f : Base.Map Y X) :
    Display (E := E.pull f) (F := F.pull f) (a.pull (f.across (equator χ)))
      (P.pull (f.across (sphere χ))) :=
  ⟨d.lo.pull (f.across _), d.hi.pull (f.across _), fun y z v ↦ d.seam (f y) z v⟩

end Display

end TopologyByExample.MaltsevCompact.K
