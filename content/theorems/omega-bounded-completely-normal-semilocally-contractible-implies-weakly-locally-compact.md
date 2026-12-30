---
name: 'Semilocally contractible $\omega$-bounded completely normal Hausdorff spaces have compact neighbourhoods'
kind: implication
hypotheses: [t2, completely-normal, semilocally-contractible, omega-bounded]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.OrdinalContraction.local_compact
---
## Statement

Every [semilocally contractible](../properties/semilocally-contractible.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Given $x\in X$, choose a neighbourhood $U$ of $x$ whose inclusion in
$X$ is homotopic to a constant. By [regularity](../properties/regular.md)
there is a closed neighbourhood $D$ of $x$ contained in $U$. A countable
subset of $D$ has the same closure in $D$ as in $X$, so $D$ is
$\omega$-bounded. Its inclusion contracts in $X$ by restricting the
homotopy on $U$. The [embedding criterion](nullhomotopic-omega-bounded-subspaces.md)
makes $D$ compact. $\blacksquare$
