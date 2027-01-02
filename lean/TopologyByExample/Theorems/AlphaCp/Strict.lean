/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Branches
public import TopologyByExample.Theorems.AlphaBranch.Choices
public import TopologyByExample.Theorems.AlphaBranch.Sizes
import TopologyByExample.Theorems.LastPositions.Covers
import TopologyByExample.Theorems.LastPositions.Tower
import TopologyByExample.Theorems.RichTrees.Hurewicz
import all TopologyByExample.Theorems.TinyBundle002

/-!
# Separating the tests between the two branch properties

The two rich-tree constructions separate the first and third steps,
with the positive conclusions even on all subsets. The second step
uses last positions. The fourth uses two homeomorphic sets of labels.
It already separates at 𝔟 = ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open SelectionPrinciples PointwiseFunctionSpace Ellentuck PsiPartitions Orthogonal
open CardinalCharacteristics

/-- All subspaces can have single selection from open γ-covers without
quasinormal convergence on the whole set. -/
theorem hereditary_single_not_qn (h : continuum.{0} = aleph 1) :
    ∃ T : Set Bits, (∀ D ⊆ T, SOne (gammaCovers D) (gammaCovers D)) ∧ ¬QN T := by
  obtain ⟨T, ht, -, hn⟩ := uniform_not_half h
  exact ⟨T, fun D hd ↦ two_closed_iff_single.mp (ht D hd),
    fun hq ↦ hn (one_half (one_iff_qn_labels.mpr hq))⟩

/-- The lower function-space tier need not give single selection
from open γ-covers. -/
theorem wqn_not_single (h : continuum.{0} = aleph 1) :
    ∃ T : Set Bits, wQN T ∧ ¬SOne (gammaCovers T) (gammaCovers T) := by
  obtain ⟨T, ht, hd, hm⟩ := LastPositions.exists_space h
  exact ⟨T, wqn_iff_clopen_gamma.mpr ⟨strong_cantor_subspace T,
    LastPositions.clopen_selection ht hm⟩, LastPositions.not_open_selection ht hd⟩

/-- Even continuous relabelling after arbitrary deletions does not
recover the lower function-space tier. -/
theorem hereditary_imageTwo_not_wqn (h : continuum.{0} = aleph 1) :
    ∃ T : Set Bits, (∀ D ⊆ T, ImageTwo D) ∧ ¬wQN T := by
  obtain ⟨S, hs, 𝒰, h𝒰, hn⟩ := RichTrees.exists_hurewicz h
  obtain ⟨T, ⟨e⟩⟩ := exists_labels hs
  have hT := hereditary_hurewicz_image hs (continuous_subtypeVal.comp e.continuous)
  rw [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe] at hT
  refine ⟨T, hereditary_hurewicz_iff.mp hT, fun hw ↦ ?_⟩
  have hg := (wqn_iff_clopen_gamma.mp (hw.image e.symm.continuous e.symm.surjective)).2
  obtain ⟨U, hu, he⟩ := hg 𝒰 (fun n ↦ ⟨(h𝒰 n).1, (h𝒰 n).2.2⟩)
  exact hn U hu he.2

/-- Even with pseudonormal punctures, α₂ need not survive a
homeomorphic relabelling. In particular the function space can
fail α₄ on labels giving a compactum in the second gap. -/
theorem two_not_imageTwo (h : boundingNumber = aleph 1) :
    ∃ T : Set Bits, PseudonormalSpace (branches T).Space ∧
      Space .two (branches T).compactum ∧ ¬ImageTwo T ∧
      ¬Space .four (PointwiseFunctionSpace T ℝ) := by
  obtain ⟨X, hl, hx⟩ := large_lambdaPrime_of_boundingNumber_eq h
  obtain ⟨T, Z, -, -, ⟨e⟩, hp, -, h₂, -, -, hz, -⟩ := twins hl hx hx
  have hn : ¬ImageTwo T := fun ht ↦ hz (ht.homeomorphic Z e)
  have hc := (alpha_profile (X := T) (Y := ℝ) (.inr (strong_cantor_subspace T))).2
  exact ⟨T, hp, h₂, hn, fun h₄ ↦ hn (imageTwo_of_wqn ((hc.out 3 5).mp h₄))⟩

end TopologyByExample.Alpha.Branch
