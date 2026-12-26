---
name: Countable dimension of half-cylinder remainders
kind: general
concerns:
  properties: [embeddable-in-euclidean-space, countable-dimensional]
status: lean
lean: TopologyByExample.HalfCylinder.countableDimensional
---
## Statement

Suppose $K$ [embeds in a Euclidean space](../properties/embeddable-in-euclidean-space.md).
Put $X=[0,\infty)\times K$ and let $R(K)=\beta X\setminus X$ be its
[Stone–Čech remainder](../glossary/stone-cech-compactification.md).
Then $R(K)$ is [countable-dimensional](../properties/countable-dimensional.md).
In particular this holds for every finite cube $K=I^n$, where $I=[0,1]$.

## Proof

An embedding $f:K\to\mathbb R^d$ gives the embedding
$(t,x)\mapsto(t,f(x))$ of $X$ into $\mathbb R^{d+1}$. Thus
[$\beta X$ is countable-dimensional](stone-cech-euclidean-subspace-countable-dimensional.md),
and the property [passes to subspaces](subspace-countable-dimensional.md),
including $R(K)$. For $I^n$ take the coordinate inclusion into
$\mathbb R^n$. $\blacksquare$
