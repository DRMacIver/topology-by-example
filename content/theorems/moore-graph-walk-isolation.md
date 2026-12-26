---
name: 'Isolating bounded sets in the walk graph'
kind: general
concerns:
  properties: [pseudonormal]
status: lean
lean: TopologyByExample.MooreGraphs.Walks.isolates
---
## Statement

For a square sequence on $\omega_2$, write
$$
d(x,y)=\max_{\xi\le\min(x,y)}|\rho(\xi,x)-\rho(\xi,y)|
$$
using the [bound on walk lengths](moore-graph-walk-coherence.md).
The [walk graph](../spaces/moore-graph-walks/index.md) has
one edge from $x$ to $y$ for each $x<y$, at level $d(x,y)$
at both ends. Cutoffs isolate every set of labels of size
at most $\aleph_1$.

## Proof

Given such a set $S$, choose $z<\omega_2$ above all of $S$.
Put $f(x)=2d(x,z)+1$ at every label. For $x<y$ with at least
one of $x,y$ in $S$ we have $x<z$. Comparing the two lengths
at each $\xi\le x$ through the length from $z$ gives
$$
d(x,y)\le d(x,z)+d(y,z).
$$
Thus $d(x,y)$ is strictly below at least one of $f(x),f(y)$. $\blacksquare$
