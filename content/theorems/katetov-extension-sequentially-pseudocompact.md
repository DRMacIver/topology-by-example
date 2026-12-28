---
name: Sequential pseudocompactness of the Katětov extension forces feeble compactness
kind: transfer
operator: katetov-extension
clauses:
  - [~result.sequentially-pseudocompact, arg1.feebly-compact]
status: lean
lean: TopologyByExample.KatetovExtension.feeblyCompact_of_sequentiallyPseudocompact
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md),
then $X$ is [feebly compact](../properties/feebly-compact.md).

## Proof

Suppose $X$ admits a locally finite sequence of nonempty open sets.
By shrinking terms and passing to a subsequence we may assume that
they are pairwise disjoint. Indeed, choose a point of the first set
and restrict that set to an open neighbourhood of the point meeting
only finitely many terms. Repeat with the tail after all those terms.

The resulting sets are [open in the extension](katetov-extension-embedding.md).
By sequential pseudocompactness there are a subsequence $(V_n)$ and
a point $p$ every neighbourhood of which meets all sufficiently late
$V_n$. By local finiteness, $p$ is an added point. Put
$E=\bigcup_n V_{2n}$. The trace $p$ contains either $E$ or
$X\setminus\overline E$. The former gives a neighbourhood missing
all odd terms and the latter one missing all even terms.
Both contradict the choice of $p$. $\blacksquare$
