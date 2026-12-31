/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Torsion
public import TopologyByExample.Theorems.TriangleGroups.Proper
public import Mathlib.Topology.Covering.Quotient

/-!
# The action on the two hyperbolic planes

A pair of words with equal labels acts freely on the product. Proper
discontinuity follows by projecting compact sets to the two factors.
Thus the orbit projection is a covering.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups

open Set Topology

namespace Signature

variable (t : Signature)

/-- The reflection representation restricted to the upper sheet. -/
def move (w : t.W) (x : t.Plane) : t.Plane := ⟨t.act w x.val, t.act_mem w x.property⟩

theorem move_one (x : t.Plane) : t.move 1 x = x := Subtype.ext (t.act_one _)

theorem move_mul (a b : t.W) (x : t.Plane) :
    t.move (a * b) x = t.move a (t.move b x) :=
  Subtype.ext (t.act_mul a b _)

theorem move_inv (a : t.W) (x : t.Plane) : t.move a⁻¹ (t.move a x) = x :=
  Subtype.ext (t.act_cancel' _ _)

theorem continuous_move (a : t.W) : Continuous (t.move a) :=
  ((t.continuous_act a).comp continuous_subtypeVal).subtype_mk _

theorem proper_move {K L : Set t.Plane} (hK : IsCompact K) (hL : IsCompact L) :
    {a | ∃ x ∈ K, t.move a x ∈ L}.Finite := by
  have sub (S : Set t.Plane) : Subtype.val '' S ⊆ t.sheet := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  refine (t.proper (hK.image continuous_subtypeVal) (sub K)
    (hL.image continuous_subtypeVal) (sub L)).subset ?_
  rintro a ⟨x, hx, hy⟩
  exact ⟨_, ⟨x, hx, rfl⟩, _, hy, rfl⟩

end Signature

namespace PairedPlanes

open Signature Letters

/-- The product of the two upper sheets. -/
abbrev Cover := first.Plane × second.Plane

/-- The diagonal action through the two projections of the fibre product. -/
instance action : MulAction Gamma Cover where
  smul g x := (first.move (one g) x.1, second.move (two g) x.2)
  one_smul x := by
    change (first.move (one 1) x.1, second.move (two 1) x.2) = x
    rw [map_one, map_one, move_one, move_one]
  mul_smul g h x := by
    change (first.move (one (g * h)) x.1, second.move (two (g * h)) x.2) = _
    rw [map_mul, map_mul, move_mul, move_mul]
    rfl

theorem smul_eq (g : Gamma) (x : Cover) :
    g • x = (first.move (one g) x.1, second.move (two g) x.2) := rfl

instance continuous_action : ContinuousConstSMul Gamma Cover where
  continuous_const_smul g :=
    ((first.continuous_move (one g)).comp continuous_fst).prodMk
      ((second.continuous_move (two g)).comp continuous_snd)

instance free : IsCancelSMul Gamma Cover := by
  rw [isCancelSMul_iff_eq_one_of_smul_eq]
  intro g x hx
  obtain ⟨i, hi⟩ := atVertex_of_fixed x.1.property
    (congrArg (fun y : Cover ↦ y.1.val) hx) (even_one g)
  obtain ⟨j, hj⟩ := atVertex_of_fixed x.2.property
    (congrArg (fun y : Cover ↦ y.2.val) hx) (even_two g)
  exact vertex_free hi hj

instance proper : ProperlyDiscontinuousSMul Gamma Cover where
  finite_disjoint_inter_image {K L} hK hL := by
    have h₁ := first.proper_move (hK.image continuous_fst) (hL.image continuous_fst)
    have h₂ := second.proper_move (hK.image continuous_snd) (hL.image continuous_snd)
    have hi : Function.Injective (one.prod two) := by
      intro g h he
      exact Subtype.ext (Prod.ext (Subtype.ext (congrArg Prod.fst he))
        (Subtype.ext (congrArg Prod.snd he)))
    refine ((h₁.prod h₂).preimage hi.injOn).subset ?_
    rintro g ⟨_, ⟨x, hx, rfl⟩, hy⟩
    exact ⟨⟨_, ⟨x, hx, rfl⟩, g • x, hy, rfl⟩, ⟨_, ⟨x, hx, rfl⟩, g • x, hy, rfl⟩⟩

/-- The triangle fibre product four-manifold. -/
abbrev Space := Quotient (MulAction.orbitRel Gamma Cover)

/-- The quotient projection. -/
def project : Cover → Space := Quotient.mk _

theorem project_eq {x y : Cover} : project x = project y ↔ ∃ g : Gamma, g • y = x :=
  Quotient.eq

theorem locallyCompact : LocallyCompactSpace Cover := by
  have := first.closed_sheet.locallyCompactSpace
  have := second.closed_sheet.locallyCompactSpace
  infer_instance

attribute [local instance] locallyCompact

theorem covering : IsQuotientCoveringMap project Gamma :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem t2 : T2Space Space := inferInstance

end PairedPlanes

end TopologyByExample.TriangleGroups
