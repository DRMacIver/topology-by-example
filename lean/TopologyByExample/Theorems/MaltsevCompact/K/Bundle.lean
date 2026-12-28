/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import TopologyByExample.Theorems.MaltsevCompact.K.Base

/-!
# Equivariant idempotents and their image bundles

An idempotent in a fixed representation describes the vector bundle of
its images. Arrows are continuous families of linear maps of the ambient
spaces. They are required to intertwine the actions on the images only.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y : Base G}

/-- An equivariant vector bundle presented by an idempotent. -/
structure Bundle (X : Base G) where
  /-- Ambient representation. -/
  V : Rep G
  /-- The projection, not required to be orthogonal. -/
  p : X → V →L[ℂ] V
  cont : Continuous p
  idem : ∀ x v, p x (p x v) = p x v
  equiv : ∀ g x v, p (X.act g x) (V.act g v) = V.act g (p x v)

namespace Bundle

/-- The full constant bundle with the given representation on its fibre. -/
abbrev full (X : Base G) (V : Rep G) : Bundle X :=
  ⟨V, fun _ ↦ 1, continuous_const, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- A zero-dimensional bundle. -/
abbrev zero (X : Base G) : Bundle X :=
  ⟨Rep.one G, fun _ ↦ 0, continuous_const, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- Direct sum of image bundles. -/
abbrev add (E F : Bundle X) : Bundle X where
  V := E.V.add F.V
  p x := (E.p x).prodMap (F.p x)
  cont := E.cont.prod_mapL ℂ F.cont
  idem x v := Prod.ext (E.idem x v.1) (F.idem x v.2)
  equiv g x v := Prod.ext (E.equiv g x v.1) (F.equiv g x v.2)

/-- Complementary projection. -/
abbrev compl (E : Bundle X) : Bundle X where
  V := E.V
  p x := 1 - E.p x
  cont := continuous_const.sub E.cont
  idem x v := by simp [E.idem]
  equiv g x v := by simp [E.equiv]

/-- Pullback of a bundle along an equivariant map. -/
abbrev pull (f : Base.Map Y X) (E : Bundle X) : Bundle Y where
  V := E.V
  p y := E.p (f y)
  cont := E.cont.comp f.cont
  idem y := E.idem (f y)
  equiv g y v := by rw [f.equiv, E.equiv]

/-- Tensor the bundle with a character. -/
abbrev twist (χ : G →* Circle) (E : Bundle X) : Bundle X where
  V := E.V.twist χ
  p := E.p
  cont := E.cont
  idem := E.idem
  equiv g x v := by
    change E.p _ ((χ g : ℂ) • E.V.act g v) = (χ g : ℂ) • E.V.act g (E.p x v)
    rw [map_smul]
    exact congrArg ((χ g : ℂ) • ·) (E.equiv g x v)

variable {E F H E' F' : Bundle X}

theorem left {x : X} {v : E.V × F.V} (hv : (E.add F).p x v = v) :
    E.p x v.1 = v.1 := congrArg Prod.fst hv

theorem right {x : X} {v : E.V × F.V} (hv : (E.add F).p x v = v) :
    F.p x v.2 = v.2 := congrArg Prod.snd hv

/-- A family inducing an equivariant linear map on the fibres. -/
structure Arrow (E F : Bundle X) where
  /-- The linear maps on ambient vector spaces. -/
  a : X → E.V →L[ℂ] F.V
  cont : Continuous a
  maps : ∀ x v, E.p x v = v → F.p x (a x v) = a x v
  equiv : ∀ g x v, E.p x v = v → a (X.act g x) (E.V.act g v) = F.V.act g (a x v)

namespace Arrow

/-- Identity on an image bundle. -/
def ident (E : Bundle X) : Arrow E E :=
  ⟨fun _ ↦ 1, continuous_const, fun _ _ h ↦ h, fun _ _ _ _ ↦ rfl⟩

/-- Compose linear families. -/
def comp (f : Arrow F H) (g : Arrow E F) : Arrow E H where
  a x := (f.a x).comp (g.a x)
  cont := f.cont.clm_comp g.cont
  maps x v h := f.maps x _ (g.maps x v h)
  equiv u x v h := by
    simp only [ContinuousLinearMap.comp_apply, g.equiv u x v h, f.equiv u x _ (g.maps x v h)]

/-- Direct sum of linear families. -/
def add (f : Arrow E F) (g : Arrow E' F') : Arrow (E.add E') (F.add F') where
  a x := (f.a x).prodMap (g.a x)
  cont := f.cont.prod_mapL ℂ g.cont
  maps x _ h := Prod.ext (f.maps x _ (left h)) (g.maps x _ (right h))
  equiv u x _ h := Prod.ext (f.equiv u x _ (left h)) (g.equiv u x _ (right h))

/-- Pull back a linear family. -/
def pull (u : Base.Map Y X) (f : Arrow E F) : Arrow (E.pull u) (F.pull u) where
  a y := f.a (u y)
  cont := f.cont.comp u.cont
  maps y v h := f.maps _ v h
  equiv g y v h := by
    change f.a (u (Y.act g y)) (E.V.act g v) = F.V.act g (f.a (u y) v)
    rw [u.equiv, f.equiv g _ _ h]

/-- Tensor a linear family with a character. -/
def twist (χ : G →* Circle) (f : Arrow E F) : Arrow (E.twist χ) (F.twist χ) where
  a := f.a
  cont := f.cont
  maps := f.maps
  equiv g x v h := by
    change f.a _ ((χ g : ℂ) • E.V.act g v) = (χ g : ℂ) • F.V.act g (f.a x v)
    rw [map_smul]
    exact congrArg ((χ g : ℂ) • ·) (f.equiv g x v h)

end Arrow

/-- An isomorphism is required to be invertible on the images only. -/
def Iso (E F : Bundle X) : Prop :=
  ∃ (f : Arrow E F) (g : Arrow F E), (∀ x v, E.p x v = v → g.a x (f.a x v) = v) ∧
    ∀ x v, F.p x v = v → f.a x (g.a x v) = v

namespace Iso

@[refl]
theorem refl (E : Bundle X) : E.Iso E :=
  ⟨Arrow.ident E, Arrow.ident E, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

@[symm]
theorem symm (h : E.Iso F) : F.Iso E := by
  obtain ⟨f, g, gf, fg⟩ := h
  exact ⟨g, f, fg, gf⟩

@[trans]
theorem trans (h : E.Iso F) (k : F.Iso H) : E.Iso H := by
  obtain ⟨f, g, gf, fg⟩ := h
  obtain ⟨u, v, vu, uv⟩ := k
  refine ⟨u.comp f, g.comp v, fun x w hw ↦ ?_, fun x w hw ↦ ?_⟩
  · exact (congrArg (g.a x) (vu x _ (f.maps x w hw))).trans (gf _ _ hw)
  · exact (congrArg (u.a x) (fg x _ (v.maps x w hw))).trans (uv _ _ hw)

theorem add (h : E.Iso F) (k : E'.Iso F') : (E.add E').Iso (F.add F') := by
  obtain ⟨f, g, gf, fg⟩ := h
  obtain ⟨u, v, vu, uv⟩ := k
  exact ⟨f.add u, g.add v, fun x _ hw ↦ Prod.ext (gf x _ (left hw)) (vu x _ (right hw)),
    fun x _ hw ↦ Prod.ext (fg x _ (left hw)) (uv x _ (right hw))⟩

theorem pull (h : E.Iso F) (u : Base.Map Y X) : (E.pull u).Iso (F.pull u) := by
  obtain ⟨f, g, gf, fg⟩ := h
  exact ⟨f.pull u, g.pull u, fun _ _ hv ↦ gf _ _ hv, fun _ _ hv ↦ fg _ _ hv⟩

theorem twist (h : E.Iso F) (χ : G →* Circle) : (E.twist χ).Iso (F.twist χ) := by
  obtain ⟨f, g, gf, fg⟩ := h
  exact ⟨f.twist χ, g.twist χ, gf, fg⟩

end Iso

end Bundle

end TopologyByExample.MaltsevCompact.K
