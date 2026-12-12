---
name: Lindelöf subsets and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.CofiniteRefinement.lindelofSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

As for [compact sets](cofinite-refinement-compact.md), the continuous identity
$R(X)\to X$ preserves Lindelöf subsets. If $K$ is Lindelöf in $X$, refine any cover of
$K$ by opens of $R(X)$ to basic sets $U_x\setminus F_x$ about its points. Choose
countably many $U_x$ covering $K$. The corresponding original cover members miss at
most countably many points, which can be covered individually. $\blacksquare$
