/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLexicographicOrdinals
public import TopologyByExample.Theorems.BiconnectedProducts
public import TopologyByExample.Theorems.Metacompactness

/-!
# The product of a long lexicographic sum and its compact extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The product of the long lexicographic sum and the same sum with its final endpoint. -/
def LongLexicographicProduct := LongLexicographicRay × LongLexicographicClosedRay

namespace LongLexicographicProduct

noncomputable instance : TopologicalSpace LongLexicographicProduct :=
  inferInstanceAs (TopologicalSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : Nonempty LongLexicographicProduct := ⟨(⊥, ⊥)⟩

instance : Nontrivial LongLexicographicRay :=
  ⟨⟨_, _, (LongLexicographicRay.strictMono_ofOmegaOne (Order.lt_succ ⊥)).ne⟩⟩

instance : Nontrivial LongLexicographicClosedRay :=
  inferInstanceAs (Nontrivial (WithTop LongLexicographicRay))

instance : Nontrivial LongLexicographicProduct :=
  inferInstanceAs (Nontrivial (LongLexicographicRay × LongLexicographicClosedRay))

instance : T2Space LongLexicographicProduct :=
  inferInstanceAs (T2Space (LongLexicographicRay × LongLexicographicClosedRay))

instance : CompletelyRegularSpace LongLexicographicProduct :=
  inferInstanceAs (CompletelyRegularSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : ConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (ConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : LocallyConnectedSpace LongLexicographicProduct :=
  inferInstanceAs (LocallyConnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

instance : TotallyPathDisconnectedSpace LongLexicographicProduct :=
  inferInstanceAs (TotallyPathDisconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay))

/-- The closure of a countable set is contained in a compact product of initial intervals. -/
theorem omegaBounded : ∀ s : Set LongLexicographicProduct, s.Countable → IsCompact (closure s) := by
  intro s hs
  have hK := (LongLexicographicRay.omegaBounded _ (hs.image Prod.fst)).prod
    (isCompact_univ (X := LongLexicographicClosedRay))
  exact hK.of_isClosed_subset isClosed_closure (closure_minimal
    (fun p hp => ⟨subset_closure ⟨p, hp, rfl⟩, mem_univ _⟩)
    (isClosed_closure.prod isClosed_univ))

/-- The product is countably compact because it is ω-bounded. -/
instance : CountablyCompactSpace LongLexicographicProduct :=
  countablyCompactSpace_of_omegaBounded omegaBounded

instance : CountablyMetacompactSpace LongLexicographicProduct := inferInstance

/-- The ordinal plank embeds as a closed subset. -/
theorem isClosedEmbedding_ordinalProduct : IsClosedEmbedding
    (Prod.map LongLexicographicRay.ofOmegaOne LongLexicographicClosedRay.ofOrdinal :
      OmegaOne × WithTop OmegaOne → LongLexicographicProduct) :=
  LongLexicographicRay.isClosedEmbedding_ofOmegaOne.prodMap
    LongLexicographicClosedRay.isClosedEmbedding_ofOrdinal

/-- The closed ordinal plank prevents normality. -/
theorem not_normalSpace : ¬ NormalSpace LongLexicographicProduct := by
  intro h
  let : NormalSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  exact OmegaOne.not_normalSpace_prod_withTop isClosedEmbedding_ordinalProduct.normalSpace

/-- Neither factor is a singleton, so the product is not biconnected. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace LongLexicographicProduct := by
  intro h
  have : BiconnectedSpace (LongLexicographicRay × LongLexicographicClosedRay) := h
  rcases subsingleton_or_subsingleton_of_biconnected_prod
    (X := LongLexicographicRay) (Y := LongLexicographicClosedRay) with h | h
  · exact not_subsingleton LongLexicographicRay h
  · exact not_subsingleton LongLexicographicClosedRay h

end LongLexicographicProduct
end TopologyByExample
