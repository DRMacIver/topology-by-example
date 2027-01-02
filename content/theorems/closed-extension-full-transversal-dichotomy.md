---
name: 'The full transversal dichotomy in a closed extension'
kind: transfer
operator: closed-extension
rule: iff-all
property: full-transversal-dichotomy
status: lean
lean: TopologyByExample.ClosedExtension.fullTransversalDichotomy_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$
satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if $X$ does.

## Proof

*From $X$ to $X^+$.* The copy of $X$ is a
[subspace](closed-extension-closed-subspace.md) missing just the new
point $p$. Thus the [subspace test at one point](transversal-subspace-at.md)
gives the dichotomy at every point of $X$ in $X^+$. At $p$ the open
singleton $\{p\}$ rules out any infinite converging row.

*From $X^+$ to $X$.* The full dichotomy
[passes to subspaces](subspace-full-transversal.md). $\blacksquare$
