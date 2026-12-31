/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialProducts.Lower
public import TopologyByExample.OpenProblems.Resolved.SequentialProducts.Upper

/-!
# Van Douwen's product cardinal is the distributivity number

Compact Hausdorff spaces suffice to realise the first failure, even though
the definition allows arbitrary Tychonoff factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SequentialProducts

open CardinalCharacteristics EncyclopediaAndHandbook

/-- The product theorem of Nyikos, Pelant and Simon and of Frič and Vojtáš. -/
theorem mu_eq : seqCompactProductCardinal = distributivityNumber := by
  have hw : distributivityNumber ∈
      {κ : Cardinal.{0} |
        ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
          #I = κ ∧ (∀ i, T35Space (X i) ∧ SeqCompactSpace (X i)) ∧
          ¬ SeqCompactSpace (∀ i, X i)} := by
    obtain ⟨I, X, t, he, h, hn⟩ := product_obstruction
    refine ⟨I, X, t, he, fun i ↦ ?_, hn⟩
    obtain ⟨hc, ht, hs⟩ := h i
    exact ⟨inferInstance, hs⟩
  refine le_antisymm (csInf_le' hw) (le_csInf ⟨_, hw⟩ ?_)
  rintro κ ⟨I, X, t, rfl, h, hn⟩
  exact le_of_not_gt fun hi ↦ hn (product_seqCompact hi fun i ↦ (h i).2)

end TopologyByExample.OpenProblems.Resolved.SequentialProducts
