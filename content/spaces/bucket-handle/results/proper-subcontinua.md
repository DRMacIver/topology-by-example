---
name: Proper subcontinua are arcs
status: lean
lean: TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
---
## Statement

Every proper nondegenerate subcontinuum of $B$ is homeomorphic to $[0,1]$.

## Proof

Let $K\subsetneq B$ be a subcontinuum and put $J_n=\pi_n(K)$. Suppose
$1/2\in J_m$ for arbitrarily large $m$. Given $n$, choose such an $m\ge n+1$,
and then a $k\ge m+1$ with $1/2\in J_k$. Since $T(1/2)=1$, the set
$J_{m-1}$ contains $1$. Since $T^2(1/2)=0$ and $T(0)=0$, it also contains
$0$, obtained from coordinate $k$. Connectedness gives $J_{m-1}=I$.
This happens for arbitrarily large indices, so
[compactness and the coordinate-image criterion](../../../theorems/compact-subsets-inverse-limit-projections.md)
force $K=B$, a contradiction.

Consequently $1/2\notin J_m$ for all sufficiently large $m$. Each such
connected set lies in one linear branch of $T$, on which $T$ is
injective. Fix a sufficiently late coordinate $n$. If two points of $K$
agree in coordinate $n$, injectivity on all later branches makes them
agree in every later coordinate; the bonding equations give agreement
in every earlier coordinate. Thus $\pi_n$ is injective on $K$.
Composing with $I\subseteq\mathbb R$ gives a continuous injection into
the line, so the
[nondegenerate continuum is an arc](../../../theorems/real-embedded-continuum-is-arc.md).
$\blacksquare$
