---
name: 'A countable cover by sets of finite length implies the Suslinian condition'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.suslinian_of_countable_length_cover
---
## Statement

Suppose $K\subseteq\mathbb C$ lies in the union of a sequence
of sets $T_n$ with finite one-dimensional Hausdorff measure.
Then $K$ is [Suslinian](planar-suslinian-fixed-point.md).

## Proof

Every nondegenerate compact connected set $A$ has positive
one-dimensional Hausdorff measure $\mathcal H^1$. Indeed, fix
distinct $x,y\in A$. The distance to $x$ maps $A$ onto a set
containing $[0,|x-y|]$ and is $1$-Lipschitz. Thus
$\mathcal H^1(A)\ge |x-y|$.

Let $\mathcal A$ be a pairwise disjoint family of such sets
in $K$. For each $A\in\mathcal A$ there is some $n$ with
$\mathcal H^1(A\cap T_n)>0$ by countable subadditivity.
For fixed $n$ and integer $m\ge1$, only finitely many members
can have $\mathcal H^1(A\cap T_n)\ge 1/m$. Indeed the sets
$A$ are closed and disjoint, so for every finite subfamily
the measures of these intersections sum to at most
$\mathcal H^1(T_n)$, even if $T_n$ is not measurable.
Taking the countable union over $n,m$ proves the claim.
$\blacksquare$
