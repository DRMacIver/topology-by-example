/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BernsteinPlane
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Wip.CompactAvoidance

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

/-- Every compact subset of the chosen carrier is totally disconnected. -/
theorem isTotallyDisconnected_compact {K : Set carrier} (hK : IsCompact K) :
    IsTotallyDisconnected K := by
  apply isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn Subtype.val_injective
  have hJ := hK.image (continuous_subtypeVal : Continuous ((↑) : carrier → ℝ × ℝ))
  intro S hS hc x hx y hy
  have hcl : closure S ⊆ ((↑) : carrier → ℝ × ℝ) '' K :=
    closure_minimal hS hJ.isClosed
  have hcomp := hJ.of_isClosed_subset isClosed_closure hcl
  have hsub : closure S ⊆ carrier := by
    intro z hz
    obtain ⟨w, _, rfl⟩ := hcl hz
    exact w.property
  exact subsingleton_of_isCompact_of_isPreconnected hcomp hc.closure hsub
    (subset_closure hx) (subset_closure hy)

/-- Bernstein's connected set is not sigma compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace carrier := by
  intro hs
  let := hs
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := carrier)
  have hsub := CompactAvoidance.subsingleton_of_preconnected_compact_cover K hK
    (fun n ↦ isTotallyDisconnected_compact (hK n)) hcover
  obtain ⟨x, hx, hxA⟩ := meets (vertical 0)
  obtain ⟨y, hy, hyA⟩ := meets (vertical 1)
  have he : x = y := congrArg Subtype.val (hsub.elim (⟨x, hxA⟩ : carrier) ⟨y, hyA⟩)
  have hx0 : x.1 = 0 := hx
  have hy1 : y.1 = 1 := hy
  rw [he, hy1] at hx0
  norm_num at hx0

end TopologyByExample.BernsteinPlane
