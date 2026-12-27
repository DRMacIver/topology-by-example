/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CylinderAttachment
public import TopologyByExample.Theorems.CellLike.CylinderRelative

/-!
# Passing the extension test after attaching cells

First extend over the previous cylinder. Then extend over
each new cylinder while retaining all prescribed data on its
boundary and bottom. The attachment description glues these
choices, and detects the resulting extension equations.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Aligned

variable {A A' B B' C C' E E' : SSet.{0}} {I : Type}
  {i : A ⟶ A'} {j : C ⟶ C'} {e : E ⟶ E'} {b : B ⟶ B'}
  {D : Attachment i e I} {F' : Attachment j b I} {a : A ⟶ C} {a' : A' ⟶ C'}
  {f : E ⟶ B} {f' : E' ⟶ B'} (H : Aligned D F' a a' f f')

variable {X Y Z : SSet.{0}} {d : X ⟶ Y} [Mono d] [Mono i] [Mono j]
  (hz : Moves Z) (ha : Passes Z a) (ha' : Passes Z a')
  (u : E' ⟶ Maps Y Z) (v : Cyl f' ⟶ Maps X Z)

open Cyl

include hz ha ha' H

theorem extend_on [Mono e] [Mono b]
    (w : Cyl f ⟶ Maps Y Z) (hw : base f ≫ w = e ≫ u)
    (hw' : w ≫ restrictMap d Z = Cyl.map e b H.square ≫ v)
    (hu' : u ≫ restrictMap d Z = base f' ≫ v) :
    ∃ t : Cyl f' ⟶ Maps Y Z, base f' ≫ t = u ∧ t ≫ restrictMap d Z = v := by
  have step (n : I) :
      ∃ t : Cyl a' ⟶ Maps Y Z, base a' ≫ t = D.cell n ≫ u ∧
        t ≫ restrictMap d Z = H.attach.cell n ≫ v ∧
        Cyl.map i j H.boundary ≫ t = H.attach.face n ≫ w := by
    apply Passes.relative H.boundary hz ha ha'
    · change (D.cell n ≫ u) ≫ _ = base a' ≫ Cyl.map _ _ (H.cell n) ≫ v
      rw [Category.assoc, hu', ← Category.assoc (base _), base_map, Category.assoc]
    · rw [Category.assoc, hw', ← Category.assoc, H.attach.comm, Category.assoc]
    · change _ = base a ≫ Cyl.map _ _ (H.face n) ≫ w
      rw [← Category.assoc (base _), base_map, Category.assoc, hw, ← Category.assoc, ← D.comm,
        Category.assoc]
  choose t ht ht' ht'' using step
  obtain ⟨l, hl, hl'⟩ := H.attach.glue w t (fun n ↦ (ht'' n).symm)
  refine ⟨l, D.ext ?_ ?_, H.attach.ext ?_ ?_⟩
  · rw [← Category.assoc, ← base_map e b H.square, Category.assoc, hl, hw]
  · intro n
    rw [← Category.assoc, ← base_map _ _ (H.cell n), Category.assoc]
    exact (congrArg (fun g ↦ base a' ≫ g) (hl' n)).trans (ht n)
  · rw [← Category.assoc, hl, hw']
  · intro n
    rw [← Category.assoc, hl', ht']

theorem passes [Mono e] [Mono b] (hf : Passes Z f) : Passes Z f' := by
  apply Good.of_lifts
  intro X Y d _ u v hu
  have he : (e ≫ u) ≫ restrictMap d Z = base f ≫ Cyl.map e b H.square ≫ v := by
    rw [Category.assoc, hu, ← Category.assoc (base f), base_map, Category.assoc]
  obtain ⟨w, hw, hw'⟩ := Good.lift hf _ _ he
  exact H.extend_on hz ha ha' u v w hw hw' hu

end Aligned

end TopologyByExample.CellLike
