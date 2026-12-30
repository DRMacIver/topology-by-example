---
name: Regular countably compact spaces of countable tightness have countable strong fan tightness
kind: implication
hypotheses: [regular, countably-compact, countable-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_regular_countablyCompact
references:
  - source: arhangelskii-bella-fan-tightness
    locator: Corollary 2, p. 567
    note: Proves countable fan tightness under the same hypotheses.
---
## Statement

Every [regular](../properties/regular.md)
[countably compact](../properties/countably-compact.md) space of
[countable tightness](../properties/countable-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

In the [core-compact argument](core-compact-countable-tightness-strong-fan.md),
the neighbourhood condition is used only to find an open neighbourhood
$V$ of $x$ such that every sequence in $V$ has a cluster point in the
given neighbourhood $U$. Here regularity gives an open $V$ with
$x\in V\subseteq\overline V\subseteq U$. The closed subspace $\overline V$
is countably compact, so it supplies the required cluster point.

Indeed, thin the given rows to countable sets whose closures contain
$x$, and assign to each selection an infinite set of indices by coding
its finite initial segments. Distinct selections get almost disjoint
sets. The cluster points of selections restricted to their assigned
indices accumulate at $x$, since for each $U$ we can select entirely
in the corresponding $V$. Retain countably many cluster points with
$x$ in their closure, and for each retain a witnessing selection.
Giving priority in enumeration order, each witness keeps all but
finitely many of its assigned indices. The combined selection has every
retained cluster point in its closure and hence also $x$. $\blacksquare$
