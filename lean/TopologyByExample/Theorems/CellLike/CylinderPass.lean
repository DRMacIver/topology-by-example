/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderGlue
public import TopologyByExample.Theorems.CellLike.ExtensionDescent
public import TopologyByExample.Theorems.CellLike.AttachmentProduct

/-!
# Testing a simplicial map by the bottom of its cylinder

Test against a fixed target by asking for parametric extension
along the bottom inclusion. Such maps reflect homotopies into
the target. Any map between two spaces that are good at
corresponding points passes the test.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A A' E B Z : SSet.{0}} {I : Type} {j : A ⟶ A'} {e : E ⟶ B}

theorem Attachment.good [Mono e] (D : Attachment j e I) (hj : Good Z j) : Good Z e := by
  apply Good.of_lifts
  intro X Y d _ u v hu
  have h (i : I) : (D.face i ≫ u) ≫ restrictMap d Z = j ≫ D.cell i ≫ v := by
    rw [Category.assoc, hu, ← Category.assoc, D.comm, Category.assoc]
  choose w hw hw' using fun i ↦ hj.lift _ _ (h i)
  obtain ⟨t, ht, ht'⟩ := D.glue u w (fun i ↦ (hw i).symm)
  refine ⟨t, ht, D.ext ?_ ?_⟩
  · rw [← Category.assoc, ht, hu]
  · intro i
    rw [← Category.assoc, ht', hw']

theorem Moves.good_along (h : Moves Z) (i : Fin 2) (E : SSet.{0}) :
    Good Z (along i E) := by
  intro X Y d _ u v he
  let := mono_prod_left d E
  obtain ⟨w, hw, hw'⟩ := h.extend (e := E ◁ d) i ((α_ _ _ _).inv ≫ u) v he
  exact ⟨(α_ _ _ _).hom ≫ w, congrArg (fun s ↦ (α_ _ _ _).hom ≫ s) hw, hw'⟩

theorem Cyl.good_tip (f : E ⟶ B) (h : Moves Z) : Good Z (tip f) :=
  (attach f).good (h.good_along _ _)

theorem Cyl.descends (f : E ⟶ B) (h : Moves Z) : Descends Z (proj f) := by
  intro K u
  refine ⟨tip f ≫ u, ((good_tip f h).power K).track ?_⟩
  rw [← Category.assoc (tip f) (proj f), tip_proj, Category.id_comp]

/-- The bottom inclusion of the cylinder has the parametric extension property. -/
def Passes (Z : SSet.{0}) (f : E ⟶ B) : Prop := Good Z (Cyl.base f)

namespace Passes

open Cyl TwoEnds

variable {f : E ⟶ B}

theorem of_point (h : Moves Z) {p : A ⟶ E} [Mono p] (hp : Good Z p)
    (hf : Good Z (p ≫ f)) : Passes Z f := by
  have he : Good Z ((p ≫ base f) ≫ proj f) := by
    rw [Category.assoc, base_proj]
    exact hf
  exact (he.descend h (descends f h)).cancel_first h hp

theorem reflect (h : Passes Z f) {u v : B ⟶ Z} (t : Track (f ≫ u) (f ≫ v)) :
    Nonempty (Track u v) := by
  have he : incl ▷ E ≫ t.hom = TwoEnds ◁ base f ≫ TwoEnds.join (proj f ≫ u) (proj f ≫ v) := by
    rw [t.atEnds, join_pre, ← Category.assoc, base_proj, ← Category.assoc, base_proj]
  obtain ⟨l, _, hl⟩ := (h incl).symm _ _ he
  let s : Track (proj f ≫ u) (proj f ≫ v) :=
    ⟨l, congrArg (fun w ↦ atEnd false _ ≫ w) hl, congrArg (fun w ↦ atEnd true _ ≫ w) hl⟩
  have w := s.pre (tip f)
  rw [← Category.assoc, tip_proj, Category.id_comp, ← Category.assoc, tip_proj,
    Category.id_comp] at w
  exact ⟨w⟩

end Passes

end TopologyByExample.CellLike
