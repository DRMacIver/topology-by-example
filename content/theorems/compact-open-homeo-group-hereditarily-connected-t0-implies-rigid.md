---
name: Hereditarily connected $T_0$ spaces with a compact-open topological homeomorphism group are rigid
kind: implication
hypotheses: [compact-open-homeo-group, hereditarily-connected, t0]
conclusion: rigid
status: lean
lean: TopologyByExample.rigidSpace_of_compactOpenHomeoGroup
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) [T₀](../properties/t0.md)
space with a [compact-open topological homeomorphism
group](../properties/compact-open-homeo-group.md) is [rigid](../properties/rigid.md).

## Proof

Order the space $X$ by $x\le y$ if and only if $x\in\overline{\{y\}}$. This is a linear order,
every open set is an upper set, and continuous maps are monotone. Suppose that some
homeomorphism is not the identity. It or its inverse, call it $h$, satisfies $h(x)>x$ for some
$x$.

Let $g(y)=\max(y,h(y))$. Then $g$ is a bijection with inverse $y\mapsto\min(y,h^{-1}(y))$,
because $y\le h(y)$ is equivalent to $h^{-1}(y)\le y$. For open $U$, the inverse images of $U$
under $g$ and $g^{-1}$ are $U\cup h^{-1}(U)$ and $U\cap h(U)$, since $U$ is an upper set. So
$g$ is a homeomorphism.

Since $y\le g(y)$ for every $y$, every open set that contains a set $K$ also contains $g(K)$.
So every neighbourhood of $\mathrm{id}$ in the compact-open topology contains $g$. Inversion is
continuous, so every neighbourhood of $\mathrm{id}$ also contains $g^{-1}$. For each open $U$
containing $h(x)$, the homeomorphisms $f$ with $f(h(x))\in U$ form such a neighbourhood. Hence
$g^{-1}(h(x))$ lies in every open set containing $h(x)$, so $h(x)\le g^{-1}(h(x))$. But
$g(x)=h(x)$, so $g^{-1}(h(x))=x<h(x)$, a contradiction. $\blacksquare$
