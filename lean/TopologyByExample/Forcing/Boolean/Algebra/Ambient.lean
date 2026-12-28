/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.Cones
public import TopologyByExample.Forcing.Boolean.Algebra.ConeNaturality
public import Mathlib.CategoryTheory.Adjunction.Reflective

/-!
# The ambient completion adjunction

Over the full set universe the positive cone is fully faithful. Its
left adjoint takes the regular open completion, resized to the original
universe. The unit is the concrete dense map on conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open CategoryTheory BooleanForcing ForcingPoset

namespace ForcingAlgebra

/-- The canonical presentation by the small completion. -/
def presentationUnit :
    𝟭 (ForcingPoset (Set.univ : Set ZFSet.{u})) ⟶ smallCompletion _ ⋙ positive where
  app P := by
    letI := P.nontrivial_smallValues
    exact presentationMap P.smallValuesIso.symm
  naturality P Q i := by
    let := P.nontrivial_smallValues
    let := Q.nontrivial_smallValues
    exact presentationMap_natural i

theorem recovery_hom_app (A : ForcingAlgebra.{u}) :
    recovery.hom.app A = (recover A).hom := rfl

/-- Completing a presentation is left adjoint to taking positive conditions. -/
def positiveAdjunction : smallCompletion _ ⊣ positive.{u} where
  unit := presentationUnit
  counit := recovery.hom
  left_triangle_components P := by
    let := P.nontrivial_smallValues
    apply ext
    intro x
    rw [comp_apply, id_apply]
    erw [recovery_hom_app, recover_apply]
    exact (presentationMap_smallValues P.smallValuesIso.symm x).trans
      (P.smallValuesIso.symm_apply_apply x)
  right_triangle_components A := by
    let := (poset A).nontrivial_smallValues
    exact coneEmbedding_smallIso_comp_presentationMap A
      (smallIso A : CompleteLatticeHom (poset A).SmallValues A)
      (smallIso A).injective (fun _ => rfl)

/-- Every ground arrow between these positive cones comes from a unique
complete Boolean embedding. -/
def fullyFaithfulPositive : positive.{u}.FullyFaithful := by
  letI : IsIso positiveAdjunction.{u}.counit := by
    change IsIso recovery.{u}.hom
    infer_instance
  exact positiveAdjunction.fullyFaithfulROfIsIsoCounit

instance : Reflective positive.{u} where
  L := smallCompletion _
  adj := positiveAdjunction
  toFull := fullyFaithfulPositive.full
  toFaithful := fullyFaithfulPositive.faithful

end ForcingAlgebra

end TopologyByExample.Forcing
