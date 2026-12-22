---
value: true
status: lean
lean: TopologyByExample.Alpha.rationalSequence_three
---
Let $(S_n)$ be countably infinite sets converging to $p$ in $X^*$.

*At a point $p\in X$*, the open subspace $X$ gives a decreasing countable
[neighbourhood base](../rational-sequence-topology/first-countable.md)
$B(p,n)$. Take $\bigcup_n(S_n\cap B(p,n))$. Each intersection omits only
finitely many points of $S_n$. Given a neighbourhood of $p$, all sufficiently
late intersections lie in it and each earlier one has only finitely many
points outside it.

*At $p=\infty$*, delete $\infty$ from each $S_n$. Map $X$ by the identity
into the extended real line $[-\infty,+\infty]$ with its order topology.
This map $f$ is continuous since the rational sequence topology is
[finer than the Euclidean topology](../rational-sequence-topology/results/finer-than-euclidean.md).

There is a point $r$ of the extended line such that for every neighbourhood $U$
of $r$, the set $S_n$ has infinite intersection with $f^{-1}(U)$ for infinitely
many indices $n$.
Otherwise choose a neighbourhood witnessing failure at each point. Compactness
gives a finite subcover. For $n$ outside the finitely many exceptional indices
of its members, $S_n$ would be finite.

For real $r$ put $K=B(r,0)$, a [compact](../rational-sequence-topology/results/basic-neighbourhoods-compact.md)
open set in $X$. For either endpoint put $K=\emptyset$. Take a decreasing
neighbourhood base $(U_j)$ at $r$. Choose $n_j>j$ so that
$$A_j=(S_{n_j}\cap f^{-1}(U_j))\setminus K$$
is infinite. This is possible because convergence to $\infty$ makes
$S_n\cap K$ finite for every $n$.

For any compact $C\subseteq X$, the set $C\setminus K$ is compact and
its image is closed and misses $r$. Thus all sufficiently late $A_j$
miss $C$, and each earlier one meets $C$ only finitely. Hence
$\bigcup_j A_j$ converges to $\infty$. It is countably infinite and has
infinite intersection with $S_{n_j}$ for unboundedly many indices $n_j$.
$\blacksquare$
