---
name: 'Entire sets missed between $\alpha_3$ and $\alpha_2$'
kind: general
concerns:
  properties: [alpha-3, alpha-2]
status: lean
lean: TopologyByExample.Alpha.three_not_two
---
## Statement

Suppose $X$ has [$\alpha_3$](../properties/alpha-3.md) and fails
[$\alpha_2$](../properties/alpha-2.md). At some $x$ there are pairwise
disjoint countably infinite sets $S_n$ converging to $x$ such that
every set converging to $x$ is disjoint from infinitely many $S_n$.

Even after replacing each $S_n$ by any infinite subset, one set
converging to $x$ meets infinitely many of the replacements in
infinite sets.

## Proof

Start with sets $R_i$ witnessing failure of $\alpha_2$ at $x$. Inside
each $R_i$ choose countably many infinite sets $S_{i,j}$, all disjoint
across the whole family. To do this enumerate triples $(i,j,k)$ and
at each step put a previously unused point of $R_i$ in $S_{i,j}$.
Enumerate all these sets in a single sequence.

If a converging set met all but finitely many of them, it would meet
every $R_i$ infinitely, by disjointness of the $S_{i,j}$ for fixed
$i$. Intersecting with $\bigcup_iR_i$ would give a witness to
$\alpha_2$ for the original family. This proves the first assertion.
For the second, apply $\alpha_3$ to the chosen infinite subsets.
$\blacksquare$
