/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Forward

/-!
# Leray–Hirsch comparison

If a locally finite fibre basis admits closed cochain extensions with
fixed traces, products of these classes with a basis of the base give
a basis of the total space. This is the case of no pairs in the
filtration calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {V : Family X I} {L : Lifts C V}

namespace Lifts

variable (L) (U : Family B J)

/-- The resolution with closed product representatives and no pairs. -/
def trivial (h : L.Closed) : Resolution f (J × I) where
  term := L.product U
  deg z := U.deg z.1 + V.deg z.2
  wt z := U.deg z.1
  source _ := False
  dest := id
  le _ := Nat.le_add_right _ _
  pure z := (L.product_normal U z).pure
  weight := L.product_weight U
  inj _ _ := False.elim
  target _ := False.elim
  degree _ := False.elim
  jump _ := False.elim
  boundary _ := False.elim
  cycle z _ := by rw [L.d_product, h, map_zero]

theorem trivial_adapted (h : L.Closed) : Adapted L U (L.trivial U h) where
  deg _ := rfl
  wt _ := rfl
  triangular := by
    refine ⟨fun _ _ ↦ rfl, fun i ↦ ?_⟩
    exact ⟨∅, by simp [Resolution.Level], by simp,
      EqF.of_eq (by rw [sum_empty, add_zero]; rfl)⟩

theorem product_class (h : L.Closed) (z : J × I) :
    cl (L.product U z) = act f (U.val z.1) * L.classes.val z.2 := by
  unfold product classes
  dsimp only
  rw [act_def, H.cl_mul (by rw [d_pull, H.d_val, map_zero]) (h _)]

/-- Products with closed representatives compute the cohomology. -/
theorem leray_hirsch (h : L.Closed) (hF : V.LocallyFinite) (hV : V.Basis) (hU : U.Basis) :
    ((U.pull f).times L.classes).Basis := by
  have hp (i : J × I) : (L.trivial U h).Permanent i :=
    ⟨id, fun ⟨_, ht, _⟩ ↦ ht⟩
  let e : (J × I) ≃ {z // (L.trivial U h).Permanent z} :=
    ⟨fun z ↦ ⟨z, hp z⟩, Subtype.val, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact ((L.trivial_adapted U h).permanent_basis hV hF hU).transport e
    (fun _ ↦ rfl) (L.product_class U h)

end Lifts

end TopologyByExample.CellLike
