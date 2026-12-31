---
name: 'Every subspace of a filter tree is ultraparacompact if the filter contains the complement of every singleton'
kind: general
concerns: {properties: [ultraparacompact, hereditarily-paracompact]}
status: lean
lean: TopologyByExample.FilterTree.subspace_ultraparacompact
references:
  - {source: nyikos-1997-tree-topologies, locator: 'Corollary 4.3', note: 'hereditary paracompactness for the filter of cofinite sets'}
---
## Statement

If the filter contains the complement of every singleton then
every subspace of its [filter tree](filter-tree-monotonically-normal.md)
is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

Let $Y$ be a subspace and take an open cover of $Y$. At each
$s\in Y$ choose a clopen star whose trace $W_s$ on $Y$ is contained
in some cover member. Put
$$
V_s=W_s\setminus\bigcup\{W_t:t\in Y,\ t\text{ is a proper prefix of }s\}.
$$
There are only finitely many removed clopen sets, so $V_s$ is open.
For each $x\in Y$, take a shortest $s$ with $x\in W_s$, which exists
since $x\in W_x$. Then $x\in V_s$. If two $V_s,V_t$ meet, both
$s,t$ are prefixes of a common word. Neither can be a proper prefix
of the other by the subtraction, so they agree. $\blacksquare$
