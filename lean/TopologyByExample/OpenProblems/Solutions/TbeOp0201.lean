/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Construction

/-!
# Hrušák's `⁺`-Ramsey MAD family problem (TBE-OP-0201)

There is, in ZFC, a maximal almost disjoint family on `ℕ` whose ideal is `⁺`-Ramsey: every tree
on `ℕ` all of whose successor sets are positive has a branch with positive range. This is the
theorem of O. Guzmán-González (*There is a `+`-Ramsey MAD family*, Israel J. Math. 229 (2019)).

The proof splits into two cases. If `𝔞 < 𝔡`, a MAD family of size `𝔞` is `⁺`-Ramsey
(`exists_mad_plusRamsey_of_lt`). If `𝔡 ≤ 𝔞`, a family is built by a recursion of length `𝔠` using
Shelah's codes (`exists_mad_plusRamsey_of_le`). The development is in the directory
`Solutions/TbeOp0201/`.

The argument follows Guzmán-González's strategy with some changes. The cases are split at `𝔡`
rather than at the splitting number `𝔰`, so the codes are indexed by the ordinals below `𝔡` and an
`ω`-splitting family of size `𝔡`, obtained from a dominating family, takes the place of the
splitting families of size `𝔰` used in the paper. The case `𝔞 < 𝔡` is proved directly rather than
through Miller-indestructibility, and the open game on Miller trees is replaced by ordinal ranks of
a least fixed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- **Guzmán-González.** Hrušák's problem has a positive answer in ZFC: there is a `⁺`-Ramsey
MAD family. -/
theorem proved : Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily := by
  obtain ⟨𝒜, hmad, hR⟩ := exists_mad_plusRamsey
  exact hrusak0201_of hmad hR

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
