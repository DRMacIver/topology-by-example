---
name: '$\sigma$-compact CW-complexes are hemicompact'
kind: implication
hypotheses: [cw-complex, sigma-compact]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CWComplexes.cw_sigmaCompact_hemicompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md)
[CW-complex](../properties/cw-complex.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

Let $C_0\subseteq C_1\subseteq\cdots$ be a compact cover of $X$, obtained
by taking successive finite unions. Let $K_n$ be the union of the closures
of the open cells meeting $C_n$. Each $K_n$ is compact since each cell
closure is compact and [a compact set meets only finitely many open cells](cw-complex-first-countable-implies-locally-compact.md).

Given a compact set $A$, choose a point in each open cell that $A$ meets.
Some $C_n$ contains all these finitely many points. Then $K_n$ includes
every one of these cells, hence contains $A$. $\blacksquare$
