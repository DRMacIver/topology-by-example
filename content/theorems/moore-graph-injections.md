---
name: 'High crossings from injections'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Injections.crossings
---
## Statement

For each $\beta<\omega_1$ choose an injection
$j_\beta:\beta\to\mathbb N$. In the
[graph](../families/moore-graphs/index.md) on $\omega_1$
use just one edge for each $\alpha<\beta$, from $\alpha$ to
$\beta$ with level $j_\beta(\alpha)$ at both ends.
There are high crossings above $\aleph_0$.

## Proof

Take uncountable $S,T\subseteq\omega_1$ and $n\in\mathbb N$.
Choose a countably infinite subset of $S$. Since its supremum
is countable, some $\beta\in T$ lies above the entire subset.
The injection $j_\beta$ takes a value at least $n$ on the
subset, giving the required crossing. $\blacksquare$
