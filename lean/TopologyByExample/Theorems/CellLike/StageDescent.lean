/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LayerExhaustion

/-!
# Choosing compatible finite stages of a descent

The empty stage requires no choices. The extension theorem
for bundle layers then constructs a descent along every
stage, preserving all earlier values.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X Z : SSet.{0}} {f : E ⟶ B} {u : E ⟶ Z} {p : Simplex 0 ⟶ X}

theorem successive {V : ℕ → Type*} (r : ∀ n, V n → V (n + 1) → Prop) (x : V 0)
    (h : ∀ n a, ∃ b, r n a b) :
    ∃ y : ∀ n, V n, y 0 = x ∧ ∀ n, r n (y n) (y (n + 1)) := by
  let y : ∀ n, V n := Nat.rec x (fun n a ↦ (h n a).choose)
  exact ⟨y, rfl, fun n ↦ (h n (y n)).choose_spec⟩

/-- A partial descent over a finite skeleton of the base. -/
structure StageDescent (f : E ⟶ B) (u : E ⟶ Z) (n : ℕ) where
  /-- The map on the base skeleton. -/
  base : (baseStages B).obj n ⟶ Z
  /-- A track from the original map to the descended map. -/
  track : Track ((totalStages f).incl n ≫ u) (stageMap f n ≫ base)

namespace StageDescent

theorem empty (f : E ⟶ B) (u : E ⟶ Z) : Nonempty (StageDescent f u 0) := by
  have he : Nonempty ((baseStages B).obj 0 ⟶ Z) := by
    change Nonempty ((B.skeleton 0 : SSet.{0}) ⟶ Z)
    rw [B.skeleton_zero]
    exact ⟨default⟩
  refine ⟨⟨he.some, ⟨snd _ _ ≫ (totalStages f).incl _ ≫ u, rfl, ?_⟩⟩⟩
  apply NatTrans.ext
  funext n
  apply ConcreteCategory.hom_ext
  intro x
  have hx : f.app n x.val ∈ (B.skeleton 0).obj _ := x.property
  rw [B.skeleton_zero] at hx
  exact (show False from hx).elim

/-- The two maps agree over the preceding skeleton. -/
def Compatible (n : ℕ) (a : StageDescent f u n) (b : StageDescent f u (n + 1)) : Prop :=
  (baseStages B).step n ≫ b.base = a.base ∧
    Simplex 1 ◁ (totalStages f).step n ≫ b.track.hom = a.track.hom

theorem next (C : Charts f X) (hp : Good Z p) (hz : Moves Z)
    (n : ℕ) (a : StageDescent f u n) : ∃ b, Compatible n a b := by
  obtain ⟨w, hw, t, ht⟩ := (C.bundle_layer n).extend hp hz
    ((totalStages f).incl (n + 1) ≫ u) a.base a.track
  exact ⟨⟨w, t⟩, hw, ht⟩

theorem stages (C : Charts f X) (hp : Good Z p) (hz : Moves Z) (u : E ⟶ Z) :
    ∃ a : ∀ n, StageDescent f u n, ∀ n, Compatible n (a n) (a (n + 1)) := by
  obtain ⟨a, _, ha⟩ := successive Compatible (empty f u).some (next C hp hz)
  exact ⟨a, ha⟩

end StageDescent

end TopologyByExample.CellLike
