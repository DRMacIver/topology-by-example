/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Spaces.CountableSubsetsOmegaOne

/-!
# Countable metacompactness can fail in a product of Tychonoff spaces

The space of countable subsets of ω₁, `TopologyByExample.CountableSubsetsOmegaOne`, and ω₁ are
countably metacompact Tychonoff spaces whose product is not countably metacompact
(`TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.StationaryProduct

/-- TBE-OP-4960. The two factors can both be Hausdorff. -/
theorem hausdorff : ¬ FrontierMined.TransferProductHausdorffCountablyMetacompact :=
  fun h ↦ CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
    (h CountableSubsetsOmegaOne OmegaOne inferInstance inferInstance inferInstance inferInstance)

/-- TBE-OP-4961. The two factors can both be Tychonoff. -/
theorem tychonoff : ¬ FrontierMined.TransferProductTychonoffCountablyMetacompact :=
  fun h ↦ CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
    (h CountableSubsetsOmegaOne OmegaOne inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.StationaryProduct
