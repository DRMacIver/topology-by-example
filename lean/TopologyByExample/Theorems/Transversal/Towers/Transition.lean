/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Labels
public import TopologyByExample.Theorems.Transversal.Towers.Selection
public import TopologyByExample.Theorems.AlphaBranch.Deletions
public import TopologyByExample.Theorems.AlphaBranch.Escape
public import TopologyByExample.Theorems.AlphaBranch.Single

/-!
# Deletion of the finite supports changes the α-gap

The branches of a generalized tower with the finite supports give an
α₂ compactum even after any continuous change of labels. Deleting the
finite supports makes the punctured space pseudonormal and destroys α₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

open PsiPartitions ScaleSets SelectionPrinciples Orthogonal

variable {X : Set (ℕ → ℕ)}

/-- The tower codes together with the finite supports satisfy the ordinary
open γ-cover selection principle as well as the indexed version. -/
theorem GeneralizedTower.sOne_gamma_gamma (h : GeneralizedTower X) :
    let L := ScaleSets.finiteSupport ∪ rangeCode '' X
    SOne (gammaCovers L) (gammaCovers L) :=
  single_image h.eventual_selection continuous_id surjective_id

namespace Branch

/-- Even after any continuous change of binary labels the compactified
branches of the tower with the finite supports have α₂. -/
theorem generalized_tower_images (h : GeneralizedTower X) :
    let L := ScaleSets.finiteSupport ∪ rangeCode '' X
    ∀ g : L → Bits, Continuous g → Space .two (branches (range g)).compactum :=
  fun _ hg ↦ two_image h.eventual_selection hg

/-- For a generalized tower, deleting the finite supports changes the
second gap to the third and makes the punctured space pseudonormal. -/
theorem generalized_tower_transition (h : GeneralizedTower X) :
    let Y := rangeCode '' X
    let L := ScaleSets.finiteSupport ∪ Y
    IsEventualSelectionSet L ∧ ¬PseudonormalSpace (branches L).Space ∧
      PseudonormalSpace (branches Y).Space ∧
      Space .two (branches L).compactum ∧ ¬Space .half (branches L).compactum ∧
      Space .three (branches Y).compactum ∧ ¬Space .two (branches Y).compactum := by
  let Y := rangeCode '' X
  let L := ScaleSets.finiteSupport ∪ Y
  have h₂ : Space .two (branches L).compactum := by
    have ht := two_image h.eventual_selection continuous_subtypeVal
    rwa [Subtype.range_coe] at ht
  have hn : ¬Space .two (branches Y).compactum := by
    intro hy
    apply h.unbounded_enumerations
    have he : range (fun x : X ↦ rangeCode x.val) = Y := by
      change range (rangeCode ∘ (Subtype.val : X → ℕ → ℕ)) = _
      rw [range_comp, Subtype.range_coe]
    have hb := bounded_of_two_rangeCode (f := (Subtype.val : X → ℕ → ℕ))
      (fun i ↦ h.2.1 _ i.property) (by rwa [he])
    rwa [Subtype.range_coe] at hb
  obtain ⟨hh, hp⟩ := gap_of_deletion (show Y ⊆ L from subset_union_right) h₂ hn
  exact ⟨h.eventual_selection, hp, (branches.pseudonormalSpace_iff _).mpr h.lambda_codes,
    h₂, hh, (profile Y).2.2.2.2.2.2, hn⟩

end Branch

/-- After deleting the finite supports, the codes fail both versions of
open γ-selection and the Gerlits–Nagy property. -/
theorem GeneralizedTower.not_selection_codes (h : GeneralizedTower X) :
    let Y := rangeCode '' X
    ¬IsEventualSelectionSet Y ∧ ¬SOne (gammaCovers Y) (gammaCovers Y) ∧ ¬GerlitsNagy Y := by
  have hn : ¬IsEventualSelectionSet (rangeCode '' X) := by
    intro hs
    obtain ⟨-, -, -, -, -, -, hm⟩ := Branch.generalized_tower_transition h
    have ht := Branch.two_image hs continuous_subtypeVal
    rw [Subtype.range_coe] at ht
    exact hm ht
  exact ⟨hn, fun hs ↦ hn (indexed_of_single hs).of_subtype,
    fun hs ↦ hn (isEventualSelectionSet_of_omegaGamma (omegaGamma_of_selectionS1 hs))⟩

end TopologyByExample.Alpha
