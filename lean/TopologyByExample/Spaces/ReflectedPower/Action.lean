/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Group
public import TopologyByExample.Spaces.TrianglePair.Action

/-!
# A second quotient of the two hyperbolic planes

The reversible label map gives a new diagonal action. The
orders at the vertices still ensure freeness, while the
properness of the individual factors gives properness here.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open Signature
open PairedPlanes (Cover)

instance action : MulAction Deck Cover where
  smul g x := (first.move (fstWord g) x.1, second.move (sndWord g) x.2)
  one_smul x := by
    change (first.move (fstWord 1) x.1, second.move (sndWord 1) x.2) = _
    rw [map_one, map_one, move_one, move_one]
  mul_smul g h x := by
    change (first.move (fstWord (g * h)) x.1, second.move (sndWord (g * h)) x.2) = _
    rw [map_mul, map_mul, move_mul, move_mul]
    rfl

theorem smul_eq (g : Deck) (x : Cover) :
    g • x = (first.move (fstWord g) x.1, second.move (sndWord g) x.2) := rfl

instance continuous_action : ContinuousConstSMul Deck Cover :=
  ⟨fun g ↦ ((first.continuous_move (fstWord g)).comp continuous_fst).prodMk
    ((second.continuous_move (sndWord g)).comp continuous_snd)⟩

instance free_action : IsCancelSMul Deck Cover := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x hx
  obtain ⟨i, hi⟩ := atVertex_of_fixed x.1.property
    (congrArg (fun y : Cover ↦ y.1.val) hx) (fst_even g)
  obtain ⟨j, hj⟩ := atVertex_of_fixed x.2.property
    (congrArg (fun y : Cover ↦ y.2.val) hx) (snd_even g)
  exact no_vertex hi hj

instance proper : ProperlyDiscontinuousSMul Deck Cover where
  finite_disjoint_inter_image {K L} hK hL := by
    have ha := first.proper_move (hK.image continuous_fst) (hL.image continuous_fst)
    have hb := second.proper_move (hK.image continuous_snd) (hL.image continuous_snd)
    have hi : Function.Injective (fstWord.prod sndWord) := fun _ _ h ↦
      fibre.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
    refine ((ha.prod hb).preimage hi.injOn).subset ?_
    rintro g ⟨_, ⟨x, hx, rfl⟩, hy⟩
    exact ⟨⟨_, ⟨x, hx, rfl⟩, g • x, hy, rfl⟩, ⟨_, ⟨x, hx, rfl⟩, g • x, hy, rfl⟩⟩

/-- The base four-manifold with a fixed-point-free symmetry. -/
abbrev Base := Quotient (MulAction.orbitRel Deck Cover)

/-- Universal projection to the reflected base. -/
def project : Cover → Base := Quotient.mk _

theorem project_eq {x y : Cover} : project x = project y ↔ ∃ g : Deck, g • y = x :=
  Quotient.eq

attribute [local instance] PairedPlanes.locallyCompact

theorem base_cover : IsQuotientCoveringMap project Deck :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem base_t2 : T2Space Base := inferInstance

end TopologyByExample.TriangleGroups.Reflected
