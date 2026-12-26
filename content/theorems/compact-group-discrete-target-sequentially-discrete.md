---
name: Pointwise convergence of homomorphisms from a compact group to a discrete group
kind: general
concerns:
  properties: [sequentially-discrete, admits-topological-group-structure, compact, t2, discrete]
status: lean
lean: TopologyByExample.sequentiallyDiscrete_of_compact_homomorphisms
---
## Statement

Let $K$ be a compact Hausdorff [topological group](../glossary/topological-group.md)
and $D$ a discrete group. If $X$ embeds in the product $D^K$ as a
family of continuous homomorphisms $K\to D$, then $X$ is
[sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Identify $X$ with its image and write the groups additively.
Suppose that $u_n\to u$ in $X$.

*Agreement on an open set.* For $N\in\mathbb{N}$ put
$$
F_N=\{z\in K:u_n(z)=u(z)\text{ for every }n\ge N\}.
$$
For each $n$, the set on which $u_n$ and $u$ agree is closed since
the maps are continuous and $D$ is Hausdorff. Thus each $F_N$ is
closed. These sets cover $K$ because convergence is pointwise and
$D$ is discrete.

The space $K$ is [regular](t2-weakly-locally-compact-implies-regular.md)
since it is Hausdorff and is itself a compact neighbourhood of each
point. It is [countably compact](compact-implies-countably-compact.md)
and hence [a Baire space](countably-compact-regular-implies-baire.md).
If all the $F_N$ had empty interior, their dense open complements
would have dense intersection, impossible since $K$ is nonempty.
Fix $N$ for which $V=\operatorname{int} F_N$ is nonempty.

*Agreement everywhere.* The open sets
$V-b=\{z\in K:z+b\in V\}$ for $b\in K$ cover $K$. Indeed, given
$z\in K$ and $a\in V$, take $b=-z+a$. Compactness gives a finite
set $B\subseteq K$ with $\bigcup_{b\in B}(V-b)=K$.

For all sufficiently large $n\ge N$, the maps $u_n$ and $u$ agree
at every $b\in B$. Fix such an $n$. Given $z\in K$, choose $b\in B$
with $z+b\in V$. Then
$$
u_n(z)+u_n(b)=u_n(z+b)=u(z+b)=u(z)+u(b).
$$
Cancelling the common last term gives $u_n(z)=u(z)$.
Thus $u_n=u$ for all sufficiently large $n$. $\blacksquare$
