/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# Iterations computed from a list of relations

Under the generalised continuum hypothesis there is a list of length `ω₂` of names for relations on
`ω₁` in which each name occurs at arbitrarily late places. Let `Θ` be a first-order property of
pairs of relations on `ω₁`. Suppose that for each relation `S` in each intermediate model there is
a relation `R` such that `Θ` holds for `R` and `S`. Then there is a finite support iteration such
that `Θ` holds at each stage for the relation used by the iteration and the listed relation
(`Book.exists_companions`). The iteration can be chosen so that a name which is forced to denote a
companion of itself at all late stages is used at arbitrarily late stages
(`Book.exists_companions_returning`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

/-- There is a name for the empty relation. -/
theorem exists_listed_empty (M : CTM.{u}) : ∃ F ∈ fsNicePreorders M.carrier,
    ∀ (B : Book M) (α : ZFSet.{u}) (hα : B.Index α) (K : Set ZFSet.{u}), B.listed hα F K = ∅ := by
  have hbad := FSBook.empty_nice (M := M.carrier)
  refine ⟨_, hbad, fun B α hα K ↦ (ZFSet.eq_empty _).mpr fun z hz ↦ ?_⟩
  unfold listed fsEvalRel at hz
  obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hbad).2
  rw [apply_eq_of_mem (isFunction_of_isFunc hf)
    (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
  exact ZFSet.notMem_empty _ ht

/-- **Iterations which return to suitable names.** If each relation on `ω₁` in each intermediate
model has a companion with the first-order property `Θ`, then there is an iteration such that the
relation used at each stage is a companion of a listed one, and each name for a relation is listed
at arbitrarily late stages. If the relation with the name `F` is a companion of itself at all late
stages, then the name `F` itself is used at arbitrarily late stages. -/
theorem exists_companions_returning (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (Avoid.env R S (aleph1In M.carrier) c)) :
    ∃ B : Book M,
      (∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
        (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.listed (B.index_lt hα) F K) (B.listed (B.index_lt hα) F K)
              (aleph1In M.carrier) c)) → ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply B.f α = F) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) := by
  obtain ⟨B, h1, h2⟩ := exists_kinds_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    fun _ : Fin 1 ↦ (followable_companion hΘ hc hex).keep (isRule_companion hΘ hc)
  refine ⟨B, fun F hF γ hγ hF' ↦ ?_, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨α, hα, hγα, h⟩ := h2 0 F hF γ hγ
    exact ⟨α, hα, hγα, (h.resolve_right fun h ↦ h.1 (hF' α hα hγα)).2⟩
  · obtain ⟨_, F, hF, h⟩ := h1 α hα
    exact ⟨F, hF, (Rule.keep_or h).elim id id⟩
  · obtain ⟨α, hα, hγα, h⟩ := h2 0 F hF γ hγ
    exact ⟨α, hα, hγα, (Rule.keep_or h).elim id id⟩

/-- **Iterations computed from a list of relations.** If each relation on `ω₁` in each intermediate
model has a companion with the first-order property `Θ`, then there is an iteration such that the
relation used at each stage is a companion of a listed one, and each name for a relation is listed
at arbitrarily late stages. -/
theorem exists_companions (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ S ∈ (M.extend _ hK).carrier,
        S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
          Θ (M.extend _ hK).carrier (Avoid.env R S (aleph1In M.carrier) c)) :
    ∃ B : Book M,
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) :=
  let ⟨B, _, h⟩ := exists_companions_returning M hGCH hΘ hc hex
  ⟨B, h⟩

end TopologyByExample.Forcing.Book
