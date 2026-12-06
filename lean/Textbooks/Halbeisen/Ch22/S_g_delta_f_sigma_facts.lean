/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.g_delta_f_sigma_facts: open and closed sets, G_δ and F_σ sets of the Baire space

This file records the remark of Chapter 22 comparing the open and closed sets of the Baire space with the
G_δ and F_σ sets. Four claims are stated: open sets of ω^ω are G_δ, closed sets of ω^ω are F_σ, and,
taking complements converts each F_σ set into a G_δ set and back again. Open, closed, G_δ and F_σ are the glossary notions of Chapter 22
(`IsBaireOpen`, `IsBaireClosed`, Mathlib's `IsGδ`, and the glossary's `IsFSigma`), and the space is `ℕ → ℕ`.

Convention and reading choice. The remark is made in the setting of the Baire space, so "open" and
"closed" are read as open and closed subsets of `ω^ω`. The sentence would also be true for arbitrary
topological spaces, but that more general statement is not made here.

The book states the remark without proof, as obvious. Here each claim is proved from the glossary bridges:
open sets are G_δ by the bridge to Mathlib's open sets, a closed set is a one-member union of closed sets, and
the complement bridge `isFSigma_iff_isGδ_compl` converts between F_σ and G_δ sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every open subset of the Baire space is a G_δ set. -/
theorem baireOpen_isGδ (A : Set (ℕ → ℕ)) (hA : IsBaireOpen A) : IsGδ A :=
  isGδ_of_isBaireOpen hA

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every closed subset of the Baire space is an F_σ set. -/
theorem baireClosed_isFSigma (A : Set (ℕ → ℕ)) (hA : IsBaireClosed A) : IsFSigma A :=
  ⟨{A}, fun t ht => by rwa [Set.mem_singleton_iff.1 ht], Set.countable_singleton A,
    (Set.sUnion_singleton A).symm⟩

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every F_σ subset of the Baire space is the complement of a G_δ set. -/
theorem isFSigma_exists_compl_isGδ (A : Set (ℕ → ℕ)) (hA : IsFSigma A) :
    ∃ B : Set (ℕ → ℕ), IsGδ B ∧ A = Bᶜ :=
  ⟨Aᶜ, (isFSigma_iff_isGδ_compl A).1 hA, (compl_compl A).symm⟩

/-- Halbeisen 22.S.g_delta_f_sigma_facts. Every G_δ subset of the Baire space is the complement of an F_σ set. -/
theorem isGδ_exists_compl_isFSigma (B : Set (ℕ → ℕ)) (hB : IsGδ B) :
    ∃ A : Set (ℕ → ℕ), IsFSigma A ∧ B = Aᶜ :=
  ⟨Bᶜ, by rw [isFSigma_iff_isGδ_compl, compl_compl]; exact hB, (compl_compl B).symm⟩

end Halbeisen
