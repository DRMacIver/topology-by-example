/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TrackExtension
public import TopologyByExample.Theorems.CellLike.RelativeTrack

/-!
# Descent over a product relative to the boundary

First extend the given track at the chosen point of the
fibre. Its endpoint gives the desired extension on the
base. Prescribe that endpoint everywhere on its fibre and
fill in the remaining track by the pointed extension property.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y F' Z : SSet.{0}} {d : X ⟶ Y} {p : Simplex 0 ⟶ F'}

/-- The section of a trivialized family at a chosen point. -/
def sectionAt (p : Simplex 0 ⟶ F') (X : SSet.{0}) : X ⟶ X ⊗ F' :=
  lift (𝟙 X) (toPoint X ≫ p)

theorem fst_sectionAt (p : Simplex 0 ⟶ F') (X : SSet.{0}) :
    fst X (Simplex 0) ≫ sectionAt p X = X ◁ p := by
  apply CartesianMonoidalCategory.hom_ext
  · rfl
  · change (fst X (Simplex 0) ≫ toPoint X) ≫ p = snd X (Simplex 0) ≫ p
    rw [show fst X (Simplex 0) ≫ toPoint X = snd _ _ from SSet.stdSimplex.ext₀]

theorem Good.over_product (h : Good Z p) (hz : Moves Z) [Mono d]
    (u : Y ⊗ F' ⟶ Z) (a : X ⟶ Z) (s : Track (d ▷ F' ≫ u) (fst _ _ ≫ a)) :
    ∃ b : Y ⟶ Z, d ≫ b = a ∧ ∃ t : Track u (fst _ _ ≫ b),
      Simplex 1 ◁ (d ▷ F') ≫ t.hom = s.hom := by
  let r := s.pre (sectionAt p X)
  obtain ⟨w, hw, hw'⟩ := hz.extend (e := d) 0 r.hom (sectionAt p Y ≫ u) r.start
  let b := along (1 : Fin 2) Y ≫ w
  have hb : d ≫ b = a := by
    unfold b
    rw [← Category.assoc, ← along_map, Category.assoc, hw]
    exact r.finish
  let t : Track (sectionAt p Y ≫ u) b := ⟨w, hw', rfl⟩
  let hs : Track (d ▷ F' ≫ u) (d ▷ F' ≫ fst Y F' ≫ b) :=
    ⟨s.hom, s.start, by change _ = fst X F' ≫ d ≫ b; rw [hb, s.finish]⟩
  let ht : Track (Y ◁ p ≫ u) (Y ◁ p ≫ fst Y F' ≫ b) :=
    ⟨(t.pre (fst Y (Simplex 0))).hom, by
      rw [Track.start, ← Category.assoc, fst_sectionAt], (t.pre (fst Y (Simplex 0))).finish⟩
  have he : Simplex 1 ◁ (X ◁ p) ≫ s.hom = Simplex 1 ◁ (d ▷ Simplex 0) ≫ ht.hom := by
    change _ = Simplex 1 ◁ fst X (Simplex 0) ≫ Simplex 1 ◁ d ≫ w
    rw [hw]
    change _ = Simplex 1 ◁ fst X (Simplex 0) ≫ Simplex 1 ◁ sectionAt p X ≫ s.hom
    rw [← Category.assoc, ← whiskerLeft_comp, fst_sectionAt]
  exact ⟨b, hb, by
    obtain ⟨l, hl, _⟩ := h.tracks (d := d) (u := u) (v := fst Y F' ≫ b) hs ht he
    exact ⟨l, hl⟩⟩

end TopologyByExample.CellLike
