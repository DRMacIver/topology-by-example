---
name: Duplicate with uncountable fibres
arity: 1
lean: 'TopologyByExample.UncountableDuplicate.Space {arg1}'
notation: 'D_{\mathfrak c}({arg1})'
phrase: the duplicate with uncountable fibres of {arg1}
---
## Definition

Give $E=X\times\mathbb R$ the discrete topology and take its
[one-point compactification](one-point-compactification.md)
$K=E\cup\{\infty\}$. The **duplicate with uncountable fibres**
$D_{\mathfrak c}(X)$ is the subspace of $X\times K$ consisting of the
original points $i(x)=(x,\infty)$ and the leaves
$d(x,r)=(x,(x,r))$ for $x\in X$ and $r\in\mathbb R$.

The first projection $\pi$ is continuous and $i$ embeds $X$ as a closed
subspace. Each leaf is a clopen singleton since its second coordinate is
isolated and occurs only once. A neighbourhood base at $i(x)$ consists
of the sets $\pi^{-1}(U)\setminus F$, where $U$ is an open neighbourhood
of $x$ and $F$ is a finite set of leaves. This follows from the product
topology since the compact subsets of $E$ are precisely its finite subsets.
