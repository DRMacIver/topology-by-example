---
name: 'The partial transversal dichotomy in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.ClosedExtension.partialTransversalDichotomy_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if $X$ does.

## Proof

*From $X$ to $X^+$.* No infinite set converges to the new point $p$,
since $\{p\}$ is open. At any other point the
[subspace test at one point](transversal-subspace-at.md) applies to
the [inclusion of $X$](closed-extension-closed-subspace.md). Indeed,
every set has at most one point outside $X$. Thus the dichotomy
holds at that point in $X^+$ too.

*From $X^+$ to $X$.* The partial dichotomy
[passes to subspaces](subspace-partial-transversal.md). $\blacksquare$
