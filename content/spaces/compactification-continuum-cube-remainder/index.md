---
name: Compactification of a countable discrete space with the continuum cube as remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceRemainder.Cube
  module: TopologyByExample.Spaces.SequenceRemainder
forms:
  subject: the compactification with the continuum cube as remainder
---
## Definition

Let $C$ be the [continuum cube](../continuum-cube/index.md). Choose a
[dense sequence](../continuum-cube/separable.md) $(x_n)$ in $C$
and a [sequence without a convergent subsequence](../continuum-cube/sequentially-compact.md)
$(y_n)$ in $C$. Give $E=\mathbb N\times\mathbb N$ the discrete topology
and let $K=E\cup\{\infty\}$ be its
[one-point compactification](../../operators/one-point-compactification.md).
Take the following subspace of $C\times K$.
$$
(C\times\{\infty\})\cup\{(x_n,(n,k+1)):n,k\in\mathbb N\}
\cup\{(y_n,(n,0)):n\in\mathbb N\}.
$$

## Description

The points over $E$ form a [dense set of isolated points](dense-isolated-points.md)
in this [compact](compact.md) [Hausdorff](t2.md) space.
The copy of the continuum cube left over is connected, so the space
has [only countably many clopen sets](countably-many-clopen-sets.md).
The isolated points over the sequence $(y_n)$ witness
[failure of sequential pseudocompactness](sequentially-pseudocompact.md).
