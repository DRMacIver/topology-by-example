---
name: The countable chain condition in finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: countable-chain-condition
status: lean
lean: TopologyByExample.FiniteSupportExtension.ccc_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if and only if $X$ does.

## Proof

*From $X$ to the extension.* Let $\mathcal U$ be a pairwise disjoint
family of nonempty open sets in $F(X)$. Every open set containing a
vertex contains $v_\varnothing$, so at most one member of $\mathcal U$
contains a vertex. The remaining members are pairwise disjoint nonempty
open sets of $X$ and hence form a countable family.

*From the extension to $X$.* The
[open subspace $X$](finite-support-extension-open-embedding.md)
[inherits the countable chain condition](open-subspace-countable-chain-condition.md).
$\blacksquare$
