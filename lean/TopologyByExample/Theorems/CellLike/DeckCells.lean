/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DeckLift
public import TopologyByExample.Theorems.CellLike.CylinderAttachment
public import TopologyByExample.Theorems.CellLike.Exhaustion

/-!
# Decorated subdivision and attachments

Passage to decorated flags preserves attachments and exhaustions.
In both statements, membership and uniqueness outside the
attaching part are determined by the last simplex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Deck

variable {A A' B B' : SSet.{0}} {I : Type} {j : A ⟶ A'} {e : B ⟶ B'}

/-- The attachment after subdivision. -/
def attach (D : Attachment j e I) : Attachment (map j) (map e) I where
  face i := map (D.face i)
  cell i := map (D.cell i)
  comm i := by rw [map_comp, map_comp, D.comm]
  cover := by
    intro k x
    rcases D.cover (tip x).value with h | ⟨i, y, hy⟩
    · exact Or.inl ((in_image e x).mpr h)
    · exact Or.inr ⟨i, (in_image (D.cell i) x).mpr ⟨y, hy⟩⟩
  meets := by
    intro k i x y he
    have ht : Shade.map (D.cell i) (tip x) = Shade.map e (tip y) := congrArg tip he
    obtain ⟨a, ha, _⟩ := Shade.matching _ _ _ _ ht
    exact (in_image j x).mpr (D.meets i _ _ ha.symm)
  single := by
    intro k i n x y ho he
    have ht : Shade.map (D.cell i) (tip x) = Shade.map (D.cell n) (tip y) :=
      congrArg tip he
    obtain ⟨a, ha, htip⟩ := Shade.matching _ _ _ _ ht
    obtain ⟨rfl, ea⟩ := D.single i n _ _ (mt (in_image j x).mpr ho) ha.symm
    subst a
    exact ⟨rfl, unique _ x y htip he⟩

theorem aligned (D : Attachment j e I) :
    Aligned (attach D) D (last A) (last A') (last B) (last B') :=
  ⟨natural j, natural e, fun _ ↦ natural _, fun _ ↦ natural _⟩

/-- The exhaustion after subdivision. -/
def stages (D : Exhaustion B) : Exhaustion (Deck B) where
  obj n := Deck (D.obj n)
  incl n := map (D.incl n)
  mono _ := inferInstance
  step n := map (D.step n)
  comm n := by rw [map_comp, D.comm]
  cover := by
    intro k x
    obtain ⟨n, y, hy⟩ := D.cover (tip x).value
    exact ⟨n, (in_image _ x).mpr ⟨y, hy⟩⟩

end Deck

end TopologyByExample.CellLike
