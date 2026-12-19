---
name: Restriction of Boolean functions to a compact subspace
kind: general
concerns: {properties: [totally-separated, compact]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.bool_restriction
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subspace of a
[totally separated](../properties/totally-separated.md) space $X$.
For the discrete space $2=\{0,1\}$, restriction between the
[pointwise function spaces](../operators/pointwise-function-space.md)
$$
C_p(X,2)\longrightarrow C_p(K,2)
$$
is a continuous open surjection.

## Proof

Restriction is continuous since each evaluation on $K$ is an evaluation
on $X$. A basic open set prescribes the values on a finite $F\subseteq X$.
Its image consists of all continuous $f\colon K\to 2$ agreeing with the
prescription on $F\cap K$.

Indeed, for each $i=0,1$ take the union of $f^{-1}(i)$ with the points
of $F$ prescribed value $i$. The resulting sets are disjoint and compact.
A [clopen separator](clopen-compact-separation.md) containing the set for
$1$ and missing the set for $0$ has characteristic function extending $f$
with the prescribed values. The image is thus open, and $F=\varnothing$
gives surjectivity. $\blacksquare$
