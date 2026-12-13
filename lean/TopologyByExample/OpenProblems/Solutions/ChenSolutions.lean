/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.OpenProblems.FrontierMined.Domains

/-!
# The Scott-space separations TBE-OP-4889 and TBE-OP-5123

Both witnesses use the variant of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo* formalized in the accompanying space construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/


public section

namespace TopologyByExample.OpenProblems.Solutions.ChenSolutions

open FrontierMined

/-- TBE-OP-4889: a core-compact Scott space need not be locally compact. -/
theorem op4889 : NonHausdorffFrontierScottCoreCompactNotLocallyCompact :=
  ⟨ChenDcpo, inferInstance, inferInstance, ChenDcpo.not_locallyCompactSpace,
    inferInstance, inferInstance⟩

/-- TBE-OP-5123: a core-compact Scott dcpo need not be well-filtered. -/
theorem op5123 : NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF :=
  ⟨ChenDcpo, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ChenDcpo.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.ChenSolutions
