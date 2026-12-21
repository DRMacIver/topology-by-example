/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalLocal
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Regularity of the space of antipodal sequences

The saturation of a closed set is its union with its antipode. The
projection is both closed and open, so closed neighbourhoods of a lift
give closed neighbourhoods of its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.AntipodalSequences

/-- The image of a closed set is closed because its saturation is closed. -/
public theorem closed_project : IsClosedMap project := by
  intro C hc
  apply quotient_covering.toIsQuotientMap.isClosed_preimage.mp
  have he : project ⁻¹' (project '' C) = C ∪ opposite ⁻¹' C := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      rcases project_eq_iff.mp he with rfl | rfl
      · exact Or.inl hy
      · exact Or.inr hy
    · rintro (hx | hx)
      · exact ⟨x, hx, rfl⟩
      · exact ⟨opposite x, hx, project_eq_iff.mpr (Or.inr rfl)⟩
  rw [he]
  have ho : Continuous opposite := continuous_subtypeVal.neg.subtype_mk _
  exact hc.union (hc.preimage ho)

/-- Project a closed neighbourhood of either representative of a pair. -/
public theorem regular : RegularSpace Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hu
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨C, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    (quotient_covering.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨project '' C, quotient_covering.isCoveringMap.isOpenMap.image_mem_nhds hn,
    closed_project C hc, image_subset_iff.mpr hs⟩

/-- The quotient is regular Hausdorff. -/
public theorem t3 : T3Space Space := by
  have := hausdorff
  have := regular
  infer_instance

/-- Regular open neighbourhoods form a basis on the quotient. -/
public theorem semiregular : SemiregularSpace Space := by
  have := regular
  infer_instance

end TopologyByExample.AntipodalSequences
