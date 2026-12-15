/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.DenseTranslates

/-!
# Countably many translates of one nowhere dense set

The two catalogue statements follow from the shift-meagreness theorems for groups with
continuous translations in `TopologyByExample.Theorems.DenseTranslates`. Compare Banakh,
Guran and Ravsky, *Characterizing meager paratopological groups*, Theorem 2.1(2). We follow
the catalogue's naming of the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.MeagreGroups

open RecentProgress3Part2

/-- TBE-OP-4432. A meagre Hausdorff semitopological group is left meagre. -/
public theorem op4432 : BanakhMeagerSemitopGroupIsLeftMeager := by
  intro G _ _ ht _ hm
  exact DenseTranslates.exists_isNowhereDense_countable_mul_eq ht.2 hm

/-- TBE-OP-4584 follows from TBE-OP-4432 by reversing multiplication. -/
public theorem op4584 :
    BanakhLeftMeagerSemitopGroupIsRightMeager := by
  rintro G _ _ hG _ ⟨A, C, hA, hC, cover⟩
  exact DenseTranslates.exists_countable_isNowhereDense_mul_eq hG.1
    (DenseTranslates.isMeagre_univ_of_mul_eq hG.2 hA hC cover)

end TopologyByExample.OpenProblems.Solutions.MeagreGroups
