---
name: Finite retracts of compact coherent Artinian T₀ spaces
kind: general
concerns:
  properties: [artinian, compact, coherent, t0]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_retraction
---
## Statement

Every finite subset of a [compact](../properties/compact.md)
[coherent](../properties/coherent.md) [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space $X$ lies in a finite subspace $S$
admitting a retraction $r:X\to S$ which is a homotopy equivalence
and satisfies $r(x)\in\overline{\{x\}}$ for every $x$.

## Proof

Write $x\le y$ when $y\in\overline{\{x\}}$. This is a partial order
by T₀. As $X$ is [Alexandrov](artinian-implies-alexandrov.md), its
open sets are the lower sets, and $K_y=\{x:x\le y\}$ is the smallest
open neighbourhood of $y$.

For each finite $S$ containing the prescribed set, put
$T(x)=\{s\in S:x\le s\}$. Call $x$ bad if $T(x)$ has no least element,
including when it is empty. By the Artinian condition choose $S$ to
minimise the union of the $K_x$ over bad points $x$.

Suppose there is a bad point $p$, chosen with $T(p)$ minimal under
inclusion among bad points. The intersection $K$ of the $K_s$ for
$s\in T(p)$ is compact. Indeed each $K_s$ is compact since any open
set covering $s$ covers $K_s$, and coherence applies to these saturated
sets. The empty intersection is $X$, compact by hypothesis.

In the compact T₀ subspace $K$, the closure of $p$ contains a point
$x$ closed in $K$. Thus $p\le x$ and $x\in K$, giving $T(x)=T(p)$.
If $x\le y$ and $y$ is bad, minimality gives $T(y)=T(p)$, so $y\in K$
and hence $y=x$. Now adjoin $x$ to $S$. Only points below $x$ can
become bad and $x$ itself ceases to be bad. The union of the principal
opens of bad points therefore shrinks strictly, losing $x$.

Consequently every $T(x)$ has a least element $r(x)$. This map is
order preserving, hence continuous, and fixes $S$. Since $x\le r(x)$,
the homotopy which keeps $x$ fixed up to time $1$ and then sends it
to $r(x)$ is continuous. Indeed every open neighbourhood of $r(x)$
contains $x$, and the map $r$ is continuous.
$\blacksquare$
