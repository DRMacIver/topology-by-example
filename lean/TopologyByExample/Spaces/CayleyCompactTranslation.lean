/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactLabels
public import TopologyByExample.Spaces.CayleyCompactRelabel

/-!
# Translations of the compact Cayley space

Left translation simultaneously changes source and target, preserving
their relative group element. Its extension over the compactification
therefore preserves the closed relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)

/-- Translate both vertex coordinates of a triple. -/
def translatePair (a : G) : (B × B × Bits) ≃ₜ (B × B × Bits) :=
  (A.translate a).prodCongr ((A.translate a).prodCongr (Homeomorph.refl _))

theorem translatePair_apply (a g h : G) :
    A.translatePair a (triple A.incl A.label g h) = triple A.incl A.label (a * g) (a * h) := by
  simp [triple, translatePair, A.regular, mul_assoc]

theorem translate_closed (a : G) :
    A.translatePair a '' closure A.ordinary = closure A.ordinary := by
  rw [Homeomorph.image_closure]
  congr 1
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨⟨g, h⟩, rfl⟩, rfl⟩
    exact ⟨(a * g, a * h), (A.translatePair_apply a g h).symm⟩
  rintro _ ⟨⟨g, h⟩, rfl⟩
  refine ⟨_, ⟨(a⁻¹ * g, a⁻¹ * h), rfl⟩, ?_⟩
  exact (A.translatePair_apply a _ _).trans (by rw [mul_inv_cancel_left, mul_inv_cancel_left])

variable [CompactSpace B] [T2Space B]

/-- The compact network associated with this completion of the orbit. -/
abbrev Space := A.diagram.Point

instance nonempty : Nonempty A.Space := ⟨A.diagram.vertex false (A.incl 1)⟩

/-- The induced permutation of the closed family of labelled arrows. -/
def symmetry (a : G) : A.diagram.Symmetry where
  nodes := A.translate a
  edges := (((A.translatePair a).image (closure A.ordinary)).trans
    (Homeomorph.setCongr (A.translate_closed a))).prodCongr (Homeomorph.refl _)
  inc i _ := by cases i <;> rfl
  label _ := rfl

/-- The induced homeomorphism of the entire network. -/
def shift (a : G) := (A.symmetry a).act

theorem shift_vertex (a : G) (i : Bool) (b : B) :
    A.shift a (A.diagram.vertex i b) = A.diagram.vertex i (A.translate a b) := rfl

theorem shift_arrow (a g h : G) (j : Bits) (x : RigidSquare) :
    A.shift a (A.diagram.put (A.arrow g h j) x) =
      A.diagram.put (A.arrow (a * g) (a * h) j) x := by
  rw [shift, Diagram.Symmetry.act_put]
  exact congrArg (fun e ↦ A.diagram.put e x)
    (Prod.ext (Subtype.ext (A.translatePair_apply a g h)) rfl)

theorem shift_injective : Injective A.shift := by
  intro a b he
  have hh := DFunLike.congr_fun he (A.diagram.vertex false (A.incl 1))
  rw [A.shift_vertex, A.shift_vertex, A.regular, A.regular, mul_one, mul_one] at hh
  exact A.injective (A.diagram.vertex_injective _ hh)

theorem ext_ordinary {f g : A.Space ≃ₜ A.Space}
    (hc : ∀ a b j x, f (A.diagram.put (A.arrow a b j) x) =
      g (A.diagram.put (A.arrow a b j) x)) : f = g := by
  apply Homeomorph.ext
  intro z
  obtain ⟨⟨e, x⟩, rfl⟩ := A.diagram.surj z
  have ht : Continuous (fun e ↦ A.diagram.put e x) :=
    A.diagram.quotient.continuous.comp (continuous_id.prodMk continuous_const)
  exact congrFun (A.dense_arrows.equalizer (f.continuous.comp ht) (g.continuous.comp ht)
    (funext fun p ↦ hc p.1 p.2.1 p.2.2 x)) e

theorem shift_mul (a b : G) : A.shift (a * b) = (A.shift b).trans (A.shift a) := by
  apply A.ext_ordinary
  intro g h j x
  rw [Homeomorph.trans_apply, shift_arrow, shift_arrow, shift_arrow, mul_assoc, mul_assoc]

theorem shift_one : A.shift 1 = Homeomorph.refl _ := by
  apply A.ext_ordinary
  intro g h j x
  rw [shift_arrow, one_mul, one_mul]
  rfl

end Orbit

end TopologyByExample.Cayley.Compact
