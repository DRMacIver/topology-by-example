/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Theorems.BorelSelectionImages
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces

/-!
# Luzin sets, S-spaces and Souslin trees in conditional statements

A Luzin set of reals has strong measure zero. Use the even indices to cover a
dense set and the odd indices to cover the countably many remaining points.
Borel's conjecture therefore excludes a Luzin set. Two further implications
use the CH compact S-space and a binary Souslin tree, respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Metric TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LuzinCardinalPremises

open CardinalInvariantsAndPartitions Opit2Ch01To17 Opit2Ch18To37 SelectionPrinciples

private theorem noLuzin (h : BorelConjecture) {L : Set ℝ} (hl : SetTheory.IsLuzinSet L) :
    False := by
  apply hl.1
  apply h
  intro ε he
  let d := denseSeq ℝ
  let U := ⋃ n : ℕ, ball (d n) (ε (2 * n))
  have ho : IsOpen U := isOpen_iUnion fun _ => isOpen_ball
  have hd : Dense U := (denseRange_denseSeq ℝ).mono (by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, mem_ball_self (he _)⟩)
  have hm : IsNowhereDense Uᶜ :=
    (isClosed_isNowhereDense_iff_compl.mpr (by simpa using And.intro ho hd)).2
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp (hl.2 Uᶜ hm.isMeagre)
  refine ⟨fun k => if k % 2 = 0 then d (k / 2) else f (k / 2), ?_⟩
  intro x hx
  by_cases hu : x ∈ U
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    refine mem_iUnion.mpr ⟨2 * n, ?_⟩
    simpa using hn
  · obtain ⟨n, rfl⟩ := hf ⟨hx, hu⟩
    refine mem_iUnion.mpr ⟨2 * n + 1, ?_⟩
    simp only [show (2 * n + 1) % 2 ≠ 0 by omega, ite_false,
      show (2 * n + 1) / 2 = n by omega]
    exact mem_ball_self (he _)

/-- TBE-OP-2128 has true conclusion given a binary Souslin tree. -/
theorem dowker (h : SuslinLine.ExistsBinarySouslinTree) :
    SzeptyckiLcRealcompactSigmaDiscreteAlephOneDowkerImpliesSouslin :=
  fun _ => h

/-- TBE-OP-2604 explicitly requires a Luzin set. -/
theorem none (h : BorelConjecture) : ¬ ScheepersLuzinSetsNoneKOmegaLindelof := by
  rintro ⟨⟨L, hl⟩, _⟩
  exact noLuzin h hl

/-- TBE-OP-3017 explicitly requires a Luzin set. -/
theorem partition (h : BorelConjecture) : ¬ ScheepersLuzinSetKOmegaPartitionNotKOmegaLindelof := by
  rintro ⟨L, hl, _⟩
  exact noLuzin h hl

/-- TBE-OP-3018 explicitly requires a Luzin set. -/
theorem noPartition (h : BorelConjecture) : ¬ ScheepersLuzinSetWithoutKOmegaPartition := by
  rintro ⟨L, hl, _⟩
  exact noLuzin h hl

/-- TBE-OP-3389 has false premise under CH by the compact S-space. -/
theorem sSpace (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TodorcevicNoSSpacesImpliesNoLuzinSpaces := by
  intro hp
  have : CompactSpace (CHCompactSSpace.Space h) := CHCompactSSpace.compactSpace
  have : T2Space (CHCompactSSpace.Space h) := CHCompactSSpace.t2Space
  exact (CHCompactSSpace.not_hereditarilyLindelofSpace
    (hp (CHCompactSSpace.Space h) inferInstance inferInstance
      CHCompactSSpace.hereditarilySeparableSpace)).elim

end TopologyByExample.OpenProblems.Resolved.LuzinCardinalPremises
