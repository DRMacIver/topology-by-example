---
name: "Weakly σ-discrete spaces are $T_D$"
kind: implication
hypotheses: [weakly-sigma-discrete]
conclusion: t-d
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.tD
---
## Statement

Every [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space is [$T_D$](../properties/t-d.md).

## Proof

Write $F_n=\bigcup_{i<n} D_i$ for the closed initial segments
of a discrete cover as in the definition. Given $x$, let $n$ be
the first index with $x\in D_n$. There is an open $U$ with
$U\cap D_n=\{x\}$. Thus
$\{x\}=(U\setminus F_n)\cap F_{n+1}$ is locally closed. $\blacksquare$
