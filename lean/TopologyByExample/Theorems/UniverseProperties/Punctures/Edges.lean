/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Tests

/-!
# Separating weighted edges

Give each edge a natural number at each endpoint. Raising a
threshold at a vertex deletes its incidences of lower weight.
If every cut can be separated, the collectionwise Hausdorff
property gives thresholds separating all endpoints at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Cardinal

variable {I X : Type}

/-- Separating the opposite ends of each edge of a weighted graph. -/
theorem FirstCountableCwh.edges (hF : FirstCountableCwh) (hc : #I ≤ ℵ₁)
    (s t : X → I) (a b : X → ℕ) (hne : ∀ x, s x ≠ t x)
    (hs : ∀ A : Set I, ∃ p : I → ℕ, ∀ x, p (s x) ≤ a x → p (t x) ≤ b x →
      (s x ∈ A ↔ t x ∈ A)) :
    ∃ p : I → ℕ, ∀ x, p (s x) ≤ a x → b x < p (t x) := by
  let T (i : I) (n : ℕ) := {x | (s x = i ∧ n ≤ a x) ∨ (t x = i ∧ n ≤ b x)}
  have hm (i) : Antitone (T i) := by
    intro m n h x hx
    exact hx.imp (fun h' ↦ ⟨h'.1, h.trans h'.2⟩) (fun h' ↦ ⟨h'.1, h.trans h'.2⟩)
  have he (i x) : ∃ n, x ∉ T i n :=
    ⟨max (a x) (b x) + 1, fun hx ↦ hx.elim
      (fun h ↦ (Nat.not_succ_le_self _) (h.2.trans (le_max_left _ _)))
      (fun h ↦ (Nat.not_succ_le_self _) (h.2.trans (le_max_right _ _)))⟩
  obtain ⟨p, hp⟩ := hF.select_tails hc T hm he fun A ↦ by
    obtain ⟨p, h⟩ := hs A
    let U (B : Set I) := {x | ∃ i ∈ B, x ∈ T i (p i)}
    refine ⟨U A, U Aᶜ, fun i hi ↦ ⟨p i, fun _ hx ↦ ⟨i, hi, hx⟩⟩,
      fun i hi ↦ ⟨p i, fun _ hx ↦ ⟨i, hi, hx⟩⟩, disjoint_left.mpr ?_⟩
    rintro x ⟨i, hi, (⟨rfl, ha⟩ | ⟨rfl, hb⟩)⟩ ⟨j, hj, (⟨rfl, hc⟩ | ⟨rfl, hd⟩)⟩
    · exact hj hi
    · exact hj ((h x ha hd).mp hi)
    · exact hj ((h x hc hb).mpr hi)
    exact hj hi
  refine ⟨p, fun x hx ↦ lt_of_not_ge fun ht ↦ ?_⟩
  exact disjoint_left.mp (hp (hne x)) (.inl ⟨rfl, hx⟩) (.inr ⟨rfl, ht⟩)

end TopologyByExample.CoherentNormality.Punctures
