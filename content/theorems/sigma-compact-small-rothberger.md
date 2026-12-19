---
name: $\sigma$-compact spaces smaller than the continuum are Rothberger
kind: implication
hypotheses: [sigma-compact, cardinality-less-than-c]
conclusion: rothberger
status: lean
lean: TopologyByExample.CoverGames.rothberger_of_small_sigmaCompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [Rothberger](../properties/rothberger.md).

## Proof

Write the space as $\bigcup_{n\in\mathbb N}K_n$ with $K_n$ compact.
Given a sequence of nonempty open covers, partition its indices into
infinitely many infinite sets $B_n$. On $B_n$ make
[single selections covering $K_n$](compact-small-rothberger-selections.md).
Together the choices cover the space. $\blacksquare$
