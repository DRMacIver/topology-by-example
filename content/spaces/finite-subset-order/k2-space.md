---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CountablyClosed.not_k2
---
Let $A$ be the set of points of level $0$. We show that $A$ is not closed although $f^{-1}(A)$
is closed for every continuous map $f$ from a compact Hausdorff space $K$ to $X$.

*The set $A$ is not closed.* It is not $X$, and by the observation in the
[description](index.md) no set ${\downarrow}N$ with $N$ countable contains it.

*The preimage is closed.* Points of level $0$ are minimal in $X$, so the points of
$f(K)\cap A$ are minimal points of the compact set $f(K)$. There are
[finitely many of them](results/compact-minimal.md). A finite set of minimal points of $X$ is a
lower set, hence closed. So $f^{-1}(A)=f^{-1}(f(K)\cap A)$ is closed. $\blacksquare$
