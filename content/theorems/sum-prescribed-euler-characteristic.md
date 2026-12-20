---
name: Prescribing the Euler characteristic by adjoining figure-eights and points
kind: general
concerns:
  properties: [finitely-generated-homology, euler-characteristic-zero]
  operators: [sum]
  spaces: [figure-eight, one-point-space]
status: lean
lean: TopologyByExample.IndependentProjection.exists_euler_correction
---
## Statement

Let $F$ be the [figure-eight](../spaces/figure-eight/index.md) and $P$ the
[one-point space](../spaces/one-point-space/index.md). Write $kA$ for the
[disjoint sum](../operators/sum.md) of $k$ copies of $A$.
If $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then for each integer $z$ there are positive integers $m,n$ such that
$X\sqcup mF\sqcup nP$ has [Euler characteristic](../properties/euler-characteristic-zero.md) $z$.

## Proof

The [total rational homology is finite-dimensional](finite-total-rational-homology.md),
so $a=\chi(X)$ is defined. The [figure-eight has Euler characteristic $-1$](../spaces/figure-eight/euler-characteristic-zero.md).
The point is [contractible](../spaces/one-point-space/contractible.md), hence
[rationally acyclic](contractible-implies-rationally-acyclic.md), with
[Euler characteristic $1$](rationally-acyclic-implies-not-euler-characteristic-zero.md).
By [additivity](sum-euler-characteristic-zero.md),
$$
\chi(X\sqcup mF\sqcup nP)=a-m+n.
$$
Taking $m=1+\max(a-z,0)$ and $n=1+\max(z-a,0)$ gives $z$ and includes
at least one copy of each space. $\blacksquare$
