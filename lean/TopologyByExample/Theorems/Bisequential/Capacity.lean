/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Generic
public import TopologyByExample.Theorems.Bisequential.Covers

/-!
# An obstruction to simultaneous choices at an ultrafilter

In a k-Lindelöf space one cannot both meet the samples of each countable
family of tests with a compact set and miss them with the members of a
countable k-cover, assuming the Proper Forcing Axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

open CoverGames

/-- Incompatible tests for compact sets and countable k-covers. -/
theorem impossible {X : Type u} [TopologicalSpace X] (hp : PFAFor.{u})
    (hL : CountableSubcover .compact X) (q : Ultrafilter X) (pick : Set X → Set X)
    (hK : ∀ F : Set (Set X), F.Countable → F ⊆ {A | A ∈ q} →
      ∃ K : Set X, IsCompact K ∧ ∀ A ∈ F, (K ∩ (A ∩ pick A)).Nonempty)
    (hU : ∀ F : Set (Set X), F.Countable → F ⊆ {A | A ∈ q} →
      (∀ E ⊆ F, E.Finite → ⋂₀ E ∈ F) →
      ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
        ∀ A ∈ F, ∀ n, ((U n)ᶜ ∩ (A ∩ ⋃ B ∈ F, pick B)).Nonempty)
    (hcount : ∀ A, (pick A).Countable) : False := by
  let D : Setup X := ⟨q, pick, hcount, hK, hU⟩
  obtain ⟨f, hf⟩ := D.escapes hp
  exact kCover_capacity hp.base hL (fun α ↦ (f α).U) (fun α ↦ (f α).open_U)
    (fun α ↦ (f α).cofinal_U) fun δ ↦ ⟨(f δ).K, (f δ).compact_K, hf δ⟩

end TopologyByExample.Bisequential
