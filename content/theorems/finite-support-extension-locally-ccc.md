---
name: The local countable chain condition in finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: locally-ccc
status: lean
lean: TopologyByExample.FiniteSupportExtension.locallyCCC_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ is [locally ccc](../properties/locally-ccc.md) if and only if $X$ is.

## Proof

*From $X$ to the extension.* Fix $z\in F(X)$ with support $A$.
For each $x\in A$ choose an open neighbourhood $U_x$ in $X$ satisfying
the countable chain condition. Indeed, take the interior of a
neighbourhood with that property and use
[inheritance by open subspaces](open-subspace-countable-chain-condition.md).
Then
$$
W=\left\{y\in F(X):\operatorname{supp}(y)\subseteq
  \bigcup_{x\in A}U_x\right\}
$$
is an open neighbourhood of $z$ by the definition of the topology.

Take a pairwise disjoint family of nonempty open subsets of $W$.
At most one member can contain a vertex, since any such member
contains $v_\varnothing$. For each $x\in A$ only countably many
members meet $U_x$, since their traces there are pairwise disjoint
nonempty open sets. These account for every member containing an
original point, so the whole family is countable by finiteness of $A$.

*From the extension to $X$.* The
[open subspace $X$](finite-support-extension-open-embedding.md)
[inherits the local countable chain condition](open-subspace-locally-ccc.md).
$\blacksquare$
