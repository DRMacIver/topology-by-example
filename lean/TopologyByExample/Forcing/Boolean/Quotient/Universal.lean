/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Surjection

/-!
# The universal property of the Boolean quotient

An inequality holds after passing to the quotient precisely when it
holds on some piece selected by the first generic. Thus every Boolean
homomorphism sending these pieces to the top factors uniquely through
the map to the completion of the quotient forcing.

The internal algebras are used here with their finitary operations.
Neither algebra is assumed externally complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G) {a b : Q.completion}

/-- Inequalities in the quotient hold on a piece selected in the first step. -/
theorem quotientHom_le_iff :
    i.quotientHom hG a ≤ i.quotientHom hG b ↔
      ∃ c : P.completion, hG.point c ∧ a ⊓ i.internalHom c ≤ b := by
  constructor
  · intro h
    have hz : i.quotientHom hG (a ⊓ bᶜ) = ⊥ := by
      rw [map_inf, map_compl', ← sdiff_eq, sdiff_eq_bot_iff]
      exact h
    refine ⟨(i.internalRetract (a ⊓ bᶜ))ᶜ, ?_, ?_⟩
    · rw [map_compl']
      exact fun hc ↦ (i.quotientHom_ne_bot_iff hG _).mpr hc hz
    · rw [map_compl', ← sdiff_eq, sdiff_le_iff', ← sdiff_le_iff, sdiff_eq]
      exact i.internalRetract_adjoint.le_u_l _
  · rintro ⟨c, hc, h⟩
    have he := OrderHomClass.mono (i.quotientHom hG) h
    rwa [map_inf, i.quotientHom_of_hit hG hc, inf_top_eq] at he

/-- It suffices to restrict to a single condition of the first generic. -/
theorem quotientHom_le_iff_condition :
    i.quotientHom hG a ≤ i.quotientHom hG b ↔
      ∃ p, ∃ hp : p ∈ G, a ⊓ i.internalHom (P.atCondition (hG.subset hp)) ≤ b := by
  rw [i.quotientHom_le_iff hG]
  constructor
  · rintro ⟨c, hc, h⟩
    obtain ⟨p, hp, hpc⟩ := (hG.point_apply c).mp hc
    have hle : P.atCondition (hG.subset hp) ≤ c :=
      RO.principal_le_iff.mpr ((ForcingPoset.mem_openCode (hG.subset hp)).mp hpc)
    exact ⟨p, hp, (inf_le_inf le_rfl (OrderHomClass.mono i.internalHom hle)).trans h⟩
  · rintro ⟨p, hp, h⟩
    exact ⟨_, (hG.point_atCondition (hG.subset hp)).mpr hp, h⟩

variable {B : Type v} [BooleanAlgebra B] (f : BoundedLatticeHom Q.completion B)

theorem le_of_quotientHom_le (hf : ∀ c : P.completion, hG.point c → f (i.internalHom c) = ⊤)
    (h : i.quotientHom hG a ≤ i.quotientHom hG b) : f a ≤ f b := by
  obtain ⟨c, hc, hle⟩ := (i.quotientHom_le_iff hG).mp h
  have he := OrderHomClass.mono f hle
  rwa [map_inf, hf c hc, inf_top_eq] at he

/-- This quotient satisfies the universal property of forcing the selected
part of the small algebra to be true. -/
theorem quotientHom_universal :
    (∃! g : BoundedLatticeHom (i.quotient hG).completion B, g.comp (i.quotientHom hG) = f) ↔
      ∀ c : P.completion, hG.point c → f (i.internalHom c) = ⊤ := by
  constructor
  · rintro ⟨g, rfl, -⟩ c hc
    rw [BoundedLatticeHom.comp_apply, i.quotientHom_of_hit hG hc, map_top]
  intro hf
  have he {a b : Q.completion} (h : i.quotientHom hG a = i.quotientHom hG b) : f a = f b :=
    le_antisymm (i.le_of_quotientHom_le hG f hf h.le) (i.le_of_quotientHom_le hG f hf h.ge)
  obtain ⟨s, hs⟩ := (i.quotientHom_surjective hG).hasRightInverse
  let g : BoundedLatticeHom (i.quotient hG).completion B := {
    toFun := fun x ↦ f (s x)
    map_inf' := fun x y ↦ by
      rw [← map_inf]
      apply he
      rw [hs, map_inf, hs, hs]
    map_sup' := fun x y ↦ by
      rw [← map_sup]
      apply he
      rw [hs, map_sup, hs, hs]
    map_bot' := (he ((hs ⊥).trans (map_bot _).symm)).trans (map_bot f)
    map_top' := (he ((hs ⊤).trans (map_top _).symm)).trans (map_top f) }
  have hg : g.comp (i.quotientHom hG) = f :=
    BoundedLatticeHom.ext fun x ↦ he (hs (i.quotientHom hG x))
  refine ⟨g, hg, fun g' hg' ↦ BoundedLatticeHom.ext fun x ↦ ?_⟩
  obtain ⟨a, rfl⟩ := i.quotientHom_surjective hG x
  exact DFunLike.congr_fun (hg'.trans hg.symm) a

end TopologyByExample.Forcing.CompleteEmbedding
