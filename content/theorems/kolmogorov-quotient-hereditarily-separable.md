---
name: Hereditarily separable spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.KolmogorovQuotient.hereditarilySeparableSpace_iff
---
## Statement

A space is [hereditarily separable](../properties/hereditarily-separable.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is hereditarily separable.

## Proof

Let $q:X\to K$ be the quotient map. Its open sets correspond, via
$W\mapsto q^{-1}(W)$, to those of $K$. For every $B\subseteq X$ the
restriction $B\to q(B)$ is therefore surjective and induces the topology
of $B$, so $q(B)$ is homeomorphic to the Kolmogorov quotient of $B$.

Suppose that $X$ is hereditarily separable and let $A\subseteq K$. Then
$A=q(q^{-1}(A))$ is homeomorphic to the Kolmogorov quotient of the
separable space $q^{-1}(A)$. Conversely, if $K$ is hereditarily separable and
$B\subseteq X$, the Kolmogorov quotient of $B$ is homeomorphic to the
separable subspace $q(B)$. In both cases the conclusion follows from
[the invariance of separability](kolmogorov-quotient-separable.md)
under the Kolmogorov quotient. $\blacksquare$
