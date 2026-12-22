/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipSections

/-!
# Acting independently on the two factors

Homeomorphisms preserve closed points. Each pair therefore acts
on the product with the closed fibres collapsed. The action is
faithful when each factor has a representative in an ordinary fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

/-- The action on nonclosed points. -/
@[expose] def onBase (g : Y ≃ₜ Y) (y : Base Y) : Base Y :=
  ⟨g y.val, fun hc ↦ y.property (by
    simpa using g.symm.isClosedMap _ (show IsClosed ({g y.val} : Set Y) from hc))⟩

/-- The action on closed points. -/
@[expose] def onTips (g : Y ≃ₜ Y) (t : closedPoints Y) : closedPoints Y :=
  ⟨g t.val, by simpa using g.isClosedMap _ (show IsClosed ({t.val} : Set Y) from t.property)⟩

/-- The action on the whole space. -/
@[expose] def move (f : F ≃ₜ F) (g : Y ≃ₜ Y) : TipProduct F Y → TipProduct F Y
  | old a => old (f a.1, onBase g a.2)
  | tip t => tip (onTips g t)

/-- Each pair acts continuously. -/
theorem continuous_move (f : F ≃ₜ F) (g : Y ≃ₜ Y) : Continuous (move f g) := by
  have h : Continuous (onBase g) :=
    (g.continuous.comp continuous_subtypeVal).subtype_mk _
  exact continuous_of_parts
    (old_open.continuous.comp
      ((f.continuous.comp continuous_fst).prodMk (h.comp continuous_snd)))
    (fun _ _ hh ↦ across.mpr (hh.map g.continuous))

/-- The two inverse homeomorphisms give a left inverse for the action. -/
theorem inverse (f : F ≃ₜ F) (g : Y ≃ₜ Y) :
    Function.LeftInverse (move f.symm g.symm) (move f g) := by
  rintro (⟨a, y⟩ | t)
  · exact congrArg old (Prod.ext (f.symm_apply_apply a) (Subtype.ext (g.symm_apply_apply y.val)))
  exact congrArg tip (Subtype.ext (g.symm_apply_apply t.val))

/-- The induced homomorphism of homeomorphism groups. -/
@[expose] def action : (F ≃ₜ F) × (Y ≃ₜ Y) →* (TipProduct F Y ≃ₜ TipProduct F Y) where
  toFun p := ⟨⟨move p.1 p.2, move p.1.symm p.2.symm, inverse _ _, inverse _ _⟩,
    continuous_move _ _, continuous_move _ _⟩
  map_one' := by apply Homeomorph.ext; rintro (_ | _) <;> rfl
  map_mul' _ _ := by apply Homeomorph.ext; rintro (_ | _) <;> rfl

@[simp] theorem proj_action (p : (F ≃ₜ F) × (Y ≃ₜ Y)) (x : TipProduct F Y) :
    proj (action p x) = p.2 (proj x) := by cases x <;> rfl

/-- The independent actions determine both homeomorphisms. -/
theorem injective [Nonempty F] [Nonempty (Base Y)] :
    Function.Injective (action (F := F) (Y := Y)) := by
  intro p q h
  refine Prod.ext (Homeomorph.ext fun a ↦ ?_) (Homeomorph.ext fun y ↦ ?_)
  · exact congrArg Prod.fst (old.inj
      (DFunLike.congr_fun h (old (a, Classical.arbitrary (Base Y)))))
  obtain ⟨x, rfl⟩ := proj_surjective (F := F) y
  rw [← proj_action p, h, proj_action q]

end TopologyByExample.TipProduct
