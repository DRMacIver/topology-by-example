/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Portions adapted from CountableCoreExampleTopology.lean
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions)
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.AdaptiveCoreCompact

/-!
# A countable coherent core-compact space with no compact singleton neighborhood

The construction and proofs live in `TopologyByExample.AdaptiveCoreCompact`; this file applies
them to the catalogue statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Adaptive

open FrontierMined DomainProfiles

public section

/-- TBE-OP-11103. A coherent core-compact space with no compact neighborhood of a singleton. -/
theorem op11103 : Curated100Frontier11103 :=
  AdaptiveCoreCompact.exists_coherent_coreCompact_not_weaklyLocallyCompact

/-- TBE-OP-6086. The non-Tᴅ, noncompact, non-Baire profile. -/
theorem op6086 : DomainProfile00000000000100010001000 :=
  AdaptiveCoreCompact.exists_nonTD_nonCompact_nonBaire

/-- TBE-OP-6087. The non-Tᴅ, noncompact, Baire profile. -/
theorem op6087 : DomainProfile00000000000100010001001 :=
  AdaptiveCoreCompact.exists_nonTD_nonCompact_baire

/-- TBE-OP-6090. The non-Tᴅ, compact, non-Baire profile. -/
theorem op6090 : DomainProfile00000000000110010001000 :=
  AdaptiveCoreCompact.exists_nonTD_compact_nonBaire

/-- TBE-OP-6091. The non-Tᴅ, compact, Baire profile. -/
theorem op6091 : DomainProfile00000000000110010001001 :=
  AdaptiveCoreCompact.exists_nonTD_compact_baire

/-- TBE-OP-6136. The Tᴅ, noncompact, non-Baire profile. -/
theorem op6136 : DomainProfile10000000000100010001000 :=
  AdaptiveCoreCompact.exists_td_nonCompact_nonBaire

/-- TBE-OP-6137. The Tᴅ, noncompact, Baire profile. -/
theorem op6137 : DomainProfile10000000000100010001001 :=
  AdaptiveCoreCompact.exists_td_nonCompact_baire

/-- TBE-OP-6150. The Tᴅ, compact, non-Baire profile. -/
theorem op6150 : DomainProfile10000000000110010001000 :=
  AdaptiveCoreCompact.exists_td_compact_nonBaire

/-- TBE-OP-6151. The Tᴅ, compact, Baire profile. -/
theorem op6151 : DomainProfile10000000000110010001001 :=
  AdaptiveCoreCompact.exists_td_compact_baire

end

end TopologyByExample.OpenProblems.Solutions.Adaptive
