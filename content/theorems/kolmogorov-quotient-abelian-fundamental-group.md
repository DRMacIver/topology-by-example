---
name: Abelian fundamental groups and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: abelian-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.abelianFundamentalGroupSpace_iff
---
## Statement

A space $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

For the projection $q:X\to Q$ and each $x\in X$, the induced map
$\pi_1(X,x)\to\pi_1(Q,q(x))$ is an isomorphism because $q$ is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
Commutativity is invariant under isomorphism, and $q$ is onto.
$\blacksquare$
