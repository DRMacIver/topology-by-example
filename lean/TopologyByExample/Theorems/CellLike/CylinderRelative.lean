/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderMap
public import TopologyByExample.Theorems.CellLike.CylinderPass
public import TopologyByExample.Theorems.CellLike.SingleAttachment

/-!
# Relative cylinder extensions

For an inclusion of maps passing the test, the extension on
the larger cylinder can respect prescribed values both on the
bottom and throughout the smaller cylinder. First glue on the
union, then use cancellation for the inclusion of that union.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {E B E' B' Z X Y : SSet.{0}} {f : E ⟶ B} {f' : E' ⟶ B'}
  {e : E ⟶ E'} {b : B ⟶ B'} {d : X ⟶ Y}

namespace Cyl

theorem meets (h : e ≫ f' = f ≫ b) {k : SimplexCategoryᵒᵖ}
    (x : (Cyl f).obj k) (y : E'.obj k) (he : (map e b h).app _ x = (base f').app _ y) :
    ∃ z, (base f).app _ z = x := by
  rw [base_app] at he
  rcases x with x | ⟨t, x⟩
  · contradiction
  · have ht : t = zero k := (Prod.mk.inj (Sum.inr.inj he)).1
    subst t
    exact ⟨x, base_app f x⟩

end Cyl

namespace Passes

open Cyl Join

variable [Mono e] [Mono b] (h : e ≫ f' = f ≫ b)
  (hz : Moves Z) (hp : Passes Z f) (hp' : Passes Z f')

include hz hp hp'

theorem piece_good : Good Z (piece (base f') (Cyl.map e b h)).ι := by
  let D := Join.attach (base f') (Cyl.map e b h) (base f) e
    (base_map e b h).symm (Cyl.meets h)
  have he : Good Z (left (base f') (Cyl.map e b h) ≫ (piece _ _).ι) := hp'
  exact he.cancel_first hz (D.good hp)

theorem relative [Mono d] (u : E' ⟶ Maps Y Z) (v : Cyl f' ⟶ Maps X Z) (w : Cyl f ⟶ Maps Y Z)
    (hu : u ≫ restrictMap d Z = base f' ≫ v) (hw : w ≫ restrictMap d Z = Cyl.map e b h ≫ v)
    (he : e ≫ u = base f ≫ w) :
    ∃ t : Cyl f' ⟶ Maps Y Z, base f' ≫ t = u ∧ t ≫ restrictMap d Z = v ∧
      Cyl.map e b h ≫ t = w := by
  let D := Join.attach (base f') (Cyl.map e b h) (base f) e
    (base_map e b h).symm (Cyl.meets h)
  obtain ⟨a, ha, ha'⟩ := D.glue u (fun _ ↦ w) (fun _ ↦ he)
  have hl : a ≫ restrictMap d Z = (piece _ _).ι ≫ v := by
    apply D.ext
    · rw [← Category.assoc, ha, hu]
      rfl
    · intro i
      rw [← Category.assoc, ha', hw]
      rfl
  obtain ⟨t, ht, ht'⟩ := (piece_good h hz hp hp').lift a v hl
  exact ⟨t, (congrArg (fun s ↦ left (base f') (Cyl.map e b h) ≫ s) ht).trans ha, ht',
    (congrArg (fun s ↦ D.cell () ≫ s) ht).trans (ha' ())⟩

end Passes

end TopologyByExample.CellLike
