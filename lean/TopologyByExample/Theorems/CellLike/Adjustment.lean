/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ConnectingPassage
public import TopologyByExample.Theorems.CellLike.Coordinates

/-!
# Changing a lift by a relative class

Translate the previous lift by the differential of extended
cochains. A class on the total space is represented over the
acyclic domain by the prescribed fibre cocycle up to a common
coboundary. The latter cancels on the boundary when comparing
the two sections.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Coordinates.Translation

variable {P : Generators} {E Z B X : SSet.{0}} {f : E ⟶ Z}
  {D : Coordinates f P} {t : B ⟶ E} {e : X ⟶ B} {u : X ⟶ P.loop.space}
  {n : ℕ} (V : D.Translation t) (U : Connecting e u)

/-- Change a lift by the differential of a boundary assignment. -/
def adjust : B ⟶ E := lift (𝟙 B) U.map ≫ V.map

theorem adjust_over : V.adjust U ≫ f = t ≫ f := by
  rw [adjust, Category.assoc, V.over, ← Category.assoc, lift_fst, Category.id_comp]

theorem origin : lift (𝟙 B) (P.nullMap B) ≫ V.map = t := by
  apply V.section (𝟙 B) t _ (by rw [Category.id_comp])
  exact fun i ↦ by rw [pull_nullMap, pull_id, twice_zero]

include D in
theorem same : e ≫ lift (𝟙 B) U.map = e ≫ lift (𝟙 B) (P.nullMap B) := by
  rw [comp_lift, comp_lift, U.zero D.positive, comp_nullMap]

theorem adjust_boundary : e ≫ V.adjust U = e ≫ t := by
  rw [adjust, ← Category.assoc, same (D := D), Category.assoc, V.origin]

theorem compare_representatives (hb : Acyclic B)
    {a : Co E} (ha : Normal (n + 1) a) (hd : d a = 0)
    {z : Co P.space} (hz : Normal (n + 1) z) (hc : d z = 0)
    (he : act D.inc (cl a) = cl z) :
    ∃ c, Normal n c ∧ d c = pull V.map a + pull (snd B P.space) z := by
  apply ((ha.pull V.map).add (hz.pull (snd B P.space))).primitive
  · rw [map_add, d_pull, d_pull, hd, hc, map_zero, map_zero, add_zero]
  · rw [map_add, ← act_cl _ hd, ← act_cl _ hc, V.detect hb ha.pure.on_cl, he, twice_zero]

theorem change (hp : P.Starts 2) (hb : Acyclic B)
    {a : Co E} (ha : Normal (n + 1) a) (hd : d a = 0)
    (x : P.V (n + 1)) (he : act D.inc (cl a) = P.universal.val (n + 1) x) :
    ∃ w, Normal n w ∧ d w = pull t a + pull (V.adjust U) a ∧
      cl (pull e w) = act u (P.loop.universal.val n (P.down n x)) := by
  obtain ⟨z, b, hz, hc, hz', hbn, hbd, he'⟩ := U.passage hp x
  obtain ⟨c, hn, hdc⟩ := V.compare_representatives hb ha hd hz hc (he.trans hz'.symm)
  let s := lift (𝟙 B) U.map
  let r := lift (𝟙 B) (P.nullMap B)
  have hr : d (pull r c) = pull t a := by
    rw [d_pull, hdc, map_add, ← pull_comp, V.origin, ← pull_comp, lift_snd,
      P.normal_pull_nullMap hz (Nat.succ_pos n), add_zero]
  have hs : d (pull s c) = pull (V.adjust U) a + pull U.map z := by
    rw [d_pull, hdc, map_add, ← pull_comp, ← pull_comp s, lift_snd]
    rfl
  refine ⟨pull r c + pull s c + b, ((hn.pull _).add (hn.pull _)).add hbn, ?_, ?_⟩
  · rw [map_add, map_add, hr, hs, hbd, add_assoc _ (_ + _), cancel_right]
  · rw [map_add (pull e), map_add (pull e), ← pull_comp e r, ← pull_comp e s,
      same (D := D),
      twice_zero, zero_add, he']

end Generators.Coordinates.Translation

end TopologyByExample.CellLike
