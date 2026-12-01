/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BernsteinPlane
public import TopologyByExample.Theorems.Category

/-!
# Properties of Bernstein's connected set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open TopologicalSpace
namespace TopologyByExample.BernsteinPlane

instance : Nonempty carrier := isConnected_carrier.nonempty.to_subtype

instance : PreconnectedSpace carrier :=
  Subtype.preconnectedSpace isPreconnected_carrier

/-- The chosen subset and its complement are both dense in the plane. -/
theorem dense_both : Dense carrier ∧ Dense carrierᶜ :=
  ⟨dense_carrier, dense_compl_carrier⟩

/-- Sigma compactness would make the chosen carrier meagre in itself. -/
theorem isMeagre_univ_of_sigmaCompactSpace (h : SigmaCompactSpace carrier) :
    IsMeagre (Set.univ : Set carrier) := by
  let := h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := carrier)
  rw [← hcover]
  apply isMeagre_iUnion
  intro n
  apply IsNowhereDense.isMeagre
  change interior (closure (K n)) = ∅
  rw [(hK n).isClosed.closure_eq]
  exact interior_compact_eq_empty (hK n)

/-- Second category would rule out sigma compactness of the chosen carrier. -/
theorem not_sigmaCompactSpace_of_secondCategory
    (h : ¬ IsMeagre (Set.univ : Set carrier)) : ¬ SigmaCompactSpace carrier := by
  intro hs
  exact h (isMeagre_univ_of_sigmaCompactSpace hs)

/-- Complete metrizability and sigma compactness cannot both hold for the carrier. -/
theorem not_completelyMetrizable_and_sigmaCompact :
    ¬ (IsCompletelyMetrizableSpace carrier ∧ SigmaCompactSpace carrier) := by
  rintro ⟨hc, hs⟩
  let := hc
  let : BaireSpace carrier := baireSpace_of_isCompletelyMetrizableSpace
  exact not_isMeagre_univ_of_baireSpace (isMeagre_univ_of_sigmaCompactSpace hs)

end TopologyByExample.BernsteinPlane
