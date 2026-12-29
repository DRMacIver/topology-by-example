---
name: A point closure criterion for countable metacompactness
kind: general
concerns:
  properties: [sigma-discrete, sigma-locally-finite-network, countably-metacompact, compact]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countablyMetacompact_iff
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md)
if and only if every singleton has [compact](../properties/compact.md)
closure.

## Proof

[Necessity](sigma-discrete-countably-metacompact-compact-point-closures.md)
holds without the network assumption.

Conversely, write $X=\bigcup_i D_i$ with each $D_i$ discrete, and take
a network $\bigcup_j\mathcal B_j$ with each $\mathcal B_j$ locally
finite. Index the members of a countable open cover by distinct
natural numbers. Fill unused positions with empty sets, obtaining
a sequence $(U_n)$. Put
$G_n=\bigcup_{k\le n}U_k$. Define $C_n$ to be the union of all sets
$$
\overline{B\cap D_i}\subseteq G_n,\qquad
i,j\le n,\quad B\in\mathcal B_j.
$$
For fixed $i,j$, the family of these closed sets is locally finite.
Indeed an open neighbourhood meeting a closure meets $B$ itself.
Thus $C_n$ is closed, and the sets $C_n$ increase with $n$.

For $x\in D_i$ choose an open set meeting $D_i$ only in $x$. Some
$B\in\mathcal B_j$ lies in this open set and contains $x$. Since
$\overline{B\cap D_i}=\overline{\{x\}}$ is compact, it lies in
some $G_n$. Increasing $n$ to include $i$ and $j$ gives $x\in C_n$.

Use $U_n\setminus\bigcup_{k<n}C_k$, discarding empty sets. These open sets cover $X$,
since a point remains in the first member of the original cover
containing it. Each point lies in some $C_k$ and so is absent from
every later member of the refinement. $\blacksquare$
