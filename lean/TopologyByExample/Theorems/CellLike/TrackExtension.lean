/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CornerParameter
public import TopologyByExample.Theorems.CellLike.Track

/-!
# Relative homotopies with a good fibre inclusion

For a product pair, extend homotopies prescribed on the
parameter boundary and the given part of the fibre. The new
parameter boundary is the union of the old boundary times
the interval and both ends of the full parameter space.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B X Y Z : SSet.{0}} {e : A ⟶ B} {d : X ⟶ Y}

open Corner

theorem Good.tracks (h : Good Z e) [Mono d] {u v : Y ⊗ B ⟶ Z}
    (s : Track (d ▷ B ≫ u) (d ▷ B ≫ v)) (t : Track (Y ◁ e ≫ u) (Y ◁ e ≫ v))
    (he : Simplex 1 ◁ (X ◁ e) ≫ s.hom = Simplex 1 ◁ (d ▷ A) ≫ t.hom) :
    ∃ r : Track u v, Simplex 1 ◁ (d ▷ B) ≫ r.hom = s.hom ∧
      Simplex 1 ◁ (Y ◁ e) ≫ r.hom = t.hom := by
  let j := TwoEnds.incl
  let a := (α_ (Simplex 1) X B).hom ≫ s.hom
  let b := (α_ TwoEnds Y B).hom ≫ TwoEnds.join u v
  have hab : (j ▷ X) ▷ B ≫ a = (TwoEnds ◁ d) ▷ B ≫ b := by
    change (α_ _ _ _).hom ≫ TwoEnds.incl ▷ _ ≫ s.hom =
      (α_ TwoEnds X B).hom ≫ TwoEnds ◁ (d ▷ B) ≫ TwoEnds.join u v
    rw [s.atEnds, TwoEnds.join_pre]
  obtain ⟨c, hc, hc'⟩ := glue_last a b hab
  let k := (shape j d).ι
  let w := (α_ (Simplex 1) Y A).hom ≫ t.hom
  have hkw : k ▷ A ≫ w = (shape j d : SSet.{0}) ◁ e ≫ c := by
    apply ext_last
    · change (α_ (Simplex 1) X A).hom ≫ Simplex 1 ◁ (d ▷ A) ≫ t.hom =
        (Simplex 1 ⊗ X) ◁ e ≫ left j d ▷ B ≫ c
      rw [hc, ← he]
      rfl
    · change (α_ TwoEnds Y A).hom ≫ TwoEnds.incl ▷ _ ≫ t.hom =
        (TwoEnds ⊗ Y) ◁ e ≫ right j d ▷ B ≫ c
      rw [hc', t.atEnds]
      change _ = (α_ TwoEnds Y A).hom ≫ TwoEnds ◁ (Y ◁ e) ≫ TwoEnds.join u v
      rw [TwoEnds.join_pre]
  obtain ⟨r, hr, hr'⟩ := (h k).symm w c hkw
  let l := (α_ (Simplex 1) Y B).inv ≫ r
  have hl : TwoEnds.incl ▷ (Y ⊗ B) ≫ l = TwoEnds.join u v := by
    change (α_ TwoEnds Y B).inv ≫ right j d ▷ B ≫ k ▷ B ≫ r = _
    rw [hr', hc']
    rfl
  refine ⟨⟨l, congrArg (fun z ↦ TwoEnds.atEnd false _ ≫ z) hl,
    congrArg (fun z ↦ TwoEnds.atEnd true _ ≫ z) hl⟩, ?_, ?_⟩
  · change (α_ (Simplex 1) X B).inv ≫ left j d ▷ B ≫ k ▷ B ≫ r = _
    rw [hr', hc]
    rfl
  · exact congrArg (fun z ↦ (α_ (Simplex 1) Y A).inv ≫ z) hr

end TopologyByExample.CellLike
