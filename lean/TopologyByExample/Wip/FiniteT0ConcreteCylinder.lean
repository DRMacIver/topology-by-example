/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDoubleCylinder
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Enumerating a double mapping cylinder

List the left target, the right target, then the common source. A comparison
between a target and the source uses just the corresponding attaching map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.DoubleCylinder

variable (a b c : Model) (f : c.carrier →o a.carrier) (g : c.carrier →o b.carrier)

/-- The tags on the three copies give a bijection with a disjoint sum. -/
def parts : DoubleCylinder f g ≃ (a.sum (b.sum c)).carrier where
  toFun
    | left x => .inl x
    | right y => .inr (.inl y)
    | mid z => .inr (.inr z)
  invFun := Sum.elim left (Sum.elim right mid)
  left_inv x := by cases x <;> rfl
  right_inv := by rintro (x | (y | z)) <;> rfl

/-- A concrete upper topology on the ordered double cylinder. -/
def present : Model :=
  let p := a.sum (b.sum c)
  let e := parts a b c f g
  { carrier := DoubleCylinder f g
    width := p.width
    label := e.toEmbedding.trans p.label
    points := p.points.map e.symm
    nodup := p.nodup.map e.symm.injective
    complete := fun x ↦ List.mem_map.mpr ⟨e x, p.complete _, e.symm_apply_apply x⟩
    compareLE := fun x y ↦ by
      cases x <;> cases y <;> change Decidable (rel _ _) <;> simp only [rel] <;> infer_instance }

end TopologyByExample.FinitePoset.DoubleCylinder
