---
name: Euler characteristic of products with a finite model of the three-sphere
kind: transfer
operator: product
lean_universe: shared
conditions: [arg2.three-sphere-type]
clauses:
  - [~arg1.finitely-generated-homology, result.euler-characteristic-zero]
  - [~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.rationally-acyclic, result.euler-characteristic-zero]
status: lean
lean: TopologyByExample.ThreeSphere.prod_eulerZero
lean_proof: TopologyByExample.ThreeSphere.prod_eulerZero c1
---
## Statement

Let $Y$ have the homotopy type of the
[two-pole extension $M$ of the nonzero sign triples](../spaces/two-pole-sign-triples/index.md).
If $X$ has [finitely generated homology](../properties/finitely-generated-homology.md),
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
or the [rational homology of a point](../properties/rationally-acyclic.md),
then $X\times Y$ has vanishing Euler characteristic.

## Proof

In each case the total rational homology of $X$ is finite-dimensional.
When the integral homology is finitely generated this follows from
$H_n(X;\mathbb Q)\cong H_n(X;\mathbb Z)\otimes\mathbb Q$, and in the other two
cases it is part of the hypothesis. So $X$ has an Euler characteristic $\chi(X)$. By homotopy invariance it
suffices to take $Y=M$.

Let a space $A$ be the union of two contractible open sets $U$ and $V$,
and suppose that $X\times(U\cap V)$ has finite-dimensional total rational
homology. The open sets $X\times U$ and $X\times V$ cover $X\times A$ and are
homotopy equivalent to $X$. By the Mayer–Vietoris sequence $X\times A$ has
finite-dimensional total rational homology, and
$$
\chi(X\times A)=2\chi(X)-\chi(X\times(U\cap V)).
$$

Let $\Sigma$ be the [space of nonzero sign triples](../spaces/nonzero-sign-triples/index.md).
It has
[two successive covers](../spaces/nonzero-sign-triples/torsion-free-homology.md)
of this kind. It is the union of two contractible open sets with
intersection $W$, and $W$ is the union of two contractible open sets whose
intersection is homotopy equivalent to two points. Finally $M$ is the union
of the complements of its two poles, which are open and
[contractible](open-extension-contractible.md) and meet in $\Sigma$.
Hence
$$
\begin{aligned}
\chi(X\times W)&=2\chi(X)-2\chi(X)=0,\\
\chi(X\times\Sigma)&=2\chi(X)-0=2\chi(X),\\
\chi(X\times M)&=2\chi(X)-2\chi(X)=0.
\end{aligned}
$$
$\blacksquare$
