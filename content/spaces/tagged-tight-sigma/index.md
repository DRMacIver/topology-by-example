---
name: Tagged subspace of the Σ-product of real lines
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedTightSigma.Space
  module: TopologyByExample.Spaces.TaggedTightSigma
forms:
  subject: the tagged subspace of the Σ-product of real lines
---
## Definition

Put $D=(\mathbb Q\cup(\sqrt 2+\mathbb Q))\setminus\{0\}$.
In the [$\Sigma$-product of real lines](../sigma-product-real-lines/index.md)
take the subspace
$$
K=\{x\in\mathbb R^{\mathbb R}:
\{i:x(i)\ne 0\}\text{ is countable and }
|\{i:x(i)\in D\}|\le 1\}.
$$
Fix a well-order $<$ of $K$ of least possible order type.
To form $X$, adjoin two points $a_x,b_x$ for every $x\in K$
and a point $c_{xy}$ for every $x<y$ in $K$. A set $U$ is open if
$U\cap K$ is open in $K$ and it satisfies the following implications.

1. If $a_x\in U$, then $x\in U$.
2. If $b_x\in U$, then $a_x\in U$.
3. If $c_{xy}\in U$, then $a_x,b_y\in U$.

The conditions are preserved under arbitrary unions and finite
intersections. Every open subset of $K$ is open in $X$, and every
nonempty open subset of $X$ meets $K$.

## Description

Countable support makes $X$ [Fréchet–Urysohn](frechet-urysohn.md),
yet the origin has [uncountable $\pi$-character](countable-pi-character.md).
Allowing one coordinate at a time to pass through $D$ gives
[local connectedness](locally-connected.md) while retaining
[countable dimension](countable-dimensional.md).
The added points make $X$ [rigid](rigid.md).
