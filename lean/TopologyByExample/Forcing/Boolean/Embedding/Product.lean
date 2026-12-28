/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Values
public import TopologyByExample.Forcing.Poset.Product

/-!
# Rectangles in the Boolean completion of a product forcing

The two coordinate embeddings give independent subalgebras. Their
rectangles are dense because every principal value of the product is
one such rectangle. A complete homomorphism out of the product
completion is determined by its restrictions to the two factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open OrderDual

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}

theorem prodInl_apply (Q : ForcingPoset M) {p} (hp : p ∈ P.P) :
    apply (prodInl P Q).fn p = ZFSet.pair p Q.one := by
  apply apply_eq_of_mem (isFunction_of_isFunc (prodInl P Q).isFunc)
  simp only [prodInl, ZFSet.mem_sep]
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩

theorem prodInr_apply (P : ForcingPoset M) {q} (hq : q ∈ Q.P) :
    apply (prodInr P Q).fn q = ZFSet.pair P.one q := by
  apply apply_eq_of_mem (isFunction_of_isFunc (prodInr P Q).isFunc)
  simp only [prodInr, ZFSet.mem_sep]
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩

/-- Pair two conditions, using the forcing order on both axes. -/
def prodCondition (p : P.Conditionsᵒᵈ) (q : Q.Conditionsᵒᵈ) : (prodPoset P Q).Conditionsᵒᵈ :=
  (prodPoset P Q).cond _ (ZFSet.pair_mem_prod.mpr ⟨(ofDual p).property, (ofDual q).property⟩)

theorem exists_prodCondition (r : (prodPoset P Q).Conditionsᵒᵈ) :
    ∃ p q, r = prodCondition p q := by
  obtain ⟨p, hp, q, hq, he⟩ := ZFSet.mem_prod.mp (ofDual r).property
  exact ⟨P.cond p hp, Q.cond q hq, congrArg toDual (Subtype.ext he)⟩

theorem prodCondition_le_iff {p p' : P.Conditionsᵒᵈ} {q q' : Q.Conditionsᵒᵈ} :
    prodCondition p q ≤ prodCondition p' q' ↔ p ≤ p' ∧ q ≤ q' := prodPoset_le_iff

theorem prodInl_condition (Q : ForcingPoset M) (p : P.Conditionsᵒᵈ) :
    (prodInl P Q).condition p = prodCondition p (Q.cond Q.one Q.one_mem_P) :=
  congrArg toDual (Subtype.ext (prodInl_apply Q (ofDual p).property))

theorem prodInr_condition (P : ForcingPoset M) (q : Q.Conditionsᵒᵈ) :
    (prodInr P Q).condition q = prodCondition (P.cond P.one P.one_mem_P) q :=
  congrArg toDual (Subtype.ext (prodInr_apply P (ofDual q).property))

theorem prod_principal (p : P.Conditionsᵒᵈ) (q : Q.Conditionsᵒᵈ) :
    (prodInl P Q).values (RO.principal p) ⊓ (prodInr P Q).values (RO.principal q) =
      RO.principal (prodCondition p q) := by
  rw [CompleteEmbedding.values_principal, CompleteEmbedding.values_principal,
    prodInl_condition, prodInr_condition]
  apply le_antisymm
  · apply RO.le_iff.mpr
    intro r hr
    obtain ⟨h₁, h₂⟩ := RO.mem_inf.mp hr
    refine RO.mem_principal_iff.mpr fun s hs ↦ ?_
    obtain ⟨t, ht, ht'⟩ := RO.mem_principal_iff.mp h₁ s hs
    obtain ⟨u, hu, hu'⟩ := RO.mem_principal_iff.mp h₂ t (ht.trans hs)
    refine ⟨u, hu.trans ht, ?_⟩
    have h := hu.trans ht'
    obtain ⟨p', q', rfl⟩ := exists_prodCondition u
    exact prodCondition_le_iff.mpr
      ⟨(prodCondition_le_iff.mp h).1, (prodCondition_le_iff.mp hu').2⟩
  · exact le_inf
      (RO.principal_mono (prodCondition_le_iff.mpr ⟨le_rfl, Q.le_one _ (ofDual q).property⟩))
      (RO.principal_mono (prodCondition_le_iff.mpr ⟨P.le_one _ (ofDual p).property, le_rfl⟩))

/-- Independent axes, expressed purely in terms of the induced Boolean homomorphisms. -/
theorem prod_rectangle_ne_bot {a : P.Values} {b : Q.Values} (ha : a ≠ ⊥) (hb : b ≠ ⊥) :
    (prodInl P Q).values a ⊓ (prodInr P Q).values b ≠ ⊥ := by
  obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp ha
  obtain ⟨q, hq⟩ := RO.ne_bot_iff.mp hb
  have h := inf_le_inf (OrderHomClass.mono (prodInl P Q).values (RO.principal_le_iff.mpr hp))
    (OrderHomClass.mono (prodInr P Q).values (RO.principal_le_iff.mpr hq))
  rw [prod_principal] at h
  exact fun he ↦ RO.principal_ne_bot _ (bot_unique (h.trans he.le))

/-- Every nonzero value contains a positive rectangle with internal sides. -/
theorem prod_rectangle_dense (c : (prodPoset P Q).Values) (hc : c ≠ ⊥) :
    ∃ (a : P.completion) (b : Q.completion), a.val ≠ ⊥ ∧ b.val ≠ ⊥ ∧
      (prodInl P Q).values a.val ⊓ (prodInr P Q).values b.val ≤ c := by
  obtain ⟨r, hr⟩ := RO.ne_bot_iff.mp hc
  obtain ⟨p, q, rfl⟩ := exists_prodCondition r
  refine ⟨⟨_, ForcingPoset.principal_mem_completion (ofDual p).property⟩,
    ⟨_, ForcingPoset.principal_mem_completion (ofDual q).property⟩,
    RO.principal_ne_bot _, RO.principal_ne_bot _, ?_⟩
  exact (prod_principal p q).le.trans (RO.principal_le_iff.mpr hr)

/-- Uniqueness of a complete homomorphism extending maps on the two axes. -/
theorem prod_hom_ext {B : Type v} [CompleteBooleanAlgebra B]
    {f g : CompleteLatticeHom (prodPoset P Q).Values B}
    (hl : f.comp (prodInl P Q).values = g.comp (prodInl P Q).values)
    (hr : f.comp (prodInr P Q).values = g.comp (prodInr P Q).values) : f = g := by
  apply RO.hom_ext
  intro r
  obtain ⟨p, q, rfl⟩ := exists_prodCondition r
  rw [← prod_principal, map_inf, map_inf, ← CompleteLatticeHom.comp_apply f,
    ← CompleteLatticeHom.comp_apply f, hl, hr]
  rfl

end TopologyByExample.Forcing
