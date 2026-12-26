---
name: Finite dimension of half-cylinder remainders over compact Euclidean subspaces
kind: general
concerns: {properties: [compact, embeddable-in-euclidean-space, finite-dimensional]}
status: lean
lean: TopologyByExample.HalfCylinder.finiteDimensional
---
## Statement

Let $K$ be compact and [embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md).
For $H(K)=[0,\infty)\times K$, the
[Stone–Čech remainder](../glossary/stone-cech-compactification.md)
$R(K)=\beta H(K)\setminus H(K)$ is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

An embedding $f:K\to\mathbb R^d$ gives an embedding
$(t,x)\mapsto(t,f(x))$ of $H(K)$ into $\mathbb R^{d+1}$. Hence $H(K)$
is metrizable, in particular normal, and
[has finite covering dimension](embeddable-in-euclidean-space-implies-finite-dimensional.md).
The bound passes to its
[Stone–Čech compactification](stone-cech-covering-dimension.md)
and then to the [closed subspace](closed-subspace-covering-dimension.md)
$R(K)$, since [the remainder is compact](half-cylinder-compact.md).
$\blacksquare$
