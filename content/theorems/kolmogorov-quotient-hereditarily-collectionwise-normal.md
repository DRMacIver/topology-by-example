---
name: Hereditarily collectionwise normal spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.hereditarilyCollectionwiseNormalSpace_iff
---
## Statement

A space is [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is hereditarily collectionwise normal.

## Proof

Let $q:X\to K$ be the quotient map. Its open sets correspond, via
$W\mapsto q^{-1}(W)$, to those of $K$. For every $B\subseteq X$ the
restriction $B\to q(B)$ is therefore surjective and induces the topology
of $B$, so $q(B)$ is homeomorphic to the Kolmogorov quotient of $B$.

Suppose that $X$ is hereditarily collectionwise normal and let $A\subseteq K$. Then
$A=q(q^{-1}(A))$ is homeomorphic to the Kolmogorov quotient of the
collectionwise normal space $q^{-1}(A)$. Conversely, if $K$ is hereditarily collectionwise normal and
$B\subseteq X$, the Kolmogorov quotient of $B$ is homeomorphic to the
collectionwise normal subspace $q(B)$. In both cases the conclusion follows from
[the invariance of collectionwise normality](kolmogorov-quotient-collectionwise-normal.md)
under the Kolmogorov quotient. $\blacksquare$
