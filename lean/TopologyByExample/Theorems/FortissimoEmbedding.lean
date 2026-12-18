/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.RadialMore

/-!
# Closed embeddings of Fortissimo spaces

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Cardinal Set Topology

namespace TopologyByExample

/-- Send isolated points along a function and preserve the added point. -/
def Fortissimo.extendMap {A B : Type*} (f : A → B) : Fortissimo A → Fortissimo B :=
  Option.map f

/-- An injection of discrete sets extends to a closed embedding of their
one-point Lindelöfifications by mapping one added point to the other. -/
theorem Fortissimo.isClosedEmbedding_map {A B : Type*} {f : A → B} (hf : Function.Injective f) :
    IsClosedEmbedding (Fortissimo.extendMap f) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (Option.map_injective hf) ?_
  · apply continuous_def.mpr
    intro U hu
    exact Fortissimo.isOpen_iff.mpr fun hp ↦ ((Fortissimo.isOpen_iff.mp hu) hp).preimage hf
  intro S hs
  apply Fortissimo.isClosed_iff.mpr
  intro hp
  have hn : Fortissimo.point ∉ S := fun h ↦ hp ⟨_, h, rfl⟩
  have hc := (Fortissimo.isClosed_iff.mp hs hn).image Fortissimo.some
  rw [Fortissimo.image_some_preimage_some hn] at hc
  exact (hc.image (Fortissimo.extendMap f)).preimage Fortissimo.some_injective

namespace FortissimoTwoToC

open FortissimoCardinalities

private theorem embedding :
    ∃ f : Fortissimo AlephTwo → Fortissimo (Set ℝ), IsEmbedding f := by
  have h : #AlephTwo ≤ #(Set ℝ) := by
    rw [mk_set, mk_real]
    exact (mk_le_of_injective Fortissimo.some_injective).trans alephTwo_atMost
  obtain ⟨e⟩ := h
  exact ⟨_, (Fortissimo.isClosedEmbedding_map e.injective).isEmbedding⟩

/-- A Fortissimo space of size two to the continuum cannot be a GO-space. -/
theorem not_go : ¬GeneralizedOrderedSpace (Fortissimo (Set ℝ)) := by
  intro h
  obtain ⟨_, he⟩ := embedding
  exact not_generalizedOrdered (generalizedOrdered_of_embedding he)

/-- No decreasing well-ordered base exists at the added point. -/
theorem not_wellBased : ¬RadialMore.WellBased (Fortissimo (Set ℝ)) := by
  intro h
  obtain ⟨_, he⟩ := embedding
  exact RadialMore.fortTwo (RadialMore.embedding he)

end FortissimoTwoToC

end TopologyByExample
