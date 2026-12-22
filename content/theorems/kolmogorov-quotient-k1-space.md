---
name: "Compactly coherent spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k1-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.compactlyCoherentSpace_iff
---
## Statement

A space is a [$k_1$-space](../properties/k1-space.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Images of compact sets under $q$ are compact, and so are preimages of compact sets, since open covers correspond. Suppose $X$ is a $k_1$-space and $A\subseteq X_0$ meets every compact set in a relatively closed set. Then $q^{-1}(A)$ does so too, by taking images of compact sets, so it is closed and $A$ is closed. Conversely suppose $X_0$ is a $k_1$-space and $A\subseteq X$ meets every compact set in a relatively closed set. Testing on two-point sets $\{x,y\}$ with $q(x)=q(y)$ shows that $A$ is a union of fibres. Testing on $q^{-1}(L)$ for compact $L$ shows that $q(A)\cap L$ is closed in $L$, so $q(A)$ and hence $A$ are closed. $\blacksquare$
