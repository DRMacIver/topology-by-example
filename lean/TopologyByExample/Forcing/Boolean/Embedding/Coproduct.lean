/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Product

/-!
# Obstruction to coproducts of complete embeddings

If a completion has a proper nonzero value, its self-product forcing has
two distinct coordinate embeddings. The cocone given by two copies of the
identity would force any proposed coproduct embeddings to coincide, since
the mediating map must be injective. These two tests already rule out a
coproduct in the category of complete Boolean algebras and complete embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

theorem prod_axes_ne {a : P.Values} (ha : a ≠ ⊥) (ha' : a ≠ ⊤) :
    (prodInl P P).values ≠ (prodInr P P).values := by
  intro he
  have h := prod_rectangle_ne_bot ha (mt compl_eq_bot.mp ha')
  rw [he, ← map_inf, inf_compl_eq_bot, map_bot] at h
  exact h rfl

/-- Even the existence of a mediating complete embedding for every pair
of complete embeddings is impossible for this pair of objects. -/
theorem no_self_coproduct {a : P.Values} (ha : a ≠ ⊥) (ha' : a ≠ ⊤)
    {B : Type v} [CompleteBooleanAlgebra B] (i j : CompleteLatticeHom P.Values B) :
    ¬ (∀ (C : Type (u + 1)) [CompleteBooleanAlgebra C]
        (f g : CompleteLatticeHom P.Values C), Function.Injective f → Function.Injective g →
      ∃ k : CompleteLatticeHom B C, Function.Injective k ∧ k.comp i = f ∧ k.comp j = g) := by
  intro h
  obtain ⟨k, hk, hi, hj⟩ := h P.Values (CompleteLatticeHom.id _) (CompleteLatticeHom.id _)
    Function.injective_id Function.injective_id
  have he : i = j := CompleteLatticeHom.ext fun b ↦
    hk (DFunLike.congr_fun (hi.trans hj.symm) b)
  obtain ⟨l, _, hl, hr⟩ := h _ _ _ (prodInl P P).values_injective (prodInr P P).values_injective
  exact prod_axes_ne ha ha' (hl.symm.trans ((congrArg l.comp he).trans hr))

end TopologyByExample.Forcing
