---
name: Embedding a partition into any subset of full size
kind: general
concerns:
  properties: [finite, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.copy_partition
---
## Statement

Let $|X|=\kappa$ be infinite and let $p:X\to I$ be any map with
$|I|=\operatorname{cf}(\kappa)<\kappa$ and every fibre of size less
than $\kappa$. For any $A\subseteq X$ of size $\kappa$, there are
injections $g:I\to I$ and $f:X\to X$ with $p\circ f=g\circ p$ and
$f[X]\subseteq A$.

## Proof

Write $B_i=p^{-1}(\{i\})$. The
[large intersection theorem](singular-many-large-intersections.md)
gives $|I|$ indices $j$ with $|A\cap B_j|\ge |B_i|$ for each $i$.
Choose [distinct representatives](distinct-representatives-large-sets.md)
$g(i)$ from these sets of indices. Inject each $B_i$ into
$A\cap B_{g(i)}$. The resulting images are disjoint, so the
injections combine to give $f$. $\blacksquare$
