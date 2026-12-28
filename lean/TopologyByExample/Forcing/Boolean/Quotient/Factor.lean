/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Associativity
public import TopologyByExample.Forcing.Boolean.Quotient.Image

/-!
# Factorisation with the intermediate model and both filters retained

A joint assertion involving the intermediate and final models and their
generics can be checked over the large forcing or by two successive
forcings. The Boolean quotient map is natural for a further complete
embedding. Successive quotients agree on the evaluation of every value
from the original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G H K : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem forall_quotient_iff
    (φ : Set ZFSet.{u} → Set ZFSet.{u} → CTM.{u} → CTM.{u} → Prop) :
    (∀ G (g : IsGeneric P G) H (h : IsGeneric (i.quotient g) H),
      φ G H (M.extend P g) ((M.extend P g).extend _ h)) ↔
    ∀ H (h : IsGeneric Q H), φ (i.preimage H) H
      (M.extend P (i.preimage_isGeneric h)) (M.extend Q h) := by
  constructor
  · intro h H hk
    rw [← i.extend_quotient hk]
    exact h _ _ _ _
  · intro h G g H hk
    have he := i.preimage_of_quotient g hk
    subst G
    rw [i.extend_generic_of_quotient _ hk]
    exact h _ _

theorem exists_quotient_iff
    (φ : Set ZFSet.{u} → Set ZFSet.{u} → CTM.{u} → CTM.{u} → Prop) :
    (∃ G, ∃ g : IsGeneric P G, ∃ H, ∃ h : IsGeneric (i.quotient g) H,
      φ G H (M.extend P g) ((M.extend P g).extend _ h)) ↔
    ∃ H, ∃ h : IsGeneric Q H, φ (i.preimage H) H
      (M.extend P (i.preimage_isGeneric h)) (M.extend Q h) := by
  constructor
  · rintro ⟨G, g, H, hk, h⟩
    have he := i.preimage_of_quotient g hk
    subst G
    rw [i.extend_generic_of_quotient _ hk] at h
    exact ⟨_, _, h⟩
  · rintro ⟨H, hk, h⟩
    exact ⟨_, _, _, i.quotient_isGeneric hk, by rwa [i.extend_quotient hk]⟩

variable (j : CompleteEmbedding Q R)

/-- The square of internal Boolean maps commutes after quotienting. -/
theorem quotientHom_square :
    (j.quotientEmbedding i hG).internalHom.comp (i.quotientHom hG) =
      ((j.comp i).quotientHom hG).comp j.internalHom := by
  refine BoundedLatticeHom.ext fun a ↦ ForcingPoset.eq_of_point fun K hK ↦ ?_
  rw [BoundedLatticeHom.comp_apply, BoundedLatticeHom.comp_apply]
  let e := j.quotientEmbedding i hG
  have hp := e.preimage_isGeneric hK
  have h₁ : hK.point (e.internalHom (i.quotientHom hG a)) ↔ hp.point (i.quotientHom hG a) :=
    e.evaluates_values hK _
  refine h₁.trans ?_
  rw [i.point_quotientHom hG hp, (j.comp i).point_quotientHom hG hK]
  have h₂ := j.evaluates_values ((j.comp i).generic_of_quotient hG hK) a
  rw [← j.quotientEmbedding_preimage i hG hK] at h₂
  exact h₂.symm

theorem point_quotientHom_assoc (hH : IsGeneric (i.quotient hG) H)
    (hK : IsGeneric ((j.quotientEmbedding i hG).quotient hH) K) (a : R.completion) :
    hK.point ((j.quotientEmbedding i hG).quotientHom hH ((j.comp i).quotientHom hG a)) ↔
      ((j.quotient_assoc_generic i hG hH).mp hK).point
        (j.quotientHom (i.generic_of_quotient hG hH) a) := by
  rw [point_quotientHom, point_quotientHom, point_quotientHom]

end TopologyByExample.Forcing.CompleteEmbedding
