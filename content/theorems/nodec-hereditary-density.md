---
name: 'Hereditary density in a nodec space is the maximum of spread and tightness'
kind: general
concerns:
  properties: [nodec, countable-spread, countable-tightness, hereditarily-separable]
status: lean
lean: TopologyByExample.NodecDensity.hereditary
---
## Statement

For every [nodec](../properties/nodec.md) space $X$,
$$
hd(X)=\max\{s(X),t(X)\}.
$$
Here $hd$ is the supremum of densities of subspaces, $s$ is
spread and $t$ is tightness. All invariants are taken to be at
least $\aleph_0$.

## Proof

Discrete subspaces show $s(X)\leq hd(X)$. A dense subset of any
$A\subseteq X$ has the same closure as $A$, so $t(X)\leq hd(X)$.

Conversely, every subspace $Y$ is [nodec](subspace-nodec.md).
Its cellularity is at most $s(X)$ by picking one point from each
member of a disjoint family of nonempty open sets in $Y$.
Also $t(Y)\leq t(X)$, since closure in $Y$ is the trace of
closure in $X$. The [density bound](nodec-density-bound.md) on $Y$
now gives $d(Y)\leq\max\{s(X),t(X)\}$. $\blacksquare$
