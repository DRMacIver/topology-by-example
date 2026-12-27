/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Holonomy

/-!
# Detecting the fundamental group with extensions of actions

A loop acting trivially after extension fixes a point of the regular
action of its own fundamental group. Conjugating with arbitrary routes
gives this action on the component of the basepoint. The other
components may act trivially.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Topology

namespace TopologyByExample.KanThurston

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- The action conjugated by routes on the chosen component. -/
def componentAction (r : FundamentalGroupoid X) : FundamentalGroupoid X ⥤ SingleObj (End r) where
  obj _ := SingleObj.star _
  map {x y} p := if h : Nonempty (r ⟶ x) then
    End.of (choice h ≫ p ≫ inv (choice (show Nonempty (r ⟶ y) from ⟨choice h ≫ p⟩)))
    else 1
  map_id x := by
    split
    · apply End.ext
      simp only [Category.id_comp, IsIso.hom_inv_id]
      rfl
    rfl
  map_comp {x y z} p q := by
    rw [SingleObj.comp_as_mul]
    by_cases h : Nonempty (r ⟶ x)
    · have hy : Nonempty (r ⟶ y) := ⟨choice h ≫ p⟩
      rw [dite_eq_left h, dite_eq_left h, dite_eq_left hy]
      apply End.ext
      rw [End.mul_asHom]
      simp
    · have hy : ¬ Nonempty (r ⟶ y) := fun k ↦ h ⟨choice k ≫ inv p⟩
      rw [dite_eq_right h, dite_eq_right h, dite_eq_right hy]
      exact (one_mul (1 : End r)).symm

theorem componentAction_injective (r : FundamentalGroupoid X) :
    Function.Injective ((componentAction r).map (X := r) (Y := r)) := by
  intro p q hpq
  have hr : Nonempty (r ⟶ r) := ⟨𝟙 r⟩
  simp only [componentAction, dite_eq_left hr] at hpq
  exact (cancel_epi _).mp ((cancel_mono _).mp (by
    simpa only [Category.assoc] using congrArg End.asHom hpq))

variable [PartialOrder X] [Topology.IsUpperSet X] [PartialOrder Y] [Topology.IsUpperSet Y]

/-- Extension of actions forces injectivity on every fundamental group. -/
theorem Extends.injective {f : X →o Y} (h : Extends f) (x : X) :
    Function.Injective (FundamentalGroup.map
      ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩ x) := by
  let F := componentAction (FundamentalGroupoid.mk x)
  obtain ⟨A, ⟨s⟩, T, d, hd⟩ := h _ (Flat.ofFunctor F)
  intro p q hpq
  have hp := hd.hol p.asHom s
  have hq := hd.hol q.asHom s
  rw [Flat.hol_ofFunctor] at hp hq
  rw [show (FundamentalGroupoid.map _).map p.asHom =
    (FundamentalGroupoid.map _).map q.asHom from congrArg End.asHom hpq] at hp
  have cancel (a b c : End (FundamentalGroupoid.mk x)) (e : a * c = b * c) : a = b :=
    mul_right_cancel e
  exact End.ext (componentAction_injective _ (cancel _ _ _ (hp.symm.trans hq)))

end TopologyByExample.KanThurston
