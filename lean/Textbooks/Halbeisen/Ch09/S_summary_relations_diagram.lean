/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.summary_relations_diagram: the relations between the thirteen cardinals

The item is a Hasse diagram of thirteen cardinal characteristics, with the continuum at the top and the
first uncountable cardinal at the bottom. Each line joins a cardinal to a higher one, and the claim is that
the lower cardinal is at most the higher one, provably in ZFC. Each of the eighteen lines of the diagram is
stated as its own theorem, about the glossary definitions of the characteristics and of `𝔠` and `ℵ₁`. The
list of relations that the book later shows to be consistent with ZFC, which follows the diagram in the text,
is not part of this item and is not stated here.

The item carries no proof, so every theorem has a placeholder proof at this stage. The
characteristics `𝔞`, `𝔦`, `𝔥𝔬𝔪` and `𝔥` are glossary definitions whose witnessing families are constructed
in earlier items of the chapter, and the glossary does not yet prove that those witnesses exist. The
statements are about the definitions as written; the proof stage will need the existence results.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.summary_relations_diagram. The almost disjointness number is at most the continuum. -/
theorem summary_almostDisjoint_le_continuum :
    almostDisjointNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The ultrafilter number is at most the continuum. -/
theorem summary_ultrafilter_le_continuum :
    ultrafilterNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The homogeneity number is at most the continuum. -/
theorem summary_homogeneity_le_continuum :
    homogeneityNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The independence number is at most the continuum. -/
theorem summary_independence_le_continuum :
    independenceNumber ≤ Cardinal.continuum := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the independence number. -/
theorem summary_reaping_le_independence :
    reapingNumber ≤ independenceNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The dominating number is at most the independence number. -/
theorem summary_dominating_le_independence :
    dominatingNumber ≤ independenceNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the almost disjointness number. -/
theorem summary_bounding_le_almostDisjoint :
    boundingNumber ≤ almostDisjointNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the ultrafilter number. -/
theorem summary_reaping_le_ultrafilter :
    reapingNumber ≤ ultrafilterNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the homogeneity number. -/
theorem summary_reaping_le_homogeneity :
    reapingNumber ≤ homogeneityNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The dominating number is at most the homogeneity number. -/
theorem summary_dominating_le_homogeneity :
    dominatingNumber ≤ homogeneityNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the reaping number. -/
theorem summary_bounding_le_reaping :
    boundingNumber ≤ reapingNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the dominating number. -/
theorem summary_bounding_le_dominating :
    boundingNumber ≤ dominatingNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The splitting number is at most the dominating number. -/
theorem summary_splitting_le_dominating :
    splittingNumber ≤ dominatingNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The partition number is at most the bounding number. -/
theorem summary_partition_le_bounding :
    partitionNumber ≤ boundingNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The partition number is at most the splitting number. -/
theorem summary_partition_le_splitting :
    partitionNumber ≤ splittingNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The shattering number is at most the partition number. -/
theorem summary_shattering_le_partition :
    shatteringNumber ≤ partitionNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The pseudo-intersection number is at most the shattering number. -/
theorem summary_pseudoIntersection_le_shattering :
    pseudoIntersectionNumber ≤ shatteringNumber := by
  sorry

/-- Halbeisen 9.S.summary_relations_diagram. The first uncountable cardinal is at most the
pseudo-intersection number. -/
theorem summary_aleph_one_le_pseudoIntersection :
    Cardinal.aleph 1 ≤ pseudoIntersectionNumber := by
  sorry

end Halbeisen
