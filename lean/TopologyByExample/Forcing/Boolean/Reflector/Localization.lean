/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Universal

/-!
# Positive completion as a reflective localization

The local objects for the dense arrows are exactly the ground posets
whose units are invertible. An arrow becomes invertible on completion
exactly when every local target admits unique extension along it.
Testing the two completions at the ends already suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

/-- Every arrow to R factors uniquely along i. -/
def Orthogonal (i : CompleteEmbedding P Q) (R : ForcingPoset M) : Prop :=
  Function.Bijective fun j : CompleteEmbedding Q R => j.comp i

/-- A target receives unique extensions along all dense arrows. -/
def Local (R : ForcingPoset M) : Prop :=
  ∀ ⦃A B : ForcingPoset M⦄ (i : CompleteEmbedding A B), i.Dense → i.Orthogonal R

variable {i : CompleteEmbedding P Q}

theorem IsIso.orthogonal (h : i.IsIso) (R : ForcingPoset M) : i.Orthogonal R := by
  constructor
  · intro f g he
    change f.comp i = g.comp i at he
    calc
      f = (f.comp i).comp h.inv := by rw [comp_assoc, h.comp_inv, comp_id]
      _ = g := by rw [he, comp_assoc, h.comp_inv, comp_id]
  · intro f
    refine ⟨f.comp h.inv, ?_⟩
    change (f.comp h.inv).comp i = f
    rw [comp_assoc, h.inv_comp, comp_id]

theorem RegularDense.orthogonal (h : i.RegularDense) (hr : R.booleanEmbedding.IsIso) :
    i.Orthogonal R := by
  have he : (fun j : CompleteEmbedding Q R => j.comp i) =
      (restrictionEquiv P hr) ∘
        (fun j : CompleteEmbedding Q.booleanPoset R => j.comp i.onPositive) ∘
        (restrictionEquiv Q hr).symm := by
    funext j
    change j.comp i = ((j.descend hr).comp i.onPositive).comp P.booleanEmbedding
    rw [← descend_precomp, descend_comp_unit]
  unfold Orthogonal
  rw [he]
  exact (restrictionEquiv P hr).bijective.comp
    (((onPositive_isIso_iff.mpr h).orthogonal R).comp (restrictionEquiv Q hr).symm.bijective)

/-- A single retraction of the unit already forces invertibility. -/
theorem unit_isIso_of_retract {j : CompleteEmbedding R.booleanPoset R}
    (h : j.comp R.booleanEmbedding = id R) : R.booleanEmbedding.IsIso := by
  refine ⟨j, h, restrict_injective R.booleanEmbedding_isIso ?_⟩
  rw [comp_assoc, h, comp_id, id_comp]

/-- A target is local precisely when its own unit is invertible. -/
theorem local_iff (R : ForcingPoset M) : Local R ↔ R.booleanEmbedding.IsIso := by
  constructor
  · intro h
    obtain ⟨j, hj⟩ := (h R.booleanEmbedding R.booleanEmbedding_dense).2 (id R)
    exact unit_isIso_of_retract (j := j) hj
  · intro h _ _ i hi
    exact hi.regularDense.orthogonal h

theorem local_booleanPoset (P : ForcingPoset M) : Local P.booleanPoset :=
  (local_iff _).mpr P.booleanEmbedding_isIso

theorem local_iff_units (R : ForcingPoset M) :
    Local R ↔ ∀ P : ForcingPoset M, P.booleanEmbedding.Orthogonal R := by
  refine ⟨fun h P => h _ P.booleanEmbedding_dense, fun h => ?_⟩
  obtain ⟨j, hj⟩ := (h R).2 (id R)
  exact (local_iff R).mpr (unit_isIso_of_retract (j := j) hj)

/-- It suffices to test the completed source and the completed target.
One test gives an inverse on one side and the other gives cancellation. -/
theorem isIso_of_two_tests
    (hs : Function.Surjective fun j : CompleteEmbedding Q P.booleanPoset => j.comp i)
    (ht : Function.Injective fun j : CompleteEmbedding Q Q.booleanPoset => j.comp i) :
    i.onPositive.IsIso := by
  obtain ⟨k, hk⟩ := hs P.booleanEmbedding
  change k.comp i = P.booleanEmbedding at hk
  let j := k.descend P.booleanEmbedding_isIso
  have hj : j.comp Q.booleanEmbedding = k := descend_comp_unit _ _
  have h₁ : j.comp i.onPositive = id P.booleanPoset := by
    apply restrict_injective P.booleanEmbedding_isIso
    rw [comp_assoc, naturality, ← comp_assoc, hj, hk, id_comp]
  refine ⟨j, h₁, restrict_injective Q.booleanEmbedding_isIso ?_⟩
  rw [id_comp, comp_assoc, hj]
  apply ht
  change (i.onPositive.comp k).comp i = Q.booleanEmbedding.comp i
  rw [comp_assoc, hk, naturality]

/-- Positive completion inverts precisely the arrows along which every
local object admits unique extension. -/
theorem localization_iff :
    i.onPositive.IsIso ↔ ∀ R : ForcingPoset M, Local R → i.Orthogonal R := by
  refine ⟨fun hi R hr => (onPositive_isIso_iff.mp hi).orthogonal ((local_iff R).mp hr), fun h => ?_⟩
  exact isIso_of_two_tests (h _ (local_booleanPoset P)).2 (h _ (local_booleanPoset Q)).1

theorem regularDense_iff_boolean_targets :
    i.RegularDense ↔ ∀ R : ForcingPoset M, i.Orthogonal R.booleanPoset := by
  refine ⟨fun h R => h.orthogonal R.booleanEmbedding_isIso, fun h => ?_⟩
  exact onPositive_isIso_iff.mp (isIso_of_two_tests (h P).2 (h Q).1)

end TopologyByExample.Forcing.CompleteEmbedding
