/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.NoFreeSequence
public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.FreeSequenceCube
public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodDensity
public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodJump

/-!
# Compact spaces with a `ℙ`-diagonal are metrizable

Problem TBE-OP-1090 asks whether a compact Hausdorff space `K` is metrizable when the complement
of the diagonal in `K × K` is covered by compact sets `A f`, `f : ℕ → ℕ`, monotone for the
pointwise order (a *`ℙ`-diagonal*). A. Dow and K. P. Hart (*Compact spaces with a ℙ-diagonal*,
Indag. Math. 27 (2016) 721–726) proved that it is.

`proved` is the main proof. It does not follow Dow and Hart, but a shorter, case-free argument:
a compact Hausdorff space with a `ℙ`-diagonal has no free sequence of length `ω₁`
(`NoFreeSequence.lean`), hence is countably tight by Arhangel'skiĭ's theorem, hence metrizable by
the theorem of Cascales, Orihuela and Tkachuk for countably tight spaces (`CountablyTight.lean`).
The argument for the first step was suggested by the abstract of D. Guerrero Sánchez's paper
*Spaces with an M-diagonal* (RACSAM 114 (2020)) and by his 2024 talk slides on it; the paper's
proof was not read. The argument was sketched from that idea with the help of OpenAI Codex and
then checked and formalized; it is not claimed as new, and we have not checked whether it
coincides with a published one.

`proved_dowHart` gives a second proof along Dow and Hart's published route: the reduction of Dow
and Guerrero Sánchez to a closed subset mapping onto `2^{ω₁}` (`FreeSequenceCube.lean`, with the
elementary submodel of the original replaced by an explicit countable closure, and using
Šapirovskiĭ's mapping theorem), Dow and Hart's covering lemma in three cases (`Cube.lean`,
`Cases.lean`), and, for the case `𝔡 > 𝔟 = ℵ₁`, the statement that Dow and Hart attribute to
Todorčević (*Partition Problems in Topology*, Theorem 1.3). That book was not consulted: the
statement is proved here (`TodBasic.lean`, `TodJump.lean`, `TodDensity*.lean`) by the oscillation
method as presented by L. Fontanella and B. Veličković (arXiv:1110.0614, §4), with the step from
nodes to oscillations proved by a different argument (a jump lemma) from the one given there.

`ConvergentFreeSequence.lean` is not used by either proof: it proves the case of the theorem of
Juhász and Szentmiklóssy on convergent free sequences in which no closed subspace maps onto
`2^{ω₁}`, which the original reduction of Dow and Guerrero Sánchez uses and the one here avoids.

## Main results

* `proved`: the catalogue statement.
* `todorcevicLemma`: a two-valued form of the statement Dow and Hart attribute to Todorčević.
* `proved_dowHart`: the catalogue statement along Dow and Hart's route.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- **Dow and Hart (2016)**: every compact Hausdorff space with a `ℙ`-diagonal is metrizable. The
proof here goes through countable tightness rather than Dow and Hart's argument. -/
theorem proved :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  compactOffDiagonalDominatedByIrrationalsMetrizable

/-- A two-valued form of the statement that Dow and Hart use for `𝔟 = ℵ₁` and attribute to
Todorčević (*Partition Problems in Topology*, Theorem 1.3); the book was not consulted, and the
proof here is by the oscillation method. -/
theorem todorcevicLemma : TodorcevicLemma :=
  todorcevicLemma_of_jumpProp jumpProp

/-- The catalogue statement along Dow and Hart's original route. -/
theorem proved_dowHart :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  proved_of_reduction_of_todorcevic reductionToCantorCube todorcevicLemma

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
