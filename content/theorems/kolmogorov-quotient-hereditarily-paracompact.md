---
name: Hereditarily paracompact spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hereditarily-paracompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.hereditarilyParacompactSpace_iff
---
## Statement

A space is [hereditarily paracompact](../properties/hereditarily-paracompact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is hereditarily paracompact.

## Proof

Let $q:X\to K$ be the quotient map. Its open sets correspond, via
$W\mapsto q^{-1}(W)$, to those of $K$. For every $B\subseteq X$ the
restriction $B\to q(B)$ is therefore surjective and induces the topology
of $B$, so $q(B)$ is homeomorphic to the Kolmogorov quotient of $B$.

Suppose that $X$ is hereditarily paracompact and let $A\subseteq K$. Then
$A=q(q^{-1}(A))$ is homeomorphic to the Kolmogorov quotient of the
paracompact space $q^{-1}(A)$. Conversely, if $K$ is hereditarily paracompact and
$B\subseteq X$, the Kolmogorov quotient of $B$ is homeomorphic to the
paracompact subspace $q(B)$. In both cases the conclusion follows from
[the invariance of paracompactness](kolmogorov-quotient-paracompact.md)
under the Kolmogorov quotient. $\blacksquare$
