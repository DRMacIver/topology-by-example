---
name: σ-compact spaces are K-analytic
kind: implication
hypotheses: [sigma-compact]
conclusion: k-analytic
status: lean
lean: TopologyByExample.CompactlyAnalytic.of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space is [K-analytic](../properties/k-analytic.md).

## Proof

Let $X$ be the union of compact sets $C_0,C_1,\dots$ and put $K_f=C_{f(0)}$. If $g(0)=f(0)$ then $K_g=K_f$, and the set of these
$g$ is a neighbourhood of $f$. $\blacksquare$
