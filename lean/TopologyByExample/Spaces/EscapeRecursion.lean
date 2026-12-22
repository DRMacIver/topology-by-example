/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeExtension
public import TopologyByExample.Spaces.EscapeAvoid

/-!
# Transfinite recursion for the descending strip

The separation lemma makes the extension step applicable at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

private def rows (o : Oracle) : I → Row :=
  wellFounded_lt.fix fun a f ↦
    (extend (a := a) (fun i ↦ f i i.property) (o.g a)).choose

private theorem valid (o : Oracle) (a : I) :
    Step (a := a) (fun i ↦ rows o i) (o.g a) (rows o a) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have hs : ∀ b < a, Shape b (fun i ↦ rows o i) (rows o b) :=
      fun b hb ↦ (ih b hb).toShape
    have hp : Prepared (a := a) (fun i ↦ rows o i) :=
      ⟨fun i ↦ (hs i i.property).below, avoid_old hs⟩
    have he : rows o a =
        (extend (a := a) (fun i ↦ rows o i) (o.g a)).choose :=
      WellFounded.fix_eq _ _ _
    rw [he]
    exact (extend _ _).choose_spec hp

/-- Every request receives a response, and every earlier valid sequence of choices
is protected on adjoining the next row. -/
theorem exists_rows (o : Oracle) :
    ∃ R : I → Row, ∀ a, Step (a := a) (fun i ↦ R i) (o.g a) (R a) :=
  ⟨rows o, valid o⟩

end TopologyByExample.Escaping
