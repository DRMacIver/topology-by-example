---
name: 'Local connectedness from backward orbits'
kind: general
concerns: {properties: [locally-connected]}
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_interior_of_backwardSaturation
---
## Statement

Let $f:X\to X$ be open and continuous and let $K\subseteq X$ satisfy
$f^{-1}(K)=K$. Suppose a locally connected subspace $A\subseteq K$ contains
a relative neighbourhood of $a\in K$. If
$$
a\in\overline{\bigcup_{n\ge0} f^{-n}(\{y\})}
\quad\text{for every }y\in K,
$$
then $K$ is locally connected.

## Proof

Put $V=\operatorname{int}_K A$. This is a locally connected open subspace
of $K$. Every backward orbit appearing in the hypothesis lies in $K$ and meets
$V$. For each $y\in K$ write $y=f^n(x)$ with $x\in V$. Given a neighbourhood
of $y$ in $K$, its preimage in $V$ contains a connected open neighbourhood
of $x$. The image of this neighbourhood is connected and open in $K$, since
$f^n$ is continuous and open and $(f^n)^{-1}(K)=K$. $\blacksquare$
