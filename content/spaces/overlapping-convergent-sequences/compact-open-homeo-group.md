---
value: false
status: lean
lean: TopologyByExample.OverlappingSequences.not_compactOpenHomeoGroup
---
For each $N\in\mathbb N$, let $f_N$ shift the chain
$$
\ldots,z_{N+2},z_{N+1},z_N,x_N,x_{N+1},x_{N+2},\ldots
$$
one place to the right, fixing all other points. This permutation
fixes both limits and carries each of $A$ and $B$ onto itself
up to at most one point. Thus it and its inverse are continuous.

The maps $f_N$ converge to the identity in the compact-open topology.
Indeed, take a compact set $K$ inside an open set $U$. If $b\in U$,
all sufficiently late terms of both sequences in the chain lie
in $U$, so $f_N(K)\subseteq U$ for all large $N$.

If $b\notin U$, then $K\setminus A$ is compact and consists of
isolated points. Thus $K$ contains only finitely many $z_n$.
When $a\in U$, all sufficiently late $x_n$ lie in $U$, so again
$f_N(K)\subseteq U$ eventually. When $a\notin U$, the set $K$ is
finite and eventually fixed pointwise.

But $A$ is [compact](compact.md) and open, and $f_N^{-1}(x_N)=z_N$
lies outside $A$. The inverses therefore never belong to the
neighbourhood $\{g:g(A)\subseteq A\}$ of the identity. $\blacksquare$
