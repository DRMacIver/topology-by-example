/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Correct
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.IsPullback.Defs

/-!
# The overlap in a correct square

The projection identity recovers the common subalgebra as the entire
intersection of the two images. A mediator obtained by projection
preserves all Boolean operations, since its composite with a faithful
inclusion is a complete homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory CategoryTheory.Limits BooleanForcing

namespace ForcingAlgebra.Correct

variable {A B C D : ForcingAlgebra.{u}} {i : A ⟶ B} {j : A ⟶ C} {k : B ⟶ D} {l : C ⟶ D}

theorem overlap (h : Correct i j k l) {b : B} {c : C} (he : hom k b = hom l c) :
    hom i (retract (hom j) c) = b := by
  rw [← h.project, ← he, retract_image (inj k)]

theorem common_value (h : Correct i j k l) {b : B} {c : C} :
    hom k b = hom l c ↔ ∃ a, hom i a = b ∧ hom j a = c := by
  constructor
  · intro he
    refine ⟨_, h.overlap he, inj l ?_⟩
    rw [← comp_apply, ← h.w, comp_apply, h.overlap he, he]
  · rintro ⟨a, rfl, rfl⟩
    rw [← comp_apply, ← comp_apply, h.w]

variable (h : Correct i j k l) (s : PullbackCone k l)

include h in
theorem factor_apply (x : s.pt) :
    hom i (retract (hom j) (hom s.snd x)) = hom s.fst x :=
  h.overlap (congrArg (fun f => hom f x) s.condition)

/-- Lift a cone by taking the projection of its second leg. -/
def factor : s.pt ⟶ A :=
  ⟨{ toFun := fun x => retract (hom j) (hom s.snd x)
     map_sSup' := fun t => by
       apply inj i
       rw [h.factor_apply, map_sSup, map_sSup, Set.image_image]
       exact congrArg sSup (congrArg (· '' t) (funext (h.factor_apply s)).symm)
     map_sInf' := fun t => by
       apply inj i
       rw [h.factor_apply, map_sInf, map_sInf, Set.image_image]
       exact congrArg sInf (congrArg (· '' t) (funext (h.factor_apply s)).symm) },
    fun x y he => inj s.fst ((h.factor_apply s x).symm.trans
      ((congrArg (hom i) he).trans (h.factor_apply s y)))⟩

theorem factor_fst : h.factor s ≫ i = s.fst := ext (h.factor_apply s)

theorem factor_snd : h.factor s ≫ j = s.snd := by
  apply (cancel_mono l).mp
  rw [Category.assoc, ← h.w, ← Category.assoc, h.factor_fst, s.condition]

/-- A correct square of complete embeddings is a categorical pullback. -/
theorem isPullback (h : Correct i j k l) : IsPullback i j k l := by
  refine ⟨h.toCommSq, ⟨PullbackCone.isLimitAux _ h.factor h.factor_fst h.factor_snd ?_⟩⟩
  intro t m w
  apply (cancel_mono i).mp
  exact (w WalkingCospan.left).trans (h.factor_fst t).symm

end ForcingAlgebra.Correct

end TopologyByExample.Forcing
