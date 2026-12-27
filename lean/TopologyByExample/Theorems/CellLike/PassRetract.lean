/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderRelative

/-!
# Testing a retract

A retraction of commutative diagrams gives a retraction on
their mapping cylinders, compatible with the bottom inclusions.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Passes

open Cyl

variable {E B E' B' Z : SSet.{0}} {f : E ⟶ B} {g : E' ⟶ B'}

theorem retract (h : Passes Z g) (e : E ⟶ E') (b : B ⟶ B') (s : E' ⟶ E) (r : B' ⟶ B)
    (he : e ≫ s = 𝟙 E) (hb : b ≫ r = 𝟙 B) (hi : e ≫ g = f ≫ b) (hr : s ≫ f = g ≫ r) :
    Passes Z f := by
  apply Good.of_lifts
  intro X Y d _ u v hu
  obtain ⟨w, hw, hw'⟩ := Good.lift h (s ≫ u) (Cyl.map s r hr ≫ v)
    (by rw [Category.assoc, hu, ← Category.assoc (base g), base_map, Category.assoc])
  have hid : Cyl.map e b hi ≫ Cyl.map s r hr = 𝟙 (Cyl f) := by
    rw [Cyl.comp]
    simp only [he, hb]
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.hom_ext
    rintro (x | x) <;> rfl
  refine ⟨Cyl.map e b hi ≫ w, ?_, ?_⟩
  · rw [← Category.assoc, base_map, Category.assoc, hw, ← Category.assoc, he, Category.id_comp]
  · rw [Category.assoc, hw', ← Category.assoc, hid, Category.id_comp]

theorem of_iso (h : Passes Z g) (e : E ≅ E') (b : B ≅ B') (hi : e.hom ≫ g = f ≫ b.hom) :
    Passes Z f := by
  apply h.retract e.hom b.hom e.inv b.inv e.hom_inv_id b.hom_inv_id hi
  apply (cancel_epi e.hom).mp
  rw [Iso.hom_inv_id_assoc, ← Category.assoc e.hom g, hi, Category.assoc, b.hom_inv_id,
    Category.comp_id]

end Passes

end TopologyByExample.CellLike
