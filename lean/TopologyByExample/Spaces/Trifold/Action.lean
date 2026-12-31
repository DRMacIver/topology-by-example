/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Group
public import TopologyByExample.Spaces.ReflectedPower.Action

/-!
# A free action on three hyperbolic planes

The base group acts freely on the first pair of planes. Over its
identity the label of the last coordinate is trivial, ruling out
any stabilizer at a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature

/-- The product of the three upper sheets. -/
abbrev Cover := PairedPlanes.Cover × second.Plane

/-- Last coordinate as a reflection word. -/
def lastWord := second.D.subtype.comp three

instance action : MulAction Total Cover where
  smul g z := (base g • z.1, second.move (lastWord g) z.2)
  one_smul z := by
    change (base 1 • z.1, second.move (lastWord 1) z.2) = _
    rw [map_one, map_one, one_smul, move_one]
  mul_smul g h z := by
    change (base (g * h) • z.1, second.move (lastWord (g * h)) z.2) = _
    rw [map_mul, map_mul, mul_smul, move_mul]
    rfl

theorem smul_eq (g : Total) (z : Cover) : g • z = (base g • z.1, second.move (lastWord g) z.2) :=
  rfl

instance continuous_action : ContinuousConstSMul Total Cover :=
  ⟨fun g ↦ ((continuous_const_smul (base g)).comp continuous_fst).prodMk
    ((second.continuous_move (lastWord g)).comp continuous_snd)⟩

theorem last_trivial {g : Total} (hg : base g = 1) : μ (three g) = 1 := by
  rw [← two_three, two, MonoidHom.comp_apply, hg, map_one, map_one]

instance free : IsCancelSMul Total Cover := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g x hx
  have hg : base g = 1 := isCancelSMul_iff_eq_one_of_smul_eq.mp Reflected.free_action
    _ _ (congrArg Prod.fst hx)
  obtain ⟨i, hi⟩ := atVertex_of_fixed x.2.property
    (congrArg (fun y : Cover ↦ y.2.val) hx) (three g).property
  exact fibre.ext (realizes.detect hi (last_trivial hg)) hg

instance proper : ProperlyDiscontinuousSMul Total Cover where
  finite_disjoint_inter_image {K L} hK hL := by
    have h₀ := first.proper_move ((hK.image continuous_fst).image continuous_fst)
      ((hL.image continuous_fst).image continuous_fst)
    have h₁ := second.proper_move ((hK.image continuous_fst).image continuous_snd)
      ((hL.image continuous_fst).image continuous_snd)
    have h₂ := second.proper_move (hK.image continuous_snd) (hL.image continuous_snd)
    let words (g : Total) := (((one g).val, (two g).val), lastWord g)
    have hi : Function.Injective words := fun _ _ h ↦
      ext (Subtype.ext (congrArg (fun x ↦ x.1.1) h))
        (Subtype.ext (congrArg (fun x ↦ x.1.2) h)) (Subtype.ext (congrArg Prod.snd h))
    refine (((h₀.prod h₁).prod h₂).preimage hi.injOn).subset ?_
    rintro g ⟨_, ⟨x, hx, rfl⟩, hy⟩
    exact ⟨⟨⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, _, ⟨g • x, hy, rfl⟩, rfl⟩,
      ⟨_, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, _, ⟨g • x, hy, rfl⟩, rfl⟩⟩,
      ⟨_, ⟨x, hx, rfl⟩, g • x, hy, rfl⟩⟩

end TopologyByExample.TriangleGroups.Trifold
