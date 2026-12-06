/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29
import Halbeisen.Ch29.I29_1

/-!
# Halbeisen 29.4: the cardinal 𝔩 and K-Lusin sets of size 𝔠

The statement says that the cardinal `𝔩` equals `ω₁` exactly when some K-Lusin set has cardinality `𝔠`.
Here `𝔩` is the glossary's `lCardinal`, the least value of `λ(F)` over families of size `𝔠` in the Baire
space, and a K-Lusin set is `IsKLusinSet`, which requires the set to be uncountable and to meet every
compact set in a countable set.

The proof follows the book's two directions, using Lemma 29.1 (imported here as `isBaireCompact_closure_iff_bounded`)
to bound compact sets and closures of pointwise lower sets by a single function.

For the forward direction, a family `F` of size `𝔠` with `λ(F) = ω₁` has the property that each set
`{f ∈ F : f ≤ g}` is countable, because `ω₁` is attained as a minimum. Each compact `K` lies below some `g`,
so `F ∩ K` is countable, and `F` is uncountable since its size is `𝔠`.

For the converse, a K-Lusin set `X` of size `𝔠` meets each lower set `{f : f ≤ g}` (contained in the compact
closure of that set) in a countable set, so `λ(X) ≤ ω₁`. The lower bound `ω₁ ≤ λ(X)` holds because `X` has
size `𝔠`, and `𝔩 ≤ λ(X)` together with `ω₁ ≤ 𝔩` gives `𝔩 = ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Every compact subset of the Baire space lies below a single function: it is a compact set, hence closed,
so it equals its closure, and Lemma 29.1 gives the bound. -/
private theorem exists_bound_of_isBaireCompact {K : Set (ℕ → ℕ)} (hK : IsBaireCompact K) :
    ∃ g : ℕ → ℕ, K ⊆ {f | f ≤ g} := by
  have hc : IsClosed K := (isCompact_of_isBaireCompact hK).isClosed
  exact (isBaireCompact_closure_iff_bounded K).1 (by rw [hc.closure_eq]; exact hK)

/-- Halbeisen 29.4. The cardinal `𝔩` takes the value `ω₁` precisely when some K-Lusin subset of the Baire
space has `𝔠` many elements. -/
theorem lCardinal_eq_aleph_one_iff_exists_kLusinSet :
    lCardinal = Cardinal.aleph 1 ↔
      ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  constructor
  · intro h
    obtain ⟨F, hF, hlam⟩ := exists_lambdaF_eq_lCardinal
    rw [h] at hlam
    -- the minimum `λ(F) = ω₁` is itself a member of `lambdaSet F`
    have hmem : lambdaF F ∈ lambdaSet F := csInf_mem (lambdaSet_nonempty F)
    rw [hlam] at hmem
    have hcount : ∀ g : ℕ → ℕ, ({f ∈ F | f ≤ g} : Set (ℕ → ℕ)).Countable := fun g =>
      Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 (hmem g))
    refine ⟨F, ⟨?_, ?_⟩, hF⟩
    · intro hc
      have hct : Countable ↥F := Set.countable_coe_iff.2 hc
      have h1 : Cardinal.mk ↥F ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
      rw [hF] at h1
      exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
    · intro K hK
      obtain ⟨g, hKg⟩ := exists_bound_of_isBaireCompact hK
      have hsub : (F ∩ K) ⊆ {f ∈ F | f ≤ g} := fun f hf => ⟨hf.1, hKg hf.2⟩
      exact Set.Countable.mono hsub (hcount g)
  · rintro ⟨X, hXl, hXc⟩
    -- every lower set `{f ∈ X : f ≤ g}` is countable, since it lies in a compact set meeting `X` countably
    have hmemX : Cardinal.aleph 1 ∈ lambdaSet X := by
      rw [lambdaSet, Set.mem_ofPred_eq]
      intro g
      have hcl : IsBaireCompact (closure {f : ℕ → ℕ | f ≤ g}) :=
        (isBaireCompact_closure_iff_bounded _).2 ⟨g, Set.Subset.rfl⟩
      have hcount : (X ∩ closure {f : ℕ → ℕ | f ≤ g}).Countable := hXl.2 _ hcl
      have hsub : ({f ∈ X | f ≤ g} : Set (ℕ → ℕ)) ⊆ X ∩ closure {f : ℕ → ℕ | f ≤ g} :=
        fun f hf => ⟨hf.1, subset_closure hf.2⟩
      exact Cardinal.lt_aleph_one_iff.2
        (Cardinal.le_aleph0_iff_set_countable.2 (Set.Countable.mono hsub hcount))
    have hle : lambdaF X ≤ Cardinal.aleph 1 := csInf_le' hmemX
    have hge : Cardinal.aleph 1 ≤ lambdaF X := aleph_one_le_lambdaF_of_card hXc
    have heq : lambdaF X = Cardinal.aleph 1 := le_antisymm hle hge
    have h1 : lCardinal ≤ lambdaF X := lCardinal_le_lambdaF hXc
    rw [heq] at h1
    exact le_antisymm h1 aleph_one_le_lCardinal

end Halbeisen
