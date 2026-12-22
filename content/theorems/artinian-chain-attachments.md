---
name: Attaching finite chains to an Artinian space
kind: general
concerns:
  properties: [artinian, t0, connected, compact, countably-compact, lindelof, coherent,
    locally-finite, locally-countable]
status: lean
lean: TopologyByExample.ChainAttachment.properties
---
## Statement

Let $X$ be [Artinian](../properties/artinian.md) and
[T₀](../properties/t0.md), and let $(a_i)_{i\in I}$ be a finite
family of marked points. Write $x\le y$ when
$y\in\overline{\{x\}}$. Fix integers $0\le m\le n$ and adjoin
disjoint chains
$$
q_{i,0}<q_{i,1}<\cdots<q_{i,n},
\qquad q_{i,m}<a_i.
$$
Take only the comparisons forced by these and the original order on
$X$. Equivalently, an open set restricts to an open set in $X$ and
an initial segment in each chain, and must contain $q_{i,m}$ whenever
it contains $a_i$.

The resulting space $Y$ is Artinian and T₀. It contains $X$ as a
closed subspace, and $|Y|=|X|$ when $X$ is infinite.
[Connectedness](../properties/connected.md),
[compactness](../properties/compact.md),
[countable compactness](../properties/countably-compact.md),
the [Lindelöf property](../properties/lindelof.md),
[coherence](../properties/coherent.md),
[local finiteness](../properties/locally-finite.md) and
[local countability](../properties/locally-countable.md)
agree between $X$ and $Y$.

## Proof

The order is still partial, and the open sets are its lower sets.
Indeed, an Artinian space is Alexandrov, so the order determines the
open sets in $X$. Each chain is open, and deleting them all leaves
$X$ with its original topology. The
[finite extension](artinian-finite-extension.md) remains Artinian
and keeps the cardinality of an infinite space.

Sending each chain to its mark is a continuous retraction, so
connectedness passes to $X$. Conversely, in any separation of $Y$,
comparable points must be on the same side. Every new point is
comparable with the first point of its chain, which is comparable
with the mark. Thus a separation would restrict to one of $X$.
The other properties agree by the
[closed subspace criterion](closed-subspace-finite-complement-covers.md).
