/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.RelativeTrack

/-!
# Composing homotopies

Endpoint extension with the two sides prescribed fills
a square. Reading the remaining side gives reversal and
composition of simplicial homotopies.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Track

open TwoEnds

variable {X Z : SSet.{0}} {a b c d : X ⟶ Z}

theorem square (h : Moves Z) (t : Track a b) (s : Track a c) (r : Track b d) :
    Nonempty (Track c d) := by
  let j := incl ▷ X
  let := mono_prod_right incl X
  let u := (α_ _ _ _).inv ≫ (β_ (Simplex 1) TwoEnds).hom ▷ X ≫
    (α_ _ _ _).hom ≫ TwoEnds.join s.hom r.hom
  have hu : along (0 : Fin 2) _ ≫ u = j ≫ t.hom := by
    unfold j
    rw [t.atEnds]
    exact TwoEnds.ext s.start r.start
  obtain ⟨w, hw, _⟩ := h.extend (e := j) 0 u t.hom hu
  let v := along (1 : Fin 2) _ ≫ w
  have hv : j ≫ v = along (1 : Fin 2) _ ≫ u := by
    unfold v
    rw [← Category.assoc, ← along_map, Category.assoc, hw]
  exact ⟨⟨v, (congrArg (fun l ↦ atEnd false X ≫ l) hv).trans s.finish,
    (congrArg (fun l ↦ atEnd true X ≫ l) hv).trans r.finish⟩⟩

theorem reverse (h : Moves Z) (t : Track a b) : Nonempty (Track b a) :=
  square h (stay a) t (stay a)

theorem compose (h : Moves Z) (t : Track a b) (s : Track b c) : Nonempty (Track a c) :=
  square h t (stay a) s

theorem act_eq {X Y : SSet.{0}} {u v : X ⟶ Y} (t : Track u v) (x : H Y) :
    act u x = act v x := by
  have e := act_homotopy t.hom x
  rwa [t.start, t.finish] at e

end Track

end TopologyByExample.CellLike
