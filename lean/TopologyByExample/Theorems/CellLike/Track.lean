/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TwoEnds
public import TopologyByExample.Theorems.CellLike.RelativeMaps

/-!
# Homotopies of extensions

Two extensions of the same map, with the same prescribed
restriction in a function space, are homotopic through
extensions having that restriction.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B C X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y}

/-- An interval homotopy with specified ends. -/
structure Track (u v : X ⟶ Y) where
  /-- The intervening map. -/
  hom : Simplex 1 ⊗ X ⟶ Y
  start : along (0 : Fin 2) X ≫ hom = u
  finish : along (1 : Fin 2) X ≫ hom = v

namespace Track

variable {u v : X ⟶ Y}

/-- Precompose the two ends and the homotopy. -/
def pre (t : Track u v) (g : A ⟶ X) : Track (g ≫ u) (g ≫ v) where
  hom := Simplex 1 ◁ g ≫ t.hom
  start := by rw [← Category.assoc, along_map, Category.assoc, t.start]
  finish := by rw [← Category.assoc, along_map, Category.assoc, t.finish]

/-- Postcompose the two ends and the homotopy. -/
def post (t : Track u v) (g : Y ⟶ Z) : Track (u ≫ g) (v ≫ g) where
  hom := t.hom ≫ g
  start := by rw [← Category.assoc, t.start]
  finish := by rw [← Category.assoc, t.finish]

/-- Constant homotopy. -/
def stay (u : X ⟶ Y) : Track u u := ⟨snd _ _ ≫ u, rfl, rfl⟩

theorem atEnds (t : Track u v) : TwoEnds.incl ▷ X ≫ t.hom = TwoEnds.join u v :=
  TwoEnds.ext t.start t.finish

end Track

namespace Good

open TwoEnds

theorem track (h : Good Z e) {u v : B ⟶ Z} (he : e ≫ u = e ≫ v) :
    Nonempty (Track u v) := by
  have hw : incl ▷ A ≫ (snd _ _ ≫ e ≫ u) = TwoEnds ◁ e ≫ TwoEnds.join u v := by
    rw [join_pre, ← he, join_self]
    rfl
  obtain ⟨t, _, ht⟩ := (h incl).symm _ _ hw
  exact ⟨⟨t, congrArg (fun w ↦ atEnd false B ≫ w) ht, congrArg (fun w ↦ atEnd true B ≫ w) ht⟩⟩

theorem compare (h : Good Z e) [Mono d] {u v : B ⟶ Maps Y Z}
    (ha : e ≫ u = e ≫ v) (hb : u ≫ restrictMap d Z = v ≫ restrictMap d Z) :
    ∃ t : Track u v, t.hom ≫ restrictMap d Z = snd _ _ ≫ u ≫ restrictMap d Z := by
  let a := (β_ B TwoEnds).hom ≫ TwoEnds.join u v
  let b := fst A (Simplex 1) ≫ e ≫ u
  let c := fst B (Simplex 1) ≫ u ≫ restrictMap d Z
  have h₀ : e ▷ TwoEnds ≫ a = A ◁ incl ≫ b := by
    change (β_ A TwoEnds).hom ≫ TwoEnds ◁ e ≫ TwoEnds.join u v = _
    rw [join_pre, ← ha, join_self]
    rfl
  have h₁ : a ≫ restrictMap d Z = B ◁ incl ≫ c := by
    unfold a
    rw [Category.assoc, join_post, ← hb, join_self]
    rfl
  obtain ⟨t, ht, _, hp⟩ := h.relative a b c h₀ h₁ rfl
  refine ⟨⟨(β_ _ _).hom ≫ t, ?_, ?_⟩, ?_⟩
  · exact congrArg (fun w ↦ atEnd false B ≫ (β_ _ _).hom ≫ w) ht
  · exact congrArg (fun w ↦ atEnd true B ≫ (β_ _ _).hom ≫ w) ht
  · exact congrArg (fun w ↦ (β_ _ _).hom ≫ w) hp

end Good

end TopologyByExample.CellLike
