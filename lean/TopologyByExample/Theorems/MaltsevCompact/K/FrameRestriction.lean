/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Frame
public import TopologyByExample.Theorems.MaltsevCompact.K.RestrictionData
public import TopologyByExample.Theorems.MaltsevCompact.K.ThomIso

/-!
# Pulling back Thom classes along a split family

A family of split linear maps from j to n scalar directions pulls a
Thom class in dimension n back to one in dimension j. The induced
relation on the base is determined by the inclusion and is natural in
both the parameter and the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame

variable {D : Type} [Group D] {χ ψ ξ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

/-- Change the group along a homomorphism. -/
abbrev change (s : D →* G) : Frame (X.change s) (χ.comp s) j n where
  i := F.i
  p := F.p
  cont_i := F.cont_i
  cont_p := F.cont_p
  split := F.split
  equiv_i d := F.equiv_i (s d)
  equiv_p d := F.equiv_p (s d)

/-- The Thom class of the first argument restricts to that of the second. -/
def Restricts (ψ : G →* Circle) (a b : K₀ X) : Prop :=
  (scalarData n).Restriction (scalarData j) (χ := χ * ψ) (ψ := ψ) (F.incl rfl) a b

namespace Restricts

variable {F} {a b b' : K₀ X}

theorem of_eq (h : ξ = χ * ψ) {c : K₀ (susp X ξ n)} (hc : Thom ξ a n c)
    (he : Thom ψ b j (pull (F.incl h) c)) : F.Restricts ψ a b := by
  subst ξ
  exact ⟨c,hc,he⟩

theorem exists_class [Finite G] (F : Frame X χ j n) (ψ : G →* Circle) (a : K₀ X) :
    ∃ b, F.Restricts ψ a b :=
  ThomData.Restriction.exists_class (scalarData n) (scalarData j)
    (F.incl_infinity (ψ := ψ) rfl) a

theorem unique (h : F.Restricts ψ a b) (h' : F.Restricts ψ a b') : b = b' :=
  ThomData.Restriction.unique h h'

theorem zero (h : F.Restricts ψ 0 b) : b = 0 :=
  h.unique (ThomData.Restriction.zero _ _ _)

theorem sub {a' : K₀ X} (h : F.Restricts ψ a b) (h' : F.Restricts ψ a' b') :
    F.Restricts ψ (a - a') (b - b') := ThomData.Restriction.sub h h'

theorem nsmul (h : F.Restricts ψ a b) (m : ℕ) :
    F.Restricts ψ (m • a) (m • b) := ThomData.Restriction.nsmul h m

theorem origin (h : F.Restricts ψ a b) :
    ((1 - twistEnd ψ X) ^ j) b = ((1 - twistEnd (χ * ψ) X) ^ n) a :=
  ThomData.Restriction.origin h (F.incl_origin rfl)

theorem pull_base (h : F.Restricts ψ a b) (f : Base.Map Y X) :
    (F.pullback f).Restricts ψ (pull f a) (pull f b) :=
  ThomData.Restriction.pull_base h f (F.incl_pullback rfl f)

theorem change_group (h : F.Restricts ψ a b) (s : D →* G) :
    (F.change s).Restricts (ψ.comp s) (K.change s a) (K.change s b) :=
  ThomData.Restriction.change_group h s

end Restricts

end Frame

end TopologyByExample.MaltsevCompact.K
